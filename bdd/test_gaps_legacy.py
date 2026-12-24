"""Legacy engine: remaining behaviour."""
from pytest_bdd import scenarios

from steps.gaps_legacy import *  # noqa: F401,F403  (registers the steps)

scenarios("gaps-legacy")
