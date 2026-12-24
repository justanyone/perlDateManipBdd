"""Perl-only steps: native leap-year carriers, warnings and interruptions."""
from pytest_bdd import given, parsers, then, when

from steps.calendar_common import *  # noqa: F401,F403
from steps.calendar_common import number
from steps.perl_calendar_common import bare, native, request, run


@given(parsers.parse('the leap-year profile "{name}" has:'))
def fixed_profile(name, datatable):
    assert name == "gregorian-2040"


FIXED = {"omitted argument": [], "explicit undefined scalar": [None]}


def parse(text):
    """'text "00" with YYtoYYYY C19' -> (["00"], "C19")."""
    text, _, setting = text.partition(" with YYtoYYYY ")
    if text in FIXED:
        return FIXED[text], setting or None
    kind, _, raw = text.partition(" ")
    return [raw[1:-1] if kind == "text" else number(raw)], setting or None


def function(profile):
    return "leapyear" if profile.lower() == "base" else "Date_LeapYear"


@given(parsers.re(r'the Perl "(?P<profile>\w+)" binding'))
def binding(state, profile):
    state["profile"] = profile


@given(parsers.re(r'the Perl "(?P<profile>\w+)" binding and request (?P<text>.+)'))
def binding_request(state, profile, text):
    state["profile"] = profile
    state["args"], state["setting"] = parse(text)


@given(parsers.re(r"the Perl DM5 binding and request (?P<text>.+)"))
def dm5_request(state, text):
    binding_request(state, "dm5", text)


def invoke(state):
    return native(state["profile"], function(state["profile"]), state["args"],
                  short_year=state.get("setting"))


@when("I invoke the public leap-year call in scalar and list context")
def both(state):
    state["got"] = invoke(state)


@when(parsers.re(r"I invoke the public leap-year call in (?P<context>scalar|list) context"))
def one_context(state, context):
    state["call"] = invoke(state)[context]


@when(parsers.parse("it classifies integers {first:d} through {last:d} in scalar and list context"))
def cycle(state, first, last):
    state["results"] = run([request(state["profile"], function(state["profile"]), [year])
                            for year in range(first, last + 1)])


@then(parsers.parse("scalar context completes {total:d} times with {ones:d} numeric ones and "
                    "{zeroes:d} numeric zeroes"))
def scalar_cycle(state, total, ones, zeroes):
    flags = [r["scalar"]["return"] for r in state["results"] if r["scalar"]["completed"]]
    assert (len(flags), flags.count(1), flags.count(0)) == (total, ones, zeroes)


@then(parsers.parse("list context completes {total:d} times with one-element lists containing "
                    "the same flags"))
def list_cycle(state, total):
    assert len(state["results"]) == total
    for r in state["results"]:
        assert r["list"]["completed"] and r["list"]["return"] == [r["scalar"]["return"]]


@then(parsers.re(r"(?P<context>scalar|list) completion is (?P<completion>\w+) with "
                 r"(?P<returned>.+)"))
def completion_is(state, context, completion, returned):
    got = state["got"][context]
    if completion == "interrupted":
        assert not got["completed"] and returned == "no return", got
    elif context == "scalar":
        assert got["completed"] and f"number {got['return']}" == returned, got
    else:
        assert got["completed"] and f"one-element list {got['return']}" == returned, got


@then("the call is interrupted before any return carrier exists")
def interrupted(state):
    assert not state["call"]["completed"] and "return" not in state["call"]


@then(parsers.parse('the first diagnostic line is exactly "{text}"'))
def diagnostic_line(state, text):
    assert bare(state["call"]["exception"]) == text


@when("a fresh process loads the DM5 binding for any recorded request")
def load_dm5(state):
    state["load"] = native("dm5", None, [])["load_warnings"]


@then("it emits exactly one warning")
def one_warning(state):
    assert len(state["load"]) == 1


@then(parsers.parse('the warning is exactly "{text}"'))
def exact_warning(state, text):
    assert bare(state["load"][0]) == bare(text)


@then(parsers.parse("it emits exactly {count:d} operation warnings"))
def warning_count(state, count):
    assert len(state["call"]["warnings"]) == count


@then(parsers.parse('every warning begins with "{text}"'))
def warnings_begin(state, text):
    assert state["call"]["warnings"]
    assert all(w.startswith(text) for w in state["call"]["warnings"]), state["call"]["warnings"]
