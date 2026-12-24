"""Perl carriers: exact diagnostics, error texts and warnings."""
from pytest_bdd import parsers, then

from steps.recurrence import *  # noqa: F401,F403


@then(parsers.re(r'the Perl object error of "(?P<name>\w+)" is'
                 r' "(?P<text>[^"]*)"'))
def object_error(state, name, text):
    assert (state.read(name)["error"] or "") == text


@then(parsers.re(r'the Perl lookup error is "(?P<text>[^"]*)"'))
def lookup_error(state, text):
    assert state.of_last()["lookup"] == text, state.of_last()


@then(parsers.re(r'the Perl enumeration error is "(?P<text>[^"]*)"'))
def enumeration_error(state, text):
    assert (state.of_last()["error"] or "") == text, state.of_last()


@then(parsers.re(r'the Perl diagnostic contains "(?P<text>[^"]*)"'))
def diagnostic(state, text):
    result = state.results()[state.last]
    assert result.get("failed") is True and text in result["exception"], result
    assert "event" not in result and "lookup" not in result, result


@then(parsers.re(r'Perl warns "(?P<text>[^"]*)"'))
def warns(state, text):
    warned = state.of_last()["warned"]
    assert any(text in line for line in warned), warned


@then("Perl warns nothing")
def silent(state):
    assert state.of_last()["warned"] == []
