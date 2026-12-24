from pytest_bdd import scenarios

from steps.value_serialization import *  # noqa: F401,F403  (registers the steps)

scenarios("value-serialization")
