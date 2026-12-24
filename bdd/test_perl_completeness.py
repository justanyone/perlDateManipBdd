from pytest_bdd import scenarios

from steps.completeness import *  # noqa: F401,F403
from steps.perl_completeness import *  # noqa: F401,F403

scenarios("../perl_features/completeness")
