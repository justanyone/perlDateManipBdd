from pytest_bdd import scenarios

from steps.zones_business import *  # noqa: F401,F403  (registers the steps)

scenarios("zones-business")
