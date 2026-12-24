from pathlib import Path

from pytest_bdd import scenarios

from steps.perl_week_rules_edges import *  # noqa: F401,F403

scenarios(str(Path(__file__).parent / "perl_features/week-rules-edges"))
