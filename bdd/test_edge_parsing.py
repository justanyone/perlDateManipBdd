from pytest_bdd import scenarios

from steps.edge_parsing import *  # noqa: F401,F403

FAMILY = "edge-parsing"

scenarios("edge-parsing")
