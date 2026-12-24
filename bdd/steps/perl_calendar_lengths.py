"""Perl-only steps: native length carriers, diagnostics and error observer."""
from pytest_bdd import given, parsers, then, when

from steps.calendar_common import *  # noqa: F401,F403
from steps.calendar_common import loads
from steps.perl_calendar_common import bare, method, native


@given('the Perl process uses Date-Manip 7.00 with PATH "/usr/bin:/bin"')
@given("each request runs in a fresh process and temporary working directory")
def context_note():
    pass


@when(parsers.parse("Perl loads and configures binding route {route}"))
def load(state, route):
    state["got"] = native(route, None, [])


@then(parsers.parse("the configuration return is {expected}"))
def configuration_return(state, expected):
    setup = state["got"]["setup"]
    want = {"undefined scalar": (None, "undefined"), "empty text": ("", "scalar")}[expected]
    assert (setup["return"], setup["return_type"]) == want


@then(parsers.parse("the module-load diagnostic is {expected}"))
def load_diagnostic(state, expected):
    got = [bare(w) for w in state["got"]["load_warnings"]]
    assert got == ([] if expected == "no warning" else [expected[len('warning "'):-1]])


@given(parsers.re(r"binding route (?P<route>\w+) receives arguments (?P<arguments>\[.*\]) "
                  r"under short-year setting (?P<setting>.+)"))
def receives(state, route, arguments, setting):
    state.update(route=route, args=loads(arguments),
                 setting=None if setting == "pinned default" else setting)


@when(parsers.parse("Perl invokes {operation} in {context} context"))
def invoke(state, operation, context):
    got = native(state["route"], method(state["route"], operation), state["args"],
                 short_year=state["setting"])
    state["got"] = got[context]


@then(parsers.parse("its native outcome is {expected}"))
def outcome(state, expected):
    got = state["got"]
    if expected.startswith("no return"):
        assert not got["completed"], got
    else:
        assert got["completed"], got
        text = expected.partition(" ")[2]
        assert got["return"] == (None if expected == "undefined scalar" else loads(text)), got


@then(parsers.re(r"its call diagnostic is (?P<expected>.+)"))
def call_diagnostic(state, expected):
    got = state["got"]
    warnings = [bare(w) for w in got["warnings"]]
    exception = None if got["exception"] is None else bare(got["exception"])
    if expected == "no warning or exception":
        assert (warnings, exception) == ([], None)
    elif expected.startswith("warnings "):
        assert (warnings, exception) == (loads(expected[9:]), None)
    else:
        assert expected.startswith('exception "'), expected
        assert exception == loads(expected[10:])


@then(parsers.parse("the public error observer is {action}"))
def observer(state, action):
    if action == "cleared and read before and after":
        assert state["got"]["error_before"] == "" and "error_after" in state["got"]
    else:
        assert action == "not called because the facade exposes none"
        assert "error_after" not in state["got"]


@given(parsers.re(r"binding route base receives (?P<operation>calendar\.\S+) with arguments "
                  r"(?P<arguments>\[.*\])"))
def base_receives(state, operation, arguments):
    state.update(function=method("base", operation), args=loads(arguments))


@when("the inherited public error observer is cleared before the request")
def cleared(state):
    state["got"] = native("base", state["function"], state["args"])


@then(parsers.re(r'it reads (?P<before>".*?") before and (?P<after>".*") after the request'))
def reads(state, before, after):
    for context in ("scalar", "list"):
        assert state["got"][context]["error_before"] == loads(before)
        assert state["got"][context]["error_after"] == loads(after)
