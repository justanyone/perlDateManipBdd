"""Perl carriers for week-year start requests."""
import json

from pytest_bdd import given, parsers, then, when

from steps.perl_week_count_edges import *  # noqa: F401,F403
from steps.perl_week_count_edges import CONFIGURATION, unescaped
from support import adapter

FAMILY = "week-year-starts"


@given("the pinned native calendar-service profile is")
def pinned_profile(datatable):
    values = dict(datatable[1:])
    assert values["module"] == "Date::Manip::Base"
    assert json.loads(values["applied configuration"]) == CONFIGURATION


@given(parsers.parse("the native profile is {profile}"))
def native_profile_name(profile):
    assert profile.startswith("Date::Manip::Base 7.00")


@when(parsers.parse("binding step {step} executes {operation} with {arguments}"))
def execute(state, step, operation, arguments):
    typed = json.loads(arguments)

    def plain(item):
        return item.get("value") if isinstance(item, dict) else item

    prior = [[op, [plain(a) for a in args]] for op, args in state["prior"]]
    (result,) = adapter.run(FAMILY, [{
        "op": "calendar.native-step", "configuration": CONFIGURATION,
        "prior": prior, "operation": operation,
        "arguments": [plain(a) for a in typed]}])
    assert result["completed"], result
    state["native"] = result["value"]


def native_outcome(state, key):
    channel = state["native"].get(key)
    if channel is None:
        return "not called"
    value = channel["value"]
    if value is None:
        return "completed with undefined scalar"
    kind = "list" if key == "list" else "array reference"
    return f"{kind} {json.dumps(value, separators=(',', ':'))}"


def native_diagnostic(state, key):
    channel = state["native"].get(key)
    if channel is None:
        return "not called"
    if not channel["warnings"]:
        return "none"
    return "warnings " + json.dumps(channel["warnings"], separators=(",", ":"))


@then(parsers.parse("its scalar outcome is {expected}"))
def native_scalar(state, expected):
    assert native_outcome(state, "scalar") == expected


@then(parsers.parse("its repeated scalar outcome is {expected}"))
def native_repeated(state, expected):
    assert native_outcome(state, "repeated") == expected


@then(parsers.parse("its list-context outcome is {expected}"))
def native_list(state, expected):
    assert native_outcome(state, "list") == expected


@then(parsers.parse("its scalar diagnostic is {expected}"))
def native_scalar_diagnostic(state, expected):
    assert native_diagnostic(state, "scalar") == unescaped(expected)


@then(parsers.parse("its repeated scalar diagnostic is {expected}"))
def native_repeated_diagnostic(state, expected):
    assert native_diagnostic(state, "repeated") == unescaped(expected)


@then(parsers.parse("its list-context diagnostic is {expected}"))
def native_list_diagnostic(state, expected):
    assert native_diagnostic(state, "list") == unescaped(expected)


@then(parsers.parse("its captured stdout is {expected}"))
def native_stdout(state, expected):
    printed = "".join(state["native"][k]["stdout"]
                      for k in ("scalar", "repeated", "list") if k in state["native"])
    assert printed == json.loads(expected)


@then(parsers.parse("its public error changes from {before} to {after}"))
def native_errors(state, before, after):
    assert state["native"]["error_before"] == json.loads(before)
    assert state["native"]["error_after"] == json.loads(after)
