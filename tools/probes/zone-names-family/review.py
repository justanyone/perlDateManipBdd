#!/usr/bin/env python3
"""Verify zone-name customization evidence, mappings, and every draft literal."""
import datetime as dt
import hashlib
import json
import re
import subprocess
from pathlib import Path
from zoneinfo import ZoneInfo

ROOT = Path(__file__).resolve().parents[3]
FAMILY = ROOT / "docs/research/zone-names-family"
FEATURES = ROOT / "spec/drafts/zone-names"
MANIFEST = FAMILY / "cases.json"
EVIDENCE = FAMILY / "observations.json"
PROFILE_DOC = ROOT / "docs/automation/reference-profiles.json"
PROBE = ROOT / "tools/probes/zone-names-family/probe.pl"
RUNNER = ROOT / "tools/probes/zone-names-family/run.py"


def load(path):
    return json.loads(path.read_text())


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def compact(value):
    return json.dumps(value, ensure_ascii=False, separators=(",", ":"))


def clean(value):
    return re.sub(r" at .*? line \d+\.?\n?$", "", value)


def native(call):
    if not call["call_completed"]:
        assert "return" not in call and "return_type" not in call
        return "no return because the call raises an exception"
    assert "return" in call and "return_type" in call
    kind, value = call["return_type"], call["return"]
    if kind == "undefined":
        assert value is None
        return "completed with undefined scalar"
    if kind == "ARRAY":
        assert isinstance(value, list)
        return "list " + compact(value)
    assert kind == "scalar"
    return "scalar " + compact(value)


def diagnostics(call):
    pieces = []
    if call["warnings"]:
        pieces.append("warnings " + compact([clean(item) for item in call["warnings"]]))
    if call["exception"]:
        pieces.append("exception " + compact(clean(call["exception"].splitlines()[0])))
    if call["stdout"]:
        pieces.append("stdout " + compact(call["stdout"]))
    return "; ".join(pieces) if pieces else "none"


def parse_rows(path):
    rows, header = [], None
    for line in path.read_text().splitlines():
        if not line.lstrip().startswith("|"):
            header = None
            continue
        cells = [cell.strip() for cell in line.strip().strip("|").split("|")]
        if header is None:
            header = cells
        else:
            assert len(cells) == len(header), (path, line)
            rows.append(dict(zip(header, cells)))
    return rows


def generic_request(request):
    names = {
        "define_alias": "define zone alias",
        "define_abbrev": "set abbreviation zone preference",
        "zone": ("resolve all matching zones" if request["context"] == "list"
                 else "resolve first matching zone"),
    }
    return {"operation": names[request["operation"]],
            "typed arguments": request["arguments"]}


def generic_outcome(request, call):
    assert call["call_completed"]
    value = call["return"]
    if request["operation"] == "define_alias":
        code = value[0] if request["context"] == "list" else value
        return {"kind": "accepted" if code == 0 else "rejected", "status": code}
    if request["operation"] == "define_abbrev":
        assert request["context"] == "list"
        if value == []:
            return {"kind": "accepted", "result": []}
        if value == [0]:
            return {"kind": "reset accepted", "result": [0]}
        reasons = {1: "unknown abbreviation", 2: "unknown zone",
                   3: "zone has not used abbreviation"}
        return {"kind": "rejected", "result": value, "reason": reasons[value[0]]}
    if request["context"] == "list":
        if value == [None]:
            return {"kind": "unrecognized request", "value": None}
        return {"kind": "matching zones", "values": value}
    if call["return_type"] == "undefined":
        return {"kind": "unrecognized request", "value": None}
    if value == "":
        return {"kind": "no matching zone", "value": ""}
    return {"kind": "first matching zone", "value": value}


manifest, evidence, profile_doc = load(MANIFEST), load(EVIDENCE), load(PROFILE_DOC)
cases, observations = manifest["cases"], evidence["observations"]
profile = next(item for item in profile_doc["profiles"] if item["name"] == "oo")
ids = [case["case_id"] for case in cases]
assert set(manifest) == {"schema_version", "canonical_operations", "supporting_operation", "fixture", "cases"}
assert manifest["canonical_operations"] == ["zone.define-alias", "zone.define-abbreviation"]
assert manifest["supporting_operation"] == "zone.resolve" and manifest["fixture"] == "oo"
assert len(ids) == len(set(ids)) == 33
assert sum(len(case["steps"]) for case in cases) == 75
assert sum(case["disposition"] != "binding-only" for case in cases) == 26
assert [row["case_id"] for row in observations] == ids

assert evidence["schema_version"] == 1
assert evidence["status"] == "repeatable public-call research only"
assert evidence["execution"] == {
    "repetitions_per_case": 2, "parallel_workers": 4, "timeout_seconds": 20,
    "fresh_process_and_temporary_working_directory_per_attempt": True,
    "environment": {
        "PATH": "/usr/bin:/bin",
        "PERL5LIB": str(ROOT / "local/date-manip-7.00/lib/perl5"),
        "TZ": "Etc/UTC", "LANG": "C.UTF-8", "LC_ALL": "C.UTF-8",
        "PERL_HASH_SEED": "0", "PERL_PERTURB_KEYS": "0",
    },
}
for path in (MANIFEST, PROFILE_DOC, PROBE, RUNNER):
    key = str(path.relative_to(ROOT))
    assert evidence["observer_source_sha256"][key] == digest(path), key
assert set(evidence["observer_source_sha256"]) == {
    str(path.relative_to(ROOT)) for path in (MANIFEST, PROFILE_DOC, PROBE, RUNNER)
}
for section in ("research_source_sha256", "loaded_module_sha256"):
    for key, expected in evidence[section].items():
        assert digest(ROOT / key) == expected, key
assert set(evidence["research_source_sha256"]) == {
    "local/date-manip-7.00/lib/perl5/Date/Manip/TZ.pm",
    "local/date-manip-7.00/lib/perl5/Date/Manip/TZ.pod",
    "local/date-manip-7.00/lib/perl5/Date/Manip/Obj.pm",
    "local/date-manip-7.00/lib/perl5/Date/Manip/Date.pm",
    "docs/research/contracts/zones-business.json",
    "docs/research/api/contract-map.json",
}

setup_expected = {
    "create_date": {
        "call_completed": True, "return": {"native_object_class": "Date::Manip::Date"},
        "return_type": "Date::Manip::Date", "exception": None, "warnings": [], "stdout": "",
    },
    "configure": {
        "call_completed": True, "return": None, "return_type": "undefined",
        "exception": None, "warnings": [], "stdout": "",
    },
    "get_timezone_service": {
        "call_completed": True, "return": {"native_object_class": "Date::Manip::TZ"},
        "return_type": "Date::Manip::TZ", "exception": None, "warnings": [], "stdout": "",
    },
    "tzdata": {
        "call_completed": True, "return": "tzdata2026c", "return_type": "scalar",
        "exception": None, "warnings": [], "stdout": "",
    },
    "tzcode": {
        "call_completed": True, "return": "tzcode2026c", "return_type": "scalar",
        "exception": None, "warnings": [], "stdout": "",
    },
}
empty_error_read = {
    "call_completed": True, "return": "", "return_type": "scalar",
    "exception": None, "warnings": [], "stdout": "",
}
error_clear = {
    "call_completed": True, "return": None, "return_type": "undefined",
    "exception": None, "warnings": [], "stdout": "",
}
obs_by_id = {}
loaded_names = set()
for case, obs in zip(cases, observations):
    obs_by_id[case["case_id"]] = obs
    assert obs["case_id"] == case["case_id"] and obs["request"] == case
    assert obs["fixture"] == profile and obs["reference"] == profile_doc["reference"]
    assert obs["setup"] == setup_expected
    assert obs["observed_versions"] == {"distribution": "7.00", "timezone": "7.00"}
    assert obs["runtime"] == {
        "perl_version": "v5.40.1",
        "perl_archname": profile_doc["execution"]["perl_archname"],
        "os_name": profile_doc["execution"]["os_name"],
    }
    for name, raw in obs["loaded"].items():
        path = Path(raw).resolve()
        assert path == ROOT / "local/date-manip-7.00/lib/perl5" / name
        key = str(path.relative_to(ROOT))
        loaded_names.add(key)
        assert evidence["loaded_module_sha256"][key] == digest(path)
    assert len(obs["steps"]) == len(case["steps"])
    for request, step in zip(case["steps"], obs["steps"]):
        assert step["request"] == request
        assert step["error_clear"] == error_clear
        assert step["error_before"] == step["error_after"] == empty_error_read
        call = step["call"]
        assert call["call_completed"] is True
        assert call["exception"] is None and call["stdout"] == ""
        assert "return" in call and "return_type" in call
        if request["context"] == "list":
            assert call["return_type"] == "ARRAY" and isinstance(call["return"], list)
        else:
            assert call["return_type"] in {"scalar", "undefined"}
assert loaded_names == set(evidence["loaded_module_sha256"])

# Warning presence and native carrier fidelity are exact, including completed undef.
warning_counts = {
    "ZN-ALIAS-OMITTED": 3,
    "ZN-ALIAS-MISSING-TARGET": 2,
    "ZN-ABBREV-OMITTED": 1,
    "ZN-ABBREV-UNDEFINED-ZONE": 2,
}
for case_id, obs in obs_by_id.items():
    counts = [len(step["call"]["warnings"]) for step in obs["steps"]]
    nonzero = [value for value in counts if value]
    if case_id in warning_counts:
        assert nonzero == [warning_counts[case_id]]
    else:
        assert nonzero == []
assert obs_by_id["ZN-BIND-ALIAS-LIST-SUCCESS"]["steps"][0]["call"]["return"] == [0]
assert obs_by_id["ZN-BIND-ALIAS-LIST-FAILURE"]["steps"][0]["call"]["return"] == [1]
scalar_abbrev = {
    "ZN-BIND-ABBREV-SCALAR-SUCCESS": (None, "undefined"),
    "ZN-BIND-ABBREV-SCALAR-RESET": (0, "scalar"),
    "ZN-BIND-ABBREV-SCALAR-UNKNOWN": (1, "scalar"),
    "ZN-BIND-ABBREV-SCALAR-BAD-ZONE": ("No/Such_Zone", "scalar"),
    "ZN-BIND-ABBREV-SCALAR-NONMEMBER": ("Asia/Tokyo", "scalar"),
}
for case_id, (value, kind) in scalar_abbrev.items():
    call = obs_by_id[case_id]["steps"][0]["call"]
    assert (call["return"], call["return_type"]) == (value, kind)

# Independent named-zone facts support the finite zone choices without calling Date-Manip.
winter = dt.datetime(2040, 2, 1, 12)
summer = dt.datetime(2040, 7, 1, 12)
offsets = {
    "America/Chicago": dt.timedelta(hours=-6),
    "America/New_York": dt.timedelta(hours=-5),
    "America/Toronto": dt.timedelta(hours=-5),
    "Europe/London": dt.timedelta(0),
    "Asia/Tokyo": dt.timedelta(hours=9),
}
for name, expected in offsets.items():
    assert winter.replace(tzinfo=ZoneInfo(name)).utcoffset() == expected
assert summer.replace(tzinfo=ZoneInfo("America/New_York")).tzname() == "EDT"
assert summer.replace(tzinfo=ZoneInfo("America/Toronto")).tzname() == "EDT"
assert summer.replace(tzinfo=ZoneInfo("Asia/Tokyo")).tzname() != "EDT"
for moment in (winter, summer):
    assert moment.replace(tzinfo=ZoneInfo("US/Eastern")).utcoffset() == moment.replace(tzinfo=ZoneInfo("America/New_York")).utcoffset()

# Parse and reconstruct every portable and binding row from the raw observation.
feature_files = sorted(FEATURES.glob("*.feature"))
assert [path.name for path in feature_files] == [
    "abbreviations.feature", "aliases.feature", "compatibility.feature", "perl-binding.feature",
]
subprocess.run(
    ["perl", "-I" + str(ROOT / "local/bdd-runner/lib/perl5"),
     "-MTest::BDD::Cucumber::Parser", "-e",
     "Test::BDD::Cucumber::Parser->parse_file($_) for @ARGV",
     *map(str, feature_files)],
    cwd=ROOT, env={"PATH": "/usr/bin:/bin"}, check=True, capture_output=True,
)
portable_rows, binding_rows = {}, {}
for path in feature_files:
    target = binding_rows if path.name == "perl-binding.feature" else portable_rows
    key = "binding step" if target is binding_rows else "case"
    for row in parse_rows(path):
        assert row[key] not in target
        target[row[key]] = row
assert len(portable_rows) == 26 and len(binding_rows) == 75

for case in cases:
    obs = obs_by_id[case["case_id"]]
    if case["disposition"] == "binding-only":
        assert case["case_id"] not in portable_rows
    else:
        assert portable_rows[case["case_id"]] == {
            "case": case["case_id"],
            "request sequence": compact([generic_request(step) for step in case["steps"]]),
            "outcome trace": compact([
                generic_outcome(step["request"], step["call"]) for step in obs["steps"]
            ]),
        }
    for index, step in enumerate(obs["steps"], 1):
        binding_id = f"{case['case_id']}-S{index:02d}"
        assert binding_rows[binding_id] == {
            "binding step": binding_id, "case": case["case_id"],
            "operation": step["request"]["operation"],
            "context": step["request"]["context"],
            "arguments": compact(step["request"]["arguments"]),
            "native outcome": native(step["call"]),
            "diagnostics": diagnostics(step["call"]),
            "error clear": native(step["error_clear"]),
            "error before": native(step["error_before"]),
            "error after": native(step["error_after"]),
        }

feature_map = load(FAMILY / "feature-map.json")
assert feature_map["canonical_operations"] == manifest["canonical_operations"]
assert feature_map["supporting_operation"] == manifest["supporting_operation"]
assert feature_map["portable_profile"] == {"named_zone_data": "tzdata2026c", "case_sensitive": False}
assert [entry["case_id"] for entry in feature_map["case_map"]] == ids
for case, entry in zip(cases, feature_map["case_map"]):
    assert set(entry) == {
        "case_id", "operation_ids", "partition_ids", "profile", "disposition",
        "typed_steps", "portable_feature", "binding_steps", "binding_feature", "observation",
    }
    assert entry["operation_ids"] == case["operation_ids"]
    assert entry["partition_ids"] == case["partition_ids"]
    assert entry["profile"] == case["profile"] and entry["disposition"] == case["disposition"]
    assert entry["typed_steps"] == case["steps"]
    assert entry["binding_steps"] == [f"{case['case_id']}-S{i:02d}" for i in range(1, len(case["steps"]) + 1)]
    if case["disposition"] == "binding-only":
        expected_feature = None
    elif case["disposition"] == "observed-compatibility":
        expected_feature = "spec/drafts/zone-names/compatibility.feature"
    elif case["operation_ids"] == ["zone.define-alias", "zone.resolve"]:
        expected_feature = "spec/drafts/zone-names/aliases.feature"
    else:
        expected_feature = "spec/drafts/zone-names/abbreviations.feature"
    assert entry["portable_feature"] == expected_feature
    assert entry["binding_feature"] == "spec/drafts/zone-names/perl-binding.feature"
    assert entry["observation"] == "docs/research/zone-names-family/observations.json"
bindings = load(FAMILY / "bindings.json")
assert [item["operation_id"] for item in bindings["bindings"]] == [
    "zone.define-alias", "zone.define-abbreviation", "zone.resolve"
]
canonical = {item["id"]: item for item in load(ROOT / "docs/research/api/contract-map.json")["operations"]}
for item in bindings["bindings"]:
    upstream = canonical[item["operation_id"]]["bindings"][0]
    assert (item["module"], item["callable"], item["disposition"]) == (
        upstream["module"], upstream["callable"], upstream["disposition"]
    )
coverage = load(FAMILY / "coverage-map.json")
assert {row["partition_id"] for row in coverage["operation_partitions"]} == {
    "alias.add", "alias.reset-one", "alias.reset-all", "alias.invalid",
    "abbrev.order", "abbrev.reset", "abbrev.invalid",
}
assert all(row["status"] == "observed-selected-not-complete"
           for row in coverage["operation_partitions"])
contract = load(ROOT / "docs/research/contracts/zones-business.json")
contract_partitions = {
    partition["id"]
    for operation in contract["operations"]
    if operation["operation_id"] in manifest["canonical_operations"]
    for partition in operation["partitions"]
}
assert contract_partitions == {
    "alias.add", "alias.reset-one", "alias.reset-all", "alias.invalid",
    "abbrev.order", "abbrev.reset", "abbrev.invalid",
}
source_review = load(FAMILY / "source-review.json")
assert source_review["private_calls_made_by_probe"] == []
assert [item["operation_id"] for item in source_review["public_bindings"]] == [
    "zone.define-alias", "zone.define-abbreviation", "zone.resolve"
]

# Source names and native diagnostics stay in the excluded binding feature.
for path in feature_files:
    text = path.read_text()
    if path.name == "perl-binding.feature":
        assert "@excluded-from-portable-handoff" in text.splitlines()[0]
    else:
        assert "Date::Manip" not in text and "Perl" not in text
        assert "define_alias" not in text and "define_abbrev" not in text
        assert "Use of uninitialized" not in text

print("zone-names-family: 33 cases, 75 target steps, 26 portable rows, 75 binding rows, exact profiles/carriers/errors/hashes, independent zone facts, and Gherkin verified")
