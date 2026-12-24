"""Steps for the general calendar, position and validation features."""
from pytest_bdd import given, parsers, then, when

from steps.calendar_common import *  # noqa: F401,F403
from steps.calendar_common import PROFILES, civil, fields, number, value, ymd

FAMILY = "calendar"
WEEKDAYS = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]


def ask(function, args, profile="calendar-service", **extra):
    return value(FAMILY, function, profile, args, **extra)


@given("the calendar follows the proleptic Gregorian rules")
@given("all supplied years are complete years without century inference")
@given('English input, time zone "Etc/UTC", and reference clock "2040-02-28 10:20:30"')
@given("numeric dates use month then day, with midnight for omitted time")
@given("weeks start on Monday and week one contains January 4")
@given("working days are Monday through Friday from 09:00 through 17:00 with no holidays or events")
@given("validation uses the supplied civil fields without timezone conversion")
def fixed_context():
    pass


@when(parsers.parse("I ask whether year {year:d} is a leap year"))
def leap(state, year):
    state["value"] = {0: "no", 1: "yes"}[int(ask("leap-year", [year]))]


@then(parsers.parse('the answer is "{answer}"'))
def answer(state, answer):
    assert state["value"] == answer


@when(parsers.parse("I count the calendar days in year {year:d}"))
def year_days(state, year):
    state["value"] = ask("days-in-year", [year])


@when(parsers.parse("I count the calendar days in month {month:d} of year {year:d}"))
def month_days(state, month, year):
    state["value"] = ask("days-in-month", [year, month])


@then(parsers.parse("the count is {count:d}"))
def count_is(state, count):
    assert int(state["value"]) == count


@when(parsers.parse('I ask for the weekday of civil date "{date}"'))
def weekday(state, date):
    state["value"] = WEEKDAYS[int(ask("weekday", [ymd(date)])) - 1]


@then(parsers.parse('the weekday is "{weekday}"'))
def weekday_is(state, weekday):
    assert state["value"] == weekday


@when(parsers.parse("I list the month lengths for year {year:d}"))
def month_list(state, year):
    state["value"] = ask("days-in-month", [year, 0], context="list")


@then("the ordered month lengths are:")
def month_list_is(state, datatable):
    assert state["value"] == [int(row[1]) for row in datatable[1:]]
    assert [int(row[0]) for row in datatable[1:]] == list(range(1, 13))


@given(parsers.parse('calendar-query profile "{profile}"'))
@given(parsers.parse('ordinal-conversion profile "{profile}"'))
def profile_is(state, profile):
    state["profile"] = profile


@when(parsers.parse('I request the ordinal day of "{date_time}"'))
def ordinal(state, date_time):
    f = fields(date_time)
    profile = state.get("profile", "calendar-service")
    if PROFILES[profile] == "service":
        state["value"] = ask("day-of-year", [f], profile)
    else:
        state["value"] = ask("day-of-year", [f[1], f[2], f[0]], profile)


@when(parsers.parse('I request the ordinal day of "{date_time}" through the calendar service'))
def ordinal_service(state, date_time):
    state["value"] = ask("day-of-year", [fields(date_time)])


@then(parsers.parse("the result is {expected:g}"))
def result_is(state, expected):
    assert number(state["value"]) == expected


@when(parsers.parse('I request occurrence {occurrence:d} of "{weekday}" in "{scope}"'))
def occurrence(state, occurrence, weekday, scope):
    year, month = scope.split("-")
    args = [int(year), occurrence, WEEKDAYS.index(weekday) + 1]
    if month != "None":
        args.append(int(month))
    got = ask("nth-weekday", args)
    state["value"] = "absent" if got is None else civil(got)


@then(parsers.parse('the selected civil date is "{result}"'))
def selected(state, result):
    assert state["value"] == result


@then('"absent" means no matching civil date was returned')
@then('"absent" means the result contains date fields only')
def absent_note():
    pass


@when(parsers.parse("I request civil fields for year {year:d} and ordinal day {ordinal}"))
def inverse(state, year, ordinal):
    day = number(ordinal)
    got = ask("date-of-ordinal", [year, day], state["profile"],
              context=None if PROFILES[state["profile"]] == "service" else "list")
    state["value"] = [number(v) for v in got]


@then(parsers.parse('the civil date is "{date}"'))
def civil_date(state, date):
    assert civil(state["value"][:3]) == date


@then(parsers.parse('the returned clock is "{clock}"'))
def clock_is(state, clock):
    rest = state["value"][3:]
    assert ("absent" if not rest else "%02d:%02d:%02d" % tuple(rest)) == clock


@when(parsers.parse("I request the start of week-year {year:d} through the calendar service"))
def week_start(state, year):
    state["value"] = [int(v) for v in ask("week-year-start", [year])]


@when(parsers.parse("I request the number of weeks in week-year {year:d} through the calendar service"))
def week_count(state, year):
    state["value"] = ask("weeks-in-year", [year])


@given("the civil fields are:")
@given("the clock fields are:")
def given_fields(state, datatable):
    state["fields"] = [number(v) if v else v for v in datatable[1]]


def valid(function, args):
    return {0: "no", 1: "yes"}[int(ask(function, [args]))]


@when("I validate the complete civil date and clock")
def validate_date(state):
    state["value"] = valid("validate-date", state["fields"])


@when("I validate the whole-second clock fields")
def validate_time(state):
    state["value"] = valid("validate-time", state["fields"])
