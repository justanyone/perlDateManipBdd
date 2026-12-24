"""Steps for the nth weekday of a month or a year."""
from pytest_bdd import given, parsers, then, when

from steps.calendar_common import *  # noqa: F401,F403
from steps.calendar_common import PROFILES, call, loads, number

FAMILY = "nth-weekdays"
ORDER = ("year", "occurrence", "weekday", "month")


@given("each case starts in a fresh process and temporary working directory")
@given("the timezone is UTC, the language is English, and the locale is C UTF-8")
@given("weekday 1 means Monday through weekday 7 meaning Sunday")
@given("positive occurrences count forward and negative occurrences count backward")
def fixed_context():
    pass


@given("profile calendar-service is defined exactly as follows:")
def profile_definition(datatable):
    assert datatable[1][0] == "7.00"


@given(parsers.parse("I select profile {profile}"))
def profile_is(state, profile):
    state["profile"] = profile


@when(parsers.re(r"I request an ordinal weekday with (?P<request>\{.*\})"))
def request_nth(state, request):
    request = loads(request)
    fields = request.get("fields", request)
    args = [fields[k].get("value") for k in ORDER if fields[k]["type"] != "omitted"]
    state["got"] = call(FAMILY, "nth-weekday", state["profile"], args)


def outcome(result):
    assert result["completed"], result
    value = result["value"]
    if value is None:
        shaped = {"type": "absent"}
    else:
        shaped = {"type": "ordered-date-fields", "field_order": ["year", "month", "day"],
                  "fields": [{"type": "number", "value": number(v)} for v in value]}
    return {"status": "completed",
            "diagnostic": "arithmetic-input diagnostic" if result["warnings"] else "none",
            "value": shaped}


@then(parsers.re(r"the public outcome is (?P<expected>\{.*\})"))
def outcome_is(state, expected):
    assert outcome(state["got"]) == loads(expected)
