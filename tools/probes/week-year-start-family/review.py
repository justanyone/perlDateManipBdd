#!/usr/bin/env python3
"""Verify every week-year-start request, literal, profile, and provenance row."""
import datetime as dt
import hashlib
import json
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[3]
FAMILY = ROOT / "docs/research/week-year-start-family"
FEATURES = ROOT / "spec/drafts/week-year-starts"
MANIFEST = FAMILY / "cases.json"
EVIDENCE = FAMILY / "observations.json"
MAPPING = FAMILY / "feature-map.json"
PROFILE_DOC = ROOT / "docs/automation/reference-profiles.json"
PROBE = ROOT / "tools/probes/week-year-start-family/probe.pl"
RUNNER = ROOT / "tools/probes/week-year-start-family/run.py"
GENERATOR = ROOT / "tools/probes/week-year-start-family/make_artifacts.py"


def load(path):
    return json.loads(path.read_text())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def compact(value):
    return json.dumps(value, ensure_ascii=False, separators=(",", ":"))


def typed_value(value):
    if value is None:
        return {"kind": "absent"}
    if isinstance(value, str):
        return {"kind": "text", "value": value}
    if isinstance(value, int):
        return {"kind": "integer", "value": value}
    if isinstance(value, float):
        return {"kind": "decimal", "value": value}
    raise TypeError(value)


def typed_arguments(arguments):
    return [typed_value(value) for value in arguments]


def portable_date(value):
    assert isinstance(value, list) and len(value) == 3
    def field(item):
        if item is None:
            return {"kind": "absent"}
        if isinstance(item, str):
            return {"kind": "text", "value": item}
        return item
    return {"year": field(value[0]), "month": field(value[1]), "day": field(value[2])}


def native(call, context):
    if call is None:
        return "not called"
    if not call["call_completed"]:
        assert "return" not in call and "return_type" not in call
        return "no return because the call raises an exception"
    value, kind = call["return"], call["return_type"]
    if kind == "undefined":
        assert value is None
        return "completed with undefined scalar"
    if kind == "ARRAY":
        assert isinstance(value, list)
        return ("list " if context == "list" else "array reference ") + compact(value)
    assert kind == "scalar" and not isinstance(value, (dict, list))
    return "scalar " + compact(value)


def diagnostic(call):
    if call is None:
        return "not called"
    parts = []
    if call["warnings"]:
        parts.append("warnings " + compact(call["warnings"]))
    if call["exception"]:
        parts.append("exception " + compact(call["exception"]))
    return "; ".join(parts) if parts else "none"


def generic_diagnostic(call):
    return "diagnostic emitted" if call["warnings"] or call["exception"] else "none"


def public_step(request):
    if request["operation"] == "week1_day1":
        return {"request": "read configured week-year start",
                "typed arguments": typed_arguments(request["arguments"])}
    arguments = request["arguments"]
    return {"request": "apply calendar settings",
            "settings": [{"name": arguments[index], "value": arguments[index + 1]}
                         for index in range(0, len(arguments), 2)]}


def split_table_row(line):
    text = line.strip()
    assert text.startswith("|") and text.endswith("|")
    cells, cell, index = [], [], 1
    while index < len(text) - 1:
        char = text[index]
        if char == "\\" and index + 1 < len(text) - 1:
            following = text[index + 1]
            if following in ("\\", "|"):
                cell.append(following)
                index += 2
                continue
            cell.extend((char, following))
            index += 2
            continue
        if char == "|":
            cells.append("".join(cell).strip())
            cell = []
        else:
            cell.append(char)
        index += 1
    cells.append("".join(cell).strip())
    return cells


def example_rows(path, expected_header):
    header, rows, examples = None, [], False
    for line in path.read_text().splitlines():
        if line.strip().startswith("Examples:"):
            assert not examples
            examples = True
            continue
        if not examples:
            continue
        if line.lstrip().startswith("|"):
            cells = split_table_row(line)
            if header is None:
                header = cells
            else:
                assert len(cells) == len(header), (path, line)
                rows.append(dict(zip(header, cells)))
        elif header is not None and line.strip():
            raise AssertionError(f"unexpected text after examples table: {path}: {line}")
    assert examples and header == expected_header, (path, header)
    return rows


def gregorian_start(year, first_day, rule):
    if rule.startswith("jan"):
        anchor = dt.date(year, 1, int(rule[3:]))
    else:
        wanted = first_day if rule == "firstday" else int(rule[3:])
        anchor = dt.date(year, 1, 1)
        anchor += dt.timedelta(days=(wanted - anchor.isoweekday()) % 7)
    return anchor - dt.timedelta(days=(anchor.isoweekday() - first_day) % 7)


manifest, evidence, mapping, profiles = map(load, (MANIFEST, EVIDENCE, MAPPING, PROFILE_DOC))
cases, observations = manifest["cases"], evidence["observations"]
profile = next(row for row in profiles["profiles"] if row["name"] == "oo")
case_ids = [case["case_id"] for case in cases]
assert len(cases) == 23 and len(set(case_ids)) == 23
assert {category: sum(case["category"] == category for case in cases)
        for category in ("configured", "endpoint", "unsupported-year", "state")} == {
            "configured": 10, "endpoint": 2, "unsupported-year": 8, "state": 3}
assert [row["case_id"] for row in observations] == case_ids
assert sum(len(case["steps"]) for case in cases) == 41
assert set(partition for case in cases for partition in case["partition_ids"]) == {
    f"calendar.week-year-start.p{number}" for number in range(1, 5)}

# Exact execution envelope and provenance.
assert evidence["status"] == "repeatable research only" and evidence["repetitions"] == 2
assert evidence["fresh_process_and_workdir"] is True
assert evidence["timeout_seconds"] == 20 and evidence["workers"] == 4
assert evidence["environment"] == {
    "PATH": "/usr/bin:/bin", "PERL5LIB": str(ROOT / "local/date-manip-7.00/lib/perl5"),
    "TZ": "Etc/UTC", "LANG": "C.UTF-8", "LC_ALL": "C.UTF-8",
    "PERL_HASH_SEED": "0", "PERL_PERTURB_KEYS": "0"}
for path in (MANIFEST, PROFILE_DOC, PROBE, RUNNER):
    assert evidence["source_sha256"][str(path.relative_to(ROOT))] == sha(path)
assert set(evidence["source_sha256"]) == {
    str(path.relative_to(ROOT)) for path in (MANIFEST, PROFILE_DOC, PROBE, RUNNER)}
for section in ("loaded_sha256", "research_source_sha256"):
    for path, digest in evidence[section].items():
        assert sha(ROOT / path) == digest, path
assert sha(GENERATOR)

# The four pre-existing direct default calls are acknowledged and not repeated.
prior_inputs = load(ROOT / "docs/research/inputs/calendar.json")["cases"]
prior = {row["case_id"]: row for row in prior_inputs
         if row["operation_id"] == "calendar.week-year-start"}
assert list(prior) == manifest["prior_direct_cases"]
assert {tuple(row["arguments"]) for row in prior.values()} == {(2039,), (2040,), (2041,), (2042,)}
new_direct_arguments = [tuple(step["arguments"]) for case in cases for step in case["steps"]
                        if step["operation"] == "week1_day1"]
assert not ({(2039,), (2040,), (2041,), (2042,)} & set(new_direct_arguments))

requested_configuration = [entry for entry in profile["configuration"]
                           if not entry.startswith("ForceDate=")]
obs_by_id, native_call_count = {}, 0
for case, observed in zip(cases, observations):
    obs_by_id[case["case_id"]] = observed
    assert observed["request"] == case and observed["fixture"] == profile
    assert observed["requested_configuration"] == requested_configuration
    assert observed["reference"] == profiles["reference"]
    assert observed["version"] == "7.00" and observed["perl_version"] == "v5.40.1"
    assert observed["perl_archname"] == profiles["execution"]["perl_archname"]
    assert observed["os_name"] == profiles["execution"]["os_name"] == "linux"
    for name, raw_path in observed["loaded"].items():
        path = Path(raw_path).resolve()
        assert path == ROOT / "local/date-manip-7.00/lib/perl5" / name
        assert evidence["loaded_sha256"][str(path.relative_to(ROOT))] == sha(path)
    assert observed["setup"] == {"call_completed": True, "return": None,
                                  "return_type": "undefined", "exception": None,
                                  "warnings": [], "stdout": ""}
    assert len(observed["steps"]) == len(case["steps"])
    for request, step in zip(case["steps"], observed["steps"]):
        assert step["request"] == request
        assert step["error_before"] == step["error_after"] == ""
        if request["operation"] == "config":
            assert set(step) == {"request", "error_before", "scalar", "error_after"}
            calls = [step["scalar"]]
            assert step["scalar"].get("return_type") == "undefined"
        else:
            assert set(step) == {"request", "error_before", "scalar", "error_after",
                                 "repeated_scalar", "list"}
            calls = [step["scalar"], step["repeated_scalar"], step["list"]]
            scalar, repeated, listed = calls
            assert scalar["call_completed"] and repeated["call_completed"] and listed["call_completed"]
            assert scalar["return_type"] == repeated["return_type"] == listed["return_type"] == "ARRAY"
            assert scalar["return"] == repeated["return"]
            assert listed["return"] == [scalar["return"]]
        native_call_count += len(calls)
        for call in calls:
            if call["call_completed"]:
                assert "return" in call and "return_type" in call
            else:
                assert "return" not in call and "return_type" not in call
            assert call["stdout"] == ""
assert native_call_count == 95

# Independent Gregorian facts for all supported configured and endpoint requests.
for case in cases:
    if case["category"] not in ("configured", "endpoint"):
        continue
    first_day, rule = 1, "jan4"
    if case["category"] == "configured":
        arguments = case["steps"][0]["arguments"]
        settings = dict(zip(arguments[::2], arguments[1::2]))
        first_day, rule = settings["FirstDay"], settings["Week1ofYear"]
    year = next(step["arguments"][0] for step in case["steps"]
                if step["operation"] == "week1_day1")
    expected = gregorian_start(year, first_day, rule)
    actual = next(step["scalar"]["return"] for step in obs_by_id[case["case_id"]]["steps"]
                  if step["request"]["operation"] == "week1_day1")
    assert actual == [expected.year, expected.month, expected.day]

# Compatibility literals and cache-sensitive diagnostics remain exact.
unsupported = {
    "WYS-OMITTED": [None, 1, 2], "WYS-ABSENT": [None, 1, 2],
    "WYS-EMPTY": ["", 1, 2], "WYS-TEXT": ["year", 1, 2],
    "WYS-FRACTION": [2000.5, 1, 3], "WYS-ZERO": [0, 1, 2],
    "WYS-NEGATIVE": [-1, 1, 3], "WYS-YEAR10000": [10000, 1, 3]}
warning_counts = {"WYS-OMITTED": [3, 2, 2], "WYS-ABSENT": [3, 2, 2],
                  "WYS-EMPTY": [1, 0, 0], "WYS-TEXT": [1, 0, 0]}
for case_id, expected in unsupported.items():
    step = obs_by_id[case_id]["steps"][0]
    assert step["scalar"]["return"] == expected
    assert [len(step[name]["warnings"]) for name in ("scalar", "repeated_scalar", "list")] == warning_counts.get(case_id, [0, 0, 0])
aba = obs_by_id["WYS-CONFIG-ABA"]["steps"]
assert [step["scalar"]["return"] for step in aba
        if step["request"]["operation"] == "week1_day1"] == [
            [2021, 1, 4], [2020, 12, 28], [2021, 1, 4]]
for case_id in ("WYS-BAD-FIRSTDAY", "WYS-BAD-WEEKRULE"):
    steps = obs_by_id[case_id]["steps"]
    assert steps[0]["scalar"]["return"] == steps[2]["scalar"]["return"] == [2021, 1, 4]
    assert len(steps[1]["scalar"]["warnings"]) == 1

# Real parser validation and exact table shapes.
feature_files = sorted(FEATURES.glob("*.feature"))
assert [path.name for path in feature_files] == [
    "configuration-state.feature", "configured-starts.feature", "endpoint-years.feature",
    "perl-binding.feature", "unsupported-year-inputs.feature"]
parse = subprocess.run(
    ["perl", str(ROOT / "tools/runner-trial/parse-features.pl"), *map(str, feature_files)],
    cwd=ROOT, env={"PATH": "/usr/bin:/bin",
                   "PERL5LIB": str(ROOT / "local/bdd-runner/lib/perl5")},
    check=True, capture_output=True, text=True)
parsed = json.loads(parse.stdout)
assert [(Path(row["path"]).name, row["expanded_count"], row["warnings"], row["error"])
        for row in parsed] == [
            ("configuration-state.feature", 3, [], None),
            ("configured-starts.feature", 10, [], None),
            ("endpoint-years.feature", 2, [], None),
            ("perl-binding.feature", 41, [], None),
            ("unsupported-year-inputs.feature", 8, [], None)]

headers = {
    "configured-starts.feature": ["case", "profile", "first weekday", "week-one rule", "year", "start date"],
    "endpoint-years.feature": ["case", "profile", "typed arguments", "start date"],
    "unsupported-year-inputs.feature": ["case", "profile", "typed arguments", "observed fields", "diagnostic class"],
    "configuration-state.feature": ["case", "profile", "request sequence", "start-date trace", "configuration outcome trace"],
    "perl-binding.feature": ["binding step", "case", "profile", "operation", "typed arguments",
                             "scalar outcome", "repeated scalar outcome", "list-context outcome",
                             "scalar diagnostic", "repeated scalar diagnostic", "list-context diagnostic",
                             "captured stdout", "error before", "error after"]}
portable_rows, binding_rows = {}, {}
for path in feature_files:
    rows = example_rows(path, headers[path.name])
    target = binding_rows if path.name == "perl-binding.feature" else portable_rows
    key = "binding step" if target is binding_rows else "case"
    for row in rows:
        assert row[key] not in target
        target[row[key]] = row
assert set(portable_rows) == set(case_ids) and len(binding_rows) == 41
assert mapping["operation_id"] == manifest["operation_id"]
assert mapping["prior_direct_cases"] == manifest["prior_direct_cases"]
assert set(mapping["portable_rows"]) == set(portable_rows)
assert set(mapping["binding_rows"]) == set(binding_rows)
for case_id, record in mapping["portable_rows"].items():
    assert record["row"] == portable_rows[case_id]
    assert ROOT / record["feature"] in feature_files
for binding_id, expected in mapping["binding_rows"].items():
    assert expected == binding_rows[binding_id]

# Recompute every feature row from its exact observation and request.
for case in cases:
    case_id, observed = case["case_id"], obs_by_id[case["case_id"]]
    week_steps = [step for step in observed["steps"]
                  if step["request"]["operation"] == "week1_day1"]
    row = portable_rows[case_id]
    assert row["profile"] == "fixed-calendar-service"
    if case["category"] == "configured":
        config = case["steps"][0]["arguments"]
        assert row == {"case": case_id, "profile": "fixed-calendar-service",
                       "first weekday": str(config[1]), "week-one rule": config[3],
                       "year": str(case["steps"][1]["arguments"][0]),
                       "start date": compact(portable_date(week_steps[0]["scalar"]["return"]))}
    elif case["category"] == "endpoint":
        assert row == {"case": case_id, "profile": "fixed-calendar-service",
                       "typed arguments": compact(typed_arguments(case["steps"][0]["arguments"])),
                       "start date": compact(portable_date(week_steps[0]["scalar"]["return"]))}
    elif case["category"] == "unsupported-year":
        assert row == {"case": case_id, "profile": "fixed-calendar-service",
                       "typed arguments": compact(typed_arguments(case["steps"][0]["arguments"])),
                       "observed fields": compact(portable_date(week_steps[0]["scalar"]["return"])),
                       "diagnostic class": generic_diagnostic(week_steps[0]["scalar"])}
    else:
        configs = [step for step in observed["steps"]
                   if step["request"]["operation"] == "config"]
        assert row == {"case": case_id, "profile": "fixed-calendar-service",
                       "request sequence": compact([public_step(step) for step in case["steps"]]),
                       "start-date trace": compact([portable_date(step["scalar"]["return"])
                                                      for step in week_steps]),
                       "configuration outcome trace": compact([
                           "rejected" if generic_diagnostic(step["scalar"]) != "none" else "accepted"
                           for step in configs])}
    for index, step in enumerate(observed["steps"], 1):
        binding_id = f"{case_id}-S{index:02d}"
        assert binding_rows[binding_id] == {
            "binding step": binding_id, "case": case_id,
            "profile": "Date::Manip::Base 7.00 with recorded oo configuration",
            "operation": step["request"]["operation"],
            "typed arguments": compact(typed_arguments(step["request"]["arguments"])),
            "scalar outcome": native(step["scalar"], "scalar"),
            "repeated scalar outcome": native(step.get("repeated_scalar"), "scalar"),
            "list-context outcome": native(step.get("list"), "list"),
            "scalar diagnostic": diagnostic(step["scalar"]),
            "repeated scalar diagnostic": diagnostic(step.get("repeated_scalar")),
            "list-context diagnostic": diagnostic(step.get("list")),
            "captured stdout": compact(step["scalar"]["stdout"]),
            "error before": compact(step["error_before"]),
            "error after": compact(step["error_after"])}

assert "@excluded-from-portable-handoff" in (FEATURES / "perl-binding.feature").read_text().splitlines()[0]
binding_text = (FEATURES / "perl-binding.feature").read_text()
assert compact(requested_configuration) in binding_text
for phrase in ("Date::Manip::Base", "7.00", "ForceDate handling",
               "PATH=/usr/bin:/bin", "TZ=Etc/UTC", "LANG=C.UTF-8", "LC_ALL=C.UTF-8"):
    assert phrase in binding_text
for path in feature_files:
    if path.name != "perl-binding.feature":
        text = path.read_text()
        for phrase in ("proleptic Gregorian", "Monday=1 through Sunday=7", "jan4",
                       "English", "Etc/UTC", "no clock input"):
            assert phrase in text, (path, phrase)
        assert "Date::Manip" not in text and "Perl" not in text
coverage = load(FAMILY / "coverage-map.json")
assert coverage["source_coverage_measurement"].endswith("no branch-completeness claim")
assert coverage["remaining_domains"] and coverage["selected_case_count"] == 23
source_review = load(FAMILY / "source-review.json")
assert source_review["probe_private_calls"] == []
assert any(row["callable"] == "Date::Manip::Base::_week1_day1"
           for row in source_review["private_source_inspection"])
print("23 cases, 41 exact feature rows, 95 native calls, two captures, parser, provenance, and Gregorian facts verified")
