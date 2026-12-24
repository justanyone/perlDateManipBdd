"""Perl scalar/list carriers, warnings and exceptions of period queries."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "zone-periods"


@pytest.fixture
def state():
    return {}


def call(callable_, arguments):
    (result,) = adapter.run(FAMILY, [{"op": "periods.native", "callable": callable_,
                                      "arguments": arguments}])
    assert result["completed"], result
    return result["value"]


@given("a fresh Perl process and temporary working directory")
@given("only PATH, PERL5LIB, TZ, LANG, and LC_ALL are inherited as recorded")
@given(parsers.re(r"a new Date::Manip::Date 7\.00 object is configured with .*"))
@given(parsers.parse('its public timezone service reports "{data}" and "{rules}"'))
def isolated(data=None, rules=None):
    pass


@given(parsers.parse("the public timezone method {name}"))
def method(state, name):
    state["callable"] = name


@when(parsers.parse("it is called with the exact native argument specification "
                    "{arguments} in scalar and list context"))
def called(state, arguments):
    state["reply"] = call(state["callable"], json.loads(arguments))


@when("the case is called in scalar and list context")
def case_called(state, request):
    case = request.getfixturevalue("_pytest_bdd_example")["case"]
    state["reply"] = call(*NATIVE_WARNING_CALLS[case])


def listed(name, *args):
    kinds = [{"type": "absent"} if a is None else
             {"type": "field-list", "value": a} if isinstance(a, list) else
             {"type": "text" if isinstance(a, str) else "number", "value": a}
             for a in args]
    return name, kinds


NATIVE_WARNING_CALLS = {
    "ZP-PERIODS-INVALID-ZONE": listed("periods", "Not/A_Zone", 2040),
    "ZP-PERIODS-NONNUMERIC-YEAR": listed("periods", "America/Chicago", "x"),
    "ZP-ALL-INVALID-ZONE": listed("all_periods", "Not/A_Zone", 2040),
    "ZP-ALL-NONNUMERIC-YEAR": listed("all_periods", "America/Chicago", "x"),
    "ZP-DATE-INVALID-ZONE": listed("date_period", [2040, 1, 15, 12, 0, 0], "Not/A_Zone", 0, 0),
    "ZP-DATE-MALFORMED-SHORT": listed("date_period", [2040, 1], "America/Chicago", 0, 0),
    "ZP-DATE-COERCED-FLAGS": listed("date_period", [2040, 11, 4, 1, 30, 0],
                                    "America/Chicago", "wall", "daylight"),
}


@then(parsers.parse("the scalar result is {value}"))
def scalar_result(state, value):
    assert state["reply"]["scalar"]["result"] == value


@then(parsers.parse("the list result is {value}"))
def list_result(state, value):
    assert state["reply"]["list"]["result"] == value


@then(parsers.parse("the ordered native list hash is {digest}"))
def list_hash(state, digest):
    reply = state["reply"]["list"]
    assert reply.get("hash", reply["result"]) == digest


@then(parsers.parse("each context captures exactly {count:d} warnings"))
def warning_count(state, count):
    for context in ("scalar", "list"):
        assert len(state["reply"][context]["warnings"]) == count, state["reply"]


@then(parsers.parse("the native exception outcome is {outcome}"))
def exception_outcome(state, outcome):
    for context in ("scalar", "list"):
        got = state["reply"][context]["exception"]
        assert ("none" if got is None else "interrupted before return") == outcome


@then("the timezone error is empty immediately before and after each call")
def error_empty(state):
    for context in ("scalar", "list"):
        reply = state["reply"][context]
        assert (reply["error_before"], reply["error_after"]) == ("", "")


@then("no call writes to standard output")
def quiet(state):
    assert all(state["reply"][c]["printed"] == "" for c in ("scalar", "list"))


@then(parsers.parse('each call emits exactly the native warning "{warning}"'))
def native_warning(state, warning):
    for context in ("scalar", "list"):
        assert state["reply"][context]["warnings"] == [warning]


@when(parsers.parse('date_period receives the text date carrier "{text}" for zone "{zone}"'))
def text_carrier(state, text, zone):
    state["reply"] = call(*listed("date_period", text, zone, 0, 0))


@then(parsers.parse("{context:w} context is interrupted before producing a return value"))
def interrupted(state, context):
    assert state["reply"][context]["result"] == "no return"


@then(parsers.re(r'both exceptions are exactly "(?P<message>.*)"'))
def exceptions(state, message):
    for context in ("scalar", "list"):
        assert state["reply"][context]["exception"] == message


@then("both calls emit no warnings")
def no_warnings(state):
    assert all(state["reply"][c]["warnings"] == [] for c in ("scalar", "list"))


@then("the timezone error remains empty after each exception")
def error_after(state):
    assert all(state["reply"][c]["error_after"] == "" for c in ("scalar", "list"))
