"""The shared fixtures through the real endpoint: the source of truth for both clients."""

import json
from pathlib import Path

import pytest

from app.core.security import AccountContext
from app.features.me.service import ensure_account
from app.features.members.service import to_scoring_member
from app.features.products.off_mapping import off_to_product
from app.features.products.service import record_to_product
from scripts.export_fixture_responses import (
    OFF_DATA_CONFIDENCE,
    REFERENCE_DATE,
    fixture_barcode,
    fixture_member_record,
    fixture_off_payload,
    fixture_product_record,
    write,
)
from tests.api.analyze.conftest import A, today
from tests.api.products.test_lookup_service import FakeOff
from tests.fixtures.loader import FIXTURES, expected_cases, load_member, load_product

CASES = expected_cases()
RESPONSES = FIXTURES / "responses"


def _pairs(expected: dict) -> list[tuple[str, str]]:
    return [(r["code"], r["severity"]) for r in expected["reasons"]]


def _files(base: Path) -> dict[str, str]:
    return {
        p.relative_to(base).as_posix(): p.read_text(encoding="utf-8")
        for p in sorted(base.rglob("*"))
        if p.is_file()
    }


@pytest.mark.parametrize(
    ("product", "member", "expected"), CASES, ids=[f"{p}.{m}" for p, m, _ in CASES]
)
async def test_fixture_verdicts(product, member, expected, auth_client, login, db_session):
    await ensure_account(db_session, AccountContext(A, None))
    m = fixture_member_record(member, account_id=A, reference=today())
    db_session.add(m)
    off = None
    if load_product(product).ingredients_verified:
        p = fixture_product_record(product)
        db_session.add(p)
        ref = {"product_id": str(p.id)}
    else:
        # Unverified ingredients come only from Open Food Facts: look the barcode up there.
        off = FakeOff(fixture_off_payload(product))
        login(A, off=off)
        ref = {"barcode": fixture_barcode(product)}
    await db_session.flush()
    r = await auth_client.post("/v1/analyze", json={**ref, "member_ids": [str(m.id)]})
    assert r.status_code == 200, r.text
    (v,) = r.json()["verdicts"]
    assert v["status"] == expected["status"]
    assert [(x["code"], x["severity"]) for x in v["reasons"]] == _pairs(expected)
    if off is not None:
        assert off.calls == 1
        golden = json.loads((RESPONSES / "analyze" / f"{product}.json").read_text("utf-8"))
        assert r.json()["product"] == golden["product"]


def test_unverified_fixture_is_served_from_open_food_facts():
    names = [
        p.stem
        for p in sorted((FIXTURES / "products").glob("*.json"))
        if not load_product(p.stem).ingredients_verified
    ]
    assert names, "at least one shared fixture must exercise unverified ingredients"
    index = json.loads((RESPONSES / "index.json").read_text(encoding="utf-8"))
    for name in names:
        body = json.loads((RESPONSES / "analyze" / f"{name}.json").read_text(encoding="utf-8"))
        assert body["product"]["source"] == "openfoodfacts"
        assert body["product"]["product_id"] is None
        assert body["product"]["attribution"] == "attribution.off"
        assert body["product"]["barcode"] == index["barcodes"][name] == fixture_barcode(name)
        assert name not in index["products"]
        with pytest.raises(ValueError, match="Open Food Facts"):
            fixture_product_record(name)


def test_unverified_fixture_emits_the_unverified_codes():
    """The shared fixtures cover both codes, so the Android and web tests render them."""
    codes = {
        (product, member): [r["code"] for r in expected["reasons"]]
        for product, member, expected in CASES
    }
    allergic = [k for k, c in codes.items() if "allergen_ingredients_unverified" in c]
    diets = [k for k, c in codes.items() if "diet_ingredients_unverified" in c]
    assert {m for _, m in allergic} >= {"peanut_allergic", "milk_allergic_child"}
    assert {m for _, m in diets} >= {"jain_adult", "vegan_adult"}
    for product, member, expected in CASES:
        if "allergen_ingredients_unverified" in codes[product, member]:
            # A found allergen would still be avoid; these fixtures list none of the allergens.
            assert "allergen_contains" not in codes[product, member]
            assert expected["status"] == "unknown"


def test_fixture_records_round_trip():
    """The DB-shaped fixture records give the engine exactly the fixture product and member."""
    for path in sorted((FIXTURES / "products").glob("*.json")):
        fixture = load_product(path.stem)
        if fixture.ingredients_verified:
            assert record_to_product(fixture_product_record(path.stem)) == fixture
        else:
            payload = fixture_off_payload(path.stem)
            assert off_to_product(payload, confidence=OFF_DATA_CONFIDENCE) == fixture
    for path in sorted((FIXTURES / "members").glob("*.json")):
        record = fixture_member_record(path.stem, account_id=A)
        scoring_member = to_scoring_member(record, today=REFERENCE_DATE)
        fixture = load_member(path.stem)
        assert scoring_member.age == fixture.age
        assert scoring_member.diet == fixture.diet
        assert scoring_member.allergens == fixture.allergens
        assert scoring_member.conditions == fixture.conditions
        assert scoring_member.goal == fixture.goal
        assert scoring_member.custom_alerts == fixture.custom_alerts


def test_fixture_responses_are_current(tmp_path):
    """CI fails if stale: regenerate with scripts/export_fixture_responses.py, never by hand."""
    write(tmp_path)
    assert _files(tmp_path) == _files(RESPONSES)


def test_golden_analyze_verdicts_match_expected():
    index = json.loads((RESPONSES / "index.json").read_text(encoding="utf-8"))
    for product, member, expected in CASES:
        body = json.loads((RESPONSES / "analyze" / f"{product}.json").read_text(encoding="utf-8"))
        (v,) = [v for v in body["verdicts"] if v["member_id"] == index["members"][member]]
        assert v["status"] == expected["status"], (product, member)
        assert [(x["code"], x["severity"]) for x in v["reasons"]] == _pairs(expected)


def test_golden_public_responses_have_no_member_data():
    for path in sorted((RESPONSES / "public").glob("*.json")):
        text = path.read_text(encoding="utf-8")
        assert "verdicts" not in text and "member" not in text
        assert json.loads(text)["score_label"] == "calculated_by_smartnutri"
