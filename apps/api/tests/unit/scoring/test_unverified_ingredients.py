"""Ingredients from Open Food Facts, not checked against the pack (AGENTS.md rule 3).

A crowd-sourced ingredient list may be incomplete. For a member with an allergy (or a diet in
`unverified_ingredients_diets`) such a product is never `ok`: it is at least `unknown`, unless
the allergen or a diet violation is positively found, when the existing `avoid` wins. Other
members and label-confirmed products (`ingredients_verified=True`) are unchanged.
"""

from dataclasses import replace

import pytest

from app.scoring.allergens import allergen_reasons
from app.scoring.config import ScoringConfig
from app.scoring.diet import diet_reasons
from app.scoring.models import Diet, Member, Status
from app.scoring.verdict import analyze


def _unverified(product):
    return replace(product, ingredients_verified=False)


def _triples(reasons):
    return [(r.code, r.severity, dict(r.params)) for r in reasons]


def test_products_are_verified_by_default(curd):
    assert curd.ingredients_verified is True


def test_allergic_member_unknown_when_nothing_found(curd, peanut_allergic, cfg):
    assert _triples(allergen_reasons(_unverified(curd), peanut_allergic, cfg)) == [
        ("allergen_ingredients_unverified", Status.UNKNOWN, {"allergen": "peanut"})
    ]
    result = analyze(_unverified(curd), [peanut_allergic], cfg)
    assert result.verdicts[0].status == Status.UNKNOWN


def test_verified_product_keeps_todays_behaviour(curd, peanut_allergic, cfg):
    assert allergen_reasons(curd, peanut_allergic, cfg) == []
    assert analyze(curd, [peanut_allergic], cfg).verdicts[0].status == Status.OK


def test_found_allergen_still_avoid(namkeen, peanut_allergic, cfg):
    rs = allergen_reasons(_unverified(namkeen), peanut_allergic, cfg)
    assert [(r.code, r.severity) for r in rs] == [("allergen_contains", Status.AVOID)]
    assert analyze(_unverified(namkeen), [peanut_allergic], cfg).verdicts[0].status == Status.AVOID


def test_may_contain_still_avoid_and_flagged_unverified(curd, peanut_allergic, cfg):
    p = _unverified(replace(curd, may_contain_statement="May contain: peanuts"))
    assert [(r.code, r.severity) for r in allergen_reasons(p, peanut_allergic, cfg)] == [
        ("allergen_may_contain", Status.AVOID),
        ("allergen_ingredients_unverified", Status.UNKNOWN),
    ]
    assert analyze(p, [peanut_allergic], cfg).verdicts[0].status == Status.AVOID


def test_missing_ingredients_stay_allergen_unknown_only(no_ingredients, peanut_allergic, cfg):
    rs = allergen_reasons(_unverified(no_ingredients), peanut_allergic, cfg)
    assert [(r.code, r.severity) for r in rs] == [("allergen_unknown", Status.UNKNOWN)]


def test_low_confidence_stays_allergen_unknown_only(curd, peanut_allergic, cfg):
    p = _unverified(replace(curd, extraction_confidence=0.5))
    rs = allergen_reasons(p, peanut_allergic, cfg)
    assert [(r.code, r.severity) for r in rs] == [("allergen_unknown", Status.UNKNOWN)]


def test_every_allergen_of_the_member_is_flagged(oats, cfg):
    m = Member(id="a", name="A", age=30, allergens=("peanut", "sesame"))
    rs = allergen_reasons(_unverified(oats), m, cfg)
    assert [(r.code, r.params["allergen"]) for r in rs] == [
        ("allergen_ingredients_unverified", "peanut"),
        ("allergen_ingredients_unverified", "sesame"),
    ]


def test_free_text_allergen_flagged_unverified(curd, cfg):
    m = Member(id="k", name="K", age=9, allergens=("kiwi",))
    rs = allergen_reasons(_unverified(curd), m, cfg)
    assert [(r.code, r.severity, r.params) for r in rs] == [
        ("allergen_ingredients_unverified", Status.UNKNOWN, {"allergen": "kiwi"}),
        ("allergen_unrecognised", Status.UNKNOWN, {"allergen": "kiwi"}),
    ]


@pytest.mark.parametrize("diet", [Diet.JAIN, Diet.VEGAN])
def test_strict_diet_unknown_when_nothing_found(oats, cfg, diet):
    m = Member(id="d", name="D", age=40, diet=diet)
    assert _triples(diet_reasons(_unverified(oats), m, cfg)) == [
        ("diet_ingredients_unverified", Status.UNKNOWN, {"diet": diet.value})
    ]
    assert diet_reasons(oats, m, cfg) == []
    assert analyze(_unverified(oats), [m], cfg).verdicts[0].status == Status.UNKNOWN


def test_strict_diet_violation_still_avoid(curd, vegan_adult, cfg):
    rs = diet_reasons(_unverified(curd), vegan_adult, cfg)
    assert [(r.code, r.severity) for r in rs] == [("diet_violation", Status.AVOID)]


def test_strict_diet_missing_ingredients_stay_diet_unknown_only(no_ingredients, jain_adult, cfg):
    rs = diet_reasons(_unverified(no_ingredients), jain_adult, cfg)
    assert [(r.code, r.severity) for r in rs] == [("diet_unknown", Status.UNKNOWN)]


@pytest.mark.parametrize("diet", [Diet.VEG, Diet.EGGETARIAN, Diet.NON_VEG])
def test_other_diets_unchanged(oats, cfg, diet):
    m = Member(id="d", name="D", age=40, diet=diet)
    assert diet_reasons(_unverified(oats), m, cfg) == diet_reasons(oats, m, cfg) == []


def test_diet_list_is_read_from_yaml(oats, cfg):
    thresholds = dict(cfg.thresholds, unverified_ingredients_diets=["veg"])
    custom = ScoringConfig(cfg.allergens, cfg.diet, cfg.ingredient_lists, thresholds, cfg.targets)
    veg = Member(id="v", name="V", age=40, diet=Diet.VEG)
    jain = Member(id="j", name="J", age=40, diet=Diet.JAIN)
    assert [r.code for r in diet_reasons(_unverified(oats), veg, custom)] == [
        "diet_ingredients_unverified"
    ]
    assert diet_reasons(_unverified(oats), jain, custom) == []


def _with(cfg, **thresholds):
    t = dict(cfg.thresholds, **thresholds)
    return ScoringConfig(cfg.allergens, cfg.diet, cfg.ingredient_lists, t, cfg.targets)


def test_allergen_status_is_read_from_yaml(curd, peanut_allergic, cfg):
    assert cfg.thresholds["allergen_unverified_status"] == "unknown"
    stricter = _with(cfg, allergen_unverified_status="avoid")
    rs = allergen_reasons(_unverified(curd), peanut_allergic, stricter)
    assert [(r.code, r.severity) for r in rs] == [("allergen_ingredients_unverified", Status.AVOID)]


@pytest.mark.parametrize("status", ["ok", "caution"])
def test_allergen_status_can_never_be_weaker_than_unknown(curd, peanut_allergic, cfg, status):
    with pytest.raises(ValueError, match="allergen_unverified_status"):
        allergen_reasons(
            _unverified(curd), peanut_allergic, _with(cfg, allergen_unverified_status=status)
        )


def test_yaml_diets_are_valid_and_strict(cfg):
    diets = [Diet(d) for d in cfg.thresholds["unverified_ingredients_diets"]]
    assert sorted(diets) == [Diet.JAIN, Diet.VEGAN]


def test_other_members_unchanged(
    sf_biscuit, namkeen, curd, oats, cola, water, cfg, diabetic_adult, bp_parent, weight_loss_adult
):
    members = [diabetic_adult, bp_parent, weight_loss_adult]
    for product in (sf_biscuit, namkeen, curd, oats, cola, water):
        before = analyze(product, members, cfg).verdicts
        after = analyze(_unverified(product), members, cfg).verdicts
        assert after == before, product.name


def test_report_unchanged(curd, cfg):
    assert analyze(_unverified(curd), [], cfg).report == analyze(curd, [], cfg).report
