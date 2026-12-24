from pytest_bdd import scenarios

from steps.zone_names import *  # noqa: F401,F403  (registers the steps)

scenarios("zone-names")
