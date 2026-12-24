"""Steps for configuration: typed requests and ordered sessions."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "configuration"


@pytest.fixture
def state():
    return {"settings": {}, "actions": [], "files": {}}


def one(request):
    (result,) = adapter.run(FAMILY, [request])
    assert result["completed"], result
    return result["value"]


@given("each case starts in a fresh process and temporary working directory")
@given("no user, system, or prior-case configuration is inherited")
@given("the process timezone is UTC with the C UTF-8 locale")
@given("weekday numbers 1 through 7 mean Monday through Sunday")
@given("US numeric date order means month, day, then year")
@given("workweek endpoints 1 and 5 mean Monday through Friday")
@given("workday endpoints 09:00 and 17:00 bound the workday")
@given("profile current-object uses reference behavior version 7.00")
@given("current-object FirstDay 1 starts each week on Monday")
@given("current-object Week1ofYear jan4 means week one contains January 4")
@given("current-object DefaultTime midnight supplies 00:00:00 when a date omits its time")
@given("current-object EraseHolidays 1 and EraseEvents 1 start those collections empty")
@given("profile legacy-functional uses compatibility behavior version 5.66 from distribution 7.00")
@given("legacy-functional FirstDay 1 starts each week on Monday")
@given("legacy-functional Jan1Week1 0 means week one contains January 4")
@given("legacy-functional TodayIsMidnight 1 anchors today at 00:00:00")
@given("legacy-functional EraseHolidays 1 starts the holiday collection empty")
def vocabulary():
    pass


@given("the selected profile has these ordered settings:")
def profile_settings(state, datatable):
    for profile, name, typed in datatable[1:]:
        value = "" if typed == "empty text" else json.loads(typed.removeprefix("text "))
        state["settings"].setdefault(profile, []).append([name, value])


@given(parsers.parse("I select profile {profile}"))
def select_profile(state, profile):
    state["profile"] = profile


def typed(value):
    if value is None:
        return {"type": "absent"}
    if isinstance(value, str):
        return {"type": "text", "value": value}
    return {"type": "number", "value": value}


@when(parsers.parse("I apply typed configuration request {request}"))
def apply_request(state, request):
    spec = json.loads(request)
    settings = [[s["name"], s["value"]["value"]] for s in spec["settings"]]
    profile = state["settings"][state["profile"]]
    if state["profile"] == "current-object":
        value = one({"op": "config.apply-current", "profile": profile,
                     "settings": settings, "read": spec["read_names"]})
        state["result"] = {"apply_result": typed(value["applied"]),
                           "stored": [{"name": n, "value": typed(v)}
                                      for n, v in value["stored"]]}
    else:
        value = one({"op": "config.apply-legacy", "profile": profile,
                     "settings": settings})
        state["result"] = {"initializer_result": typed(value["applied"])}
    state["diagnostics"] = value["diagnostics"]


@then(parsers.parse("its typed public result is {expected}"))
def typed_result(state, expected):
    assert state["result"] == json.loads(expected)


@then(parsers.parse("its portable diagnostic outcome is {expected}"))
def diagnostic_outcome(state, expected):
    if expected in ("no diagnostic", "no request diagnostic"):
        assert state["diagnostics"] == []
    else:
        assert expected.removesuffix(" diagnostic") in state["diagnostics"], state["diagnostics"]


@when(parsers.parse("I perform typed request {request}"))
def lifecycle(state, request):
    spec = json.loads(request)
    value = one({"op": "config.lifecycle", "request": spec,
                 "profile": state["settings"][state["profile"]]})
    operation = spec["operation"]
    text = lambda v: {"type": "text", "value": v}
    if operation == "read ordered configuration collection":
        result = {"ordered_values": [text(v) for v in value["values"]],
                  "error": text(value["error"])}
    elif operation == "parse then clear error":
        result = {"initial_error": text(value["initial"]),
                  "status": typed(value["status"]),
                  "parse_error": text("present" if value["parse_error"] else ""),
                  "clear_result": typed(value["cleared"]),
                  "final_error": text(value["final"])}
    elif operation == "read value kinds":
        names = ("is_date_value", "is_duration_value", "is_recurrence_value")
        result = {kind: dict(zip(names, value[kind])) for kind in spec["value_kinds"]}
    elif operation == "derive configuration context":
        result = {"source_numeric_date_order": text(value["source"]),
                  "derived_numeric_date_order": text(value["derived"]),
                  "derived_kind": "date value" if value["derived_is_date"] else "other"}
    else:
        result = {kind + "_value": {"calendar_context_service_available": bool(value[kind])}
                  for kind in spec["value_kinds"]}
    state["result"] = result


# --- ordered sessions on one configuration context ---------------------------

PINNED = [["Defaults", "1"], ["ForceDate", "2040-02-28-10:20:30,Etc/UTC"],
          ["Language", "English"], ["DateFormat", "US"]]


@given("a configuration context with the fixed reference time 2040-02-28 10:20:30 UTC")
def session_context(state):
    state["profile_settings"] = list(PINNED)


@given(parsers.parse('the file "{name}" holds the lines:'))
def file_lines(state, name, docstring):
    state["files"][name] = docstring + "\n"


def session(state, action):
    """Replay the session and return the outcome of one further action."""
    values = one({"op": "config.session", "profile": state["profile_settings"],
                  "files": state["files"], "actions": state["actions"] + [action]})
    return values[-1]


def record(state, action):
    state["last"] = session(state, action)
    state["actions"].append(action)


@when(parsers.re(r'I set "(?P<name>[^"]*)" to "(?P<value>.*)"'))
def set_setting(state, name, value):
    record(state, ["set", name, value])


@then("the setting is accepted")
def accepted(state):
    assert state["last"]["diagnostics"] == [] and not state["last"]["failed"], state["last"]


@then(parsers.parse('the setting is rejected as "{kind}"'))
def rejected(state, kind):
    assert kind in state["last"]["diagnostics"], state["last"]


@then(parsers.parse("the reported diagnostics are {kinds}"))
def diagnostics_are(state, kinds):
    assert state["last"]["diagnostics"] == json.loads(kinds), state["last"]


@then("the configuration request fails")
def request_fails(state):
    assert state["last"]["failed"], state["last"]


@then(parsers.re(r'setting "(?P<name>[^"]*)" reads "(?P<value>.*)"'))
def setting_reads(state, name, value):
    got = session(state, ["get", name])
    assert [str(v) for v in got["values"]] == [value]


@then(parsers.parse("reading settings {names} gives {values}"))
def settings_read(state, names, values):
    got = session(state, ["get", *json.loads(names)])
    assert got["values"] == json.loads(values)


@then(parsers.parse("the list of setting names is {names}"))
def setting_names(state, names):
    assert session(state, ["names"]) == json.loads(names)


@then(parsers.re(r'parsing "(?P<text>.*?)" gives "(?P<value>[^"]*)"'))
def parses_to(state, text, value):
    assert session(state, ["parse", text]) == {"value": value}


@then(parsers.re(r'parsing "(?P<text>.*?)" is rejected'))
def parse_rejected(state, text):
    assert session(state, ["parse", text]) == {"rejected": True}


@then(parsers.re(r'formatting "(?P<date>[^"]*)" with "(?P<pattern>[^"]*)" gives "(?P<value>.*)"'))
def formats_to(state, date, pattern, value):
    assert session(state, ["format", date, pattern]) == {"text": value}


@then(parsers.re(r'the stored value of "(?P<date>[^"]*)" is "(?P<value>[^"]*)"'))
def stored_value(state, date, value):
    assert session(state, ["value", date]) == {"text": value}


@then(parsers.parse('the week number of "{date}" counted from the configured first day is {number:d}'))
def week_number(state, date, number):
    assert session(state, ["week", date]) == {"number": number}


@then(parsers.re(r'"(?P<date>[^"]*)" is (?P<no>not )?a business day'))
def business_day(state, date, no):
    assert session(state, ["is-business-day", date]) == {"answer": 0 if no else 1}


@then(parsers.re(r'"(?P<date>[^"]*)" is (?P<no>not )?inside business hours'))
def business_hours(state, date, no):
    assert session(state, ["is-business-day", date, 1]) == {"answer": 0 if no else 1}


@then(parsers.parse('the business day {offset:d} after "{date}" is "{value}"'))
def later_business_day(state, offset, date, value):
    assert session(state, ["next-business-day", date, offset]) == {"value": value}


@then(parsers.parse('the business day nearest to "{date}" is "{value}"'))
def nearest_business_day(state, date, value):
    assert session(state, ["nearest-business-day", date]) == {"value": value}


@then(parsers.parse('the holiday names on "{date}" are {names}'))
def holiday_names(state, date, names):
    assert session(state, ["holiday", date]) == {"names": json.loads(names)}


@then(parsers.parse('the event names on "{date}" are {names}'))
def event_names(state, date, names):
    assert session(state, ["events", date]) == {"names": json.loads(names)}


@then(parsers.re(r'the recurrence "(?P<rule>[^"]*)" from "(?P<start>[^"]*)" to "(?P<end>[^"]*)" lists (?P<dates>.*)'))
def recurrence_dates(state, rule, start, end, dates):
    got = session(state, ["recurrence", rule, None, start, end])
    assert got == {"values": json.loads(dates), "error": 0}


# --- older backend -----------------------------------------------------------

LEGACY_PINNED = ["ForceDate=2040-02-28-10:20:30", "TZ=Etc/UTC",
                 "Language=English", "IgnoreGlobalCnf=1", "Internal=0"]


def legacy(state, queries):
    return one({"op": "config.legacy-session", "settings": state["legacy"],
                "files": state["files"], "again": state.get("again"),
                "queries": queries})


@given("the older backend starts from the fixed reference time 2040-02-28 10:20:30 UTC")
def legacy_start(state):
    state["legacy"] = list(LEGACY_PINNED)


@given("global configuration files are not ignored")
def read_global(state):
    state["legacy"].remove("IgnoreGlobalCnf=1")


@when(parsers.re(r'I initialise the older backend with "(?P<setting>.*)"'))
def legacy_setting(state, setting):
    state["legacy"].append(setting)


@when(parsers.re(r'I initialise the older backend again with "(?P<setting>.*)"'))
def legacy_again(state, setting):
    state.setdefault("again", []).append([setting])


@then(parsers.parse('the older backend refuses to start with "{message}"'))
def legacy_refused(state, message):
    assert legacy(state, []) == {"refused": message}


@then("the older backend answers:")
def legacy_answers(state, datatable):
    rows = datatable[1:]
    value = legacy(state, [json.loads(query) for query, _ in rows])
    assert "answers" in value, value
    got = [[query, json.dumps(answer, ensure_ascii=False)]
           for (query, _), answer in zip(rows, value["answers"])]
    assert got == rows


# --- receivers, construction and the functional interface --------------------

@when(parsers.parse('I send these settings to a new {receiver}:'))
def send_to_receiver(state, receiver, datatable):
    state["receiver"] = receiver
    state["sent"] = [list(row) for row in datatable[1:]]


@then(parsers.parse("the receiver reports diagnostics {kinds} and reads {names} as {values}"))
def receiver_outcome(state, kinds, names, values):
    value = one({"op": "config.receiver", "receiver": state["receiver"],
                 "settings": state["sent"], "files": state["files"],
                 "read": json.loads(names)})
    assert value == {"diagnostics": json.loads(kinds), "values": json.loads(values)}


@when(parsers.parse("I construct a {route}"))
def construct(state, route):
    state["made"] = one({"op": "config.construct", "route": route})


@then(parsers.parse('it reads numeric date order "{order}" and its source still reads "{source}"'))
def made_order(state, order, source):
    assert (state["made"]["order"], state["made"]["source_order"]) == (order, source)


@then(parsers.parse("it has a calendar service {calendar:d} and a zone service {zones:d}"))
def made_services(state, calendar, zones):
    assert (state["made"]["has_calendar"], state["made"]["has_zones"]) == (calendar, zones)


@then(parsers.parse('it reports library version "{version}"'))
def made_version(state, version):
    assert state["made"]["version"] == version


@when(parsers.parse("the functional interface is initialised with {arguments} and parses \"{text}\""))
def functional(state, arguments, text):
    state["functional"] = one({"op": "config.functional", "files": state["files"],
                               "settings": json.loads(arguments), "text": text})


@then(parsers.parse('the functional result is "{parsed}" with failure flag {status:d} and {count:d} warnings'))
def functional_result(state, parsed, status, count):
    value = state["functional"]
    assert (value["parsed"], value["status"], value["warnings"]) == (parsed, status, count)


@then(parsers.parse('the functional interface reports version "{version}"'))
def functional_version(state, version):
    assert state["functional"]["version"] == version


# --- versions, unreadable files ----------------------------------------------

@given(parsers.parse('the file "{name}" cannot be read'))
def unreadable(state, name):
    state["files"].setdefault(":unreadable", []).append(name)


@then(parsers.parse('its version with the system zone is "{version}"'))
def version_with_zone(state, version):
    assert state["made"]["versions"] == [version]
