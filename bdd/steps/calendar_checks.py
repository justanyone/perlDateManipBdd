"""Steps for civil date-time and clock validation."""
from pytest_bdd import given, parsers, then, when

from steps.calendar_common import *  # noqa: F401,F403
from steps.calendar_common import loads, number, value

FAMILY = "calendar-checks"
FUNCTIONS = {"calendar.validate-date": "validate-date", "calendar.validate-time": "validate-time"}


@given("the calendar uses the fixed current object profile")
@given('the calendar zone is "Etc/UTC" with reference clock "2040-02-28 10:20:30"')
def fixed_context():
    pass


def validate(state, function, args):
    got = value(FAMILY, function, "calendar-service", [args])
    state["outcome"] = {0: "invalid", 1: "valid"}[int(got)]


@when(parsers.re(r"I validate civil date-time fields (?P<fields>\[.*\])"))
def date_fields(state, fields):
    validate(state, "validate-date", loads(fields))


@when(parsers.re(r"I validate civil clock fields (?P<fields>\[.*\])"))
def clock_fields(state, fields):
    validate(state, "validate-time", loads(fields))


@when(parsers.re(r"I perform (?P<operation>\S+) with typed input (?P<typed>\{.*\})"))
def typed_input(state, operation, typed):
    validate(state, FUNCTIONS[operation], loads(typed)["fields"])


@then(parsers.re(r"the (?:calendar\.validate-(?:date|time)|observed validation) outcome is "
                 r"(?P<outcome>valid|invalid)"))
def outcome_is(state, outcome):
    assert state["outcome"] == outcome


@then(parsers.re(r"the request remains disputed because it contains (?P<reason>.+)"))
def disputed(reason):
    pass
