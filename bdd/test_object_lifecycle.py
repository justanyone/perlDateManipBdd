from pytest_bdd import scenarios

from steps.object_lifecycle import *  # noqa: F401,F403  (registers the steps)

scenarios("object-lifecycle")
