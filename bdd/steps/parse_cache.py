"""Steps for value reads around complete, date-only and time-only parsing.

Every step appends to one ordered public sequence; scenarios state that sequence
and the observations made along it.
"""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from steps.parsing_common import Session

FAMILY = "parse-cache"
ZONES = {"parsed-zone": "parsed", "fixed-local": "local", "UTC": "utc"}
OPERATIONS = {"date-only parsing": ("parse-date", "date-only"),
              "time-only parsing": ("parse-time", "time-only")}
REP = r"(?P<rep>parsed-zone|fixed-local|UTC)"
OP = r"(?P<operation>date-only parsing|time-only parsing)"
FIELDS = r"(?P<fields>\[[0-9, ]+\])"


@pytest.fixture
def session():
    return Session(FAMILY)


@pytest.fixture
def state():
    return {"mark": 0}


def civil(value):
    return " ".join(value.split(" ")[:2])


def read(session, rep, fields=False):
    what = "ordered fields" if fields else "serialized value"
    index = session.add("read", f"read {rep} {what}", on="r", zone=ZONES[rep],
                        form="fields" if fields else "text")
    return session.record(index)


def value(session, rep):
    record = read(session, rep)
    assert "exception" not in record, record
    return record["ret"]


def parse(session, state, text, do="parse", label="complete"):
    index = session.add(do, f'parse {label} text "{text}"', on="r", text=text)
    state["mark"] = index
    state["parse"] = session.record(index)


def clear(session):
    record = session.run("clear-error", "clear error", on="r")
    assert record["ret"] is None and record["error_after"] == ""


def error(session):
    return session.run("error", on="r")["ret"]


@given(parsers.parse('timezone data release "{release}"'))
def release(release):
    assert release == "tzdata2026c"


@given("a fresh English ASCII context with US numeric-date order and default time midnight")
def context(session):
    session.config.update(date_order="month-day", default_time="midnight")


@given(parsers.re(r'the fixed reference date-time is "(?P<clock>[0-9-]+ [0-9:]+) (?P<zone>\S+)"'))
def clock(session, clock, zone):
    session.config["clock"] = clock


@given(parsers.parse('the configured local zone is "{zone}"'))
def zone(session, zone):
    session.config["zone"] = zone


@given(parsers.parse('the receiver was parsed as "{text}"'))
def receiver(session, text):
    session.add("new", on="r")
    index = session.add("parse", on="r", text=text)
    assert session.record(index)["ret"] == 0


@given('a serialized value is presented as "YYYY-MM-DD HH:MM:SS Zone"')
@given("ordered fields are presented as [year, month, day, hour, minute, second]")
@given("every stated error observation occurs immediately after its preceding call")
@given("every error boundary not stated as nonempty is empty")
@given("clearing an error produces no application value and leaves the error empty")
@given("no converted representation has been read from the receiver")
def conventions():
    pass


@when(parsers.re(r'I parse the (?:invalid )?complete text "(?P<text>[^"]*)"'))
@when(parsers.re(r'I parse "(?P<text>[^"]*)" without clearing the error'))
def parse_complete(session, state, text):
    parse(session, state, text)


@given(parsers.re(r'parsing "(?P<text>[^"]*)" returned status (?P<status>\d) with error "(?P<code>[^"]*)"'))
def parse_returned(session, state, text, status, code):
    parse(session, state, text)
    assert (state["parse"]["ret"], state["parse"]["error_after"]) == (int(status), code)


@then(parsers.re(r'(?:case "[^"]+" has|the) numeric (?:parse )?status (?:is )?(?P<status>\d) and (?:the )?immediate error (?:is )?"(?P<code>[^"]*)"'))
def status_with_error(state, status, code):
    assert (state["parse"]["ret"], state["parse"]["error_after"]) == (int(status), code)


@then(parsers.re(r'case "[^"]+" has numeric status (?P<status>\d) and an empty immediate error'))
@then(parsers.re(r"the numeric (?:parse )?status is (?P<status>\d) and the immediate error is empty"))
@then(parsers.re(r"(?:parsing|it) returns numeric status (?P<status>\d) with an empty immediate error"))
def status_ok(state, status):
    assert (state["parse"]["ret"], state["parse"]["error_after"]) == (int(status), "")


@then(parsers.re(r'the parsed-zone serialized value is "(?P<expected>[^"]*)"'))
def parsed_is(session, expected):
    assert value(session, "parsed-zone") == civil(expected)


@then(parsers.re(r'(?:the )?fixed-local and UTC serialized values are each "(?P<expected>[^"]*)"'))
def converted_are(session, expected):
    assert value(session, "fixed-local") == civil(expected)
    assert value(session, "UTC") == civil(expected)


@then(parsers.re(r'the parsed-zone, fixed-local, and UTC serialized values are each "(?P<expected>[^"]*)"'))
def all_are(session, expected):
    for rep in ZONES:
        assert value(session, rep) == civil(expected), rep


@then(parsers.re(r'the parsed-zone and ' + REP + r' serialized values are each "(?P<expected>[^"]*)"'))
def two_are(session, rep, expected):
    assert value(session, "parsed-zone") == civil(expected)
    assert value(session, rep) == civil(expected)


@then(parsers.re(r"the " + REP + r' serialized value (?:is|remains) "(?P<expected>[^"]*)"'))
@then(parsers.re(r"the previously unread " + REP + r' serialized value is "(?P<expected>[^"]*)"'))
def rep_is(session, rep, expected):
    assert value(session, rep) == civil(expected)


@then(parsers.re(r"the " + REP + r" ordered fields (?:are|remain) " + FIELDS))
def fields_are(session, rep, fields):
    assert read(session, rep, fields=True)["ret"] == json.loads(fields)


@then(parsers.re(r"two repeated " + REP + r' serialized reads each return "(?P<expected>[^"]*)"'))
def repeated(session, rep, expected):
    assert [value(session, rep), value(session, rep)] == [civil(expected)] * 2


def reads(session, after):
    return [record for action, record in
            list(zip(session.actions, session.records()))[after:]
            if action["do"] == "read"]


def assert_clean(found):
    assert found
    for record in found:
        assert (record["error_before"], record["error_after"]) == ("", ""), record


@then("every value read has an empty error before and after it")
def all_reads_clean(session):
    assert_clean(reads(session, 0))


@then("every value read after recovery has an empty error before and after it")
@then("the recovery value read has an empty error before and after it")
@then("every subsequent value read has an empty error before and after it")
def later_reads_clean(session, state):
    assert_clean(reads(session, state["mark"]))


@then("every read after clearing has an empty error before and after it")
def after_clear_clean(session, state):
    assert_clean(reads(session, state["cleared"]))


@then(parsers.re(r'the exact public action sequence is "(?P<sequence>.*)"'))
def sequence_is(session, sequence):
    assert session.sequence() == sequence.replace('\\"', '"')


@given(parsers.re(r"the " + REP + r' serialized value (?:was read as "(?P<expected>[^"]*)"|"(?P<expected2>[^"]*)" was read)'))
def was_read(session, rep, expected, expected2):
    assert value(session, rep) == civil(expected or expected2)


@given(parsers.re(r"the " + REP + r" ordered fields were read as " + FIELDS))
def fields_were_read(session, rep, fields):
    assert read(session, rep, fields=True)["ret"] == json.loads(fields)


@given(parsers.parse('fixed-local and UTC serialized values were each read as "{expected}"'))
def both_were_read(session, expected):
    converted_are(session, expected)


@when(parsers.re(r"I read the " + REP + r" serialized value while the error remains"))
def read_in_error(session, state, rep):
    state["read"] = read(session, rep)


@then("the result is empty text")
def result_empty(state):
    assert state["read"]["ret"] == ""


@then(parsers.re(r'the error before and after that read is (?:"(?P<code>[^"]*)"|empty)'))
def read_errors(state, code):
    expected = code or ""
    assert (state["read"]["error_before"], state["read"]["error_after"]) == (expected, expected)


@when("I clear the error")
@given("I cleared the error")
def clear_error(session, state):
    clear(session)
    state["cleared"] = len(session.actions)


@when("I clear the error and read the parsed-zone serialized value again")
def clear_and_read(session, state):
    clear(session)
    state["read"] = read(session, "parsed-zone")


@then("no serialized value is present")
def absent(state):
    assert state["read"]["ret"] is None


@when(parsers.re(r"I clear the error and request the " + REP + r" serialized value"))
def clear_and_request(session, state, rep):
    clear(session)
    state["read"] = read(session, rep)


@then("the request fails without producing a serialized value")
def request_fails(state):
    assert "exception" in state["read"] and state["read"].get("ret") is None


@then("the error before and after the value request is empty")
def request_errors(state):
    assert (state["read"]["error_before"], state["read"]["error_after"]) == ("", "")


def partial(session, state, operation, text):
    do, label = OPERATIONS[operation]
    parse(session, state, text, do, label)


@when(parsers.re(r"I request " + OP + r' of "(?P<text>[^"]*)"'))
def request(session, state, operation, text):
    partial(session, state, operation, text)


@when(parsers.re(r"I immediately request " + OP + r' of "(?P<text>[^"]*)" without clearing the error'))
def request_again(session, state, operation, text):
    partial(session, state, operation, text)


@given(parsers.re(OP + r' of "(?P<text>[^"]*)" returned status (?P<status>\d) with error "(?P<code>[^"]*)"'))
def partial_returned(session, state, operation, text, status, code):
    partial(session, state, operation, text)
    assert (state["parse"]["ret"], state["parse"]["error_after"]) == (int(status), code)


@given(parsers.re(r"successful " + OP + r' of "(?P<text>[^"]*)" left that representation at "(?P<expected>[^"]*)"'))
def partial_left(session, state, operation, text, expected):
    partial(session, state, operation, text)
    assert state["parse"]["ret"] == 0
    rep = session.names[-2].split(" ")[1]  # the representation read before
    assert value(session, rep) == civil(expected)


@then(parsers.parse('that call observes "{code}" before it starts'))
def observed_before(state, code):
    assert state["parse"]["error_before"] == code


@when(parsers.parse('I parse "{text}" with the pattern "{pattern}"'))
def with_pattern(session, state, text, pattern):
    index = session.add("parse-pattern", on="r", pattern=pattern, text=text)
    state["mark"], state["parse"] = index, session.record(index)


@when(parsers.parse('I request a {kind} parse of an empty text'))
def empty_parse(session, state, kind):
    do = {"complete": "parse", "date-only": "parse-date"}[kind]
    index = session.add(do, on="r", text="")
    state["mark"], state["parse"] = index, session.record(index)


@then(parsers.parse('reading the {rep} serialized value gives empty text with error "{code}"'))
def empty_with_error(session, rep, code):
    record = read(session, rep)
    assert (record["ret"], record["error_after"]) == ("", code)
