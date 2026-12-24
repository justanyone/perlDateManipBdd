"""Perl-only steps: native validation carriers and diagnostics."""
from pytest_bdd import given, parsers, then, when

from steps.calendar_common import *  # noqa: F401,F403
from steps.calendar_common import loads
from steps.perl_calendar_common import bare, method, native


@given("Perl loads Date-Manip 7.00 from the pinned local installation")
@given("each case uses a fresh process and temporary working directory")
@given("the configured Base error observer is cleared before each native call")
def context_note():
    pass


@given(parsers.re(r"the native request for (?P<operation>\S+) has typed input (?P<typed>\{.*\})"))
def typed_input(state, operation, typed):
    typed = loads(typed)
    value = typed["fields"] if typed["carrier"] == "ordered-fields" else typed["value"]
    state.update(function=method("base", operation), args=[value])


@when("Perl invokes the public method once in scalar context and once in list context")
def invoke(state):
    state["got"] = native("base", state["function"], state["args"])


@then(parsers.re(r"the (?P<context>scalar|list) native outcome is (?P<expected>.+)"))
def outcome(state, context, expected):
    got = state["got"][context]
    if expected == "no return":
        assert not got["completed"], got
    else:
        kind, _, text = expected.partition(" ")
        assert kind == context
        assert got["completed"] and got["return"] == loads(text), got


@then(parsers.re(r"the (?P<context>scalar|list) diagnostic is (?P<expected>.+)"))
def diagnostic(state, context, expected):
    got = state["got"][context]
    warnings = [bare(w) for w in got["warnings"]]
    exception = None if got["exception"] is None else bare(got["exception"])
    if expected == "none":
        assert (warnings, exception) == ([], None)
    elif expected.startswith("warnings "):
        assert (warnings, exception) == (loads(expected[9:]), None)
    else:
        assert expected.startswith('exception "'), expected
        assert (warnings, exception) == ([], loads(expected[10:]))


@then(parsers.re(r'the public error text after each call is (?P<scalar>".*?") and (?P<listed>".*")'))
def errors_after(state, scalar, listed):
    assert state["got"]["scalar"]["error_after"] == loads(scalar)
    assert state["got"]["list"]["error_after"] == loads(listed)
