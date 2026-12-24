"""Perl-only steps: native error, exception and warning text of navigation."""
import re

from pytest_bdd import parsers, then, when

from steps.navigation import *  # noqa: F401,F403
from steps.navigation import FAMILY, arguments, one


@then(parsers.parse('the call raises an exception beginning "{prefix}"'))
def raises(state, prefix):
    got = state["got"]
    assert not got["completed"] and got["value"] is None, got
    assert got["exception"].startswith(prefix), got["exception"]


@then(parsers.parse('the only load warning begins "{prefix}"'))
def load_warning(state, prefix):
    (warning,) = state["got"]["load_warnings"]
    assert warning.startswith(prefix), warning
    assert state["got"]["warnings"] == []


@then(parsers.parse("the call emits {count:d} inclusion-mode warnings"))
def call_warnings(state, count):
    # The deprecation notice is a load warning; "1" counts the call warning beside it.
    warnings = state["got"]["warnings"]
    assert len(warnings) == count, warnings
    assert all(re.search(r"uninitialized value \$(curr|today) ", w) for w in warnings), warnings


@then(parsers.parse('the error text is "{expected}"'))
def error_text(state, expected):
    assert state["got"]["error_text"] == ("" if expected == "empty" else expected)


@then(parsers.parse('reading the unset date sets error "{expected}"'))
def read_error(state, expected):
    assert state["got"]["after"]["error_text"] == expected


@then(parsers.parse("the move emits exactly {count:d} inclusion-mode warnings"))
def move_warnings(state, count):
    warnings = state["got"]["warnings"]
    assert len(warnings) == count, warnings
    assert all(re.search(r"uninitialized value \$(curr|today) ", w) for w in warnings), warnings


@when(parsers.re(r'the stored date "(?P<initial>[^"]+)" moves (?P<direction>next|previous) '
                 r'with (?P<args>\[.*\]) and crashes'))
def crash(state, initial, direction, args):
    state["result"] = one(FAMILY, {"op": "nav.stored", "receiver": {"text": initial},
                                   "direction": direction, "args": arguments(args)})


@then(parsers.parse('the crash message begins "{prefix}"'))
def crash_message(state, prefix):
    assert not state["result"]["completed"], state["result"]
    assert state["result"]["error"].startswith(prefix.replace("\\\\", "\\")), state["result"]
