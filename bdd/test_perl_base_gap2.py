from pathlib import Path

from pytest_bdd import scenarios

from steps.base_gap2 import *  # noqa: F401,F403  (registers the steps)
from steps.perl_base_gap2 import *  # noqa: F401,F403

scenarios(str(Path(__file__).parent / "perl_features" / "base-gap2"))
