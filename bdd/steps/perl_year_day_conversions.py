"""Perl-only steps: native year-day carriers, warnings and setup returns."""
from pytest_bdd import given, parsers, then, when

from steps.calendar_common import *  # noqa: F401,F403
from steps.calendar_common import loads
from steps.perl_calendar_common import PROFILES, bare, native
from support import adapter


@given("each row runs in a fresh process and temporary directory")
@given('the environment is exactly PATH "/usr/bin:/bin", TZ "Etc/UTC", LANG "C.UTF-8", '
       'LC_ALL "C.UTF-8", and the pinned PERL5LIB')
@given("every listed conversion call completes without an exception or captured stdout")
@given("every probe process has empty process stderr")
def context_note():
    pass


def arguments(text):
    return [a.get("value") for a in loads(text)]


def record(profile):
    (result,) = adapter.run("perl-calendar", [
        {"op": "native.setup-record", "profile": PROFILES[profile]}])
    assert result["completed"], result
    return result["value"]


@then("the setup records are:")
def setup_records(datatable):
    header, *rows = datatable
    for row in rows:
        want = dict(zip(header, row))
        got = record(want["profile"])
        kinds = {"undefined": "undefined", "defined empty text": "scalar"}
        assert got["configuration_type"] == kinds[want["configuration result"]]
        assert got["configuration"] in (None, "")
        assert got["version"] == want["version"]
        assert len(got["load_warnings"]) == int(want["module-load warnings"])
        if want["constructor result"] != "not requested":
            assert got["constructor"] == want["constructor result"]
            assert got["service"] == want["service result"]
            assert " and ".join(got["zone"]) == want["zone metadata"]


@given(parsers.re(r"the exact native argument specification (?P<spec>\[.*\]) "
                  r"under short-year setting (?P<setting>.+)"))
def specification(state, spec, setting):
    state.update(args=arguments(spec),
                 setting=None if setting == "pinned default" else setting)


@when(parsers.parse('profile "{profile}" invokes public callable "{function}" once in scalar '
                    'context and once in list context'))
def invoke(state, profile, function):
    state["got"] = native(profile, function, state["args"], short_year=state["setting"])


@given(parsers.re(r'profile "(?P<profile>[^"]+)" calls "(?P<function>[^"]+)" with native '
                  r"arguments (?P<spec>\[.*\])"))
def direct(state, profile, function, spec):
    state["got"] = native(profile, function, arguments(spec))


def carrier(got, text):
    assert got["completed"], got
    if text == "undefined":
        assert got["type"] == "undefined", got
        return
    kind, _, value = text.rpartition(" ")
    if kind == "array reference":
        assert got["type"] == "ARRAY", got
    elif kind == "scalar":
        assert got["type"] == "scalar", got
    assert got["return"] == loads(value), got


@then(parsers.re(r"the (?P<context>scalar|list) carrier is (?P<text>.+)"))
def carrier_is(state, context, text):
    carrier(state["got"][context], text)


@then(parsers.parse("the two calls emit {scalar:d} and {listed:d} operation warnings respectively"))
def two_counts(state, scalar, listed):
    assert len(state["got"]["scalar"]["warnings"]) == scalar
    assert len(state["got"]["list"]["warnings"]) == listed


@then(parsers.parse('the public error observer state is "{observer}"'))
def observer_state(state, observer):
    for context in ("scalar", "list"):
        got = state["got"][context]
        if observer == "empty before/after":
            assert (got["error_before"], got["error_after"]) == ("", "")
        else:
            assert observer == "no observer" and "error_after" not in got


@then(parsers.parse("each call emits exactly {count:d} warnings"))
def each_count(state, count):
    two_counts(state, count, count)


@then(parsers.parse('its first warning begins with "{text}"'))
def first_warning(state, text):
    for context in ("scalar", "list"):
        assert bare(state["got"][context]["warnings"][0]).startswith(text)


@then(parsers.parse('the sole module-load warning is exactly "{text}"'))
def module_warning(text):
    (warning,) = record("legacy functional")["load_warnings"]
    # The "(eval N) line 1" suffix depends on the caller, so only the message is compared.
    assert bare(warning) == bare(text)
