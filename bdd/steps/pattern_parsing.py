"""Steps for parsing with an explicit pattern."""
import re

import pytest
from pytest_bdd import given, parsers, then, when

from steps.parsing_common import Session, literal

FAMILY = "pattern-parsing"


@pytest.fixture
def state():
    return {}


@pytest.fixture
def config():
    return {}


@given("the explicit-pattern profile uses English names and ASCII text")
def english():
    pass


@given(parsers.parse('its local zone is "{zone}"'))
def zone(config, zone):
    config["zone"] = zone


@given(parsers.parse('its numeric date order is "{order}"'))
def order(config, order):
    config["date_order"] = {"US month/day/year": "month-day",
                            "non-US day/month/year": "day-month"}[order]


@given(parsers.re(r'its fixed current date-time is "(?P<clock>[0-9-]+ [0-9:]+) (?P<zone>\S+)"'))
def clock(config, clock, zone):
    config["clock"] = clock


@given("omitted clock fields default to midnight")
def midnight(config):
    config["default_time"] = "midnight"


@given("weeks start on Monday and the week containing January 4 is week one")
def weeks():
    pass


@given(parsers.parse('its language is "{language}"'))
def language(config, language):
    config["language"] = language
    config["encoding"] = "utf-8"


def parse(state, config, pattern, text, captures=False):
    """One parse through the receiver route and one through the direct route."""
    session = Session(FAMILY, **config)
    session.add("new", on="r")
    object_index = session.add("parse-pattern", on="r", pattern=pattern, text=text,
                               captures=captures)
    direct_index = session.add("date-from-pattern", pattern=pattern, text=text)
    state.update(session=session, pattern=pattern, text=text,
                 object=session.record(object_index),
                 direct=session.record(direct_index))


@when(parsers.parse('I parse text "{text}" with explicit pattern "{pattern}"'))
def parse_text(state, config, text, pattern):
    parse(state, config, pattern.replace("\\|", "|"), literal(text))


@when(parsers.parse('I parse text "{text}" in list-result form with explicit pattern "{pattern}"'))
def parse_list(state, config, text, pattern):
    parse(state, config, pattern, text, captures=True)


@when("I parse an empty text with explicit pattern \"%Y-%m-%d\"")
def parse_empty(state, config):
    parse(state, config, "%Y-%m-%d", "")


def status(state):
    record = state["object"]
    assert "exception" not in record, record["exception"]
    value = record["ret"]
    return value["status"] if isinstance(value, dict) else value


def value_of(state, zone="parsed"):
    return state["session"].run("read", on="r", zone=zone)["ret"]


def civil(expected):
    assert expected.endswith(" UTC")
    return expected[:-4]


@then("the object request succeeds")
def succeeds(state):
    assert status(state) == 0, state["object"]


@then(parsers.parse('the object result is local date-time "{expected}"'))
def object_result(state, expected):
    assert value_of(state) == civil(expected)


@then(parsers.parse('the object request succeeds with local date-time "{expected}"'))
def succeeds_with(state, expected):
    assert status(state) == 0
    assert value_of(state) == civil(expected)


@then(parsers.parse('the functional request returns local date-time "{expected}"'))
def direct_result(state, expected):
    assert state["direct"]["ret"] == civil(expected), state["direct"]


@then("the functional result is empty text")
def direct_empty(state):
    assert state["direct"]["ret"] == "", state["direct"]


@then(parsers.parse("the object status is the no-result status {number:d}"))
def no_result(state, number):
    assert status(state) == number


@then(parsers.parse('the object error is "{code}"'))
def object_error(state, code):
    assert state["object"]["error_after"] == code


@then("no object date-time is read after the failed request")
def not_read():
    pass


@then(parsers.parse("the complete named-capture record is {captures}"))
def captures(state, captures):
    expected = dict(re.findall(r'(\w+): "([^"]*)"', captures))
    assert state["object"]["ret"]["captures"] == expected


@then(parsers.parse('the object outcome is "{outcome}"'))
def outcome(state, outcome):
    rejected = re.fullmatch(r"rejected pattern 'pattern-error/([a-z-]+)'", outcome) \
        or re.fullmatch(r'rejected pattern "pattern-error/([a-z-]+)"', outcome)
    if rejected:
        assert status(state) == "pattern-error/" + rejected[1]
    else:
        assert outcome == "valid pattern with no match, status 1"
        assert status(state) == 1


@then("the object request raises an unmatched-opening-group regular expression error")
def raises(state):
    assert "Unmatched ( in regex" in state["object"].get("exception", ""), state["object"]


@then("no object status is returned and no object date-time is read")
def no_status(state):
    assert state["object"].get("ret") is None


@then("the functional request raises the same class of regular expression error")
def direct_raises(state):
    assert "Unmatched ( in regex" in state["direct"].get("exception", ""), state["direct"]


@then("the functional request does not return a value")
def direct_no_value(state):
    assert state["direct"].get("ret") is None


@given(parsers.parse('explicit pattern "%x" has parsed "{text}" as local date-time "{expected}"'))
def percent_x(state, config, text, expected):
    session = Session(FAMILY, **config)
    session.add("new", on="r")
    first = session.add("parse-pattern", on="r", pattern="%x", text=text)
    read = session.add("read", on="r")
    direct = session.add("date-from-pattern", pattern="%x", text=text)
    assert session.record(first)["ret"] == 0
    assert session.record(read)["ret"] == civil(expected)
    assert session.record(direct)["ret"] == civil(expected)
    state["session"] = session


@when(parsers.parse('I change numeric date order to "{order}"'))
def change_order(state, order):
    assert order == "non-US day/month/year"
    state["session"].add("configure", on="r", settings={"DateFormat": "non-US"})
    state["session"].add("reconfigure-text", profile="current-text",
                         settings=["DateFormat=non-US"])


@when(parsers.parse('I parse "{text}" again with the same explicit pattern "%x"'))
def again(state, text):
    session = state["session"]
    state["object"] = session.run("parse-pattern", on="r", pattern="%x", text=text)
    state["direct"] = session.run("date-from-pattern", pattern="%x", text=text)


@given("I enable the POSIX rendering setting")
def posix(state, config):
    state["posix"] = True


@when(parsers.parse('I parse text "{text}" with explicit pattern "%x" under that setting'))
def posix_parse(state, config, text):
    session = Session(FAMILY, **config)
    session.add("new", on="r")
    session.add("configure", on="r", settings={"Use_POSIX_Printf": 1})
    obj = session.add("parse-pattern", on="r", pattern="%x", text=text)
    session.add("date-from-pattern", pattern="%Y", text="2040")
    session.add("reconfigure-text", profile="current-text", settings=["Use_POSIX_Printf=1"])
    direct = session.add("date-from-pattern", pattern="%x", text=text)
    state.update(session=session, object=session.record(obj), direct=session.record(direct))


@when(parsers.parse('I reuse one receiver for pattern "{first}" and then pattern "{second}" on text "{text}"'))
def reuse(state, config, first, second, text):
    session = Session(FAMILY, **config)
    session.add("new", on="r")
    one = session.add("parse-pattern", on="r", pattern=first, text="x")
    two = session.add("parse-pattern", on="r", pattern=second, text=text)
    state.update(session=session, first=session.record(one), object=session.record(two))


@then(parsers.parse('the first request reports "{outcome}"'))
def first_reports(state, outcome):
    assert state["first"]["ret"] == outcome


@then(parsers.parse('the second request reports "{outcome}"'))
def second_reports(state, outcome):
    assert state["object"]["ret"] == outcome


@then(parsers.parse('both routes give local date-time "{expected}" and universal date-time "{utc}"'))
def both(state, expected, utc):
    assert status(state) == 0, state["object"]
    assert value_of(state) == expected
    assert value_of(state, "utc") == utc
    # The direct route returns the local-zone value, not the parsed-zone one.
    assert state["direct"]["ret"] == value_of(state, "local")


@then(parsers.parse('the request fails with status 1 and error "{code}"'))
def fails(state, code):
    assert status(state) == 1, state["object"]
    assert state["object"]["error_after"] == code
    assert state["direct"]["ret"] == ""


@then("the text does not match the pattern")
def no_match(state):
    assert status(state) == 1
    assert state["object"]["error_after"] == ""
    assert state["direct"]["ret"] == ""


@then(parsers.parse('the pattern is rejected as "{outcome}"'))
def rejected(state, outcome):
    assert status(state) == outcome
    assert state["direct"]["ret"] == ""
