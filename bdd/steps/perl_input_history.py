"""The Perl carriers state the native error text instead of the code."""
import pytest


@pytest.fixture
def error_key():
    return "raw_error_after"
