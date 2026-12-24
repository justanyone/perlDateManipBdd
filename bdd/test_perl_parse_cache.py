import pytest
from pytest_bdd import scenarios

from steps.parse_cache import *  # noqa: F401,F403
from steps.perl_parse_cache import *  # noqa: F401,F403


@pytest.fixture(autouse=True)
def portable_sequences_are_silent(request, session):
    """Only the converted read after a cleared failure may warn."""
    yield
    name = request.node.name
    if not (name.startswith("test_perl_") or "converted_read_after_clearing" in name):
        assert [w for r in session.records() for w in r["warnings"]] == []


scenarios("../features/parse-cache", "../perl_features/parse-cache")
