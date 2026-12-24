"""Perl-only steps: day-of-month ordinal argument and return carriers."""
from pytest_bdd import given, parsers, then, when

from steps.calendar_common import *  # noqa: F401,F403
from steps.calendar_common import loads
from steps.perl_calendar_common import bare, native
from support import adapter


@given("the current facade uses ASCII encoding and the legacy facade uses its built-in text mode")
@given('its zone is "Etc/UTC" and its reference clock is "2040-02-28 10:20:30"')
@given("its date order is US")
def fixed_context():
    pass


@given(parsers.parse("the {profile} ordinal facade is configured in English"))
def facade(state, profile):
    state["profile"] = profile


def ordinal(state, arguments):
    state["got"] = native(state["profile"], "Date_DaySuffix", loads(arguments),
                          language="English")


@when(parsers.re(r"Perl calls it with arguments (?P<arguments>\[.*\]) in separate scalar and "
                 r"list contexts"))
def call_it(state, arguments):
    ordinal(state, arguments)


@when(parsers.re(r"binding case \S+ requests ordinal text with arguments (?P<arguments>\[.*\]) "
                 r"in separate scalar and list contexts"))
def call_case(state, arguments):
    ordinal(state, arguments)


@then(parsers.re(r"its scalar-context result is (?P<literal>.+)"))
def scalar_result(state, literal):
    got = state["got"]["scalar"]
    assert got["completed"], got
    assert got["return"] == (None if literal == "an absent value" else literal[6:-1])


@then("list context contains exactly one item with the same native value")
def list_same(state):
    got = state["got"]
    assert got["list"]["count"] == 1
    assert got["list"]["return"] == [got["scalar"]["return"]]


@then(parsers.parse("the scalar and list calls each produce {diagnostic}"))
def diagnostics(state, diagnostic):
    marker = {"no warning": None, "one uninitialized-value warning": "uninitialized value",
              "one nonnumeric-value warning": "isn't numeric"}[diagnostic]
    for context in ("scalar", "list"):
        warnings = state["got"][context]["warnings"]
        assert len(warnings) == (0 if marker is None else 1), warnings
        assert all(marker in w for w in warnings), warnings


@then("the scalar result is undefined")
def undefined(state):
    assert state["got"]["scalar"]["type"] == "undefined"


@then("the list result is exactly one undefined item")
def one_undefined(state):
    assert state["got"]["list"]["return"] == [None] and state["got"]["list"]["count"] == 1


@then("neither call raises an exception or emits a warning")
def quiet(state):
    for context in ("scalar", "list"):
        assert state["got"][context]["completed"] and not state["got"][context]["warnings"]


@then("no documented facade error observer is available")
def no_observer(state):
    assert "error_after" not in state["got"]["scalar"]


@given(parsers.parse('the stable setup case ID is "{case}"'))
def setup_case(state, case):
    state["case"] = case


@given(parsers.parse("the selected legacy language is {language}"))
def language_is(state, language):
    state["language"] = language


@when("the exact legacy fixture is configured")
def configure(state):
    (state["got"],) = adapter.run("perl-calendar", [
        {"op": "native.call", "profile": "legacy", "language": state["language"]}])


@then("configuration raises an undefined-array-reference exception")
def setup_fails(state):
    assert not state["got"]["completed"], state["got"]
    assert bare(state["got"]["error"]).startswith(
        "Can't use an undefined value as an ARRAY reference"), state["got"]["error"]


@then("no date.localized-day-ordinal request is made")
def no_request(state):
    assert state["got"].get("value") is None
