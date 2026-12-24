from pytest_bdd import scenarios

from steps.edge_config import *  # noqa: F401,F403

FAMILY = "edge-config"

scenarios("edge-config")
