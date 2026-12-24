from pytest_bdd import scenarios

from steps.arithmetic import *  # noqa: F401,F403  (registers the steps)

scenarios("arithmetic")
