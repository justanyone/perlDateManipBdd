from pytest_bdd import scenarios

from steps.input_history import *  # noqa: F401,F403
from steps.perl_input_history import *  # noqa: F401,F403

scenarios("../perl_features/input-history")
