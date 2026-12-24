from pytest_bdd import scenarios

from steps.leap_years import *  # noqa: F401,F403  (registers the steps)

scenarios("leap-years")
