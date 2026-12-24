"""Steps for leap-year classification. Expected values come from the feature."""
import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

from steps.calendar_common import call, loads, number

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


@given(parsers.re(r'public leap-year profile "(?P<profile>[^"]+)"'))
def profile_is(state, profile):
    state["profile"] = profile


@when(parsers.parse("it classifies every integer year from {first:d} through {last:d} inclusive"))
def classify_range(state, first, last):
    classify(state, list(range(first, last + 1)))


@when(parsers.parse('it classifies year text "{year}"'))
def classify_text(state, year):
    got = call(FAMILY, "leap-year", state["profile"], [year], short_year=state.get("setting"))
    assert got["completed"], got
    state["flags"] = {year: int(got["value"])}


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


@given(parsers.re(r'public leap-year profile "(?P<profile>[^"]+)" with its default '
                  r'short-year setting'))
def profile_default(state, profile):
    state["profile"] = profile


@given(parsers.re(r'public leap-year profile "(?P<profile>[^"]+)" has short-year setting '
                  r'"(?P<setting>[^"]+)"'))
def profile_setting(state, profile, setting):
    state.update(profile=profile, setting=setting)


@then(parsers.parse("the returned flag is {flag:d}"))
def returned_flag(state, flag):
    (got,) = state["flags"].values()
    assert got == flag


def arguments(request):
    fixed = {"omitted argument": [], "explicit absent value": [None], "empty text": [""],
             "text containing one space": [" "]}
    if request in fixed:
        return fixed[request]
    kind, _, text = request.partition(" ")
    return [text.strip('"')] if kind == "text" else [number(text)]


@when(parsers.re(r"it classifies (?P<request>(?:omitted argument|explicit absent value|"
                 r"empty text|text .*|number .*))"))
def classify_request(state, request):
    state["got"] = call(FAMILY, "leap-year", state["profile"], arguments(request))


@then(parsers.parse("the generic outcome is {outcome}"))
def generic_outcome(state, outcome):
    got = state["got"]
    if outcome == "call interrupted with no return":
        assert not got["completed"], got
    else:
        assert got["completed"], got
        assert f"numeric flag {int(got['value'])}" == outcome
