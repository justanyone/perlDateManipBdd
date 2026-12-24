from pytest_bdd import scenarios

from steps.perl_replace_time import *  # noqa: F401,F403  (registers the steps)

scenarios("../perl_features/replace-time")
