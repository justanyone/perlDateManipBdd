#!/usr/bin/env python3
"""Render original zone-name draft features and exact research maps."""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
FAMILY = ROOT / "docs/research/zone-names-family"
FEATURES = ROOT / "spec/drafts/zone-names"
manifest = json.loads((FAMILY / "cases.json").read_text())
evidence = json.loads((FAMILY / "observations.json").read_text())
observed = {row["case_id"]: row for row in evidence["observations"]}


def compact(value):
    return json.dumps(value, ensure_ascii=False, separators=(",", ":"))


def clean(value):
    return re.sub(r" at .*? line \d+\.?\n?$", "", value)


def native(call):
    if not call["call_completed"]:
        assert "return" not in call and "return_type" not in call
        return "no return because the call raises an exception"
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
        # Portable cases use the documented ordered result. Scalar-collapse cases
        # remain binding-only and never reach this projection.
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


def table(headers, rows):
    lines = ["      | " + " | ".join(headers) + " |"]
    for row in rows:
        lines.append("      | " + " | ".join(str(row[key]) for key in headers) + " |")
    return "\n".join(lines)


portable_groups = {"aliases": [], "abbreviations": [], "compatibility": []}
binding_rows = []
for case in manifest["cases"]:
    obs = observed[case["case_id"]]
    if case["disposition"] != "binding-only":
        row = {
            "case": case["case_id"],
            "request sequence": compact([generic_request(step) for step in case["steps"]]),
            "outcome trace": compact([
                generic_outcome(step["request"], step["call"])
                for step in obs["steps"]
            ]),
        }
        if case["disposition"] == "observed-compatibility":
            portable_groups["compatibility"].append(row)
        elif case["operation_ids"] == ["zone.define-alias", "zone.resolve"]:
            portable_groups["aliases"].append(row)
        else:
            portable_groups["abbreviations"].append(row)
    for index, step in enumerate(obs["steps"], 1):
        binding_rows.append({
            "binding step": f"{case['case_id']}-S{index:02d}",
            "case": case["case_id"], "operation": step["request"]["operation"],
            "context": step["request"]["context"],
            "arguments": compact(step["request"]["arguments"]),
            "native outcome": native(step["call"]),
            "diagnostics": diagnostics(step["call"]),
            "error clear": native(step["error_clear"]),
            "error before": native(step["error_before"]),
            "error after": native(step["error_after"]),
        })

FEATURES.mkdir(parents=True, exist_ok=True)
background = """  Background:
    Given a fresh timezone service with named-zone data version tzdata2026c
    And zone-name matching ignores letter case
"""
(FEATURES / "aliases.feature").write_text(f'''@portable @zone-names @observed-reference
Feature: Define and update timezone aliases
  A successful alias definition maps one supplied name to a resolvable named zone.
  Each example gives the complete ordered request sequence and literal outcomes.

{background}
  Scenario Outline: Apply an alias state sequence
    When I execute the typed zone-name requests <request sequence>
    Then the ordered outcomes are <outcome trace>

    Examples:
{table(["case", "request sequence", "outcome trace"], portable_groups["aliases"])}
''')
(FEATURES / "abbreviations.feature").write_text(f'''@portable @zone-names @observed-reference
Feature: Set named-zone preferences for timezone abbreviations
  An abbreviation preference is an ordered subset of named zones that have used it.
  Each example gives the complete ordered request sequence and literal outcomes.

{background}
  Scenario Outline: Apply an abbreviation preference sequence
    When I execute the typed zone-name requests <request sequence>
    Then the ordered outcomes are <outcome trace>

    Examples:
{table(["case", "request sequence", "outcome trace"], portable_groups["abbreviations"])}
''')
(FEATURES / "compatibility.feature").write_text(f'''@observed-compatibility @disputed @zone-names
Feature: Retain selected zone-name edge behavior
  These outcomes preserve selected unsupported shapes and collision behavior.
  They do not make an empty name, omitted field, extra field, or collision portable input.

{background}
  Scenario Outline: Retain a selected edge sequence
    When I execute the typed zone-name requests <request sequence>
    Then the observed ordered outcomes are <outcome trace>

    Examples:
{table(["case", "request sequence", "outcome trace"], portable_groups["compatibility"])}
''')
(FEATURES / "perl-binding.feature").write_text(f'''@source-binding @perl-binding @excluded-from-portable-handoff
Feature: Native zone-name customization carriers and diagnostics
  These rows retain each Perl calling context, native return, warning, and error read.

  Background:
    Given Perl loads Date-Manip 7.00 from the pinned local installation
    And every case has a fresh configured Date and timezone service
    And every native request clears and reads public error text before and reads it after

  Scenario Outline: Preserve every native call step
    Given native step <binding step> belongs to case <case>
    When Perl calls <operation> in <context> context with arguments <arguments>
    Then the native outcome is <native outcome>
    And its diagnostics are <diagnostics>
    And the public error clear outcome is <error clear>
    And the public error outcomes are <error before> before and <error after> after

    Examples:
{table(["binding step", "case", "operation", "context", "arguments", "native outcome", "diagnostics", "error clear", "error before", "error after"], binding_rows)}
''')

case_map = []
for case in manifest["cases"]:
    if case["disposition"] == "binding-only":
        portable_feature = None
    elif case["disposition"] == "observed-compatibility":
        portable_feature = "spec/drafts/zone-names/compatibility.feature"
    elif case["operation_ids"] == ["zone.define-alias", "zone.resolve"]:
        portable_feature = "spec/drafts/zone-names/aliases.feature"
    else:
        portable_feature = "spec/drafts/zone-names/abbreviations.feature"
    case_map.append({
        "case_id": case["case_id"], "operation_ids": case["operation_ids"],
        "partition_ids": case["partition_ids"], "profile": case["profile"],
        "disposition": case["disposition"], "typed_steps": case["steps"],
        "portable_feature": portable_feature,
        "binding_steps": [f"{case['case_id']}-S{i:02d}"
                          for i in range(1, len(case["steps"]) + 1)],
        "binding_feature": "spec/drafts/zone-names/perl-binding.feature",
        "observation": "docs/research/zone-names-family/observations.json",
    })
(FAMILY / "feature-map.json").write_text(json.dumps({
    "schema_version": 1,
    "canonical_operations": manifest["canonical_operations"],
    "supporting_operation": manifest["supporting_operation"],
    "portable_profile": {"named_zone_data": "tzdata2026c", "case_sensitive": False},
    "case_map": case_map,
}, indent=2, ensure_ascii=False) + "\n")

(FAMILY / "bindings.json").write_text(json.dumps({
    "schema_version": 1, "status": "research-only source binding map",
    "reference": "Date-Manip 7.00; tzdata2026c; tzcode2026c",
    "bindings": [
        {"operation_id": "zone.define-alias", "module": "Date::Manip::TZ",
         "callable": "define_alias", "call_shape": "receiver.define_alias(alias, zone)",
         "disposition": "public-oo-method"},
        {"operation_id": "zone.define-abbreviation", "module": "Date::Manip::TZ",
         "callable": "define_abbrev", "call_shape": "receiver.define_abbrev(abbreviation, zone...)",
         "disposition": "public-oo-method"},
        {"operation_id": "zone.resolve", "module": "Date::Manip::TZ",
         "callable": "zone", "call_shape": "receiver.zone(name)",
         "disposition": "public-oo-method", "role": "state observer"},
    ],
    "setup_calls": [
        {"operation_id": "date.create", "binding": "Date::Manip::Date->new"},
        {"operation_id": "config.apply-settings", "binding": "Date::Manip::Date->config"},
        {"operation_id": "object.read-timezone-service", "binding": "Date::Manip::Date->tz"},
        {"operation_id": "object.read-error", "binding": "Date::Manip::TZ->err"},
        {"operation_id": "zone.read-data-version", "binding": "Date::Manip::TZ->tzdata/tzcode"},
    ],
    "fixture": "docs/automation/reference-profiles.json#oo",
    "aliases": [],
}, indent=2) + "\n")

(FAMILY / "coverage-map.json").write_text(json.dumps({
    "schema_version": 1,
    "operation_partitions": [
        {"partition_id": "alias.add", "status": "observed-selected-not-complete",
         "case_ids": [c["case_id"] for c in manifest["cases"] if "alias.add" in c["partition_ids"]]},
        {"partition_id": "alias.reset-one", "status": "observed-selected-not-complete",
         "case_ids": ["ZN-ALIAS-OVERRIDE-BUILTIN"]},
        {"partition_id": "alias.reset-all", "status": "observed-selected-not-complete",
         "case_ids": ["ZN-ALIAS-RESET-ALL"]},
        {"partition_id": "alias.invalid", "status": "observed-selected-not-complete",
         "case_ids": [c["case_id"] for c in manifest["cases"] if "alias.invalid" in c["partition_ids"]]},
        {"partition_id": "abbrev.order", "status": "observed-selected-not-complete",
         "case_ids": [c["case_id"] for c in manifest["cases"] if "abbrev.order" in c["partition_ids"]]},
        {"partition_id": "abbrev.reset", "status": "observed-selected-not-complete",
         "case_ids": [c["case_id"] for c in manifest["cases"] if "abbrev.reset" in c["partition_ids"]]},
        {"partition_id": "abbrev.invalid", "status": "observed-selected-not-complete",
         "case_ids": [c["case_id"] for c in manifest["cases"] if "abbrev.invalid" in c["partition_ids"]]},
    ],
    "branch_evidence": [
        "Alias add, replacement, failed replacement, built-in override, per-name reset, and global reset are observed through public resolution.",
        "Abbreviation order, duplicate removal, zone-alias input, empty preference, per-name reset, and global reset are observed through public resolution.",
        "Abbreviation errors 1, 2, and 3 retain their ordered list returns; all scalar collapses are separately recorded as binding behavior.",
        "Case folding and an alias/abbreviation token collision are exercised on reused public services.",
    ],
    "remaining_domains": [
        "Other aliases, abbreviations, zone datasets, releases, and runtime versions.",
        "Other duplicate positions, longer orderings, and abbreviation histories outside the finite named examples.",
        "Reference, blessed, overloaded, Unicode, byte-encoded, and other native argument carriers.",
        "Interactions with offset preferences, date/DST filters, parsing, conversion, and configuration reloads.",
        "Concurrent mutation and state sharing between separately constructed services.",
    ],
    "completion_statement": "This closes only the selected public-call research batch. Every partition remains observed-selected-not-complete, and no executable BDD approval is claimed.",
}, indent=2) + "\n")
print(f"wrote 4 features, {len(case_map)} case mappings, {len(binding_rows)} binding steps")
