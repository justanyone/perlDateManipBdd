from pathlib import Path

from pytest_bdd import scenarios

from steps.perl_fixed_offsets import *  # noqa: F401,F403  (registers the steps)

scenarios(str(Path(__file__).parent / "perl_features" / "fixed-offsets"))
