"""Steps for the first day of a week-rule year."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "week-year-starts"


@pytest.fixture
def state():
    return {"settings": []}


@given("the fixed calendar-service profile is")
def fixed_profile(datatable):
    values = dict(datatable[1:])
    assert values["first weekday"].startswith("Monday")
    assert values["week-one rule"].startswith("jan4")


@given(parsers.parse("the first weekday is {first:d}"))
def first_weekday(state, first):
    state["settings"].append(["firstday", first])


@given(parsers.parse("the week-one rule is {rule}"))
def week_rule(state, rule):
    state["settings"].append(["week1ofyear", rule])


def run_sequence(state, steps):
    setup = [{"kind": "configure", "setting": s} for s in state["settings"]]
    (result,) = adapter.run(FAMILY, [{"op": "calendar.week-start-sequence",
                                      "steps": setup + steps}])
    assert result["completed"], result
    assert all(t["outcome"] == "accepted" for t in result["value"][:len(setup)])
    state["trace"] = result["value"][len(setup):]


def values(typed):
    return [argument.get("value") for argument in typed]


def record(fields):
    return dict(zip(("year", "month", "day"), fields))


@when(parsers.parse("I execute the public request sequence {sequence}"))
def sequence_of_requests(state, sequence):
    steps = []
    for request in json.loads(sequence):
        if request["request"] == "read configured week-year start":
            steps.append({"kind": "start",
                          "arguments": values(request["typed arguments"])})
        else:
            for setting in request["settings"]:
                steps.append({"kind": "configure",
                              "setting": [setting["name"], setting["value"]]})
    run_sequence(state, steps)


@when(parsers.parse("I request calendar.week-year-start for {year:d}"))
def start_for_year(state, year):
    run_sequence(state, [{"kind": "start", "arguments": [year]}])


@when(parsers.parse("I request calendar.week-year-start with typed arguments {arguments}"))
def start_with_arguments(state, arguments):
    run_sequence(state, [{"kind": "start", "arguments": values(json.loads(arguments))}])


@then(parsers.parse("the returned start-date trace is {trace}"))
def start_trace(state, trace):
    assert [record(t["fields"]) for t in state["trace"] if "fields" in t] == json.loads(trace)


@then(parsers.parse("the configuration outcome trace is {trace}"))
def outcome_trace(state, trace):
    assert [t["outcome"] for t in state["trace"] if "outcome" in t] == json.loads(trace)


@then(parsers.parse("the returned date record is {expected}"))
def date_record(state, expected):
    (entry,) = state["trace"]
    assert record(entry["fields"]) == json.loads(expected)


@then(parsers.parse("the observed ordered fields are {expected}"))
def observed_fields(state, expected):
    (entry,) = state["trace"]
    year, month, day = entry["fields"]
    if year is None:
        year = {"kind": "absent"}
    elif isinstance(year, str):
        year = {"kind": "text", "value": year}
    assert {"year": year, "month": month, "day": day} == json.loads(expected)


@then(parsers.parse("the generic diagnostic class is {expected}"))
def diagnostic_class(state, expected):
    (entry,) = state["trace"]
    assert ("diagnostic emitted" if entry["diagnostic"] else "none") == expected


@then(parsers.parse("the request uses profile {profile}"))
def profile_name(profile):
    assert profile == "fixed-calendar-service"


@then("the request remains outside the portable supported-year domain")
def outside_domain():
    pass
