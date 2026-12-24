"""Steps for week pairs and inverse week starts under every week rule."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "week-rules"
# January 1-7 followed by December 25-31.
EDGE_DATES = [[1, d] for d in range(1, 8)] + [[12, d] for d in range(25, 32)]


@pytest.fixture
def state():
    return {}


@given(parsers.parse("the calendar years in request order are {years}"))
def years_in_order(state, years):
    state["years"] = json.loads(years)


@given("each forward request uses January 1 through 7 followed by December 25 through 31")
@given("each matrix entry starts with its requested year followed by the ordered results")
def matrix_layout():
    pass


@given(parsers.parse("FirstDay is {first:d} and Week1ofYear is {rule}"))
def week_settings(state, first, rule):
    state["settings"] = {"first_day": first, "rule": rule}


def matrix(state, op, **extra):
    (result,) = adapter.run(FAMILY, [{"op": op, "years": state["years"],
                                      **state["settings"], **extra}])
    assert result["completed"], result
    assert result["warnings"] == []
    state["matrix"] = result["value"]


@when("I map the stated ordered boundary dates to week-year and week-number pairs")
def forward(state):
    matrix(state, "calendar.week-pairs", dates=EDGE_DATES)


@when("I request weeks 1 and 2 for every stated year type")
def inverse(state):
    matrix(state, "calendar.week-starts", weeks=[1, 2])


@then(parsers.parse("the ordered per-year pair matrix is {expected}"))
def forward_matrix(state, expected):
    assert state["matrix"] == json.loads(expected)


@then(parsers.parse("the ordered inverse matrix gives [requested week, year, month, day] "
                    "for each year as {expected}"))
def inverse_matrix(state, expected):
    assert state["matrix"] == json.loads(expected)
