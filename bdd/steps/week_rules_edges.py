"""Steps for week-number requests at and beyond the supported edges."""
import json
import re

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "week-rules-edges"
INTERFACE = {"current object": "oo", "current functional": "dm6",
             "legacy functional": "dm5"}


@pytest.fixture
def state():
    return {}


def one(request):
    (result,) = adapter.run(FAMILY, [request])
    assert result["completed"], result
    return result["value"]


@given("the proleptic Gregorian civil calendar in UTC")
@given("the language context is English")
@given("the language is English with the fixed reference time 2040-02-28 10:20:30")
@given("these requests do not depend on the current clock")
@given("profile generic calendar means the route that returns week pairs and inverse dates")
@given("weekday numbers 1 through 7 mean Monday through Sunday")
@given("rule janN makes week one the week containing January N")
@given("civil date fields are ordered as [year, month, day]")
@given("an inverse date outcome is ordered as [year, month, day]")
@given("a forward week outcome is ordered as [week-year, week-number]")
@given("null in a request or observed compatibility outcome means an absent value")
@given("profile current object means the stateful current date-value interface")
@given("profile current functional means the current functional interface")
@given("profile legacy functional means the versioned legacy functional interface")
@given("the observable result is one legacy week number")
def vocabulary():
    pass


@given(parsers.parse("generic calendar uses week rule {rule} and first weekday {first:d}"))
def generic_profile(rule, first):
    assert (rule, first) == ("jan4", 1)


@given(parsers.parse("{profile} uses rule {rule} and configured first weekday {first:d}"))
def legacy_profile(state, profile, rule, first):
    state["profile"] = {"interface": INTERFACE[profile], "rule": rule,
                        "configured_first": first}


def request_of(text):
    """Turn one request sentence of the feature into an adapter request."""
    if m := re.fullmatch(r"first date of configured week (\{.*\})", text):
        body = json.loads(m[1])
        return "calendar.week-edge", {"shape": "inverse",
                                      "method_arguments": [body["week_year"], body["week"]]}
    if m := re.fullmatch(r"week pair for civil fields (\[.*\])", text):
        return "calendar.week-edge", {"shape": "forward", "argument_carrier": "date-list",
                                      "argument_value": json.loads(m[1])}
    if text == "week pair for an absent civil date":
        return "calendar.week-edge", {"shape": "forward", "argument_carrier": "undefined"}
    if text == "week pair with the civil date omitted":
        return "calendar.week-edge", {"shape": "raw-arguments", "method_arguments": []}
    if text == "first date of configured week with the week field omitted":
        return "calendar.week-edge", {"shape": "raw-arguments", "method_arguments": [2040]}
    m = re.fullmatch(r"set (first weekday|first-week rule) to (.*)", text)
    setting = "FirstDay" if m[1] == "first weekday" else "Week1ofYear"
    value = json.loads(m[2])
    shape = {"absent value": "undefined", "omitted value": "missing"}.get(value, "value")
    return "calendar.week-setting", {"setting": setting, "value_shape": shape, "value": value}


@when(parsers.re(r"I make (?P<text>.*)"))
def make_request(state, text):
    op, request = request_of(text)
    state["op"] = op
    state["result"] = one({"op": op, **request})


@then(parsers.parse("the generic outcome is {expected}"))
def generic_outcome(state, expected):
    result = state["result"]
    if state["op"] == "calendar.week-setting":
        after = result["after"]
        assert {"configuration_after": {"first_weekday": after["first_day"],
                                        "first_week_rule": after["week1_of_year"]},
                "control_week_pair": result["control_week_result"]} == json.loads(expected)
    elif expected == "failure without a result":
        assert result == {"failed": True}
    else:
        assert result == {"value": json.loads(expected)}


@then(parsers.parse("its review classification is {classification}"))
def classification_label(classification):
    assert classification in ("documented", "documented-control", "documented-boundary",
                              "observed-compatibility", "generic-failure")


@when(parsers.re(r"I request the week number for (?P<year>\d+)-(?P<month>\d+)-(?P<day>\d+) "
                 r"with first-weekday (?P<override>.*)"))
def legacy_number(state, year, month, day, override):
    request = {"civil_date": [int(year), int(month), int(day)]}
    if override == "omitted":
        request["override_shape"] = "omitted"
    elif override == "absent value":
        request["override_shape"] = "undefined"
    else:
        request.update(override_shape="value", first_weekday=json.loads(override))
    state["number"] = one({"op": "calendar.week-number-override",
                           **state["profile"], **request})


@then(parsers.parse("the observable number is {expected:d}"))
def observable_number(state, expected):
    assert state["number"] == expected
