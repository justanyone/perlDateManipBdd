from pytest_bdd import scenarios

from steps.perl_leap_years import *  # noqa: F401,F403

scenarios("../perl_features/leap-years")
