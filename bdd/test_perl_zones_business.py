from pathlib import Path

from pytest_bdd import scenarios

from steps.zones_business import *  # noqa: F401,F403  (registers the steps)
from steps.perl_zones_business import *  # noqa: F401,F403

scenarios(str(Path(__file__).parent / "perl_features" / "zones-business"))
