import shutil
from pathlib import Path

import pytest
import yaml

from app.scoring.config import load_config


def test_config_loads_all_sections():
    cfg = load_config()
    assert set(cfg.allergens) == {
        "milk",
        "peanut",
        "gluten",
        "soy",
        "egg",
        "tree_nut",
        "sesame",
        "fish",
        "crustacean",
        "mustard",
        "sulphite",
    }
    assert cfg.thresholds["min_extraction_confidence"] == 0.7
    assert "maltodextrin" in cfg.ingredient_lists["hidden_sugars"]
    assert "onion" in cfg.diet["jain_exclusions"]


# --- thresholds.yaml keys for unverified (Open Food Facts) ingredients: checked at load ------

_DATA = Path(__file__).parents[3] / "app" / "scoring" / "data"


def _data_dir(tmp_path: Path, **overrides: object) -> Path:
    """A copy of the bundled data with thresholds.yaml keys overridden (None removes a key)."""
    for f in _DATA.glob("*.yaml"):
        shutil.copy(f, tmp_path / f.name)
    path = tmp_path / "thresholds.yaml"
    thresholds = yaml.safe_load(path.read_text(encoding="utf-8"))
    for key, value in overrides.items():
        if value is None:
            thresholds.pop(key)
        else:
            thresholds[key] = value
    path.write_text(yaml.safe_dump(thresholds, allow_unicode=True), encoding="utf-8")
    return tmp_path


def test_bundled_unverified_keys_are_valid():
    t = load_config().thresholds
    assert t["allergen_unverified_status"] == "unknown"
    assert t["unverified_ingredients_diets"] == ["jain", "vegan"]


def test_copy_of_bundled_data_loads(tmp_path):
    assert load_config(_data_dir(tmp_path)).thresholds == load_config().thresholds


@pytest.mark.parametrize("status", ["unknown", "avoid"])
def test_allergen_unverified_status_unknown_or_avoid_loads(tmp_path, status):
    cfg = load_config(_data_dir(tmp_path, allergen_unverified_status=status))
    assert cfg.thresholds["allergen_unverified_status"] == status


@pytest.mark.parametrize("status", ["ok", "caution", "maybe", "", "Unknown", 1, True, ["unknown"]])
def test_allergen_unverified_status_weaker_or_invalid_fails_at_load(tmp_path, status):
    with pytest.raises(ValueError, match="allergen_unverified_status"):
        load_config(_data_dir(tmp_path, allergen_unverified_status=status))


def test_allergen_unverified_status_missing_fails_at_load(tmp_path):
    with pytest.raises(ValueError, match="allergen_unverified_status"):
        load_config(_data_dir(tmp_path, allergen_unverified_status=None))


@pytest.mark.parametrize("diets", [[], ["vegan"], ["veg", "eggetarian", "jain", "vegan"]])
def test_unverified_ingredients_diets_known_ids_load(tmp_path, diets):
    cfg = load_config(_data_dir(tmp_path, unverified_ingredients_diets=diets))
    assert cfg.thresholds["unverified_ingredients_diets"] == diets


@pytest.mark.parametrize(
    "diets",
    [
        ["jain", "paleo"],  # unknown diet id
        ["Jain"],  # ids are exact (lowercase)
        "jain",  # a bare string, not a list
        {"jain": True},
        [1],
        [None],
    ],
)
def test_unverified_ingredients_diets_invalid_fails_at_load(tmp_path, diets):
    with pytest.raises(ValueError, match="unverified_ingredients_diets"):
        load_config(_data_dir(tmp_path, unverified_ingredients_diets=diets))


def test_unverified_ingredients_diets_missing_fails_at_load(tmp_path):
    with pytest.raises(ValueError, match="unverified_ingredients_diets"):
        load_config(_data_dir(tmp_path, unverified_ingredients_diets=None))
