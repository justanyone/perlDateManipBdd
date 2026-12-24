#!/usr/bin/env python3
"""Strict literal and provenance review for the timezone-period family."""
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import sys
from zoneinfo import TZPATH, ZoneInfo

ROOT = Path(__file__).resolve().parents[3]
FAMILY = ROOT / "docs/research/zone-period-family"
FEATURES = ROOT / "spec/drafts/zone-periods"


def load(path):
    return json.loads(path.read_text())


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def compact(value):
    return json.dumps(value, ensure_ascii=False, separators=(",", ":"), sort_keys=False)


def request_text(value):
    return json.dumps(value, ensure_ascii=False, separators=(",", ":"), sort_keys=True)


def civil(fields):
    y, month, day, hour, minute, second = fields
    return f"{y:04d}-{month:02d}-{day:02d} {hour:02d}:{minute:02d}:{second:02d}"


def period_text(period):
    return (f"{civil(period[0])} UTC through {civil(period[6])} UTC, "
            f"{period[2]}, {period[4]}, dst {period[5]}")


def periods_text(periods):
    return "; ".join(period_text(p) for p in periods) if periods else "no records"


def tables(path):
    found = []
    header = None
    rows = []
    for line in path.read_text().splitlines() + [""]:
        stripped = line.strip()
        if stripped.startswith("|") and stripped.endswith("|"):
            cells = [c.strip() for c in stripped.strip("|").split("|")]
            if header is None:
                header, rows = cells, []
            else:
                assert len(cells) == len(header), (path, header, cells)
                rows.append(dict(zip(header, cells)))
        elif header is not None:
            found.append((header, rows))
            header = None
    return found


def table_with(path, header):
    matches = [rows for h, rows in tables(path) if h == header]
    assert len(matches) == 1, (path, header, len(matches))
    return matches[0]


def scalar_label(call):
    if not call["call_completed"]:
        return "no return"
    if call["return_type"] == "undefined":
        return "undefined"
    if isinstance(call.get("return"), list):
        return "period record"
    if isinstance(call.get("return"), (int, float)) and not isinstance(call.get("return"), bool):
        return f"number {call['return']}"
    return f"{call['return_type']} {call.get('return')}"


def list_label(call):
    return "no return" if not call["call_completed"] else f"{call['return_count']} records"


def list_hash(call):
    if not call["call_completed"]:
        return "no return"
    return hashlib.sha256(compact(call["return"]).encode()).hexdigest()


def check_capture(call, context):
    assert call["context"] == context
    assert call["stdout"] == ""
    assert isinstance(call["warnings"], list)
    if call["call_completed"]:
        assert call["exception"] is None
        assert "return" in call and "return_type" in call
        if context == "list":
            assert call["return_type"] == "list"
            assert call["return_count"] == len(call["return"])
            assert call["return_element_types"] == ["ARRAY"] * len(call["return"])
    else:
        assert call["exception"]
        assert "return" not in call and "return_type" not in call
        assert "return_count" not in call and "return_element_types" not in call


def verify_observations(data, cases):
    assert data["schema_version"] == 1
    assert data["operation_ids"] == ["zone.list-periods", "zone.list-all-periods", "zone.period-for-date"]
    execution = data["execution"]
    assert execution == {
        "command": "python3 tools/probes/zone-period-family/run.py",
        "environment": {
            "LANG": "C.UTF-8", "LC_ALL": "C.UTF-8", "PATH": "/usr/bin:/bin",
            "PERL5LIB": str(ROOT / "local/date-manip-7.00/lib/perl5"), "TZ": "Etc/UTC"
        },
        "fresh_temporary_directory_per_repetition": True,
        "parallel_workers": 4, "perl": "/usr/bin/perl",
        "repetitions_per_case": 2, "timeout_seconds": 15
    }
    expected_methods = {
        "zone.list-periods": "periods", "zone.list-all-periods": "all_periods",
        "zone.period-for-date": "date_period"
    }
    assert len(data["observations"]) == len(cases) == 31
    for case, row in zip(cases, data["observations"]):
        for key in ("case_id", "operation_id", "group", "classification", "argument_spec", "request"):
            assert row[key] == case[key], (row["case_id"], key)
        assert row["callable"] == expected_methods[row["operation_id"]]
        assert row["distribution_version"] == "7.00"
        assert row["perl_version"] == "v5.40.1"
        assert row["perl_archname"] == "x86_64-linux-gnu-thread-multi"
        assert row["process_attempts_byte_equal"] is True
        assert len(row["process_attempts"]) == 2
        assert row["process_attempts"][0] == row["process_attempts"][1]
        for attempt in row["process_attempts"]:
            assert attempt["exit_code"] == 0 and attempt["stderr"] == ""
        for name, returned in (("constructor", "Date::Manip::Date"), ("version", "7.00"),
                               ("zone_service", "Date::Manip::TZ"), ("tzdata", "tzdata2026c"),
                               ("tzcode", "tzcode2026c")):
            cap = row[name]
            check_capture(cap, "scalar")
            assert cap["return"] == returned and cap["warnings"] == []
        config = row["configuration"]
        check_capture(config, "scalar")
        assert config["return"] is None and config["return_type"] == "undefined" and config["warnings"] == []
        assert row["module_load"] == {"call_completed": True, "exception": None, "stdout": "", "warnings": []}
        assert row["loaded_modules"]["Date/Manip/TZ.pm"] == str(ROOT / "local/date-manip-7.00/lib/perl5/Date/Manip/TZ.pm")
        for context in ("scalar", "list"):
            sequence = row[context]
            for observer in ("error_before", "error_after"):
                check_capture(sequence[observer], "scalar")
                assert sequence[observer]["return"] == "" and sequence[observer]["warnings"] == []
            check_capture(sequence["call"], context)
        scalar = row["scalar"]["call"]
        listed = row["list"]["call"]
        assert scalar["warnings"] == listed["warnings"]
        assert scalar["call_completed"] == listed["call_completed"]
        if row["case_id"] == "ZP-DATE-UNSUPPORTED-CARRIER":
            assert not scalar["call_completed"] and not listed["call_completed"]
            assert scalar["exception"] == listed["exception"]
        elif row["operation_id"] == "zone.period-for-date":
            if scalar["return_type"] == "undefined":
                assert listed["return"] == []
            else:
                assert len(scalar["return"]) == 12
                assert listed["return"] == [scalar["return"]]
        else:
            assert scalar["return"] == listed["return_count"] or scalar["return"] is None
        if listed["call_completed"]:
            for period in listed["return"]:
                assert len(period) == 12


def verify_features(observations, mapping):
    by_id = {row["case_id"]: row for row in observations}
    list_rows = table_with(FEATURES / "period-lists.feature", ["case", "request", "count", "periods"])
    date_rows = table_with(FEATURES / "period-for-date.feature", ["case", "request", "count", "period"])
    fixed_rows = table_with(FEATURES / "fixed-zone-compatibility.feature", ["case", "request", "period"])
    binding_rows = table_with(FEATURES / "perl-binding.feature", ["case", "callable", "arguments", "scalar", "list", "list_hash", "warnings", "exception"])
    warning_rows = table_with(FEATURES / "perl-binding.feature", ["case", "warning"])

    for rows, summary_column in ((list_rows, "periods"), (date_rows, "period"), (fixed_rows, "period")):
        for feature_row in rows:
            row = by_id[feature_row["case"]]
            assert feature_row["request"] == request_text(row["request"])
            returned = row["list"]["call"]["return"]
            if "count" in feature_row:
                assert feature_row["count"] == str(len(returned))
            assert feature_row[summary_column] == periods_text(returned)

    assert [r["case"] for r in list_rows] == mapping["features"]["spec/drafts/zone-periods/period-lists.feature"]["case_ids"]
    assert [r["case"] for r in date_rows] == mapping["features"]["spec/drafts/zone-periods/period-for-date.feature"]["case_ids"]
    assert [r["case"] for r in fixed_rows] == mapping["features"]["spec/drafts/zone-periods/fixed-zone-compatibility.feature"]["case_ids"]
    assert [r["case"] for r in binding_rows] == mapping["features"]["spec/drafts/zone-periods/perl-binding.feature"]["case_ids"]
    assert len(binding_rows) == 31 and len({r["case"] for r in binding_rows}) == 31
    for feature_row in binding_rows:
        row = by_id[feature_row["case"]]
        scalar, listed = row["scalar"]["call"], row["list"]["call"]
        expected = {
            "case": row["case_id"], "callable": row["callable"], "arguments": compact(row["argument_spec"]),
            "scalar": scalar_label(scalar), "list": list_label(listed), "list_hash": list_hash(listed),
            "warnings": str(len(scalar["warnings"])),
            "exception": "none" if scalar["call_completed"] else "interrupted before return"
        }
        assert feature_row == expected, row["case_id"]
    expected_warnings = {
        row["case_id"]: row["scalar"]["call"]["warnings"][0].rstrip()
        for row in observations if row["scalar"]["call"]["warnings"]
    }
    assert {r["case"]: r["warning"] for r in warning_rows} == expected_warnings
    binding_text = (FEATURES / "perl-binding.feature").read_text()
    exception = by_id["ZP-DATE-UNSUPPORTED-CARRIER"]["scalar"]["call"]["exception"].rstrip()
    assert exception in binding_text
    assert "interrupted before producing a return value" in binding_text
    portable_ids = {r["case"] for r in list_rows + date_rows}
    disputed_ids = {r["case"] for r in fixed_rows}
    assert portable_ids == {r["case_id"] for r in observations if r["classification"] == "portable"}
    assert disputed_ids == {r["case_id"] for r in observations if r["classification"] == "disputed"}


def offset_text(delta):
    seconds = int(delta.total_seconds())
    sign = "+" if seconds >= 0 else "-"
    seconds = abs(seconds)
    hour, rem = divmod(seconds, 3600)
    minute, second = divmod(rem, 60)
    return f"{sign}{hour:02d}:{minute:02d}:{second:02d}"


def verify_independent(checks, observations):
    zi = Path(checks["runtime"]["tzdata_zi"])
    assert zi.read_text().splitlines()[0] == checks["runtime"]["tzdata_version_line"] == "# version 2026c"
    assert digest(zi) == checks["runtime"]["tzdata_zi_sha256"]
    assert tuple(checks["runtime"]["zoneinfo_paths"]) == TZPATH
    facts = checks["facts"]
    for fact in facts:
        if "offset" not in fact:
            continue
        local = datetime.fromisoformat(fact["civil"]).replace(tzinfo=ZoneInfo(fact["zone"]), fold=fact.get("fold", 0))
        assert offset_text(local.utcoffset()) == fact["offset"]
        assert local.tzname() == fact["abbreviation"]
    gap = datetime(2040, 3, 11, 2, 30)
    chicago = ZoneInfo("America/Chicago")
    for fold in (0, 1):
        aware = gap.replace(tzinfo=chicago, fold=fold)
        assert aware.astimezone(timezone.utc).astimezone(chicago).replace(tzinfo=None) != gap
    fixed = next(r for r in observations if r["case_id"] == "ZP-ALL-FIXED")["list"]["call"]["return"][0]
    assert fixed[2] == "+05:00:00" and fixed[4] == "GMT+5"
    assert next(f for f in facts if f["zone"] == "Etc/GMT+5")["offset"] == "-05:00:00"


def main():
    cases_doc = load(FAMILY / "cases.json")
    data = load(FAMILY / "observations.json")
    mapping = load(FAMILY / "feature-map.json")
    bindings = load(FAMILY / "bindings.json")
    checks = load(FAMILY / "independent-checks.json")
    cases = cases_doc["cases"]
    verify_observations(data, cases)
    verify_features(data["observations"], mapping)
    verify_independent(checks, data["observations"])
    for relative, expected in data["sha256"].items():
        assert digest(ROOT / relative) == expected, relative
    canonical = {row["id"] for row in load(ROOT / "docs/research/api/contract-map.json")["operations"]}
    mapped = set(mapping["source_binding"]["operation_ids"])
    bound = {row["operation_id"] for row in bindings["primary_public_calls"] + bindings["supporting_public_calls"]}
    assert mapped == bound and mapped <= canonical
    assert bindings["capture_semantics"]["direct_private_entrypoints"] == []
    classified = {kind: sum(c["classification"] == kind for c in cases) for kind in ("portable", "disputed", "binding-only")}
    assert classified == {"portable": 23, "disputed": 2, "binding-only": 6}
    mapped_partition_ids = {case for part in mapping["partition_evidence"] for case in part["case_ids"]}
    assert mapped_partition_ids == {c["case_id"] for c in cases}
    assert all(part["status"] != "complete" for part in mapping["partition_evidence"])
    print("31 exact public timezone-period cases reviewed: 23 portable, 2 disputed, 6 binding-only")


if __name__ == "__main__":
    main()
