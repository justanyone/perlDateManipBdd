@zone-names
Feature: Resolve zones from names, abbreviations, offsets and civil dates
  Criteria may be given in any order. A list of six numbers is a civil date and
  a list of three numbers is an offset. An empty text means that nothing matches;
  null means that the request is not accepted.

  Background:
    Given a fresh timezone service with named-zone data version tzdata2026c
    And zone-name matching ignores letter case

  Scenario: No criteria selects the configured zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve first matching zone | [] | {"kind": "first matching zone", "value": "Etc/UTC"} |
    Then every zone-name request has its listed outcome

  Scenario: Zone names, aliases and abbreviations ignore letter case
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve first matching zone | ["asia/KATHMANDU"] | {"kind": "first matching zone", "value": "Asia/Kathmandu"} |
      | resolve first matching zone | ["uTc"] | {"kind": "first matching zone", "value": "Etc/UTC"} |
      | resolve first matching zone | ["Utc"] | {"kind": "first matching zone", "value": "Etc/UTC"} |
      | resolve first matching zone | ["GMT"] | {"kind": "first matching zone", "value": "Etc/GMT"} |
      | resolve first matching zone | ["Z"] | {"kind": "first matching zone", "value": "Z"} |
      | resolve first matching zone | ["utc"] | {"kind": "first matching zone", "value": "Etc/UTC"} |
      | resolve first matching zone | ["Zulu"] | {"kind": "first matching zone", "value": "Etc/UTC"} |
    Then every zone-name request has its listed outcome

  Scenario: Unknown names have no resolution
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve first matching zone | ["No/Such_Zone"] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | ["America/New York"] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | ["qqqq"] | {"kind": "unrecognized request", "value": null} |
      | resolve all matching zones | ["No/Such_Zone"] | {"kind": "unrecognized request", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: An ambiguous abbreviation lists several zones in preference order
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve first matching zone | ["CST"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve first matching zone | ["IST"] | {"kind": "first matching zone", "value": "Asia/Kolkata"} |
      | resolve first matching zone | ["BST"] | {"kind": "first matching zone", "value": "Europe/London"} |
    Then every zone-name request has its listed outcome

  Scenario: Daylight flags narrow an abbreviation
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve first matching zone | ["EST", "stdonly"] | {"kind": "first matching zone", "value": "America/Panama"} |
      | resolve first matching zone | ["EDT", "stdonly"] | {"kind": "no matching zone", "value": ""} |
      | resolve first matching zone | ["EDT", "dstonly"] | {"kind": "first matching zone", "value": "America/New_York"} |
      | resolve first matching zone | ["EDT", "dst"] | {"kind": "first matching zone", "value": "America/New_York"} |
      | resolve first matching zone | ["EDT", "std"] | {"kind": "first matching zone", "value": "America/New_York"} |
      | resolve first matching zone | ["EST", "dstonly"] | {"kind": "first matching zone", "value": "America/Panama"} |
      | resolve first matching zone | ["BST", "stdonly"] | {"kind": "first matching zone", "value": "Europe/London"} |
      | resolve first matching zone | ["BST", "dstonly"] | {"kind": "first matching zone", "value": "Europe/London"} |
    Then every zone-name request has its listed outcome

  Scenario: An offset selects zones that use it
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve first matching zone | ["+05:45"] | {"kind": "first matching zone", "value": "Asia/Kathmandu"} |
      | resolve first matching zone | ["+0545"] | {"kind": "first matching zone", "value": "Asia/Kathmandu"} |
      | resolve first matching zone | ["-03:30"] | {"kind": "first matching zone", "value": "America/St_Johns"} |
      | resolve first matching zone | ["+10:30"] | {"kind": "first matching zone", "value": "Australia/Lord_Howe"} |
      | resolve first matching zone | [[5, 45, 0]] | {"kind": "first matching zone", "value": "Asia/Kathmandu"} |
      | resolve first matching zone | ["-05:00", "stdonly"] | {"kind": "first matching zone", "value": "America/New_York"} |
      | resolve first matching zone | ["-05:00", "dstonly"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve first matching zone | ["+00:00:00"] | {"kind": "first matching zone", "value": "Europe/Lisbon"} |
    Then every zone-name request has its listed outcome

  Scenario: Second-level historical offsets are resolvable
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve first matching zone | ["-05:50:36"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve first matching zone | ["+00:06:04"] | {"kind": "first matching zone", "value": "Europe/Andorra"} |
      | resolve first matching zone | ["-00:25:21"] | {"kind": "first matching zone", "value": "Europe/Dublin"} |
      | resolve first matching zone | [[-5, -50, -36]] | {"kind": "first matching zone", "value": "America/Chicago"} |
    Then every zone-name request has its listed outcome

  Scenario: Offsets no zone uses have no resolution
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve first matching zone | ["+00:00:01"] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | ["+23:59:59"] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | ["+99:00"] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | [[99, 0, 0]] | {"kind": "unrecognized request", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: Abbreviation and offset together intersect
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve first matching zone | ["IST", "+05:30"] | {"kind": "first matching zone", "value": "Asia/Kolkata"} |
      | resolve first matching zone | ["IST", "+01:00"] | {"kind": "first matching zone", "value": "Europe/Dublin"} |
      | resolve first matching zone | ["CST", "-06:00"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve first matching zone | ["CST", "+08:00"] | {"kind": "first matching zone", "value": "Asia/Taipei"} |
      | resolve first matching zone | ["CST", "+09:00"] | {"kind": "no matching zone", "value": ""} |
      | resolve first matching zone | ["EST", "+05:45"] | {"kind": "no matching zone", "value": ""} |
    Then every zone-name request has its listed outcome

  Scenario: A zone name is checked against other criteria
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve first matching zone | ["America/Chicago", "CST"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve first matching zone | ["America/Chicago", "EDT"] | {"kind": "no matching zone", "value": ""} |
      | resolve first matching zone | ["America/Chicago", "-06:00"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve first matching zone | ["America/Chicago", "+05:45"] | {"kind": "no matching zone", "value": ""} |
      | resolve first matching zone | ["America/Chicago", "CST", "-06:00", "stdonly"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve first matching zone | ["America/Chicago", "CST", "dstonly"] | {"kind": "no matching zone", "value": ""} |
    Then every zone-name request has its listed outcome

  @observed-compatibility @disputed
  Scenario: A civil date keeps zones whose periods contain it
    # Suspected defect: a civil date given as text is never accepted.
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve first matching zone | [[2040, 7, 1, 12, 0, 0], "America/Chicago"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve first matching zone | [[2040, 7, 1, 12, 0, 0], "America/Chicago", "CDT"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve first matching zone | [[2040, 7, 1, 12, 0, 0], "America/Chicago", "CST"] | {"kind": "no matching zone", "value": ""} |
      | resolve first matching zone | [[2040, 7, 1, 12, 0, 0], "EDT"] | {"kind": "first matching zone", "value": "America/New_York"} |
      | resolve first matching zone | [[2040, 1, 15, 12, 0, 0], "-05:00"] | {"kind": "first matching zone", "value": "Pacific/Easter"} |
      | resolve first matching zone | [[2040, 7, 1, 12, 0, 0], "-05:00"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve first matching zone | ["2040-07-01 12:00:00", "America/Chicago", "stdonly"] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | ["2040-07-01 12:00:00", "America/Chicago", "dstonly"] | {"kind": "unrecognized request", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: A civil date in a daylight gap matches no period
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve first matching zone | [[2040, 3, 11, 2, 30, 0], "America/Chicago"] | {"kind": "no matching zone", "value": ""} |
      | resolve first matching zone | [[2040, 3, 11, 3, 30, 0], "America/Chicago"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve all matching zones | [[2040, 3, 11, 2, 30, 0], "America/New_York"] | {"kind": "matching zones", "values": []} |
    Then every zone-name request has its listed outcome

  Scenario: A civil date in a daylight overlap matches both periods
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve first matching zone | [[2040, 11, 4, 1, 30, 0], "America/Chicago", "CDT"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve first matching zone | [[2040, 11, 4, 1, 30, 0], "America/Chicago", "CST"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve first matching zone | [[2040, 11, 4, 1, 30, 0], "America/Chicago", "-05:00"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | resolve first matching zone | [[2040, 11, 4, 1, 30, 0], "America/Chicago", "-06:00", "stdonly"] | {"kind": "first matching zone", "value": "America/Chicago"} |
    Then every zone-name request has its listed outcome

  Scenario: A date alone or with a flag applies to the configured zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve first matching zone | [[2040, 7, 1, 12, 0, 0]] | {"kind": "first matching zone", "value": "Etc/UTC"} |
      | resolve first matching zone | [[2040, 7, 1, 12, 0, 0], "dstonly"] | {"kind": "no matching zone", "value": ""} |
      | resolve first matching zone | ["stdonly"] | {"kind": "first matching zone", "value": "Etc/UTC"} |
      | resolve first matching zone | ["dstonly"] | {"kind": "first matching zone", "value": "Etc/UTC"} |
    Then every zone-name request has its listed outcome

  Scenario: Repeated or malformed criteria are not a request
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve first matching zone | ["America/Chicago", "Europe/London"] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | ["EST", "CST"] | {"kind": "no matching zone", "value": ""} |
      | resolve first matching zone | ["+05:00", "+06:00"] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | [[5, 0, 0], [6, 0, 0]] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | ["stdonly", "dstonly"] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | [[2040, 1, 1, 0, 0, 0], [2040, 1, 1, 0, 0, 0]] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | [[1, 2]] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | [{"a": 1}] | {"kind": "unrecognized request", "value": null} |
      | resolve first matching zone | ["2040-01-01 00:00:00", "2040-01-01 00:00:00"] | {"kind": "unrecognized request", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: A custom abbreviation preference takes part in resolution
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set abbreviation zone preference | ["CST", "Asia/Shanghai", "America/Chicago"] | {"kind": "accepted", "result": []} |
      | resolve first matching zone | ["CST"] | {"kind": "first matching zone", "value": "Asia/Shanghai"} |
      | resolve all matching zones | ["CST"] | {"kind": "matching zones", "values": ["Asia/Shanghai", "America/Chicago"]} |
      | resolve first matching zone | ["CST", "-06:00"] | {"kind": "first matching zone", "value": "America/Chicago"} |
      | set abbreviation zone preference | ["reset", "x"] | {"kind": "reset accepted", "result": [0]} |
      | resolve first matching zone | ["CST"] | {"kind": "first matching zone", "value": "America/Chicago"} |
    Then every zone-name request has its listed outcome

  Scenario: Aliases list every match as one zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | define zone alias | ["desk", "Asia/Kathmandu"] | {"kind": "accepted", "status": 0} |
      | resolve all matching zones | ["desk"] | {"kind": "matching zones", "values": ["Asia/Kathmandu"]} |
      | resolve all matching zones | ["desk", "+05:45"] | {"kind": "matching zones", "values": ["Asia/Kathmandu"]} |
      | resolve all matching zones | ["desk", "+05:30"] | {"kind": "matching zones", "values": ["Asia/Kathmandu"]} |
      | define zone alias | ["desk", "reset"] | {"kind": "accepted", "status": 0} |
      | resolve all matching zones | ["desk"] | {"kind": "unrecognized request", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: Abbreviation list request
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | resolve all matching zones | ["NPT"] | {"kind": "matching zones", "values": ["America/Adak", "America/Goose_Bay", "America/Nome", "America/St_Johns"]} |
      | resolve all matching zones | ["+0545"] | {"kind": "matching zones", "values": ["Asia/Kathmandu"]} |
      | resolve all matching zones | ["LMT", "-05:50:36"] | {"kind": "unrecognized request", "value": null} |
    Then every zone-name request has its listed outcome
