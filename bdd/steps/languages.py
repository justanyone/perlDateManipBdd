"""Steps for language selection, localized parsing and rendering."""
import json
import re

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "languages"
FORCED = "2040-02-28-10:20:30,Etc/UTC"


@pytest.fixture
def state():
    return {"settings": [["Defaults", "1"], ["ForceDate", FORCED]],
            "parsed": [], "actions": []}


def run(request):
    (result,) = adapter.run(FAMILY, [request])
    assert result["completed"], result
    result["value"]["warnings"] = result["warnings"]
    return result["value"]


def current(state, *actions):
    value = run({"op": "language.current", "settings": state["settings"],
                 "actions": [list(a) for a in actions]})
    state["quiet"] = state.get("quiet", True) and not (value["warnings"] or value["printed"])
    return value["results"]


# --- current object profile ------------------------------------------------

@given(parsers.parse('the current profile language is "{language}" and the encoding is "{encoding}"'))
def current_language(state, language, encoding):
    state["settings"] += [["Language", language], ["Encoding", encoding]]


@given("named numeric dates use non-US date order")
def non_us(state):
    state["settings"].append(["DateFormat", "non-US"])


@given("each parse or render request starts with a fresh configured date value")
def fresh_values():
    pass


@when(parsers.parse('I parse the full date "{text}"'))
@when(parsers.parse('I parse the weekday-bearing date "{text}"'))
@when(parsers.parse('I parse the relative date "{text}"'))
@when(parsers.parse('I parse the language-preprocessing phrase "{text}"'))
def parse_phrase(state, text):
    state["parsed"] += current(state, ("parse", text))


@then(parsers.parse('the current date-time is "{value}"'))
def current_value(state, value):
    assert state["parsed"][-1] == {"status": 0, "value": value, "error": ""}


@then(parsers.parse('the three literal parse results are "{full}", "{weekday}", and "{tomorrow}"'))
def three_results(state, full, weekday, tomorrow):
    got = [r["value"] or "no date-time result" for r in state["parsed"][-3:]]
    assert got == [full, weekday, tomorrow]


@then(parsers.parse('their parse outcome is "{outcome}"'))
def parse_outcomes(state, outcome):
    got = ["rejected" if r["error"] else "accepted" for r in state["parsed"][-3:]]
    assert got == [outcome] * 3


@when(parsers.parse('I render "{date}" with pattern "{pattern}"'))
def render(state, date, pattern):
    if "mode" in state:
        legacy_step(state, ["format", date.replace("-", "").replace(" ", ""), pattern])
        state["rendered"] = (state["outcome"] or "").split("|", 1)
    else:
        (result,) = current(state, ("format", date, pattern))
        (state["rendered_text"],) = result["texts"]
        state["rendered"] = state["rendered_text"].split("|", 1)


@then(parsers.parse('the weekday text is "{value}"'))
def weekday_text(state, value):
    assert state["rendered"][0] == value


@then(parsers.parse('the month text is "{value}"'))
def month_text(state, value):
    assert state["rendered"][1] == value


@then(parsers.parse('this is case "{case}"'))
def case_label(case):
    assert case.startswith("LANG-")


# --- selectors ---------------------------------------------------------------

@given(parsers.parse('a fresh date context with local zone "{zone}"'))
def fresh_context(zone):
    assert zone == "Etc/UTC"


@given(parsers.parse('the fixed reference date-time is "2040-02-28 10:20:30 Etc/UTC"'))
def fixed_reference():
    pass


@given(parsers.parse('the encoding is "{encoding}" and numeric dates use non-US order'))
def encoding_and_order(state, encoding):
    state["settings"] += [["Encoding", encoding], ["DateFormat", "non-US"]]


@when(parsers.parse('I configure language selector "{selector}"'))
def configure_selector(state, selector):
    # The selector goes before the encoding and date order, as observed.
    state["settings"].insert(2, ["Language", selector])


@then(parsers.parse('the selected language setting is exactly "{selector}"'))
def selected_setting(state, selector):
    assert current(state, ("setting", "language")) == [{"value": selector}]


@when(parsers.parse('I parse the localized full date "{text}"'))
def parse_localized(state, text):
    state["text"] = text
    state["parsed"] = current(state, ("parse", text))


@then("parsing succeeds with an empty error")
def empty_error(state):
    assert state["parsed"][-1]["status"] == 0 and state["parsed"][-1]["error"] == ""


@then(parsers.parse('the parsed civil date-time is "{value}"'))
def civil_value(state, value):
    assert state["parsed"][-1]["value"] == value


@when(parsers.parse('I render that date with pattern "{pattern}"'))
def render_same(state, pattern):
    (result,) = current(state, ("format", state["text"], pattern))
    state["rendered"] = result["texts"][0].split("|", 1)


@then(parsers.parse('the weekday text is "{weekday}" and the month text is "{month}"'))
def both_texts(state, weekday, month):
    assert state["rendered"] == [weekday, month]


@then("the parse, value, and rendering calls emit no warnings or standard output")
def quiet(state):
    assert state["quiet"]


# --- legacy profile ----------------------------------------------------------

@given(parsers.parse('the legacy language profile with fixed clock "2040-02-28 10:20:30 Etc/UTC"'))
def legacy_clock():
    pass


@given("an accepted date without a clock uses midnight")
def midnight():
    pass


@given(parsers.parse('the canonical language is "{language}"'))
def legacy_language(state, language):
    state["language"] = language


@given(parsers.parse('the legacy character mode is "{mode}"'))
def legacy_mode(state, mode):
    state["mode"] = mode


def legacy_settings(language, mode):
    return ["IgnoreGlobalCnf=1", "PersonalCnf=", "PersonalCnfPath=",
            "ForceDate=2040-02-28-10:20:30", "TZ=Etc/UTC", f"Language={language}",
            "DateFormat=non-US", "Internal=0",
            f"IntCharSet={int(mode == 'international')}",
            "TodayIsMidnight=1", "EraseHolidays=1"]


def legacy_run(state):
    return run({"op": "language.legacy",
                "settings": legacy_settings(state["language"], state["mode"]),
                "actions": state["actions"]})


def legacy_step(state, action):
    state["actions"].append(action)
    value = legacy_run(state)
    assert value["initialised"], value
    state["outcome"] = value["results"][-1]


@when("I initialize that legacy language profile")
def initialise(state):
    state["initialised"] = legacy_run(state)["initialised"]


@then("an initialized profile is available")
def available(state):
    assert state["initialised"]


@then("no initialized profile is produced")
def unavailable(state):
    assert not state["initialised"]


@then("no parse or render operation is called")
def nothing_called(state):
    assert state["actions"] == []


def shown(text):
    """Cells that are not printable are described in words."""
    if text == "empty text":
        return ""
    if match := re.fullmatch(r'U\+([0-9A-F]{4}) followed by "(.*)"', text):
        return chr(int(match[1], 16)) + match[2]
    return text


@then(parsers.parse('the weekday rendering is "{value}"'))
def weekday_rendering(state, value):
    assert state["rendered"][0] == shown(value)


@then(parsers.parse('the month rendering is "{value}"'))
def month_rendering(state, value):
    assert state["rendered"][1] == shown(value)


@when(parsers.parse('I parse the full date "{text}" with the leading-token operation'))
@when(parsers.parse('I parse the weekday-bearing date "{text}" with the leading-token operation'))
@when(parsers.parse('I parse the relative date "{text}" with the leading-token operation'))
@when(parsers.parse('I parse the special preprocessing input "{text}"'))
def legacy_parse(state, text):
    legacy_step(state, ["parse", text])


@then(parsers.parse('the date-time result is "{value}"'))
@then(parsers.parse('its date-time result is "{value}"'))
def legacy_result(state, value):
    assert state["outcome"] == shown(value)


# --- table of added phrases (one language per scenario) ----------------------

@given(parsers.parse('the selected language is "{language}"'))
def selected_language(state, language):
    state["settings"] += [["Language", language], ["Encoding", "UTF-8"],
                          ["DateFormat", "non-US"]]


def outcomes(state, verb, texts):
    return current(state, *[(verb, t) for t in texts])


@then("each phrase parses to its date-time:")
def phrase_table(state, datatable):
    rows = datatable[1:]
    got = outcomes(state, "parse", [r[0] for r in rows])
    assert [[r[0], g["value"] or "rejected"] for r, g in zip(rows, got)] == rows


@then("each phrase changes the reference time of day to:")
def time_table(state, datatable):
    rows = datatable[1:]
    got = outcomes(state, "parse-time", [r[0] for r in rows])
    assert [[r[0], g.get("value", "rejected")] for r, g in zip(rows, got)] == rows


@then("each duration phrase has its value:")
def duration_table(state, datatable):
    rows = datatable[1:]
    got = outcomes(state, "duration", [r[0] for r in rows])
    assert [[r[0], g.get("value", "rejected")] for r, g in zip(rows, got)] == rows


@then("each frequency phrase lists in 2040:")
def frequency_table(state, datatable):
    rows = datatable[1:]
    got = outcomes(state, "frequency", [r[0] for r in rows])
    seen = []
    for row, result in zip(rows, got):
        dates = result.get("values")
        text = "rejected" if dates is None else " ".join(
            [str(len(dates))] + [d[:10] for d in dates[:3]])
        seen.append([row[0], text])
    assert seen == rows


@then(parsers.parse('formatting "{date}" with each pattern gives:'))
def pattern_table(state, date, datatable):
    rows = datatable[1:]
    (result,) = current(state, ("format", date, *[r[0] for r in rows]))
    assert [[r[0], t] for r, t in zip(rows, result["texts"])] == rows
