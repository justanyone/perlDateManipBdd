"""Steps for zone conversion, holidays, working days and events."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "zones-business"


@pytest.fixture
def cal():
    return {"profile": "current-value", "calendars": {}, "settings": []}


def run(cal, *actions):
    profile = cal["profile"]
    calendar = cal["calendars"]["legacy" if profile == "legacy-text" else "current"]
    (result,) = adapter.run(FAMILY, [{
        "op": "calendar.session", "interface": profile, "settings": cal["settings"],
        "holidays": calendar["holidays"], "events": calendar["events"],
        "actions": list(actions)}])
    assert result["completed"], result
    assert not any("interrupted" in r for r in result["value"]), result
    return [r["value"] for r in result["value"]]


def one(cal, do, **arguments):
    return run(cal, {"do": do, **arguments})[0]


@given(parsers.re(r"the (?P<calendar>\w+) calendar has these (?P<kind>holidays|events):"))
def calendar_rows(cal, calendar, kind, datatable):
    cal["calendars"].setdefault(calendar, {})[kind] = datatable[1:]


@given(parsers.parse('the calendar profile "{profile}"'))
def profile_is(cal, profile):
    cal["profile"] = profile


@given("these calendar settings:")
def settings(cal, datatable):
    cal["settings"] = datatable[1:]


@when(parsers.parse('I convert civil time "{at}" from "{source}" to "{target}"'))
def convert(cal, at, source, target):
    if cal["profile"] == "current-value":
        cal["converted"] = one(cal, "convert", at=at, **{"from": source, "to": target})["result"]
    else:
        cal["converted"] = one(cal, "convert-text", at=at, **{"from": source, "to": target})


@then(parsers.parse('the conversion result is "{result}"'))
def converted(cal, result):
    assert cal["converted"] == result


NEW_YORK_TO_UTC = {"do": "convert", "from": "America/New_York", "to": "Etc/UTC"}


@when(parsers.parse('I convert the New York civil time "{at}" to UTC with each daylight choice'))
def both_choices(cal, at):
    cal["standard"], cal["daylight"] = run(
        cal, {**NEW_YORK_TO_UTC, "at": at, "dst": 0}, {**NEW_YORK_TO_UTC, "at": at, "dst": 1})


@then(parsers.parse('the daylight interpretation is "{result}"'))
def daylight(cal, result):
    assert cal["daylight"]["result"] == result


@then(parsers.parse('the standard interpretation is "{result}"'))
def standard(cal, result):
    assert cal["standard"]["result"] == result


@when(parsers.parse('I convert the New York civil time "{at}" to UTC'))
def to_utc(cal, at):
    cal["reply"] = run(cal, {**NEW_YORK_TO_UTC, "at": at, "dst": 0})[0]


@then(parsers.parse("the conversion reports invalid civil time code {code:d}"))
def invalid_civil(cal, code):
    assert cal["reply"] == {"status": code}


@given(parsers.parse('a stored UTC civil time "{at}"'))
def stored(cal, at):
    cal["at"] = at


@when(parsers.parse('I change its zone to "{zone}"'))
def change_zone(cal, zone):
    cal["change"] = one(cal, "change-zone", at=cal["at"], to=zone)


@then(parsers.parse('the stored civil time is "{at}"'))
def stored_is(cal, at):
    assert all(value == at for value in cal["stored"]) if "stored" in cal \
        else cal["change"]["result"] == at


@then(parsers.parse("the change status is {status:d} with no stored error"))
def change_status(cal, status):
    assert (cal["change"]["status"], cal["change"]["error"]) == (status, "")


@when(parsers.parse('I apply the zone-preference request "{request}"'))
def preference(cal, request):
    if request.startswith("select the first matching zone"):
        cal["preference"] = one(cal, "resolve", name="EDT")
    elif request.startswith("add and then remove"):
        _, defined, _, removed = run(
            cal, {"do": "alias", "name": "office-central", "zone": "America/Chicago"},
            {"do": "resolve", "name": "office-central"},
            {"do": "alias", "name": "office-central", "zone": "reset"},
            {"do": "resolve", "name": "office-central"})
        assert removed is None
        cal["preference"] = f"{defined} while defined; no match after removal"
    elif request.endswith("reject UTC as an EDT zone"):
        good, bad = run(cal, {"do": "abbrev-preference", "name": "EDT", "zone": "America/New_York"},
                        {"do": "abbrev-preference", "name": "EDT", "zone": "Etc/UTC"})
        assert good == []
        cal["preference"] = f"success; then code {bad[0]} with {bad[1]}"
    else:
        assert request == "prefer America/New_York for -0500, then use +99:00"
        good, bad = run(cal, {"do": "offset-preference", "name": "-0500", "zone": "America/New_York"},
                        {"do": "offset-preference", "name": "+99:00", "zone": "America/New_York"})
        assert good == [0]
        cal["preference"] = f"success; then code {bad[0]}"


@then(parsers.parse('the observable zone-preference result is "{result}"'))
def preference_is(cal, result):
    assert cal["preference"] == result


@when(parsers.parse('I request the "{zone}" period at "{gap}" and both daylight and standard '
                    'interpretations of "{overlap}"'))
def periods(cal, zone, gap, overlap):
    cal["gap"], cal["daylight"], cal["standard"] = run(
        cal, *({"do": "period", "zone": zone, "at": at, "dst": dst}
               for at, dst in ((gap, 0), (overlap, 1), (overlap, 0))))


@then("the gap has no period")
def no_gap(cal):
    assert cal["gap"] is None


@then(parsers.re(r"the (?P<kind>daylight|standard) interpretation is (?P<abbreviation>[A-Z]+) "
                 r"at UTC(?P<offset>[-+]\d\d:\d\d)"))
def interpretation(cal, kind, abbreviation, offset):
    assert (cal[kind]["abbreviation"], cal[kind]["offset"]) == (abbreviation, offset + ":00")


@when("I discover and then rediscover the current profile zone")
def discover(cal):
    cal["zones"] = run(cal, {"do": "current-zone"}, {"do": "current-zone", "rediscover": 1})


@then(parsers.parse('both results are "{zone}"'))
def both(cal, zone):
    assert cal["zones"] == [zone, zone]


@when(parsers.parse('I convert "{at}" from "{source}" to "{target}" in the legacy compatibility profile'))
def legacy_convert(cal, at, source, target):
    cal["converted"] = one(cal, "convert-text", at=at, **{"from": source, "to": target})


@then(parsers.parse('the profile result is "{result}"'))
def profile_result(cal, result):
    assert cal["converted"] == result


@when(parsers.parse('I convert "{at}" from "{source}" to "{target}"'))
def convert_code(cal, at, source, target):
    cal["codes"] = [one(cal, "convert", at=at, **{"from": source, "to": target})["status"]]


@when(parsers.parse('independently request conversion to UTC with source "{source}", '
                    'standard-time preference {dst:d}, and extra argument "{extra}"'))
def extra_argument(cal, source, dst, extra):
    reply = one(cal, "convert-wrapper", wrapper="to-utc", at="2040-03-10 12:00:00",
                arguments=[source, dst, extra])
    cal["codes"].append(reply["status"])


@then(parsers.parse("the reported codes are {first:d} and {second:d}"))
def codes(cal, first, second):
    assert cal["codes"] == [first, second]


WRAPPERS = {
    "from UTC to Asia/Kathmandu": ("from-utc", "Asia/Kathmandu"),
    "from Asia/Kathmandu to the fixed local zone": ("to-local", "Asia/Kathmandu"),
    "from the fixed local zone to Asia/Kathmandu": ("from-local", "Asia/Kathmandu"),
}


@when(parsers.parse('I make the fixed-zone conversion request "{request}" for civil time "{at}"'))
def wrapper(cal, request, at):
    name, zone = WRAPPERS[request]
    cal["reply"] = one(cal, "convert-wrapper", wrapper=name, at=at, arguments=[zone])


@then(parsers.parse('the result is "{result}" with offset "{offset}"'))
def with_offset(cal, result, offset):
    assert (cal["reply"]["status"], cal["reply"]["result"], cal["reply"]["offset"]) == \
        (0, result, offset + ":00")


@when("I use the environment-zone discovery method and rediscover the current zone")
def environment_method(cal):
    _, cal["zone"] = run(cal, {"do": "discovery", "methods": ["env", "zone", "TZ"]},
                         {"do": "current-zone", "rediscover": 1})


@then(parsers.parse('the current zone is "{zone}"'))
def current_is(cal, zone):
    assert cal["zone"] == zone


@when(parsers.parse('I separately list period starts in {year:d} for "{first}" and "{second}"'))
def starts(cal, year, first, second):
    cal["starts"] = run(cal, *({"do": "period-starts", "zone": zone, "year": year}
                               for zone in (first, second)))


@then("New York's ordered period starts are:")
def new_york(cal, datatable):
    assert cal["starts"][0] == datatable[1:]


@then("Asia/Kathmandu has no period starts")
def kathmandu(cal):
    assert cal["starts"][1] == []


@when("I add office-central for America/Chicago, reject broken-office for an unknown zone, "
      "and reset all custom aliases")
def reset_aliases(cal):
    cal["aliases"] = run(
        cal, {"do": "alias", "name": "office-central", "zone": "America/Chicago"},
        {"do": "alias", "name": "broken-office", "zone": "No/Such_Zone"},
        {"do": "alias", "name": "reset", "zone": "ignored"},
        {"do": "resolve", "name": "office-central"})


@then(parsers.parse("the add status is {status:d}"))
def add_status(cal, status):
    assert cal["aliases"][0] == status


@then(parsers.parse("the invalid-target status is {status:d}"))
def invalid_status(cal, status):
    assert cal["aliases"][1] == status


@then("office-central has no match after the reset")
def gone(cal):
    assert cal["aliases"][3] is None


@when(parsers.parse('I inspect the business calendar at "{at}"'))
def inspect(cal, at):
    cal["holiday"], cal["working"] = run(
        cal, {"do": "holiday", "at": at}, {"do": "working", "at": at, "check_time": 1})


@then(parsers.parse('the labels are "{labels}"'))
def labels_are(cal, labels):
    assert cal["holiday"]["labels"] == labels.split(", ")


@then(parsers.parse("the time-checked working-day result is {working:d}"))
def working_is(cal, working):
    assert cal["working"]["working"] == working


@when(parsers.re(r'I inspect the times on Monday "(?P<day>[\d-]+)": (?P<times>.*) '
                 r"with time checking enabled"))
def inspect_times(cal, day, times):
    times = [t.removeprefix("and ") for t in times.split(", ")]
    cal["results"] = run(cal, *({"do": "working", "at": f"{day} {t}", "check_time": 1}
                                for t in times))


@then(parsers.parse("their working-time results are {answers}"))
def answers(cal, answers):
    expected = [{"yes": 1, "no": 0}[a.removeprefix("and ")] for a in answers.split(", ")]
    assert [r["working"] for r in cal["results"]] == expected


@when(parsers.parse('I apply zero-offset next and previous time-checked operations to "{at}"'))
def next_previous(cal, at):
    cal["stored"] = run(cal, *({"do": do, "at": at, "offset": 0, "check_time": 1}
                               for do in ("next", "previous")))


@then(parsers.parse('each stored civil time is "{at}"'))
def each_stored(cal, at):
    assert cal["stored"] == [at, at]


@then(parsers.parse('a one-day previous operation from "{start}" stores "{at}"'))
def one_previous(cal, start, at):
    assert one(cal, "previous", at=start, offset=1, check_time=0) == at


@when(parsers.parse('I apply either nearest-day preference to "{at}"'))
def nearest_both(cal, at):
    cal["stored"] = run(cal, *({"do": "nearest", "at": at, "later": later} for later in (0, 1)))


@when(parsers.parse("I list holidays for {year:d}"))
def list_year(cal, year):
    cal["listed"] = one(cal, "list-holidays", arguments=[year])


@then(parsers.re(r"the midnight dates are (?P<dates>.*)"))
def midnight(cal, dates):
    expected = [d.strip('"') + " 00:00:00" for d in dates.replace("and ", "").split(", ")]
    assert [row["date"] for row in cal["listed"]] == expected


@when(parsers.parse('I check the invalid text "{text}" as a working date'))
def invalid_working(cal, text):
    cal["invalid"] = one(cal, "working", at=text, check_time=1)


@then(parsers.parse("parsing reports status {status:d} and the working-date result is absent"))
def absent(cal, status):
    assert (cal["invalid"]["parse_status"], cal["invalid"]["working"]) == (status, None)


@then("an error is stored")
def error_stored(cal):
    assert cal["invalid"]["error"] != ""


@when(parsers.parse('I move "{at}" by zero time-checked working days'))
def move_zero(cal, at):
    cal["stored"] = [one(cal, "next", at=at, offset=0, check_time=1)]


@when(parsers.parse('I request events active at "{at}"'))
def events_at(cal, at):
    cal["events"] = one(cal, "events", at=at, span="instant", changes=False)


@then("the ordered event records are:")
def records(cal, datatable):
    assert cal["events"] == datatable[1:]


@when(parsers.parse('I request timestamped event-state changes for the whole day "{day}"'))
def day_changes(cal, day):
    cal["events"] = one(cal, "events", at=day, span="day", changes=True)


@when(parsers.parse('I request timestamped event-state changes from "{start}" through "{end}"'))
def range_changes(cal, start, end):
    cal["events"] = one(cal, "events", at=start, end=end, span="interval", changes=True)


@then("the ordered changes are:")
def changes(cal, datatable):
    expected = [[when_, names.split(", ") if names else []] for when_, names in datatable[1:]]
    assert cal["events"] == expected


@when(parsers.parse('I read the holiday label at "{at}", erase all holiday state, and read again'))
def erase(cal, at):
    cal["before"], _, cal["holiday"], cal["working"] = run(
        cal, {"do": "holiday", "at": at}, {"do": "erase-holidays"},
        {"do": "holiday", "at": at}, {"do": "working", "at": at, "check_time": 1})


@then(parsers.parse('its label is "{label}"'))
def label_was(cal, label):
    assert cal["before"]["first"] == label


@then("after the erase the holiday label is absent")
def label_absent(cal):
    assert cal["holiday"]["first"] is None


@then(parsers.parse("after the erase the time-checked working-day result is {working:d}"))
def working_after(cal, working):
    assert cal["working"]["working"] == working


# ---- literal action tables (edge cases)

@given(parsers.re(r"these (?P<kind>holidays|events):"))
def scenario_rows(cal, kind, datatable):
    cal["calendars"].setdefault("current", {"holidays": [], "events": []})
    cal["calendars"].setdefault("legacy", {"holidays": [], "events": []})
    for calendar in ("current", "legacy"):
        cal["calendars"][calendar][kind] = datatable[1:]


def outcome(reply):
    """Only the presence of an error is part of the contract."""
    if "interrupted" in reply:
        return {"interrupted": True}
    value = reply["value"]
    if isinstance(value, dict) and "error" in value:
        value = {**value, "error": "present" if value["error"] else ""}
    return {"value": value}


@when("I perform these calendar actions:")
def table_actions(cal, datatable):
    rows = datatable[1:]
    profile = cal["profile"]
    calendar = cal["calendars"]["legacy" if profile == "legacy-text" else "current"]
    (result,) = adapter.run(FAMILY, [{
        "op": "calendar.session", "interface": profile, "settings": cal["settings"],
        "holidays": calendar["holidays"], "events": calendar["events"],
        "actions": [json.loads(action) for action, _ in rows]}])
    assert result["completed"], result
    cal["outcomes"] = [outcome(r) for r in result["value"]]
    cal["expected"] = [json.loads(expected) for _, expected in rows]


@then("every calendar action has its listed outcome")
def listed_outcomes(cal):
    assert len(cal["outcomes"]) == len(cal["expected"])
    for index, (got, expected) in enumerate(zip(cal["outcomes"], cal["expected"])):
        assert got == expected, index
