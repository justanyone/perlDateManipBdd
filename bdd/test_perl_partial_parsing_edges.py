from pytest_bdd import scenarios

from steps.partial_parsing_edges import *  # noqa: F401,F403
from steps.perl_partial_parsing_edges import *  # noqa: F401,F403

scenarios("../perl_features/partial-parsing-edges")
