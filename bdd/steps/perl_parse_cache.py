"""Perl diagnostics of a converted read after a failed complete parse."""
import pytest
from pytest_bdd import given, parsers, then, when

BAD = "2040-02-30 16:05:09 America/New_York"
GOOD = "2040-03-02 09:10:11 America/New_York"
NATIVE = {'value("local") in scalar context': "local",
          'value("gmt") in scalar context': "utc"}


def rows(datatable):
    header = datatable[0]
    return [dict(zip(header, row)) for row in datatable[1:]]


@given(parsers.parse('the pinned Date-Manip 7.00 Perl binding with tzdata "{release}" installed'))
def binding(release):
    assert release == "tzdata2026c"


@given("the English ASCII US-order reference profile with default time midnight")
def profile(session):
    session.config.update(date_order="month-day", default_time="midnight")


@given(parsers.re(r'the fixed clock and local zone "(?P<clock>[0-9-]+ [0-9:]+) (?P<zone>\S+)"'))
def clock(session, clock, zone):
    session.config.update(clock=clock, zone=zone)


@given(parsers.parse('a fresh receiver parsed as "{text}"'))
def receiver(session, text):
    session.add("new", on="r")
    assert session.run("parse", on="r", text=text)["ret"] == 0


def failed_then_read(session, zone):
    """Fail a parse, clear, read one converted value, then recover."""
    start = len(session.actions)
    session.add("parse", on="r", text=BAD)
    session.add("clear-error", on="r")
    session.add("read", on="r", zone=zone)
    session.add("parse", on="r", text=GOOD)
    session.add("read", on="r", zone=zone)
    failed, _, read, parsed, recovered = session.records()[start:]
    assert failed["ret"] == 1
    return {"read": read, "parsed": parsed, "recovered": recovered}


@given(parsers.parse('complete parsing of "{text}" returned numeric {status:d}'))
def failed(session, text, status):
    assert text == BAD
    assert session.run("parse", on="r", text=text)["ret"] == status


@given(parsers.parse('its error "{error}" was cleared'))
def cleared(session, error):
    assert session.run("error", on="r")["raw_error_before"] == error
    session.run("clear-error", on="r")


@when("each native value request is evaluated in scalar context")
@when("each mapped native value request is evaluated after the failed parse error is cleared")
def evaluate(session, state):
    state["outcomes"] = {zone: failed_then_read(session, zone) for zone in ("local", "utc")}


@then("each caught call is interrupted with no returned value and empty error before and after")
def interrupted(state):
    for outcome in state["outcomes"].values():
        read = outcome["read"]
        assert "exception" in read and read.get("ret") is None
        assert (read["raw_error_before"], read["raw_error_after"]) == ("", "")


@then(parsers.parse('each exception begins "{prefix}"'))
def exception_begins(state, prefix):
    for outcome in state["outcomes"].values():
        assert outcome["read"]["exception"].startswith(prefix)


@then("a later successful complete parse and converted scalar read both succeed")
def recovers(state):
    for outcome in state["outcomes"].values():
        assert outcome["parsed"]["ret"] == 0
        assert outcome["recovered"]["ret"]


@then("the exact binding outcomes are:")
def binding_outcomes(state, datatable):
    for row in rows(datatable):
        outcome = state["outcomes"][NATIVE[row["native value request"]]]
        assert outcome["read"]["exception"].startswith(row["exception prefix"])
        compact = outcome["recovered"]["ret"].replace("-", "").replace(" ", "")
        assert compact == row["recovery result"]


@then("exactly eight warnings are emitted in the stated order")
def eight(state):
    for outcome in state["outcomes"].values():
        assert len(outcome["read"]["warnings"]) == 8, outcome["read"]["warnings"]


@then("the exact warning outcomes are:")
def warning_outcomes(state, datatable):
    for row in rows(datatable):
        zone = "local" if row["binding case"].endswith("LOCAL") else "utc"
        warnings = state["outcomes"][zone]["read"]["warnings"]
        prefixes = row["ordered warning prefixes"].split("; ")
        assert len(warnings) == int(row["warning count"]) == len(prefixes)
        for warning, prefix in zip(warnings, prefixes):
            assert warning.startswith(prefix), (warning, prefix)
