"""Perl carriers: each request in scalar, repeated scalar and list context."""
import json
import re

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "week-count-edges"
# The full object profile of the research fixture, without its clock setting.
CONFIGURATION = [
    "Defaults=1", "Language=English", "Encoding=ASCII", "DateFormat=US",
    "Printable=0", "FirstDay=1", "Week1ofYear=jan4", "DefaultTime=midnight",
    "WorkWeekBeg=1", "WorkWeekEnd=5", "WorkDayBeg=09:00", "WorkDayEnd=17:00",
    "WorkDay24Hr=0", "EraseHolidays=1", "EraseEvents=1"]


@pytest.fixture
def state():
    return {}


@given("Perl loads Date-Manip 7.00 from the pinned local installation")
@given("each case uses a fresh Base service, process, and temporary working directory")
@given("the requested Base configuration is the full object profile except ForceDate")
def native_profile():
    pass


@given(parsers.parse("native step {step} belongs to case {case}"))
def native_case(state, step, case):
    assert step.startswith(case)


@given(parsers.parse("the same service has already received {prior}"))
def prior_requests(state, prior):
    state["prior"] = json.loads(prior)


@when(parsers.parse("Perl invokes {operation} with arguments {arguments}"))
def invoke(state, operation, arguments):
    (result,) = adapter.run(FAMILY, [{
        "op": "calendar.native-step", "configuration": CONFIGURATION,
        "prior": state["prior"], "operation": operation,
        "arguments": json.loads(arguments)}])
    assert result["completed"], result
    state["native"] = result["value"]


def outcome(state, key):
    channel = state["native"].get(key)
    if channel is None:
        return "not called"
    value = channel["value"]
    if value is None:
        return "completed with undefined scalar"
    return f"{key if key == 'list' else 'scalar'} {json.dumps(value)}"


def unescaped(cell):
    """Table cells keep their doubled backslashes."""
    return cell.replace("\\\\", "\\")


def diagnostic(state, key):
    channel = state["native"].get(key)
    if channel is None:
        return "not called"
    if not channel["warnings"]:
        return "none"
    bare = [re.sub(r" at <lib>/\S+ line \d+\.\n$", "", w).rstrip("\n")
            for w in channel["warnings"]]
    return "warnings " + json.dumps(bare, separators=(",", ":"))


@then(parsers.parse("its scalar outcome is {expected}"))
def scalar_outcome(state, expected):
    assert outcome(state, "scalar") == expected


@then(parsers.parse("its repeated scalar outcome is {expected}"))
def repeated_outcome(state, expected):
    assert outcome(state, "repeated") == expected


@then(parsers.parse("its list outcome is {expected}"))
def list_outcome(state, expected):
    assert outcome(state, "list") == expected


@then(parsers.parse("its scalar diagnostic is {expected}"))
def scalar_diagnostic(state, expected):
    assert diagnostic(state, "scalar") == unescaped(expected)


@then(parsers.parse("its repeated diagnostic is {expected}"))
def repeated_diagnostic(state, expected):
    assert diagnostic(state, "repeated") == unescaped(expected)


@then(parsers.parse("its list diagnostic is {expected}"))
def list_diagnostic(state, expected):
    assert diagnostic(state, "list") == unescaped(expected)


@then(parsers.parse("public error text is {before} before and {after} after the step"))
def error_text(state, before, after):
    assert state["native"]["error_before"] == json.loads(before)
    assert state["native"]["error_after"] == json.loads(after)
