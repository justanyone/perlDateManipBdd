from pathlib import Path

from pytest_bdd import scenarios

from steps.zone_names import *  # noqa: F401,F403  (registers the steps)
from steps.perl_zone_names import *  # noqa: F401,F403

scenarios(str(Path(__file__).parent / "perl_features" / "zone-names"))
