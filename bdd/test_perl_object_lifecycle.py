from pytest_bdd import scenarios

from steps.perl_object_lifecycle import *  # noqa: F401,F403  (registers the steps)

scenarios("../perl_features/object-lifecycle")
