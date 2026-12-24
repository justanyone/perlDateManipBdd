from pytest_bdd import scenarios

from steps.perl_value_serialization import *  # noqa: F401,F403  (registers the steps)

scenarios("../perl_features/value-serialization")
