"""Steps for the remembered source text of a date."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from steps.parsing_common import Session

FAMILY = "input-history"


@pytest.fixture
def state():
    return {}


@pytest.fixture
def session():
    return Session(FAMILY)


@pytest.fixture
def error_key():
    """Which error form the scenarios state: the neutral code."""
    return "error_after"


@given(parsers.parse('a fresh English ASCII context with local zone "{zone}"'))
def context(session, zone):
    session.config["zone"] = zone


@given("numeric dates use month/day/year order and omitted clocks use midnight")
def order(session):
    session.config.update(date_order="month-day", default_time="midnight")


@given(parsers.re(r'the fixed reference date-time is "(?P<clock>[0-9-]+ [0-9:]+) (?P<zone>\S+)"'))
def clock(session, clock, zone):
    session.config["clock"] = clock


@given("quoted text and argument lists use JSON notation to preserve whitespace and absent values")
@given('date-value text is the lossless six-field form "YYYY-MM-DD HH:MM:SS"')
@given("read-source-text returns one text value, including empty text")
@given("read-source-text-collection returns an ordered collection of text values")
@given("collection reads belong to the observed compatibility profile")
@given("each scenario reads the text, then the collection, then the date value in that order")
@given("each scenario reads the text, then the date value in that order")
def conventions():
    pass


@given("a newly constructed date without initial text")
def fresh(session):
    session.run("new", on="r")


@given(parsers.parse('a date constructed with text "{text}" and the fixed context options'))
def constructed(session, text):
    session.run("new", on="r", text=text)


@given(parsers.parse('a date parsed from "{text}"'))
def parsed(session, text):
    session.run("new", on="r")
    assert session.run("parse", on="r", text=text)["ret"] == 0


def act(session, state, do, **arguments):
    record = session.run(do, on="r", **arguments)
    state["ret"], state["record"] = record["ret"], record


@when("I use read-source-text")
def read_source(session, state):
    act(session, state, "source")


@when("I use read-source-text-collection")
def read_collection(session, state):
    act(session, state, "source", form="list")


@then(parsers.re(r'the result is (?P<expected>".*")'))
def result_is(state, expected):
    assert state["ret"] == json.loads(expected)


@then(parsers.re(r"the collection is (?P<expected>\[.*\])"))
def collection_is(state, expected):
    assert state["ret"] == json.loads(expected)


@then(parsers.re(r'the (?:immediate )?error is "(?P<expected>.*)"'))
def error_is(state, expected, error_key):
    assert state["record"][error_key] == expected


@then(parsers.re(r"the action return is (?P<expected>\S+)"))
def return_is(state, expected):
    assert state["ret"] == json.loads(expected)


ARGUMENTS = r" with arguments (?P<arguments>\[.*\])"


def texts(arguments):
    (text,) = json.loads(arguments)
    return {"text": text}


@when(parsers.re("I parse the complete date text" + ARGUMENTS))
def parse_complete(session, state, arguments):
    act(session, state, "parse", **texts(arguments))


@when(parsers.re("I replace the date by parsing" + ARGUMENTS))
def parse_date(session, state, arguments):
    act(session, state, "parse-date", **texts(arguments))


@when(parsers.re("I replace the time by parsing" + ARGUMENTS))
def parse_time(session, state, arguments):
    act(session, state, "parse-time", **texts(arguments))


@when(parsers.re("I parse with the supplied pattern and text" + ARGUMENTS))
def parse_pattern(session, state, arguments):
    pattern, text = json.loads(arguments)
    act(session, state, "parse-pattern", pattern=pattern, text=text)


@when(parsers.re("I replace the supplied date field" + ARGUMENTS))
def set_field(session, state, arguments):
    field, value = json.loads(arguments)
    act(session, state, "set-field", field=field, value=value)


@when(parsers.re("I convert the date to the supplied zone" + ARGUMENTS))
def convert(session, state, arguments):
    (zone,) = json.loads(arguments)
    act(session, state, "convert", zone=zone)


@when(parsers.re("I clear the error with the supplied true request" + ARGUMENTS))
def clear(session, state, arguments):
    assert json.loads(arguments) == [1]
    act(session, state, "clear-error")


@when("I subsequently read the date value")
def read_value(session, state):
    act(session, state, "read")


@then(parsers.re(r'the date-value text is (?P<expected>".*")'))
def value_is(state, expected):
    assert state["ret"] == json.loads(expected)


@given(parsers.parse('the parsing setting "{key}" is "{value}"'))
def setting_is(session, key, value):
    assert key in ("language", "encoding")
    session.config[key] = value


@given(parsers.parse('a date constructed with empty text'))
def constructed_empty(session):
    session.run("new", on="r", text="")


@when("I parse with the supplied pattern and an empty text")
def pattern_empty(session, state):
    act(session, state, "parse-pattern", pattern="%Y-%m-%d", text="")
