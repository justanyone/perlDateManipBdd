@gaps-current @portable
Feature: Recurrences that cannot produce their dates

  The attempt limit is the number of empty intervals that a search may pass.
  A limit of -1 fails at the first look.

  Scenario: GAP-RFL-001 a negative attempt limit on a plain monthly day
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", -1]
    And "r" does "frequency" with ["0:1*0:31:0:0:0"]
    And "r" does "base" with ["2041-01-31"]
    Then "r" answers "occurrences" with ["2041-01-01", "2041-06-15"] as []
    And the error of "r" is "[_locate_n] Unable to find an interval in -1 attempts"

  Scenario: GAP-RFL-002 a negative attempt limit on unmodified monthly days
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", -1]
    And "r" does "frequency" with ["0:1*0:31:0:0:0"]
    And "r" does "base" with ["2041-01-31"]
    Then "r" answers "occurrences" with ["2041-01-01", "2041-06-15", 1] as []
    And the error of "r" is "[_locate_n] Unable to find an interval in -1 attempts"

  Scenario: GAP-RFL-003 a negative attempt limit on a range counted from both ends
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", -1]
    And "r" does "frequency" with ["0:1*0:1--1:0:0:0"]
    And "r" does "base" with ["2041-01-31"]
    Then "r" answers "occurrences" with ["2041-01-01", "2041-03-15"] as []
    And the error of "r" is "[_locate_n] Unable to find an interval in -1 attempts"

  Scenario: GAP-RFL-004 a negative attempt limit on an unmodified range counted from both ends
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", -1]
    And "r" does "frequency" with ["0:1*0:1--1:0:0:0"]
    And "r" does "base" with ["2041-01-31"]
    Then "r" answers "occurrences" with ["2041-01-01", "2041-03-15", 1] as []
    And the error of "r" is "[_locate_n] Unable to find an interval in -1 attempts"

  Scenario: GAP-RFL-005 no empty interval allowed with a range counted from both ends
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 0]
    And "r" does "frequency" with ["0:1*0:30--1:0:0:0"]
    And "r" does "base" with ["2041-01-31"]
    Then "r" answers "occurrences" with ["2041-01-01", "2041-06-15"] as []
    And the error of "r" is "[_locate_n] Unable to find an interval in 0 attempts"
    And "r" answers "occurrences" with ["2041-02-28", "2041-06-15"] as []
    And "r" answers "occurrences" with ["2041-03-31", "2041-06-15"] as []

  Scenario: GAP-RFL-006 no empty interval allowed across a skipped local time
    Given the local zone "America/New_York"
    And a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 0]
    And "r" does "frequency" with ["0:0:0:1*2:30:0"]
    And "r" does "base" with ["2041-03-10"]
    Then "r" answers "occurrences" with ["2041-03-09", "2041-03-09 23:00:00"] as []
    And the error of "r" is "[_locate_n] Unable to find an interval in 0 attempts"

  Scenario: GAP-RFL-007 the skipped local time stops a search that starts on it
    Given the local zone "America/New_York"
    And a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 0]
    And "r" does "frequency" with ["0:0:0:1*2:30:0"]
    And "r" does "base" with ["2041-03-10"]
    Then "r" answers "occurrences" with ["2041-03-10", "2041-03-12"] as []
    And the error of "r" is "[_locate_n] Unable to find an interval in 0 attempts"

  Scenario: GAP-RFL-008 range counted from both ends with a skipped local time
    Given the local zone "America/New_York"
    And a recurrence "r"
    When "r" does "frequency" with ["0:1*0:10--22:2:30:0"]
    And "r" does "base" with ["2041-03-10"]
    Then "r" answers "occurrences" with ["2041-02-01", "2041-02-20"] as []
    And the error of "r" is ""

  Scenario: GAP-RFL-009 the limit of zero stops that search
    Given the local zone "America/New_York"
    And a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 0]
    And "r" does "frequency" with ["0:1*0:10--22:2:30:0"]
    And "r" does "base" with ["2041-03-10"]
    Then "r" answers "occurrences" with ["2041-03-01", "2041-05-01"] as []
    And the error of "r" is "[_locate_n] Unable to find an interval in 0 attempts"

  Scenario: GAP-RFL-010 a start value that holds a parse error
    Given a recurrence "r"
    And a date "bad"
    When "bad" does "parse" with ["junk"]
    And "r" does "frequency" with ["0:0:0:1:0:0:0"]
    And "r" does "range-start" with [{"value": "bad"}]
    Then "r" answers "occurrence" with [0] as [null, "Start invalid"]

  Scenario: GAP-RFL-011 an end value that holds a parse error
    Given a recurrence "r"
    And a date "bad"
    When "bad" does "parse" with ["junk"]
    And "r" does "frequency" with ["0:0:0:1:0:0:0"]
    And "r" does "range-end" with [{"value": "bad"}]
    Then "r" answers "occurrence" with [0] as [null, "End invalid"]

  Scenario: GAP-RFL-012 a base value that holds a parse error
    Given a recurrence "r"
    And a date "bad"
    When "bad" does "parse" with ["junk"]
    And "r" does "frequency" with ["0:0:0:1:0:0:0"]
    And "r" does "base" with [{"value": "bad"}]
    Then "r" answers "occurrence" with [0] as [null, "Base invalid"]

  Scenario: GAP-RFL-013 a shared start value that later fails to parse
    Given a recurrence "r"
    And a date "d"
    When "d" does "parse" with ["2041-01-01"]
    And "r" does "frequency" with ["0:0:0:1:0:0:0"]
    And "r" does "range-start" with [{"value": "d"}]
    And "d" does "parse" with ["junk"]
    Then "r" answers "occurrence" with [0] as [null, "Start invalid"]

  Scenario: GAP-RFL-014 an end argument that is neither text nor a date
    Given a recurrence "r"
    When "r" does "frequency" with ["0:0:0:1:0:0:0"]
    Then "r" answers "occurrences" with ["2041-01-01", {}] as []

  Scenario: GAP-RFL-015 dates asked of a recurrence without a frequency
    Given a recurrence "r"
    Then "r" answers "occurrences" with ["2041-01-01", "2041-02-01"] as []
    And "r" answers "following" as [null, 0]
    And "r" answers "preceding" as [null, 0]

  Scenario: GAP-RFL-016 no empty interval allowed after a start in a month with the day
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 0]
    And "r" does "frequency" with ["0:1*0:31:0:0:0"]
    And "r" does "base" with ["2041-01-31"]
    Then "r" answers "occurrences" with ["2041-04-01", "2041-06-15"] as []
    And the error of "r" is "[_locate_n] Unable to find an interval in 0 attempts"

