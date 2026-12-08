"""Loads the bundled rule data (YAML) for the scoring engine."""

from __future__ import annotations

import functools
from collections.abc import Mapping
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any

import yaml

from app.scoring.models import Diet, Status

_DEFAULT_DIR = Path(__file__).parent / "data"


@dataclass(frozen=True)
class ScoringConfig:
    allergens: Mapping[str, Mapping[str, list[str]]]
    diet: Mapping[str, list[str]]
    # Term lists, plus `custom_alerts`: {key: {"terms": [...], "exclude": [...]}}.
    ingredient_lists: Mapping[str, Any]
    thresholds: Mapping[str, Any]
    # Daily-guide constants (targets.yaml). Read only by app.scoring.targets, never by verdicts.
    targets: Mapping[str, Any] = field(default_factory=lambda: _load_default_targets())


def _read(path: Path) -> Any:
    with path.open(encoding="utf-8") as f:
        return yaml.safe_load(f)


def _check_unverified_keys(thresholds: Any, path: Path) -> None:
    """Fail at load, not mid-request, on a bad unverified-ingredients setting.

    `allergen_unverified_status` may be raised to `avoid` but never be weaker than `unknown`
    (AGENTS.md rule 3: unknown is not safe), and `unverified_ingredients_diets` must be a list
    of known diet ids. The engine still re-checks the status (allergens.py) as a backstop for
    configs built in code.
    """
    t = thresholds if isinstance(thresholds, Mapping) else {}
    status = t.get("allergen_unverified_status")
    allowed = (Status.UNKNOWN.value, Status.AVOID.value)
    if not isinstance(status, str) or status not in allowed:
        raise ValueError(
            f"{path}: allergen_unverified_status must be one of {list(allowed)}, not {status!r}"
        )
    diets = t.get("unverified_ingredients_diets")
    known = [d.value for d in Diet]
    if not isinstance(diets, list) or not all(isinstance(d, str) and d in known for d in diets):
        raise ValueError(
            f"{path}: unverified_ingredients_diets must be a list of diet ids from {known},"
            f" not {diets!r}"
        )


def _load(data_dir: Path) -> ScoringConfig:
    thresholds = _read(data_dir / "thresholds.yaml")
    _check_unverified_keys(thresholds, data_dir / "thresholds.yaml")
    return ScoringConfig(
        allergens=_read(data_dir / "allergens.yaml"),
        diet=_read(data_dir / "diet.yaml"),
        ingredient_lists=_read(data_dir / "ingredients.yaml"),
        thresholds=thresholds,
        targets=_read(data_dir / "targets.yaml"),
    )


@functools.cache
def _load_default_targets() -> Mapping[str, Any]:
    return _read(_DEFAULT_DIR / "targets.yaml")


@functools.cache
def _load_default() -> ScoringConfig:
    return _load(_DEFAULT_DIR)


def load_config(data_dir: Path | None = None) -> ScoringConfig:
    """Load config; the default bundled data is cached."""
    if data_dir is None:
        return _load_default()
    return _load(data_dir)
