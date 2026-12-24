from pytest_bdd import scenarios

from steps.perl_weekdays import *  # noqa: F401,F403

scenarios("../perl_features/weekdays")
