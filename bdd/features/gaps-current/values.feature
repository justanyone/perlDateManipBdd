@gaps-current @portable
Feature: Duration and calendar service values

  Scenario: GAP-VAL-001 adding an estimated and an exact duration
    Given a duration "a"
    When "a" does "parse" with ["0:0:0:0:1:0:0"]
    Given a duration "b"
    When "b" does "parse" with ["1.5 years"]
    Then "b" answers "amount" as "1:6:0:0:0:0:0"
    Then "a" answers "sum" with [{"value": "b"}] as ["1:6:0:0:1:0:0", ""]
    Then "b" answers "sum" with [{"value": "a"}] as ["1:6:0:0:1:0:0", ""]

  Scenario: GAP-VAL-002 assigning a whole list under the older name for standard mode
    Given a duration "a"
    Then "a" answers "assign" with ["normal", [0, 0, 0, 0, 1, 0, 0]] as 0
    Then "a" answers "amount" as "0:0:0:0:1:0:0"

  Scenario: GAP-VAL-003 assigning fields together with an unknown mode
    Given a duration "a"
    Then "a" answers "assign" with [{"delta": [0, 0, 0, 1, 0, 0, 0], "mode": "bogus"}] as 1
    And the error of "a" is "[set] Unknown value for mode: bogus"

  Scenario: GAP-VAL-004 assigning a non-numeric field
    Given a duration "a"
    Then "a" answers "assign" with [{"business": [1, 2, "x", 1, 0, 0, 0]}] as 1
    And the error of "a" is "[set] Non-numerical field"

  Scenario: GAP-VAL-005 assigning one non-numeric named field
    Given a duration "a"
    Then "a" answers "assign" with [{"y": "x"}] as 1
    And the error of "a" is "[set] Option y requires a numerical value"

  Scenario: GAP-VAL-006 assigning fractions as an estimate
    Given a duration "a"
    Then "a" answers "assign" with [{"type": "estimated", "delta": [0, 0, 0, 1.5, 0, 0, 0]}] as 0
    Then "a" answers "amount" as "0:0:0:1:12:0:0"

  Scenario: GAP-VAL-007 printing twice from one duration
    Given a duration "a"
    When "a" does "parse" with ["1 day 2 hours"]
    Then "a" answers "format" with ["%dv %hv"] as ["1 2"]
    Then "a" answers "format" with ["%dv"] as ["1"]

  Scenario: GAP-VAL-008 splitting a fraction of a year
    Then "root" answers "split" with ["delta", "1.5:0:0:0:0:0:0"] as [1, 6, 0, 0, 0, 0, 0]

  Scenario: GAP-VAL-009 joining with the old third argument
    Then "root" answers "join" with ["delta", [1, 2, 3], 1] as "0:0:0:0:1:2:3"

  Scenario: GAP-VAL-010 splitting hours past a day
    Then "root" answers "split" with ["hms", "99:00:00"] as null

  Scenario: GAP-VAL-011 splitting an offset of a whole day
    Then "root" answers "split" with ["offset", "+24:00:00"] as null

  Scenario: GAP-VAL-012 splitting a negative offset below a minute
    Then "root" answers "split" with ["offset", "-00:00:30"] as [0, 0, -30]

  Scenario: GAP-VAL-013 joining a delta with a non-numeric field
    Then "root" answers "join" with ["delta", [0, 0, 0, 0, "x", 0, 0]] as null

  Scenario: GAP-VAL-014 joining an offset with mixed signs
    Then "root" answers "join" with ["offset", [1, -2, 3]] as null

  Scenario: GAP-VAL-015 splitting a time whose seconds pass a minute
    Then "root" answers "split" with ["time", "00:00:99"] as [0, 1, 39]

  Scenario: GAP-VAL-016 an unknown setting read from the calendar side
    Then "root" answers "calendar-setting" with ["nonexistent"] as ""

  Scenario: GAP-VAL-017 an unknown setting read from the date side
    Then "root" answers "setting" with ["nonexistent"] as ""

  Scenario: GAP-VAL-018 an unknown setting read from the zone side
    Then "root" answers "zone-setting" with ["nonexistent"] as ""

  Scenario: GAP-VAL-019 text date converted between zones
    Then "root" answers "zone-convert" with ["2041010203:04:05", "America/Chicago", "Europe/London"] as [0, [2041, 1, 2, 9, 4, 5], "GMT"]

  Scenario: GAP-VAL-020 unreadable text date converted between zones
    Then "root" answers "zone-convert" with ["junk", "America/Chicago", "Europe/London"] as [4]

  Scenario: GAP-VAL-021 converting from GMT
    Then "root" answers "zone-convert" with [[2041, 1, 2, 3, 4, 5], "Etc/GMT", "Asia/Tokyo"] as [0, [2041, 1, 2, 12, 4, 5], "JST"]

  Scenario: GAP-VAL-022 converting to GMT
    Then "root" answers "zone-convert" with [[2041, 1, 2, 3, 4, 5], "Asia/Tokyo", "Etc/GMT"] as [0, [2041, 1, 1, 18, 4, 5], "GMT"]
