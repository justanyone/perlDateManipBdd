from pytest_bdd import scenarios

from steps.partial_parsing import *  # noqa: F401,F403
from steps.perl_partial_parsing import *  # noqa: F401,F403

scenarios("../perl_features/partial-parsing")
