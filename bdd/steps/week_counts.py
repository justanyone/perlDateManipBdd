"""Steps for counting the weeks of a week-rule year."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "week-counts"


@pytest.fixture
def state():
    return {}


@given("an independently configured Gregorian calendar for each example")
@given("weekday numbers 1 through 7 mean Monday through Sunday")
@given("rule janN selects the week containing January N as week one")
@given("rule dowN selects the week containing the first weekday N in January as week one")
@given("rule firstday selects the first configured weekday in January as the start of week one")
@given("these civil-calendar requests do not depend on the clock or time zone")
def calendar_vocabulary():
    pass


@given(parsers.parse("the ordered input years are {years}"))
def input_years(state, years):
    state["years"] = json.loads(years)


@given(parsers.parse("the first weekday is {first:d} and the week-one rule is {rule}"))
def week_settings(state, first, rule):
    state["settings"] = {"first_day": first, "rule": rule}


def request_counts(state, op):
    (result,) = adapter.run(FAMILY, [{"op": op, "years": state["years"],
                                      **state["settings"]}])
    assert result["completed"], result
    state["counts"] = result["value"]
    state["warnings"] = result["warnings"]


@when("I request the week count twice for each input year before advancing to the next year")
def count_twice(state):
    request_counts(state, "calendar.week-counts")


@then(parsers.parse("the first results in input-year order are {counts}"))
def first_counts(state, counts):
    assert state["counts"]["first"] == json.loads(counts)


@then(parsers.parse("the repeated results in input-year order are {counts}"))
def repeated_counts(state, counts):
    assert state["counts"]["repeated"] == json.loads(counts)


# --- week number of single dates ---------------------------------------------

@when(parsers.parse("I number the weeks of {dates} with weeks starting on day {first:d}"))
def number_weeks(state, dates, first):
    (result,) = adapter.run(FAMILY, [{"op": "calendar.week-of-date",
                                      "dates": json.loads(dates), "first_day": first}])
    assert result["completed"], result
    state["numbered"] = result["value"]


@then(parsers.parse("the date value and the functional call both give {numbers}"))
def numbered(state, numbers):
    expected = json.loads(numbers)
    assert state["numbered"]["numbers"] == [[n, n] for n in expected]


@then("a date value that holds no date gives no week number")
def unset_week(state):
    assert state["numbered"]["unset"] is None
