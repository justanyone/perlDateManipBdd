"""Perl carriers of the older language backend and of rejected phrases."""
import json
import re
from pathlib import Path

from pytest_bdd import given, parsers, then, when

from steps.languages import *  # noqa: F401,F403
from steps.languages import FORCED, legacy_settings, run

PORTABLE = Path(__file__).resolve().parents[1] / "features/languages"


def table_rows(name):
    """Rows of the portable example tables, keyed by their header names."""
    header, rows = None, []
    for line in (PORTABLE / name).read_text().splitlines():
        line = line.strip()
        if line.startswith("Examples:"):
            header = None
        elif line.startswith("|"):
            cells = [c.strip() for c in line[1:-1].split("|")]
            if header is None:
                header = cells
            else:
                rows.append(dict(zip(header, cells)))
    return rows


def legacy_cases():
    cases = []
    for row in table_rows("legacy-profile.feature"):
        mode = row["mode"]
        actions = []
        if "full date" in row:
            actions.append(["format", "2040022916:05:09", "%A|%B"])
            if "special input" in row:
                actions.append(["parse", row["special input"]])
            actions += [["parse", row[k]]
                        for k in ("full date", "weekday date", "tomorrow input")]
        cases.append({"case": row["case"], "language": row["language"], "mode": mode,
                      "actions": actions})
    return cases


def native_run(case):
    value = run({"op": "language.legacy-native",
                 "settings": legacy_settings(case["language"], case["mode"]),
                 "actions": case["actions"] or [["format", "2040022916:05:09", "%A"]]})
    return value


@given("Perl loads the Date::Manip::DM5 5.66 compatibility backend from Date-Manip 7.00")
@given(parsers.parse('the process clock is "2040-02-28 10:20:30 Etc/UTC"'))
@given("Date_Init receives isolated configuration, non-US date order, internal output "
       "disabled, midnight omitted time, and erased holidays")
def legacy_background():
    pass


@when("Date_Init receives each mapped language and IntCharSet value")
@when("each of the 32 mapped legacy source requests is executed in a fresh process")
@when("each source request loads Date::Manip::DM5 and calls Date_Init")
def all_requests(state):
    state["runs"] = {c["case"]: (c, native_run(c)) for c in legacy_cases()}
    assert len(state["runs"]) == 32


@then("the call is interrupted before it returns a status")
def interrupted(state):
    failed = [v for _, v in state["runs"].values() if not v["initialised"]]
    assert len(failed) == 6 and all(v["status"] is None for v in failed)


@then("ParseDate and UnixDate are not called")
def not_called(state):
    assert all(v["calls"] == [] for _, v in state["runs"].values() if not v["initialised"])


@then("the exact binding outcomes are:")
def exception_outcomes(state, datatable):
    for _, case, language, charset, prefix in datatable[1:]:
        entry, value = state["runs"][case]
        assert entry["language"] == language
        assert int(entry["mode"] == "international") == int(charset)
        assert value["exception"].startswith(prefix), value["exception"]


@then("every request emits the native deprecation warning")
def deprecation(state):
    for case, (_, value) in state["runs"].items():
        assert any("deprecat" in w.lower() for w in value["warnings"]), case


KINDS = {"deprecation only": "deprecat",
         "uninitialized month concatenation": "uninitialized value",
         "unescaped-left-brace regex warnings": "Unescaped left brace",
         "uninitialized addition": "in addition"}


@then("the exact additional warning outcomes are:")
def warning_outcomes(state, datatable):
    seen = []
    for _, case, count, kind in datatable[1:]:
        warnings = state["runs"][case][1]["warnings"]
        extra = [w for w in warnings if "deprecat" not in w.lower()]
        if kind != "deprecation only":
            assert all(KINDS[kind] in w for w in extra), (case, extra)
        seen.append([case, str(len(warnings))])
    assert seen == [[r[1], r[2]] for r in datatable[1:]]


@then("each of the 26 completed Date_Init calls returns native undefined status")
def undefined_status(state):
    done = [v for _, v in state["runs"].values() if v["initialised"]]
    assert len(done) == 26 and all(v["status"] is None for v in done)


@then("the 26 initialized requests call UnixDate before any ParseDate request")
def format_first(state):
    done = [v for _, v in state["runs"].values() if v["initialised"]]
    assert all(v["calls"][0][0] == "format" for v in done)


@then("the six special-input requests call ParseDate for that input before the three ordinary inputs")
def special_first(state):
    done = [v for _, v in state["runs"].values() if len(v["calls"]) == 5]
    assert len(done) == 6


@then("the 20 other initialized requests call ParseDate only for the three ordinary inputs")
def ordinary(state):
    done = [v for _, v in state["runs"].values() if v["initialised"] and len(v["calls"]) == 4]
    assert len(done) == 20


@then("the six interrupted initializations call neither UnixDate nor ParseDate")
def neither(state):
    assert sum(not v["initialised"] and not v["calls"]
               for _, v in state["runs"].values()) == 6


@when("the current object with ASCII encoding parses each Russian phrase of the portable table")
def russian_ascii(state):
    (row,) = [r for r in table_rows("current-profile.feature")
              if r.get("case") == "LANG-DM6-ASCII-russian"]
    value = run({"op": "language.current",
                 "settings": [["Defaults", "1"], ["ForceDate", FORCED],
                              ["Language", "Russian"], ["Encoding", "ASCII"],
                              ["DateFormat", "non-US"]],
                 "actions": [["parse", row[k]]
                             for k in ("full date", "weekday date", "tomorrow")]})
    state["errors"] = [r["error"] for r in value["results"]]


@then(parsers.parse('each native error text is "{text}"'))
def native_errors(state, text):
    assert state["errors"] == [text] * 3
