"""Diet checks (veg / eggetarian / vegan / jain) and veg-mark mismatch."""

from __future__ import annotations

from app.scoring.allergens import ingredients_known
from app.scoring.config import ScoringConfig
from app.scoring.ingredients import find_terms
from app.scoring.models import Diet, Member, Product, Reason, Status

_TERM_LISTS: dict[Diet, tuple[str, ...]] = {
    Diet.VEG: ("non_veg", "egg"),
    Diet.EGGETARIAN: ("non_veg",),
    Diet.VEGAN: ("non_veg", "egg", "dairy", "animal_other"),
    Diet.JAIN: ("non_veg", "egg", "animal_other", "jain_exclusions"),
    Diet.NON_VEG: (),
}


def diet_violations(product: Product, cfg: ScoringConfig) -> dict[Diet, tuple[str, ...]]:
    result: dict[Diet, tuple[str, ...]] = {}
    for diet, lists in _TERM_LISTS.items():
        terms = [t for name in lists for t in cfg.diet.get(name, [])]
        texts = list(product.ingredients)
        if product.allergen_statement:
            texts.append(product.allergen_statement)
        if not terms or not texts:
            result[diet] = ()
        else:
            result[diet] = tuple(find_terms(texts, terms))
    return result


def veg_mark_mismatch(product: Product, cfg: ScoringConfig) -> bool:
    return product.veg_mark == "veg" and bool(diet_violations(product, cfg)[Diet.VEG])


def diet_reasons(product: Product, member: Member, cfg: ScoringConfig) -> list[Reason]:
    diet = member.diet
    reasons: list[Reason] = []
    violations = diet_violations(product, cfg)[diet]
    brown = product.veg_mark == "non_veg" and diet != Diet.NON_VEG
    if violations or (brown and diet != Diet.EGGETARIAN):
        params: dict[str, object] = {"diet": diet.value, "ingredients": list(violations)}
        if brown:
            params["mark"] = "non_veg"
        reasons.append(Reason("diet_violation", Status.AVOID, params))
    elif brown:
        # Brown dot on an eggetarian's product with no non-veg term: may be egg-only.
        return [Reason("diet_unknown", Status.UNKNOWN, {"diet": diet.value, "mark": "non_veg"})]
    if diet != Diet.NON_VEG and not ingredients_known(product, cfg):
        trusted_mark = diet in (Diet.VEG, Diet.EGGETARIAN) and product.veg_mark == "veg"
        if not trusted_mark:
            reasons.append(Reason("diet_unknown", Status.UNKNOWN, {"diet": diet.value}))
    elif not reasons and not product.ingredients_verified and diet in _unverified_diets(cfg):
        # A readable list nobody checked against the pack (Open Food Facts) may be missing
        # an excluded ingredient, so "none found" is not "fits the diet" (AGENTS.md rule 3).
        reasons.append(Reason("diet_ingredients_unverified", Status.UNKNOWN, {"diet": diet.value}))
    return reasons


def _unverified_diets(cfg: ScoringConfig) -> frozenset[Diet]:
    """Diets checked like an allergy when the ingredients are unverified (thresholds.yaml)."""
    return frozenset(Diet(d) for d in cfg.thresholds["unverified_ingredients_diets"])
