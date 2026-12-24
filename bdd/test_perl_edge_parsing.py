from pathlib import Path

from pytest_bdd import scenarios

from steps.perl_edge_parsing import *  # noqa: F401,F403

scenarios(str(Path(__file__).parent / "perl_features" / "edge-parsing"))
