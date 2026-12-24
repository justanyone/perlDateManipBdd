"""Perl-only steps: native errors, warnings, printing and call contexts."""
import pytest
from pytest_bdd import parsers, then, when

from steps.arithmetic import *  # noqa: F401,F403
from steps.arithmetic import State, function, render

FAMILY = "arithmetic"


@pytest.fixture
def state():
    return State(FAMILY)


@then(parsers.re(r'the native error of "(?P<name>\w+)" is "(?P<error>[^"]*)"'))
def native_error(state, name, error):
    assert state.done(name)["error"] == error


@then(parsers.re(r'the first value error of "(?P<name>\w+)" is "(?P<error>[^"]*)"'))
def left_error(state, name, error):
    assert state.done(name)["left_error"] == error


@then(parsers.re(r'exactly one native warning contains "(?P<text>[^"]*)"'))
def one_warning(state, text):
    warned = state.done()["warned"]
    assert len(warned) == 1 and text in warned[0], warned


@then(parsers.re(r'a native warning contains "(?P<text>[^"]*)"'))
def some_warning(state, text):
    assert any(text in w for w in state.done()["warned"])


@then(parsers.re(r'the native exception of "(?P<name>\w+)" contains "(?P<text>[^"]*)"'))
def native_exception(state, name, text):
    assert text in state.of(name)["exception"]


@then(parsers.re(r'the printed output contains "(?P<text>[^"]*)"'))
def printed(state, text):
    assert text in state.done()["printed"]


@when(parsers.re(r"the (?P<profile>current|legacy) profile is given (?P<shape>.+)"))
def call_shape(state, profile, shape):
    args, carrier = {"a record": (["x"], "record"),
                     "no arguments": ([], None),
                     "three arguments": (["1 day", "exact", "x"], None)}[shape]
    function(state, profile, "parse interval", args, carrier=carrier)


@then(parsers.re(r'"(?P<name>\w+)" renders "(?P<pattern>[^"]*)" in both contexts '
                 r'as "(?P<text>[^"]*)"'))
def both_contexts(state, name, pattern, text):
    result = render(state, name, [pattern])
    assert (result["list"], result["scalar"]) == ([text], text)


@then(parsers.re(r'"(?P<name>\w+)" renders several patterns with an empty scalar result'))
def several(state, name):
    result = render(state, name, ["%yv", "%Mv"])
    assert (result["list"], result["scalar"]) == (["1", "2"], "")
