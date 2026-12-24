"""Steps for epoch-second conversion."""
from pytest_bdd import given, parsers, then, when

from steps.calendar_common import *  # noqa: F401,F403
from steps.calendar_common import PROFILES, civil, fields, one, value

FAMILY = "epoch"


@given('English input, time zone "Etc/UTC", and reference clock "2040-02-28 10:20:30"')
@given("numeric dates use month then day, with midnight for omitted time")
@given("weeks start on Monday and week one contains January 4")
@given("working days are Monday through Friday from 09:00 through 17:00 with no holidays or events")
def fixed_context():
    pass


@given(parsers.parse('epoch profile "{profile}" and request kind "{kind}"'))
def profile_kind(state, profile, kind):
    state.update(profile=profile, kind=kind)


def stored(actions):
    result = one(FAMILY, {"op": "epoch.stored", "actions": actions})
    assert result["completed"], result
    return result["value"]


@when(parsers.parse('I request epoch seconds for "{date_time}" in "{zone}"'))
def seconds_for(state, date_time, zone):
    f = fields(date_time)
    profile, kind = state["profile"], state["kind"]
    if kind == "stored instant":
        state["value"] = stored([["parse", f"{date_time} {zone}"], ["epoch"]])[-1]
        return
    function = "epoch-seconds-utc" if kind == "UTC civil fields" else "epoch-seconds"
    if PROFILES[profile] == "service":
        state["value"] = value(FAMILY, function, profile, [f])
    else:
        state["value"] = value(FAMILY, function, profile, [f[1], f[2], f[0], *f[3:]])


@then(parsers.parse("the exact integer result is {seconds:d}"))
def seconds_are(state, seconds):
    assert float(state["value"]) == seconds


@when(parsers.parse("I request UTC civil fields from epoch seconds {seconds:d}"))
def fields_from(state, seconds):
    state["value"] = value(FAMILY, "epoch-seconds", "calendar-service", [seconds])


@then(parsers.parse('the resulting civil date-time is "{date_time}"'))
def civil_is(state, date_time):
    assert civil(state["value"]) == date_time


@given(parsers.parse('a stored date-time "{date_time}" in "{zone}"'))
def stored_date(state, date_time, zone):
    state["initial"] = f"{date_time} {zone}"


@when(parsers.parse("I replace its instant with epoch seconds {seconds:d}"))
def replace(state, seconds):
    state["got"] = stored([["parse", state["initial"]], ["set-epoch", seconds],
                           ["error"], ["wall"], ["zone"]])


@then(parsers.parse("replacement reports success status {status:d} with an empty error"))
def replaced(state, status):
    assert int(state["got"][1]) == status
    assert state["got"][2] == ""


@then(parsers.parse('the stored date-time is "{date_time}" in "{zone}"'))
def stored_is(state, date_time, zone):
    assert civil(state["got"][3]) == date_time
    assert state["got"][4] == zone


@when("I request epoch seconds from a date that was never set")
def unset_seconds(state):
    (state["value"],) = stored([["epoch"]])


@then("no epoch value is returned")
def no_epoch(state):
    assert state["value"] is None


@then(parsers.parse("replacement reports failure status {status:d} with an empty error"))
def replace_failed(state, status):
    replaced(state, status)
