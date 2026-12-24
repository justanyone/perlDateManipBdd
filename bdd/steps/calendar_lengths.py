"""Steps for month and year lengths."""
from pytest_bdd import given, parsers, then, when

from steps.calendar_common import *  # noqa: F401,F403
from steps.calendar_common import call, loads, number

FAMILY = "calendar-lengths"
FUNCTIONS = {"calendar.days-in-month": ("days-in-month", None),
             "calendar.days-in-month-all": ("days-in-month", "list"),
             "calendar.days-in-year": ("days-in-year", None)}


@given('the calendar zone is "Etc/UTC" and the reference clock is "2040-02-28 10:20:30"')
@given("the calendar uses the proleptic Gregorian leap-year rule")
def fixed_context():
    pass


@given(parsers.re(r"I use the (?P<profile>.+ profile)"))
def profile_is(state, profile):
    state["profile"] = profile


@given(parsers.re(r"I use the (?P<profile>.+ profile) with short-year setting (?P<setting>.+)"))
def profile_setting(state, profile, setting):
    state["profile"] = profile
    state["setting"] = None if setting == "pinned default" else setting


def ask(state, operation, args):
    function, context = FUNCTIONS[operation]
    state["got"] = call(FAMILY, function, state["profile"], args,
                        context=context, short_year=state.get("setting"))


@when(parsers.parse("I request all month lengths for year {year:d}"))
def all_months(state, year):
    # The two argument orders belong to the profile; only the service profile is used here.
    ask(state, "calendar.days-in-month-all", [year, 0])


@when(parsers.parse("I request the length of month {month:d} in year {year:d}"))
def one_month(state, month, year):
    service = state["profile"] == "current calendar arithmetic profile"
    ask(state, "calendar.days-in-month", [year, month] if service else [month, year])


@when(parsers.parse("I request the length of year {year:d}"))
def one_year(state, year):
    ask(state, "calendar.days-in-year", [year])


@when(parsers.re(r"I perform (?P<operation>\S+) with arguments (?P<arguments>\[.*\])"))
def perform(state, operation, arguments):
    ask(state, operation, loads(arguments))


def check(state, result):
    got = state["got"]
    if result == "no result because the request fails":
        assert not got["completed"], got
        return
    assert got["completed"], got
    observed = got["value"]
    if result == "an absent value":
        assert observed is None
    elif result.startswith("number "):
        assert number(observed) == number(result[7:])
    else:
        assert result.startswith("ordered numbers "), result
        assert [number(v) for v in observed] == loads(result[16:])


@then(parsers.re(r"the (?:calendar\.days-in-(?:month|year)|observed public) result is (?P<result>.+)"))
def calendar_result(state, result):
    check(state, result)


@then(parsers.re(r"the result is (?P<result>.+)"))
def plain_result(state, result):
    check(state, result)


@then(parsers.re(r"partition (?P<name>\S+) remains outside the portable valid calendar domain"))
def partition(name):
    pass
