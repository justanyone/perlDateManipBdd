#!/usr/bin/env python3
"""Render reviewed week-year-start feature drafts and exact mappings."""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
FAMILY = ROOT / "docs/research/week-year-start-family"
FEATURES = ROOT / "spec/drafts/week-year-starts"
manifest = json.loads((FAMILY / "cases.json").read_text())
evidence = json.loads((FAMILY / "observations.json").read_text())
observations = {row["case_id"]: row for row in evidence["observations"]}


def compact(value):
    return json.dumps(value, ensure_ascii=False, separators=(",", ":"))


def typed_value(value):
    if value is None:
        return {"kind": "absent"}
    if isinstance(value, str):
        return {"kind": "text", "value": value}
    if isinstance(value, bool):
        return {"kind": "boolean", "value": value}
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
        label = "list " if context == "list" else "array reference "
        return label + compact(value)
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
    settings = [{"name": arguments[index], "value": arguments[index + 1]}
                for index in range(0, len(arguments), 2)]
    return {"request": "apply calendar settings", "settings": settings}


configured_rows = []
endpoint_rows = []
unsupported_rows = []
state_rows = []
binding_rows = []
portable_mapping = {}
binding_mapping = {}
for case in manifest["cases"]:
    observed = observations[case["case_id"]]
    week_steps = [step for step in observed["steps"]
                  if step["request"]["operation"] == "week1_day1"]
    if case["category"] == "configured":
        config = case["steps"][0]["arguments"]
        result = portable_date(week_steps[0]["scalar"]["return"])
        row = {"case": case["case_id"], "profile": "fixed-calendar-service",
               "first weekday": config[1], "week-one rule": config[3],
               "year": case["steps"][1]["arguments"][0],
               "start date": compact(result)}
        configured_rows.append(row)
        portable_mapping[case["case_id"]] = {
            "feature": "spec/drafts/week-year-starts/configured-starts.feature", "row": row}
    elif case["category"] == "endpoint":
        request = case["steps"][0]
        row = {"case": case["case_id"], "profile": "fixed-calendar-service",
               "typed arguments": compact(typed_arguments(request["arguments"])),
               "start date": compact(portable_date(week_steps[0]["scalar"]["return"]))}
        endpoint_rows.append(row)
        portable_mapping[case["case_id"]] = {
            "feature": "spec/drafts/week-year-starts/endpoint-years.feature", "row": row}
    elif case["category"] == "unsupported-year":
        request = case["steps"][0]
        row = {"case": case["case_id"], "profile": "fixed-calendar-service",
               "typed arguments": compact(typed_arguments(request["arguments"])),
               "observed fields": compact(portable_date(week_steps[0]["scalar"]["return"])),
               "diagnostic class": generic_diagnostic(week_steps[0]["scalar"])}
        unsupported_rows.append(row)
        portable_mapping[case["case_id"]] = {
            "feature": "spec/drafts/week-year-starts/unsupported-year-inputs.feature", "row": row}
    else:
        dates = [portable_date(step["scalar"]["return"]) for step in week_steps]
        configs = [step for step in observed["steps"]
                   if step["request"]["operation"] == "config"]
        outcomes = ["rejected" if generic_diagnostic(step["scalar"]) != "none" else "accepted"
                    for step in configs]
        row = {"case": case["case_id"], "profile": "fixed-calendar-service",
               "request sequence": compact([public_step(step) for step in case["steps"]]),
               "start-date trace": compact(dates),
               "configuration outcome trace": compact(outcomes)}
        state_rows.append(row)
        portable_mapping[case["case_id"]] = {
            "feature": "spec/drafts/week-year-starts/configuration-state.feature", "row": row}

    for index, step in enumerate(observed["steps"], 1):
        binding_id = f"{case['case_id']}-S{index:02d}"
        row = {
            "binding step": binding_id, "case": case["case_id"],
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
            "error after": compact(step["error_after"]),
        }
        binding_rows.append(row)
        binding_mapping[binding_id] = row


def escape(value):
    return str(value).replace("\\", "\\\\").replace("|", "\\|").replace("\n", "\\n")


def table(headers, rows):
    lines = ["      | " + " | ".join(headers) + " |"]
    for row in rows:
        lines.append("      | " + " | ".join(escape(row[header]) for header in headers) + " |")
    return "\n".join(lines)


PROFILE = """  Background:
    Given the fixed calendar-service profile is
      | property | value |
      | calendar | proleptic Gregorian |
      | first weekday | Monday, numbered 1 where Monday=1 through Sunday=7 |
      | week-one rule | jan4, meaning week one contains January 4 |
      | language | English |
      | timezone | Etc/UTC |
      | reference clock | no clock input is used by this operation |
"""

FEATURES.mkdir(parents=True, exist_ok=True)
(FEATURES / "configured-starts.feature").write_text(f'''@portable @observed-reference @week-year-start
Feature: Week-year starts under selected valid week rules
  A week-year start is the first weekday of the configured first week.
  janN means week one contains January N, dowN means it contains the first
  occurrence of weekday N, and firstday uses the configured first weekday.

{PROFILE}
  Scenario Outline: Read a configured week-year start
    Given the first weekday is <first weekday>
    And the week-one rule is <week-one rule>
    When I request calendar.week-year-start for <year>
    Then the returned date record is <start date>
    And the request uses profile <profile>

    Examples:
{table(["case", "profile", "first weekday", "week-one rule", "year", "start date"], configured_rows)}
''')
(FEATURES / "endpoint-years.feature").write_text(f'''@portable @observed-reference @week-year-start
Feature: Week-year starts at supported year endpoints
  The supported endpoint results use the same fixed Gregorian week profile.

{PROFILE}
  Scenario Outline: Read the start at a supported endpoint year
    When I request calendar.week-year-start with typed arguments <typed arguments>
    Then the returned date record is <start date>
    And the request uses profile <profile>

    Examples:
{table(["case", "profile", "typed arguments", "start date"], endpoint_rows)}
''')
(FEATURES / "unsupported-year-inputs.feature").write_text(f'''@observed-compatibility @disputed @week-year-start
Feature: Week-year-start outcomes outside the supported year domain
  These rows preserve selected public outcomes without treating the input or
  returned fields as a valid civil date. Omitted, absent, and empty remain distinct.

{PROFILE}
  Scenario Outline: Retain a selected unsupported input outcome
    When I request calendar.week-year-start with typed arguments <typed arguments>
    Then the observed ordered fields are <observed fields>
    And the generic diagnostic class is <diagnostic class>
    And the request uses profile <profile>
    But the request remains outside the portable supported-year domain

    Examples:
{table(["case", "profile", "typed arguments", "observed fields", "diagnostic class"], unsupported_rows)}
''')
(FEATURES / "configuration-state.feature").write_text(f'''@portable @observed-reference @week-year-start @configuration-state
Feature: Week-year starts after configuration changes
  Every row is one reused calendar service and gives its complete ordered request sequence.
  Rejected configuration requests retain the preceding valid week settings.

{PROFILE}
  Scenario Outline: Read starts across a configuration sequence
    When I execute the public request sequence <request sequence>
    Then the returned start-date trace is <start-date trace>
    And the configuration outcome trace is <configuration outcome trace>
    And the request uses profile <profile>

    Examples:
{table(["case", "profile", "request sequence", "start-date trace", "configuration outcome trace"], state_rows)}
''')
(FEATURES / "perl-binding.feature").write_text(f'''@source-binding @perl-binding @excluded-from-portable-handoff
Feature: Native week-year-start request traces
  These rows retain every native return carrier, call context, diagnostic,
  captured standard-output value, and public error snapshot.

  Background:
    Given the pinned native calendar-service profile is
      | property | value |
      | module | Date::Manip::Base |
      | distribution version | 7.00 |
      | applied configuration | {escape(compact(evidence["observations"][0]["requested_configuration"]))} |
      | ForceDate handling | omitted because the Base service has no clock input |
      | environment | PATH=/usr/bin:/bin; TZ=Etc/UTC; LANG=C.UTF-8; LC_ALL=C.UTF-8; fixed Perl hash ordering |

  Scenario Outline: Retain one native request step
    Given the native profile is <profile>
    When binding step <binding step> executes <operation> with <typed arguments>
    Then its scalar outcome is <scalar outcome>
    And its repeated scalar outcome is <repeated scalar outcome>
    And its list-context outcome is <list-context outcome>
    And its scalar diagnostic is <scalar diagnostic>
    And its repeated scalar diagnostic is <repeated scalar diagnostic>
    And its list-context diagnostic is <list-context diagnostic>
    And its captured stdout is <captured stdout>
    And its public error changes from <error before> to <error after>

    Examples:
{table(["binding step", "case", "profile", "operation", "typed arguments",
       "scalar outcome", "repeated scalar outcome", "list-context outcome",
       "scalar diagnostic", "repeated scalar diagnostic", "list-context diagnostic",
       "captured stdout", "error before", "error after"], binding_rows)}
''')

(FAMILY / "feature-map.json").write_text(json.dumps({
    "schema_version": 1, "operation_id": manifest["operation_id"],
    "portable_features": [
        "spec/drafts/week-year-starts/configured-starts.feature",
        "spec/drafts/week-year-starts/endpoint-years.feature",
        "spec/drafts/week-year-starts/unsupported-year-inputs.feature",
        "spec/drafts/week-year-starts/configuration-state.feature"],
    "binding_feature": "spec/drafts/week-year-starts/perl-binding.feature",
    "prior_direct_cases": manifest["prior_direct_cases"],
    "portable_rows": {
        case_id: {**record, "row": {key: str(value) for key, value in record["row"].items()}}
        for case_id, record in portable_mapping.items()},
    "binding_rows": binding_mapping,
}, indent=2, sort_keys=True) + "\n")

(FAMILY / "source-review.json").write_text(json.dumps({
    "schema_version": 1, "reference": "Date-Manip 7.00",
    "public_entrypoints": [
        {"module": "Date::Manip::Base", "callable": "week1_day1",
         "source": "local/date-manip-7.00/lib/perl5/Date/Manip/Base.pm:626",
         "documentation": "local/date-manip-7.00/lib/perl5/Date/Manip/Base.pod:464",
         "use": "operation under observation"},
        {"module": "Date::Manip::Obj", "callable": "config",
         "source": "local/date-manip-7.00/lib/perl5/Date/Manip/Obj.pm:273",
         "use": "apply public FirstDay and Week1ofYear settings"},
        {"module": "Date::Manip::Obj", "callable": "err",
         "source": "local/date-manip-7.00/lib/perl5/Date/Manip/Obj.pm:331",
         "use": "record public error state"}],
    "private_source_inspection": [
        {"callable": "Date::Manip::Base::_week1_day1",
         "source": "local/date-manip-7.00/lib/perl5/Date/Manip/Base.pm:632-681",
         "disposition": "inspected to select observable public partitions; never called by the probe"}],
    "rule_documentation": "local/date-manip-7.00/lib/perl5/Date/Manip/Config.pod:251-278",
    "probe_private_calls": [],
}, indent=2, sort_keys=True) + "\n")

(FAMILY / "coverage-map.json").write_text(json.dumps({
    "schema_version": 1, "operation_id": manifest["operation_id"],
    "selected_case_count": len(manifest["cases"]),
    "selected_partition_ids": sorted({partition for case in manifest["cases"]
                                      for partition in case["partition_ids"]}),
    "prior_direct_case_count": len(manifest["prior_direct_cases"]),
    "source_coverage_measurement": "not performed for this family; no branch-completeness claim",
    "remaining_domains": [
        "other direct valid FirstDay and Week1ofYear cross-products already exercised indirectly by the accepted 105-setting week-count matrix",
        "other integral years and other releases or runtime versions",
        "signed, padded, whitespace, exponent, reference, Unicode-number, NaN, and infinity year carriers",
        "missing configuration names or values, other invalid setting spellings, and combined invalid-setting sequences",
        "configuration-file and environment-sourced week settings rather than direct public configuration",
        "source statement and branch execution through these public calls"],
    "status": "selected behavior evidence only; remaining domains explicit",
}, indent=2, sort_keys=True) + "\n")
