@gaps-current @portable
Feature: Undoing a duration, and differences at month ends

  "add" with 2 asks for the date that the duration would move onto the start date.
  It can fail when no such date exists.

  Scenario: GAP-ARI-001 calendar months back with no answer
    Given a date "d"
    When "d" does "parse" with ["2041-01-28 12:00:00"]
    And a duration "x"
    When "x" does "parse" with ["0:-1:0:-1:0:0:0"]
    Then "d" answers "add" with [{"value": "x"}, 2] as [null, "[calc] Unable to perform calculation"]

  Scenario: GAP-ARI-002 calendar month and week forward found by stepping back
    Given a date "d"
    When "d" does "parse" with ["2041-03-01 12:00:00"]
    And a duration "x"
    When "x" does "parse" with ["0:1:1:0:0:0:0"]
    Then "d" answers "add" with [{"value": "x"}, 2] as ["2041-01-22 12:00:00", ""]

  Scenario: GAP-ARI-003 calendar month and week forward found after one step
    Given a date "d"
    When "d" does "parse" with ["2041-05-01 12:00:00"]
    And a duration "x"
    When "x" does "parse" with ["0:1:1:0:0:0:0"]
    Then "d" answers "add" with [{"value": "x"}, 2] as ["2041-03-24 12:00:00", ""]

  Scenario: GAP-ARI-004 business month with no answer
    Given a date "d"
    When "d" does "parse" with ["2041-03-29 12:00:00"]
    And a duration "x"
    When "x" does "parse" with ["business 0:1:0:0:0:0:0"]
    Then "d" answers "add" with [{"value": "x"}, 2] as [null, "[calc] Unable to perform calculation"]

  Scenario: GAP-ARI-005 business month and week found by stepping forward
    Given a date "d"
    When "d" does "parse" with ["2041-01-03 12:00:00"]
    And a duration "x"
    When "x" does "parse" with ["business 0:1:1:0:0:0:0"]
    Then "d" answers "add" with [{"value": "x"}, 2] as ["2040-11-27 12:00:00", ""]

  Scenario: GAP-ARI-006 business month and week whose first guess is late
    Given a date "d"
    When "d" does "parse" with ["2041-03-01 12:00:00"]
    And a duration "x"
    When "x" does "parse" with ["business 0:1:1:0:0:0:0"]
    Then "d" answers "add" with [{"value": "x"}, 2] as ["2041-01-22 12:00:00", ""]

  Scenario: GAP-ARI-007 business month and week found after several steps
    Given a date "d"
    When "d" does "parse" with ["2041-04-03 12:00:00"]
    And a duration "x"
    When "x" does "parse" with ["business 0:1:1:0:0:0:0"]
    Then "d" answers "add" with [{"value": "x"}, 2] as ["2041-02-27 08:00:00", ""]

  Scenario: GAP-ARI-008 approximate difference that ends in a shorter month
    Given a date "a"
    When "a" does "parse" with ["2041-01-31 12:00:00"]
    Given a date "b"
    When "b" does "parse" with ["2041-02-28 08:00:00"]
    Then "a" answers "difference" with [{"value": "b"}, "approx"] as ["0:1:0:0:-4:0:0", ""]

  Scenario: GAP-ARI-009 business approximate difference that ends in a shorter month
    Given a date "a"
    When "a" does "parse" with ["2041-01-31 12:00:00"]
    Given a date "b"
    When "b" does "parse" with ["2041-02-28 08:00:00"]
    Then "a" answers "difference" with [{"value": "b"}, "bapprox"] as ["0:1:0:0:-4:0:0", ""]

  Scenario: GAP-ARI-010 subtracted approximate difference from a leap day
    Given a date "a"
    When "a" does "parse" with ["2041-03-31 12:00:00"]
    Given a date "b"
    When "b" does "parse" with ["2040-02-29 08:00:00"]
    Then "a" answers "difference" with [{"value": "b"}, 1, "approx"] as ["1:1:0:0:4:0:0", ""]
