"""Steps of the edge-arithmetic family. The sentences are listed in support/edge_cz.py."""
import pytest

from steps.edge_cz_common import *  # noqa: F401,F403  (registers the steps)


@pytest.fixture
def family():
    return "edge-arithmetic"
