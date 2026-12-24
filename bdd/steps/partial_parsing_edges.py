"""Steps for date-only, time-only and leading-token edge behavior."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from steps.parsing_common import Session, literal, words

FAMILY = "partial-parsing-edges"


@pytest.fixture
def state():
    return {}


@pytest.fixture
def session():
    return Session(FAMILY)


@given('displayed date-times normalize the native six civil fields to "YYYY-MM-DD HH:MM:SS"')
def display_form():
    pass


@given("zone labels describe the supplied context; abbreviation and offset assertions are separate")
def zone_labels():
    pass


@given("an English ASCII date-time context")
def english():
    pass


@given(parsers.parse('the process time zone is "{zone}"'))
def process_zone(zone):
    assert zone == "Etc/UTC"  # the adapter environment


@given(parsers.re(r'the fixed reference date-time is "(?P<clock>[0-9-]+ [0-9:]+)(?: (?P<zone>\S+))?"'))
def reference_clock(session, clock, zone):
    session.config["clock"] = clock


@given(parsers.parse('the configured local zone is "{zone}" unless the scenario overrides it'))
def default_zone(session, zone):
    session.config["zone"] = zone


@given(parsers.parse('the configured local zone is "{zone}"'))
def local_zone(session, zone):
    session.config["zone"] = zone


@given("numeric dates use month/day/year order")
def month_day(session):
    session.config["date_order"] = "month-day"


@given("omitted clock fields default to midnight")
def midnight(session):
    session.config["default_time"] = "midnight"


@given(parsers.parse('a fresh English parsing context with local zone "{zone}"'))
def fresh_context(session, zone):
    session.config["zone"] = zone


def make(session, name, initial):
    session.add("new", on=name)
    session.add("parse", on=name, text=initial)


@given(parsers.parse('the receiver is "{initial}"'))
def receiver(session, initial):
    make(session, "r", initial)


@given(parsers.parse('case "{case}" has receiver "{initial}"'))
def case_receiver(session, case, initial):
    make(session, "r", initial)


@given(parsers.parse('case "{case}" uses configured local zone "{zone}"'))
def case_zone(session, case, zone):
    session.config["zone"] = zone


def request(session, state, kind, text):
    record = session.run("parse-" + kind, on="r", text=literal(text))
    state["status"], state["error"] = record["ret"], record["error_after"]


@when(parsers.parse('I request date-only parsing of "{text}"'))
def date_only(session, state, text):
    request(session, state, "date", text)


@when(parsers.parse('I request time-only parsing of "{text}"'))
def time_only(session, state, text):
    request(session, state, "time", text)


@then(parsers.parse("the numeric status is {status:d} and the immediate error is empty"))
def status_ok(state, status):
    assert (state["status"], state["error"]) == (status, "")


@then(parsers.parse('the numeric status is {status:d} and the immediate error is "{code}"'))
def status_error(state, status, code):
    assert (state["status"], state["error"]) == (status, code)


def read(session, zone="parsed", name="r"):
    return session.run("read", on=name, zone=zone)


def civil(literal_value):
    """Civil fields of a "date time zone-label" literal."""
    return " ".join(literal_value.split(" ")[:2])


@then(parsers.parse('the parsed-zone value is "{expected}"'))
def parsed_value(session, expected):
    assert read(session)["ret"] == civil(expected)


@then(parsers.parse('the parsed-zone civil fields are "{expected}"'))
def parsed_civil(session, expected):
    assert read(session)["ret"] == expected


@then(parsers.parse('the GMT value is "{expected}"'))
def gmt_value(session, expected):
    assert read(session, "utc")["ret"] + " Etc/UTC" == expected


def zone_info(session):
    return session.run("render", on="r", pattern="%Z|%z")["ret"]


@then(parsers.parse('the rendered zone is "{abbreviation}" with offset "{offset}"'))
def rendered(session, abbreviation, offset):
    assert zone_info(session) == f"{abbreviation}|{offset}"


@then(parsers.parse('the rendered zone and offset are "{expected}"'))
def rendered_both(session, expected):
    assert zone_info(session) == expected.replace("\\|", "|")


@then(parsers.parse('the receiver is "{expected}"'))
def receiver_value(session, expected):
    assert read(session)["ret"] == civil(expected)


def error_of(session, name="r"):
    return session.run("error", on=name)["ret"]


@then("a value read while the error remains returns empty text without replacing that error")
@then("reading the receiver while the error remains returns empty text without replacing that error")
def read_in_error(session, state):
    record = read(session)
    assert record["ret"] == ""
    assert record["error_after"] == state["error"]


@then("clearing the error returns no value")
def clear(session):
    assert session.run("clear-error", on="r")["ret"] is None


@then("the error is empty after clearing")
def empty_after_clear(session):
    assert error_of(session) == ""


@then(parsers.parse('the next value read returns "{expected}"'))
def next_read(session, expected):
    assert read(session)["ret"] == civil(expected)


@then("the error remains empty after that read")
def still_empty(session):
    assert error_of(session) == ""


# Delta and holiday spellings through the full and date-only parsers ----------

CALLS = (("full", "parse", False), ("full-gated", "parse", True),
         ("date", "parse-date", False), ("date-gated", "parse-date", True))


@given(parsers.parse('the full parser and date-only parser each start with "{initial}"'))
def four_receivers(state, initial):
    state["initial"] = initial


@given(parsers.parse('when testing "{name}", the only configured holiday is February 29 named "{holiday}"'))
def holiday(state, name, holiday):
    state["holiday"] = (name, f"Feb 29 = {holiday}")


@given(parsers.parse('"{text}" is enabled in the full parser by the configured context'))
def enabled(session, state, text):
    name, line = state["holiday"]
    if text == name:
        session.config["holidays"] = [line]


@when(parsers.parse('each parser receives "{text}" with and without gate "{gate}" in fresh receivers'))
def four_calls(session, state, text, gate):
    for name, do, gated in CALLS:
        make(session, name, state["initial"])
        session.add(do, on=name, text=text, options=[gate] if gated else [])
    state["calls"] = {
        name: session.record(index)
        for name, do, _ in CALLS
        for index, action in enumerate(session.actions)
        if action["do"] == do and action.get("on") == name and action.get("text") == text}


@then(parsers.parse('the ungated full parser succeeds with "{expected}"'))
def full_succeeds(session, state, expected):
    assert state["calls"]["full"]["ret"] == 0
    assert read(session, name="full")["ret"] == civil(expected)


@then(parsers.parse('the gated full parser returns status {status:d} with error "{code}"'))
def full_gated(state, status, code):
    record = state["calls"]["full-gated"]
    assert (record["ret"], record["error_after"]) == (status, code)


@then(parsers.parse('reading that gated full-parser receiver returns empty text and changes the error to "{code}"'))
def full_gated_read(session, code):
    record = read(session, name="full-gated")
    assert (record["ret"], record["error_after"]) == ("", code)


@then("clearing that error returns no value and leaves the error empty")
def full_gated_clear(session):
    record = session.run("clear-error", on="full-gated")
    assert (record["ret"], record["error_after"]) == (None, "")


@then(parsers.parse('the next receiver read returns empty text and sets error "{code}"'))
def full_gated_next(session, code):
    record = read(session, name="full-gated")
    assert (record["ret"], record["error_after"]) == ("", code)


@then(parsers.parse('both date-only requests return status {status:d} with error "{code}"'))
def date_only_fail(state, status, code):
    for name in ("date", "date-gated"):
        record = state["calls"][name]
        assert (record["ret"], record["error_after"]) == (status, code), name


@then("reading either date-only receiver returns empty text without replacing that error")
def date_only_read(session, state):
    for name in ("date", "date-gated"):
        record = read(session, name=name)
        assert record["ret"] == ""
        assert record["error_after"] == state["calls"][name]["error_after"]


@then("clearing either error returns no value and leaves the error empty")
def date_only_clear(session):
    for name in ("date", "date-gated"):
        record = session.run("clear-error", on=name)
        assert (record["ret"], record["error_after"]) == (None, "")


@then(parsers.parse('the next read from either date-only receiver returns "{expected}"'))
def date_only_next(session, expected):
    for name in ("date", "date-gated"):
        assert read(session, name=name)["ret"] == civil(expected)


@then("the error remains empty after each retained-value read")
def date_only_empty(session):
    for name in ("date", "date-gated"):
        assert error_of(session, name) == ""


# Leading tokens --------------------------------------------------------------

CARRIERS = {"plain text": "plain", "scalar holder": "holder"}


def token_list(text):
    return json.loads(text.replace("absent,", "null,"))


@given(parsers.parse('the "{profile}" profile receives tokens {tokens}'))
def tokens_are(state, profile, tokens):
    state.update(profile=profile, carrier="tokens", input=token_list(tokens))


@given(parsers.parse('the "{profile}" profile receives numeric token {number:d} followed by text token "{text}"'))
def numeric_token(state, profile, number, text):
    state.update(profile=profile, carrier="tokens", input=[number, text])


@given(parsers.re(r'the "(?P<profile>[^"]+)" profile receives (?P<carrier>plain text|scalar holder) containing "(?P<value>[^"]*)"'))
def carrier(state, profile, carrier, value):
    state.update(profile=profile, carrier=CARRIERS[carrier], input=value)


@when("I request a date from the longest leading token prefix")
@when("I request a date from the carrier")
def leading(session, state):
    state["record"] = session.run("prefix", profile=state["profile"],
                                  carrier=state["carrier"], value=state["input"])


@then(parsers.parse('the result is text "{expected}"'))
def leading_text(state, expected):
    assert f'{state["record"]["ret"]["result"]} Etc/UTC' == expected


@then("the result is empty text")
def leading_empty(state):
    assert state["record"]["ret"]["result"] == ""


@then(parsers.parse('the result is "{expected}"'))
def leading_result(state, expected):
    value = state["record"]["ret"]["result"]
    assert ("empty text" if value == "" else "absent value" if value is None else value) == expected


@then(parsers.re(r"exactly (?P<count>\d+) tokens? (?:is|are) consumed"), converters={"count": int})
def consumed(state, count):
    assert len(state["input"]) - len(state["record"]["ret"]["carrier"]) == count


@then(parsers.parse("the remaining tokens are {tokens}"))
def remaining(state, tokens):
    assert state["record"]["ret"]["carrier"] == json.loads(tokens)


@then(parsers.parse('the carrier remains "{value}"'))
def carrier_remains(state, value):
    assert state["record"]["ret"]["carrier"] == value


@given(parsers.parse('the parsing setting "{key}" is "{value}"'))
def setting_is(session, key, value):
    assert key in ("date_order", "language", "encoding")
    session.config[key] = value
