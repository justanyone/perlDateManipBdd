from pytest_bdd import scenarios

from steps.zone_transition_boundaries import *  # noqa: F401,F403  (registers the steps)

scenarios("zone-transition-boundaries")
