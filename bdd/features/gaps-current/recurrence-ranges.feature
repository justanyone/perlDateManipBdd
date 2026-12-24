@gaps-current @portable
Feature: Occurrences of a recurrence inside date ranges

  English ASCII profile, non-US numeric date order, local zone Etc/UTC unless a
  scenario names another, fixed clock 2040-02-28 10:20:30.

  Scenario: GAP-REC-001 months without the named day give nothing
    Given a recurrence "r"
    When "r" does "frequency" with ["0:1*0:31:0:0:0"]
    And "r" does "base" with ["2041-01-31"]
    Then "r" answers "occurrences" with ["2041-03-01", "2041-05-31"] as ["2041-03-31 00:00:00", "2041-05-31 00:00:00"]
    And "r" answers "occurrences" with ["2041-02-10", "2041-02-27"] as []
    And "r" answers "occurrences" with ["2041-01-01", "2041-02-27"] as ["2041-01-31 00:00:00"]

  Scenario: GAP-REC-002 a day range counted from both ends of the month
    Given a recurrence "r"
    When "r" does "frequency" with ["0:1*0:30--1:0:0:0"]
    And "r" does "base" with ["2041-01-31"]
    Then "r" answers "occurrences" with ["2041-03-01", "2041-05-01"] as ["2041-03-30 00:00:00", "2041-03-31 00:00:00", "2041-04-30 00:00:00"]
    And "r" answers "occurrences" with ["2041-02-01", "2041-04-01"] as ["2041-03-30 00:00:00", "2041-03-31 00:00:00"]
    And "r" answers "occurrences" with ["2041-02-10", "2041-02-27"] as []

  Scenario: GAP-REC-003 indexes count across months that have no occurrence
    Given a recurrence "r"
    When "r" does "frequency" with ["0:1*0:30--1:0:0:0"]
    And "r" does "base" with ["2041-02-10"]
    Then "r" answers "occurrence" with [1] as ["2041-03-31 00:00:00", 0]
    And "r" answers "occurrence" with [2] as ["2041-04-30 00:00:00", 0]
    And "r" answers "occurrence" with [-1] as ["2041-01-31 00:00:00", 0]
    And "r" answers "occurrence" with [-2] as ["2041-01-30 00:00:00", 0]

  Scenario: GAP-REC-004 a day range with an open start in a short month
    Given a recurrence "r"
    When "r" does "frequency" with ["*2041:2:0:-31-31:0:0:0"]
    Then "r" answers "occurrence-ends" with ["2041-01-01", "2041-12-31"] as [28, "2041-02-01 00:00:00", "2041-02-28 00:00:00"]

  Scenario: GAP-REC-005 a day range from the end of the month to a fixed day
    Given a recurrence "r"
    When "r" does "frequency" with ["*2041:2:0:-3-27:0:0:0"]
    Then "r" answers "occurrences" with ["2041-01-01", "2041-12-31"] as ["2041-02-26 00:00:00", "2041-02-27 00:00:00"]

  Scenario: GAP-REC-006 an hour range that starts at zero
    Given a recurrence "r"
    When "r" does "frequency" with ["*2041:1:0:1:0-2:0:0"]
    Then "r" answers "occurrences" with ["2041-01-01", "2041-12-31"] as ["2041-01-01 00:00:00", "2041-01-01 01:00:00", "2041-01-01 02:00:00"]

  Scenario: GAP-REC-007 a reversed hour range is reported when dates are asked
    Given a recurrence "r"
    When "r" does "frequency" with ["*2041:1:0:1:5-0:0:0"]
    Then "r" answers "occurrences" with ["2041-01-01", "2041-12-31"] as []
    And the error of "r" is "[dates] Range values reversed [h]"

  Scenario: GAP-REC-008 a year range that starts at zero is reported
    Given a recurrence "r"
    When "r" does "frequency" with ["*0-2:1:0:1:0:0:0"]
    Then "r" answers "occurrences" with ["2041-01-01", "2041-12-31"] as []
    And the error of "r" is "[dates] Value outside range [y]"

  Scenario: GAP-REC-009 every day of one year by day-of-year range
    Given a recurrence "r"
    When "r" does "frequency" with ["*2041:0:0:1--1:0:0:0"]
    Then "r" answers "occurrence-ends" with ["2041-01-01", "2041-12-31"] as [365, "2041-01-01 00:00:00", "2041-12-31 00:00:00"]

  Scenario: GAP-REC-010 listed dates outside the stored range are skipped
    Given a recurrence "r"
    When "r" does "frequency" with ["*2041:3,6:0:1:0:0:0"]
    Then "r" answers "occurrences" with ["2041-02-01", "2041-04-01"] as ["2041-03-01 00:00:00"]
    And "r" answers "occurrences" with ["2041-04-01", "2041-05-01"] as []
    And "r" answers "occurrences" with ["2041-07-01", "2041-12-31"] as []

  Scenario: GAP-REC-011 a stored range with no listed date gives an empty list
    Given a recurrence "r"
    When "r" does "frequency" with ["*2041:3,6:0:1:0:0:0"]
    And "r" does "range-start" with ["2041-01-01"]
    And "r" does "range-end" with ["2041-02-01"]
    Then "r" answers "occurrences" as []

  Scenario: GAP-REC-012 stepping past a stored range with no listed date
    Given a recurrence "r"
    When "r" does "frequency" with ["*2041:3,6:0:1:0:0:0"]
    And "r" does "range-start" with ["2041-07-01"]
    And "r" does "range-end" with ["2041-12-31"]
    Then "r" answers "occurrences" as []
    And "r" answers "following" as ["2041-03-01 00:00:00", 0]
    And "r" answers "preceding" as [null, 0]

  Scenario: GAP-REC-013 a fixed time that the zone skips is left out of a list
    Given the local zone "America/New_York"
    And a recurrence "r"
    When "r" does "frequency" with ["*2041:3:0:9,10,11:2:30:0"]
    Then "r" answers "occurrences" with ["2041-01-01", "2041-12-31"] as ["2041-03-09 02:30:00", "2041-03-11 02:30:00"]

  Scenario: GAP-REC-014 a daily time on the day the zone skips it
    Given the local zone "America/New_York"
    And a recurrence "r"
    When "r" does "frequency" with ["0:0:0:1*2:30:0"]
    And "r" does "base" with ["2041-03-10"]
    Then "r" answers "occurrence" with [0] as [null, 0]
    And "r" answers "occurrence" with [-1] as ["2041-03-09 02:30:00", 0]
    And "r" answers "occurrence" with [1] as ["2041-03-11 02:30:00", 0]
    And "r" answers "occurrences" with ["2041-03-10", "2041-03-12", 0] as ["2041-03-11 02:30:00"]
    And "r" answers "occurrences" with ["2041-03-10", "2041-03-12", 1] as ["2041-03-11 02:30:00", "2041-03-12 02:30:00"]

  Scenario: GAP-REC-015 modifier that asks for the nearest working day going forward first
    Given a recurrence "r"
    When "r" does "frequency" with ["*2041:3:0:10,16,17:12:0:0"]
    And "r" does "modifiers" with ["cwn"]
    Then "r" answers "occurrences" with ["2041-01-01", "2041-12-31"] as ["2041-03-11 12:00:00", "2041-03-15 12:00:00", "2041-03-18 12:00:00"]

  Scenario: GAP-REC-016 modifier that asks for the nearest working day going back first
    Given a recurrence "r"
    When "r" does "frequency" with ["*2041:3:0:10,16,17:12:0:0"]
    And "r" does "modifiers" with ["cwp"]
    Then "r" answers "occurrences" with ["2041-01-01", "2041-12-31"] as ["2041-03-11 12:00:00", "2041-03-15 12:00:00", "2041-03-18 12:00:00"]

  Scenario: GAP-REC-017 changing modifiers after a listing of fixed dates
    Given a recurrence "r"
    When "r" does "frequency" with ["*2041:3:0:10,16,17:12:0:0"]
    Then "r" answers "occurrences" with ["2041-01-01", "2041-12-31"] as ["2041-03-10 12:00:00", "2041-03-16 12:00:00", "2041-03-17 12:00:00"]
    When "r" does "modifiers" with ["cwn"]
    Then "r" answers "occurrences" with ["2041-01-01", "2041-12-31"] as []

  Scenario: GAP-REC-018 an unknown modifier in a list
    Given a recurrence "r"
    When "r" does "frequency" with ["*2041:1:0:1:0:0:0"]
    Then "r" answers "modifiers" with ["ibd,xx"] as 1
    And the error of "r" is "[modifiers] Invalid modifier: xx"
