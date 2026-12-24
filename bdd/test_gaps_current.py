from pytest_bdd import scenarios

from steps.gaps_current import *  # noqa: F401,F403  (registers the steps)

scenarios("gaps-current")
