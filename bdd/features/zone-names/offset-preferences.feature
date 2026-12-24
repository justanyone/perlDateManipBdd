@zone-names
Feature: Prefer named zones for a fixed offset
  A preference reorders or restricts the zones that an offset selects.

  Background:
    Given a fresh timezone service with named-zone data version tzdata2026c
    And zone-name matching ignores letter case

  Scenario: Prefer zones for an offset and reset one preference
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve all matching zones | ["+05:45"] | {"kind": "matching zones", "values": ["Asia/Kathmandu"]} |
      | set offset zone preference | ["+05:45", "Asia/Kathmandu"] | {"kind": "accepted", "result": []} |
      | resolve all matching zones | ["+05:45"] | {"kind": "matching zones", "values": ["Asia/Kathmandu"]} |
      | set offset zone preference | ["+05:45", "reset"] | {"kind": "reset accepted", "result": [0]} |
      | resolve all matching zones | ["+05:45"] | {"kind": "matching zones", "values": ["Asia/Kathmandu"]} |
    Then every zone-name request has its listed outcome

  Scenario: Reorder the zones preferred for a whole-hour offset
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set offset zone preference | ["-05:00", "America/Chicago", "America/New_York"] | {"kind": "accepted", "result": []} |
      | resolve all matching zones | ["-05:00"] | {"kind": "matching zones", "values": ["America/Chicago", "America/New_York"]} |
      | resolve first matching zone | ["-05:00", "stdonly"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve first matching zone | ["-05:00", "dstonly"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | set offset zone preference | ["reset"] | {"kind": "reset accepted", "result": [0]} |
      | resolve first matching zone | ["-05:00"] | {"kind": "first matching zone", "value": "America/New_York"} |
    Then every zone-name request has its listed outcome

  Scenario: Limit a preference to standard time
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set offset zone preference | ["-05:00", "stdonly", "America/Toronto"] | {"kind": "accepted", "result": []} |
      | resolve first matching zone | ["-05:00", "stdonly"] | {"kind": "first matching zone", "value": "America/Toronto"} |
      | resolve first matching zone | ["-05:00", "dstonly"] | {"kind": "first matching zone", "value": "America/Chicago"} |
    Then every zone-name request has its listed outcome

  Scenario: Limit a preference to daylight time
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set offset zone preference | ["-05:00", "dstonly", "America/Chicago"] | {"kind": "accepted", "result": []} |
      | resolve first matching zone | ["-05:00", "dstonly"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve first matching zone | ["-05:00", "stdonly"] | {"kind": "first matching zone", "value": "America/New_York"} |
    Then every zone-name request has its listed outcome

  Scenario: The std keyword keeps both kinds
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set offset zone preference | ["-05:00", "std", "America/Chicago"] | {"kind": "accepted", "result": []} |
      | resolve first matching zone | ["-05:00", "stdonly"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve first matching zone | ["-05:00", "dstonly"] | {"kind": "first matching zone", "value": "America/Chicago"} |
    Then every zone-name request has its listed outcome

  Scenario: Offset preferences given as three numbers
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set offset zone preference | [[-5, 0, 0], "America/Toronto"] | {"kind": "accepted", "result": []} |
      | resolve first matching zone | ["-05:00", "stdonly"] | {"kind": "first matching zone", "value": "America/Toronto"} |
    Then every zone-name request has its listed outcome

  Scenario: Reject offset preferences
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set offset zone preference | ["abc", "America/Chicago"] | {"kind": "rejected", "reason": "invalid offset", "result": [9]} |
      | set offset zone preference | ["+99:00", "America/Chicago"] | {"kind": "rejected", "reason": "invalid offset", "result": [9]} |
      | set offset zone preference | ["+00:00:01", "America/Chicago"] | {"kind": "rejected", "reason": "offset used by no zone", "result": [1]} |
      | set offset zone preference | ["+05:45", "dstonly", "Asia/Kathmandu"] | {"kind": "rejected", "reason": "offset has no zone of that kind", "result": [2]} |
      | set offset zone preference | ["+05:45", "No/Such_Zone"] | {"kind": "rejected", "reason": "unknown zone", "result": [3, "No/Such_Zone"]} |
      | set offset zone preference | ["+05:45", "America/Chicago"] | {"kind": "rejected", "reason": "zone has not used offset", "result": [4, "America/Chicago"]} |
      | set offset zone preference | ["-05:00", "dstonly", "America/Panama"] | {"kind": "rejected", "reason": "zone has not used offset with that kind", "result": [5, "America/Panama"]} |
      | set offset zone preference | ["-05:00", "US/Eastern"] | {"kind": "rejected", "reason": "unknown zone", "result": [3, "US/Eastern"]} |
    Then every zone-name request has its listed outcome
