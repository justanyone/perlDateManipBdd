"""Steps for previous/next weekday and clock navigation."""
import re

from pytest_bdd import parsers, then, when

from steps.calendar_common import *  # noqa: F401,F403
from steps.calendar_common import PROFILES, loads, one

FAMILY = "navigation"


def arguments(text):
    """'[number 5, list [null, text "x"]]' -> [5, [None, "x"]]."""
    return loads(re.sub(r'\b(number|text|list) (?=[\d\["-])', "", text))


def shown(compact):
    """'2040113018:15:00' -> '2040-11-30 18:15:00'; other text is unchanged."""
    m = re.fullmatch(r"(\d{4})(\d\d)(\d\d)(\d\d:\d\d:\d\d)", compact or "")
    return "{}-{}-{} {}".format(*m.groups()) if m else compact


def stored(state, receiver, direction, args):
    result = one(FAMILY, {"op": "nav.stored", "receiver": receiver, "direction": direction,
                          "args": arguments(args)})
    assert result["completed"], result
    state["got"] = result["value"]


@when(parsers.re(r'the (?P<profile>\S+) profile looks for the (?P<direction>next|previous) '
                 r'occurrence of "(?P<text>[^"]*)" with (?P<args>\[.*\])'))
def look(state, profile, direction, text, args):
    result = one(FAMILY, {"op": "nav.functional", "profile": PROFILES[profile],
                          "direction": direction, "text": text, "args": arguments(args)})
    assert result["completed"], result
    state["got"] = result["value"]


@then(parsers.parse('the navigation text is "{expected}"'))
def text_is(state, expected):
    assert state["got"]["completed"], state["got"]
    assert shown(state["got"]["value"]) == expected


@then("the navigation text is empty")
def text_empty(state):
    assert state["got"]["completed"], state["got"]
    assert state["got"]["value"] == ""


@then(parsers.parse("the navigation outcome is {expected}"))
def outcome(state, expected):
    if expected == "empty text":
        text_empty(state)
    else:
        text_is(state, expected)


@when(parsers.re(r'the stored date "(?P<initial>[^"]+)" moves (?P<direction>next|previous) '
                 r'with (?P<args>\[.*\])'))
def move(state, initial, direction, args):
    stored(state, {"text": initial}, direction, args)


@when(parsers.re(r'a date prepared as "(?P<preparation>.+)" moves (?P<direction>next|previous) '
                 r'with (?P<args>\[.*\])'))
def move_prepared(state, preparation, direction, args):
    if preparation == "a new unset date receiver":
        receiver = {}
    else:
        m = re.fullmatch(r'parse "([^"]+)" into a receiver initially equal to "([^"]+)"',
                         preparation)
        receiver = {"text": m.group(2), "then_parse": m.group(1)}
    stored(state, receiver, direction, args)


@then("the move succeeds without error or warning")
def succeeded(state):
    got = state["got"]
    assert (int(got["status"]), got["has_error"], got["warnings"]) == (0, 0, []), got


@then(parsers.parse('the stored wall value is "{expected}"'))
def wall(state, expected):
    after = state["got"]["after"]
    assert shown(after["text"]) == expected
    assert "%04d-%02d-%02d %02d:%02d:%02d" % tuple(int(v) for v in after["fields"]) == expected


@then(parsers.parse('the stored UTC value is "{expected}"'))
def utc(state, expected):
    assert shown(state["got"]["after"]["utc"]) == expected


def empty(observed):
    assert not observed["text"] and not observed.get("local") and not observed.get("utc"), observed
    assert observed["fields"] == [], observed


@then("the move fails with an error set")
def failed_with_error(state):
    got = state["got"]
    assert (int(got["status"]), got["has_error"], got["warnings"]) == (1, 1, []), got


@then("the move fails")
def failed(state):
    got = state["got"]
    assert (int(got["status"]), got["warnings"]) == (1, []), got


@then("the move reports success but leaves an error set")
def lost(state):
    got = state["got"]
    assert (int(got["status"]), got["has_error"], got["warnings"]) == (0, 1, []), got


@then("the date exposes no value while the error remains")
def no_value(state):
    empty(state["got"]["after"])


@then(parsers.parse('after clearing the error the value is "{expected}" again'))
def cleared_value(state, expected):
    got = state["got"]
    assert got["clear_return"] is None and got["cleared_error"] == ""
    assert shown(got["cleared"]["text"]) == expected
    assert shown(got["cleared"]["utc"]) == expected


@then("the date exposes no value even after clearing the error")
def never_value(state):
    empty(state["got"]["after"])
    empty(state["got"]["cleared"])
