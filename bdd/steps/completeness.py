"""Steps for completeness queries after parsing."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from steps.parsing_common import Session

FAMILY = "completeness"
SELECTORS = {
    "all": {}, "month": {"selector": "m"}, "day": {"selector": "d"},
    "hour": {"selector": "h"}, "minute": {"selector": "mn"},
    "second": {"selector": "s"}, "empty": {"selector": ""},
    "zero": {"selector": 0}, "absent": {"selector": None},
    "year-unsupported": {"selector": "y"}, "uppercase": {"selector": "M"},
    "unknown": {"selector": "bogus"},
}


@pytest.fixture
def state():
    return {}


@pytest.fixture
def session():
    return Session(FAMILY)


@given(parsers.parse('a fresh English ASCII context with local zone "{zone}"'))
def context(session, zone):
    session.config["zone"] = zone


@given(parsers.re(r'the fixed clock is "(?P<clock>[0-9-]+ [0-9:]+) (?P<zone>\S+)"'))
def clock(session, clock, zone):
    session.config["clock"] = clock


@given("numeric dates use month/day/year order and omitted clocks use midnight")
def order(session):
    session.config.update(date_order="month-day", default_time="midnight")


@given("no value getter is called before the completeness queries")
@given("result 1 means true, 0 means false, and null means no result")
@given("error text is read immediately before and after each query")
def conventions():
    pass


@given("I use these ordered completeness requests:")
def requests(state, datatable):
    state["requests"] = [row[0] for row in datatable[1:]]


@given("a newly constructed empty date value")
def fresh(session):
    session.add("new", on="r")


@when(parsers.re(r"I perform (?P<setup>full parsing|no parsing|date-only parsing|time-only parsing|pattern parsing) using input (?P<text>.*)"))
def setup(session, state, setup, text):
    value = json.loads(text)
    if setup == "no parsing":
        assert value is None
        state["status"] = None
    elif setup == "pattern parsing":
        pattern, text = value
        state["status"] = session.run("parse-pattern", on="r", pattern=pattern,
                                      text=text)["ret"]
    else:
        do = {"full parsing": "parse", "date-only parsing": "parse-date",
              "time-only parsing": "parse-time"}[setup]
        state["status"] = session.run(do, on="r", text=value)["ret"]


@then(parsers.re(r"the setup status is (?P<expected>\S+) where null means no parse was requested"))
def status_is(state, expected):
    assert state["status"] == json.loads(expected)


@then(parsers.re(r'the error before querying is (?P<expected>".*")'))
def error_before(session, expected):
    assert session.run("error", on="r")["ret"] == json.loads(expected)


@when("I perform every completeness request in the stated order")
def query(session, state):
    first = len(session.actions)
    for name in state["requests"]:
        session.add("complete", on="r", **SELECTORS[name])
    state["records"] = session.records()[first:]


@then(parsers.parse("the ordered query results are {results}"))
def results_are(state, results):
    assert [r.get("ret") for r in state["records"]] == json.loads(results)


@then(parsers.re(r'the error before and after every query is (?P<expected>".*")'))
def errors_are(state, expected):
    expected = json.loads(expected)
    for record in state["records"]:
        assert "exception" not in record, record
        assert (record["error_before"], record["error_after"]) == (expected, expected)
