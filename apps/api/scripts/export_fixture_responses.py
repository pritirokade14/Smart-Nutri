"""Write the golden API responses for packages/test-fixtures (read by the Android and web tests).

Run from apps/api:
  uv run python scripts/export_fixture_responses.py

Writes packages/test-fixtures/responses/:
  index.json                 fixture name -> fixed UUID (products, members, scans), reference date;
                             "barcodes": fixture name -> fixed barcode for the products served
                             from Open Food Facts ("ingredients_verified": false), which have
                             no product_id
  analyze/<product>.json     POST /v1/analyze for the product and EVERY fixture member
                             (verdicts in sorted member-name order)
  public/<product>.json      GET /v1/products/{barcode}/public for the product
  methodology.json           GET /v1/methodology?language=en
  voice/answer_avoid.json    a POST /v1/voice/ask body (VoiceAnswer) for sf_biscuit and
                             diabetic_adult, source "llm"; answer_avoid_fallback.json is the
                             same with source "fallback"; answer_avoid_text_only.json has no
                             audio (audio_base64 null: over the inline cap). The answer text is
                             the engine-built fallback text, so it never contains invented
                             values. The audio is a tiny placeholder mp3 (base64), not speech.

The responses come from the same service functions the endpoints run (in-memory records, no
database), so they cannot drift from the API. Products are served as own verified catalogue
rows, except those with "ingredients_verified": false, which are served exactly as an Open
Food Facts lookup (source "openfoodfacts", a fixed restricted-circulation barcode, the OFF
attribution) from a synthetic OFF payload built from the fixture. Output is deterministic: fixed UUIDs
(uuid5(NAMESPACE_URL, ...)), a fixed reference date for ages, sorted keys, indent 2 and a
trailing newline. Never edit the files by hand; tests/api/analyze/test_shared_fixtures.py
fails when they are stale.
"""

from __future__ import annotations

import base64
import json
import shutil
import sys
from dataclasses import fields
from datetime import date
from pathlib import Path
from uuid import NAMESPACE_URL, UUID, uuid5

sys.path.insert(0, str(Path(__file__).parents[1]))

from app.core.config import Settings
from app.features.analyze import service as analyze_service
from app.features.members.models import Member
from app.features.methodology.router import build_methodology
from app.features.methodology.schemas import MethodologyLanguage
from app.features.products import service as products_service
from app.features.products.models import Product
from app.features.products.off_mapping import off_to_product
from app.features.voice.fallback import fallback_answer
from app.features.voice.schemas import VoiceAnswer
from app.scoring import Category
from tests.fixtures.loader import FIXTURES, load_member, load_product

# Ages in members/*.json are turned into birth years against this fixed date, and the same
# date is used as "today" for the engine, so the golden files never change on 1 January.
REFERENCE_DATE = date(2026, 1, 1)
# Four MPEG-1 layer III frame headers behind an ID3 tag: a stand-in, not speech.
PLACEHOLDER_MP3 = b"ID3\x04\x00\x00\x00\x00\x00\x00" + b"\xff\xfb\x90\x00" * 4


def fixture_id(kind: str, name: str) -> UUID:
    return uuid5(NAMESPACE_URL, f"https://smartnutri.app/test-fixtures/{kind}/{name}")


FIXTURE_ACCOUNT_ID = fixture_id("account", "family")


def fixture_product_record(name: str, fixtures: Path = FIXTURES) -> Product:
    """An in-memory `products` row (own catalogue, verified) for products/<name>.json."""
    p = load_product(name, fixtures)
    if not p.ingredients_verified:
        raise ValueError(
            f"{name}: unverified ingredients come only from Open Food Facts, never a products"
            " row; use fixture_off_payload / fixture_lookup"
        )
    if p.contains_sweeteners:
        raise ValueError(f"{name}: the products table has no contains_sweeteners column")
    per_100g = {
        f.name: getattr(p.per_100g, f.name)
        for f in fields(p.per_100g)
        if getattr(p.per_100g, f.name) is not None
    }
    record = Product(
        id=fixture_id("product", name),
        barcode=None,
        name=p.name,
        brand=None,
        category=p.category.value,
        per_100g=per_100g,
        serving_size_g=p.serving_size_g,
        ingredients_text=", ".join(p.ingredients) or None,
        allergen_statement=p.allergen_statement,
        may_contain_statement=p.may_contain_statement,
        claims=list(p.claims),
        veg_mark=p.veg_mark,
        source="user",
        extraction_confidence=p.extraction_confidence,
        verification_status="verified",
    )
    if products_service.record_to_product(record) != p:
        raise ValueError(f"{name}: does not survive the products-table round trip")
    return record


# The confidence the API gives Open Food Facts data with default settings. An unverified
# fixture must carry exactly this, so its golden response is what the API would serve.
OFF_DATA_CONFIDENCE: float = Settings.model_fields["off_data_confidence"].default
# products/*.json per_100g field -> Open Food Facts nutriments key (what off_mapping reads).
_OFF_NUTRIMENTS = {
    "energy_kcal": "energy-kcal_100g",
    "protein_g": "proteins_100g",
    "carbs_g": "carbohydrates_100g",
    "sugars_g": "sugars_100g",
    "fat_g": "fat_100g",
    "sat_fat_g": "saturated-fat_100g",
    "fiber_g": "fiber_100g",
    "salt_g": "salt_100g",
    "fvl_percent": "fruits-vegetables-legumes-estimate-from-ingredients_100g",
}


def fixture_barcode(name: str) -> str:
    """A fixed EAN-13 in the GS1 restricted-circulation range (prefix 20): not a GS1-allocated code; tests only use a stubbed OFF payload, never a live lookup."""
    body = f"20{fixture_id('barcode', name).int % 10**10:010d}"
    total = sum(int(d) * (3 if i % 2 else 1) for i, d in enumerate(body))
    return body + str((10 - total % 10) % 10)


def fixture_off_payload(name: str, fixtures: Path = FIXTURES) -> dict:
    """An Open Food Facts product payload (v3 envelope) for an unverified products/<name>.json.

    Only what off_mapping reads; the fixture must survive the round trip through
    off_to_product exactly (general category, no claims, statements or veg mark: OFF has no
    FSSAI veg dot), else this raises.
    """
    p = load_product(name, fixtures)
    if p.ingredients_verified:
        raise ValueError(f"{name}: verified fixtures are own catalogue products")
    if p.extraction_confidence != OFF_DATA_CONFIDENCE:
        raise ValueError(f"{name}: extraction_confidence must be {OFF_DATA_CONFIDENCE} (OFF)")
    if p.category != Category.GENERAL:
        raise ValueError(f"{name}: only general products are mapped to OFF categories")
    if p.per_100g.sodium_mg is not None:
        raise ValueError(f"{name}: give salt_g, not sodium_mg (OFF sodium is in grams)")
    barcode = fixture_barcode(name)
    nutriments = {
        key: getattr(p.per_100g, field)
        for field, key in _OFF_NUTRIMENTS.items()
        if getattr(p.per_100g, field) is not None
    }
    product: dict = {
        "code": barcode,
        "product_name": p.name,
        "lang": "en",
        "ingredients_lc": "en",
        "ingredients_text_en": ", ".join(p.ingredients),
        "nutrition_data_per": "100g",
        "nutriments": nutriments,
        "categories_tags": ["en:snacks"],
    }
    if p.serving_size_g is not None:
        product |= {"serving_quantity": p.serving_size_g, "serving_quantity_unit": "g"}
    payload = {"code": barcode, "product": product, "status": 1}
    if off_to_product(payload, confidence=OFF_DATA_CONFIDENCE) != p:
        raise ValueError(f"{name}: does not survive the Open Food Facts round trip")
    return payload


def fixture_lookup(name: str, fixtures: Path = FIXTURES) -> products_service.ProductLookup:
    """The product as the API serves it: own catalogue row, or an OFF payload when unverified."""
    if load_product(name, fixtures).ingredients_verified:
        return products_service.lookup_from_record(fixture_product_record(name, fixtures))
    settings = Settings.model_construct(off_data_confidence=OFF_DATA_CONFIDENCE)
    return products_service._from_off(
        fixture_off_payload(name, fixtures), fixture_barcode(name), settings
    )


def fixture_member_record(
    member_id: str,
    *,
    account_id: UUID = FIXTURE_ACCOUNT_ID,
    reference: date = REFERENCE_DATE,
    fixtures: Path = FIXTURES,
) -> Member:
    """An in-memory `members` row for members/<member_id>.json.

    birth_year = reference.year - age - 1: the API maps a birth year to the youngest possible
    age (reference.year - birth_year - 1), so this gives back exactly the fixture age.
    """
    m = load_member(member_id, fixtures)
    return Member(
        id=fixture_id("member", member_id),
        account_id=account_id,
        name=m.name,
        relation="other",
        birth_year=None if m.age is None else reference.year - m.age - 1,
        diet=m.diet.value,
        allergens=list(m.allergens),
        conditions=list(m.conditions),
        custom_alerts=list(m.custom_alerts),
        goal=m.goal,
        is_primary=False,
    )


def _dump(data: object) -> str:
    return json.dumps(data, indent=2, sort_keys=True, ensure_ascii=False) + "\n"


def build(fixtures: Path = FIXTURES) -> dict[str, str]:
    """Relative path -> file content for every golden response."""
    products = sorted(p.stem for p in (fixtures / "products").glob("*.json"))
    member_names = sorted(m.stem for m in (fixtures / "members").glob("*.json"))
    members = [fixture_member_record(m, fixtures=fixtures) for m in member_names]
    out: dict[str, str] = {}
    for name in products:
        found = fixture_lookup(name, fixtures)
        result = analyze_service.evaluate(found, members, today=REFERENCE_DATE)
        analyzed = analyze_service.to_analyze_out(
            found, members, result, scan_id=fixture_id("scan", name)
        )
        out[f"analyze/{name}.json"] = _dump(analyzed.model_dump(mode="json"))
        public = products_service.to_public_out(found)
        out[f"public/{name}.json"] = _dump(public.model_dump(mode="json"))
    out["methodology.json"] = _dump(
        build_methodology(MethodologyLanguage.EN).model_dump(mode="json")
    )
    out.update(_voice_answers(fixtures))
    unverified = [p for p in products if not load_product(p, fixtures).ingredients_verified]
    out["index.json"] = _dump(
        {
            "reference_date": REFERENCE_DATE.isoformat(),
            "account_id": str(FIXTURE_ACCOUNT_ID),
            # Own catalogue products (product_id); Open Food Facts ones are keyed by barcode.
            "products": {p: str(fixture_id("product", p)) for p in products if p not in unverified},
            "barcodes": {p: fixture_barcode(p) for p in unverified},
            "members": {m: str(fixture_id("member", m)) for m in member_names},
            "scans": {p: str(fixture_id("scan", p)) for p in products},
        }
    )
    return out


def _voice_answers(fixtures: Path) -> dict[str, str]:
    found = products_service.lookup_from_record(fixture_product_record("sf_biscuit", fixtures))
    member = fixture_member_record("diabetic_adult", fixtures=fixtures)
    result = analyze_service.evaluate(found, [member], today=REFERENCE_DATE)
    verdict = result.verdicts[0]
    out: dict[str, str] = {}
    placeholder = base64.b64encode(PLACEHOLDER_MP3).decode("ascii")
    for name, source, audio in (
        ("answer_avoid", "llm", placeholder),
        ("answer_avoid_fallback", "fallback", placeholder),
        ("answer_avoid_text_only", "llm", None),
    ):
        answer = VoiceAnswer(
            question="is this ok for me",
            answer=fallback_answer(verdict, "en"),
            audio_base64=audio,
            verdict_status=verdict.status.value,
            source=source,
        )
        out[f"voice/{name}.json"] = _dump(answer.model_dump(mode="json"))
    return out


def write(out_dir: Path, fixtures: Path = FIXTURES) -> list[str]:
    """Replace ``out_dir`` with the golden responses; returns the relative paths written."""
    files = build(fixtures)
    if out_dir.exists():
        shutil.rmtree(out_dir)
    for rel, content in files.items():
        path = out_dir / rel
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content, encoding="utf-8")
    return sorted(files)


def main() -> int:
    written = write(FIXTURES / "responses")
    print(f"wrote {len(written)} files to packages/test-fixtures/responses/")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
