"""Steps for leap-year classification. Expected values come from the feature."""
import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "leap-years"


@pytest.fixture
def state():
    return {}


def classify(state, years):
    requests = [{"op": "calendar.is-leap-year", "profile": state["profile"],
                 "year": year} for year in years]
    results = adapter.run(FAMILY, requests)
    assert all(r["completed"] for r in results), results
    state["flags"] = {year: int(r["value"]) for year, r in zip(years, results)}


@given(parsers.parse('the leap-year profile "{name}" has:'))
def fixed_profile(name, datatable):
    assert name == "gregorian-2040"


@given(parsers.parse('public leap-year profile "{profile}"'))
def profile_is(state, profile):
    state["profile"] = profile


@when(parsers.parse("it classifies every integer year from {first:d} through {last:d} inclusive"))
def classify_range(state, first, last):
    classify(state, list(range(first, last + 1)))


@when(parsers.parse('it classifies year text "{year}"'))
def classify_text(state, year):
    classify(state, [year])


@then(parsers.parse("exactly {count:d} years are leap years"))
def leap_count(state, count):
    assert sum(state["flags"].values()) == count


@then(parsers.parse("exactly {count:d} years are common years"))
def common_count(state, count):
    assert list(state["flags"].values()).count(0) == count


@then("the leap years are exactly:")
def leap_list(state, datatable):
    expected = [int(row[0]) for row in datatable[1:]]
    assert [y for y, flag in state["flags"].items() if flag] == expected


@then(parsers.re(r"the year is (?P<classification>leap|common)"))
def classification_is(state, classification):
    (flag,) = state["flags"].values()
    assert flag == {"leap": 1, "common": 0}[classification]
