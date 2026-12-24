"""Steps for complete date-text interpretation. Literals come from features."""
import pytest
from pytest_bdd import given, parsers, then, when

from steps.parsing_common import Session, literal

FAMILY = "parsing"


@pytest.fixture
def state():
    return {"config": {}, "profile": "current-value"}


BACKGROUND = {
    "time zone": ("zone", {"Etc/UTC": "Etc/UTC", "America/New_York": "America/New_York"}),
    "reference clock": ("clock", None),
    "numeric date order": ("date_order", {"month then day": "month-day",
                                          "day then month": "day-month"}),
    "omitted time": ("default_time", {"midnight": "midnight"}),
}
FIXED = {
    "first weekday": "Monday", "first week": "week containing January 4",
    "working days": "Monday through Friday", "working hours": "09:00 through 17:00",
    "holidays and events": "none",
}


@given("a fresh English date-parsing context with:")
def context(state, datatable):
    for setting, value in datatable[1:]:
        if setting in FIXED:
            assert value == FIXED[setting]
            continue
        key, choices = BACKGROUND[setting]
        state["config"][key] = value if choices is None else choices[value]


@given("no grammar family is disabled")
def no_gates():
    pass


@given(parsers.parse('date-parsing profile "{profile}"'))
def profile_is(state, profile):
    state["profile"] = profile


@given(parsers.parse('the parsing setting "{key}" is "{value}"'))
def setting_is(state, key, value):
    assert key in ("zone", "clock", "date_order", "default_time", "language",
                   "encoding", "two_digit_year", "month_year",
                   "period_time_separator")
    state["config"][key] = value


@given(parsers.parse('the month-year interpretation setting is "{mode}"'))
def month_year(state, mode):
    state["config"]["month_year"] = mode


@given(parsers.parse('the configured holidays are "{lines}"'))
def holidays(state, lines):
    state["config"]["holidays"] = lines.split("; ")


def interpret(state, text, options=()):
    session = Session(FAMILY, **state["config"])
    state["result"] = session.run("date-from-text", profile=state["profile"],
                                  text=text, options=list(options))["ret"]


@when(parsers.parse('I interpret the complete text "{text}" as a date'))
def complete_text(state, text):
    interpret(state, literal(text))


@when(parsers.parse('I interpret the complete text "{text}" as a date with option "{option}"'))
def complete_text_option(state, text, option):
    interpret(state, literal(text), option.split(", "))


@when("I interpret empty text as a date")
def empty_text(state):
    interpret(state, "")


@when("I interpret an absent text as a date")
def absent_text(state):
    interpret(state, None)


@then(parsers.parse('parsing succeeds with local date-time "{expected}" in "{zone}"'))
def succeeds(state, expected, zone):
    result = state["result"]
    assert result["value"] == expected, result
    if state["profile"] == "current-value":
        assert result["zone"] == zone


@then("parsing rejects the text and returns no date value")
def rejects(state):
    assert state["result"]["value"] is None, state["result"]


@then(parsers.parse('parsing rejects the text with error "{code}"'))
def rejects_with(state, code):
    assert state["result"]["value"] is None, state["result"]
    assert state["result"]["error"] == code


@when(parsers.parse('the legacy profile is asked to interpret "{text}" in language "{language}"'))
def legacy_language(state, text, language):
    session = Session(FAMILY, language=language)
    session.add("date-from-text", profile="legacy-text", text=text)
    state["record"] = session.record(0)


@then("the legacy request fails outright")
def legacy_fails(state):
    assert "exception" in state["record"], state["record"]
