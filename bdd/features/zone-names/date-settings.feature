@zone-names
Feature: Select the zone through date and zone settings
  The reference clock starts at 2040-02-28 10:20:30 in Etc/UTC.

  Background:
    Given a fresh timezone service with named-zone data version tzdata2026c
    And zone-name matching ignores letter case

  Scenario: A forced date in a named zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["ForceDate", "2040-07-01-12:00:00,America/Chicago"] | {"kind": "applied"} |
      | read current instant | ["%Y-%m-%d %H:%M:%S %Z %z"] | {"kind": "current instant", "value": "2040-07-01 12:00:00 CDT -0500"} |
      | resolve first matching zone | [] | {"kind": "first matching zone", "value": "America/Chicago"} |
    Then every zone-name request has its listed outcome

  Scenario: A forced date written with compact digits
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["ForceDate", "2040070112:00:00,Asia/Kathmandu"] | {"kind": "applied"} |
      | read current instant | ["%Y-%m-%d %H:%M:%S %Z %z"] | {"kind": "current instant", "value": "2040-07-01 12:00:00 +0545 +0545"} |
    Then every zone-name request has its listed outcome

  Scenario: A forced date without a zone uses the system zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["ForceDate", "2040-07-01-12:00:00"] | {"kind": "applied"} |
      | read current instant | ["%Y-%m-%d %H:%M:%S"] | {"kind": "current instant", "value": "2040-07-01 12:00:00"} |
    Then every zone-name request has its listed outcome

  @observed-compatibility @disputed
  Scenario: Daylight flag chooses the overlap occurrence
    # Suspected defect: the daylight flag does not reach the current instant.
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["ForceDate", "2040-11-04-01:30:00,stdonly,America/Chicago"] | {"kind": "applied"} |
      | read current instant | ["%Y-%m-%d %H:%M:%S %Z %z"] | {"kind": "current instant", "value": "2040-11-04 01:30:00 CST -0600"} |
      | set date setting | ["ForceDate", "2040-11-04-01:30:00,dstonly,America/Chicago"] | {"kind": "applied"} |
      | read current instant | ["%Y-%m-%d %H:%M:%S %Z %z"] | {"kind": "current instant", "value": "2040-11-04 01:30:00 CST -0600"} |
      | set date setting | ["ForceDate", "2040-11-04-01:30:00,std,America/Chicago"] | {"kind": "applied"} |
      | read current instant | ["%Y-%m-%d %H:%M:%S %Z %z"] | {"kind": "current instant", "value": "2040-11-04 01:30:00 CST -0600"} |
      | set date setting | ["ForceDate", "2040-11-04-01:30:00,dst,America/Chicago"] | {"kind": "applied"} |
      | read current instant | ["%Y-%m-%d %H:%M:%S %Z %z"] | {"kind": "current instant", "value": "2040-11-04 01:30:00 CST -0600"} |
    Then every zone-name request has its listed outcome

  Scenario: A forced date in a daylight gap is refused
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["ForceDate", "2040-07-01-12:00:00,Europe/Paris"] | {"kind": "applied"} |
      | set date setting | ["ForceDate", "2040-03-11-02:30:00,America/Chicago"] | {"kind": "applied"} |
      | read current instant | ["%Y-%m-%d %H:%M:%S %Z %z"] | {"kind": "current instant", "value": "2040-07-01 12:00:00 CEST +0200"} |
    Then every zone-name request has its listed outcome

  Scenario: Two abbreviations in one request
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set abbreviation zone preference | ["CDT", "America/Chicago"] | {"kind": "accepted", "result": []} |
      | set abbreviation zone preference | ["PDT", "America/Los_Angeles"] | {"kind": "accepted", "result": []} |
      | resolve first matching zone | ["CDT", "PDT"] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | ["NPT", "CDT"] | {"kind": "unrecognized request", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: A forced date without a zone falls in a system zone gap
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set environment | ["BDDZONE", "America/Chicago"] | {"kind": "applied"} |
      | discovery methods | ["env", "zone", "BDDZONE"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "America/Chicago"} |
      | set date setting | ["ForceDate", "2040-03-11-02:30:00"] | {"kind": "applied"} |
      | read current instant | ["%Y-%m-%d %H:%M:%S %Z %z"] | {"kind": "current instant", "value": "2040-02-28 10:20:30 UTC +0000"} |
      | set date setting | ["ForceDate", "2040-07-01-12:00:00"] | {"kind": "applied"} |
      | read current instant | ["%Y-%m-%d %H:%M:%S %Z %z"] | {"kind": "current instant", "value": "2040-07-01 12:00:00 CDT -0500"} |
    Then every zone-name request has its listed outcome

  Scenario: A forced date inside a gap of its zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["ForceDate", "2040-03-11-02:30:00,America/Chicago"] | {"kind": "applied"} |
      | read current instant | ["%Z %z"] | {"kind": "current instant", "value": "UTC +0000"} |
    Then every zone-name request has its listed outcome

  Scenario: The current time set in a named zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["ForceDate", "now,America/Chicago"] | {"kind": "applied"} |
      | read current instant | ["%Z %z"] | {"kind": "current instant", "value": "CST -0600"} |
    Then every zone-name request has its listed outcome

  Scenario: The system clock read as a zone time
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["ForceDate", "zone,Asia/Tokyo"] | {"kind": "applied"} |
      | read current instant | ["%Z %z"] | {"kind": "current instant", "value": "JST +0900"} |
    Then every zone-name request has its listed outcome

  Scenario: A zone keyword without a zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["ForceDate", "zone"] | {"kind": "applied"} |
      | read current instant | ["%Z %z"] | {"kind": "current instant", "value": "UTC +0000"} |
    Then every zone-name request has its listed outcome

  Scenario: An unknown zone for the current time
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["ForceDate", "now,No/Such_Zone"] | {"kind": "applied"} |
      | read current instant | ["%Z %z"] | {"kind": "current instant", "value": "UTC +0000"} |
    Then every zone-name request has its listed outcome

  Scenario: A daylight only forced date in winter
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["ForceDate", "2040-01-15-12:00:00,America/Chicago,dstonly"] | {"kind": "applied"} |
      | read current instant | ["%Z %z"] | {"kind": "current instant", "value": "UTC +0000"} |
    Then every zone-name request has its listed outcome

  Scenario: A standard only forced date in summer
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["ForceDate", "2040-07-15-12:00:00,America/Chicago,stdonly"] | {"kind": "applied"} |
      | read current instant | ["%Z %z"] | {"kind": "current instant", "value": "UTC +0000"} |
    Then every zone-name request has its listed outcome

  Scenario: Two dates or two flags in one request are refused
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve first matching zone | [[2040, 1, 1, 0, 0, 0], [2041, 1, 1, 0, 0, 0]] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | ["std", "dst"] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | ["2040-01-01", "2041-01-01"] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | ["2040-01-01", "CST"] | {"kind": "unrecognized request", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: A zone setting that names no zone changes nothing
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["tz", "No/Such_Zone"] | {"kind": "applied"} |
      | set date setting | ["setdate", "now,No/Such_Zone"] | {"kind": "applied"} |
      | read current instant | ["%Z"] | {"kind": "current instant", "value": "UTC"} |
    Then every zone-name request has its listed outcome

  Scenario: Invalid zone or value is refused
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["ForceDate", "2040-07-01-12:00:00,No/Such_Zone"] | {"kind": "applied"} |
      | set date setting | ["ForceDate", "yesterday"] | {"kind": "applied"} |
      | read current instant | ["%Y-%m-%d %H:%M:%S %Z %z"] | {"kind": "current instant", "value": "2040-02-28 10:20:30 UTC +0000"} |
      | resolve first matching zone | [] | {"kind": "first matching zone", "value": "Etc/UTC"} |
    Then every zone-name request has its listed outcome

  Scenario: A set date in a zone keeps the zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["SetDate", "2040-07-01-12:00:00,Europe/Paris"] | {"kind": "applied"} |
      | read current instant | ["%Y-%m-%d %Z %z"] | {"kind": "current instant", "value": "2040-07-01 CEST +0200"} |
      | resolve first matching zone | [] | {"kind": "first matching zone", "value": "Europe/Paris"} |
    Then every zone-name request has its listed outcome

  Scenario: Now in another zone sets the zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["SetDate", "now,Asia/Kathmandu"] | {"kind": "applied"} |
      | read current instant | ["%Z %z"] | {"kind": "current instant", "value": "+0545 +0545"} |
      | resolve first matching zone | [] | {"kind": "first matching zone", "value": "Asia/Kathmandu"} |
      | set date setting | ["ForceDate", "now,std,Asia/Tokyo"] | {"kind": "applied"} |
      | read current instant | ["%Z %z"] | {"kind": "current instant", "value": "JST +0900"} |
    Then every zone-name request has its listed outcome

  Scenario: Converting now to a zone sets the zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["SetDate", "zone,Asia/Kathmandu"] | {"kind": "applied"} |
      | read current instant | ["%Z %z"] | {"kind": "current instant", "value": "+0545 +0545"} |
      | set date setting | ["ForceDate", "zone,stdonly,Asia/Tokyo"] | {"kind": "applied"} |
      | read current instant | ["%Z %z"] | {"kind": "current instant", "value": "JST +0900"} |
    Then every zone-name request has its listed outcome

  Scenario: Resetting to now clears a forced date
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["ForceDate", "2000-01-01-00:00:00,Asia/Tokyo"] | {"kind": "applied"} |
      | set date setting | ["SetDate", "now"] | {"kind": "applied"} |
      | resolve first matching zone | [] | {"kind": "first matching zone", "value": "Etc/UTC"} |
      | read current instant | ["%Z"] | {"kind": "current instant", "value": "UTC"} |
    Then every zone-name request has its listed outcome

  Scenario: The older time zone setting selects the zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["TZ", "Asia/Tokyo"] | {"kind": "applied"} |
      | resolve first matching zone | [] | {"kind": "first matching zone", "value": "Asia/Tokyo"} |
      | read current instant | ["%Z %z"] | {"kind": "current instant", "value": "JST +0900"} |
    Then every zone-name request has its listed outcome

  Scenario: A refused time zone setting keeps the zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set date setting | ["TZ", "No/Such_Zone"] | {"kind": "applied"} |
      | resolve first matching zone | [] | {"kind": "first matching zone", "value": "Etc/UTC"} |
    Then every zone-name request has its listed outcome
