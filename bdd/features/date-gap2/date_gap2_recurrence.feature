@date-gap2 @portable
Feature: Recurrence ranges that cannot be searched

  Scenario: DG2-REV-001 a minute range that ends at zero or starts at zero
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 5]
    Then "r" answers "frequency" with ["0:1*1:0:0:5-0:0"] as 0
    When "r" does "base" with ["2041-01-01"]
    When "r" does "range-start" with ["2041-01-01"]
    When "r" does "range-end" with ["2041-03-01"]
    Then "r" answers "occurrences" as []
    Then "r" answers "error" as "[_locate_n] Unable to find an interval in 5 attempts"

  Scenario: DG2-REV-002 a second range that ends at zero or starts at zero
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 5]
    Then "r" answers "frequency" with ["0:1*1:0:0:0:5-0"] as 0
    When "r" does "base" with ["2041-01-01"]
    When "r" does "range-start" with ["2041-01-01"]
    When "r" does "range-end" with ["2041-03-01"]
    Then "r" answers "occurrences" as []
    Then "r" answers "error" as "[_locate_n] Unable to find an interval in 5 attempts"

  Scenario: DG2-REV-003 a hour range that ends at zero or starts at zero
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 5]
    Then "r" answers "frequency" with ["0:1*1:0:5-0:0:0"] as 0
    When "r" does "base" with ["2041-01-01"]
    When "r" does "range-start" with ["2041-01-01"]
    When "r" does "range-end" with ["2041-03-01"]
    Then "r" answers "occurrences" as []
    Then "r" answers "error" as "[_locate_n] Unable to find an interval in 5 attempts"

  Scenario: DG2-REV-004 a year range that ends at zero or starts at zero
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 5]
    Then "r" answers "frequency" with ["*0-5:1:0:1:0:0:0"] as 0
    When "r" does "base" with ["2041-01-01"]
    When "r" does "range-start" with ["2041-01-01"]
    When "r" does "range-end" with ["2041-03-01"]
    Then "r" answers "occurrences" as []
    Then "r" answers "error" as "[dates] Value outside range [y]"

  Scenario: DG2-REV-005 a year, reversed, range that ends at zero or starts at zero
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 5]
    Then "r" answers "frequency" with ["*5-0:1:0:1:0:0:0"] as 0
    When "r" does "base" with ["2041-01-01"]
    When "r" does "range-start" with ["2041-01-01"]
    When "r" does "range-end" with ["2041-03-01"]
    Then "r" answers "occurrences" as []
    Then "r" answers "error" as "[dates] Value outside range [y]"

  Scenario: DG2-EDG-001 a slow yearly pattern that runs out at the last year
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 5]
    Then "r" answers "frequency" with ["1*12:0:31--1:0:0:0"] as 0
    When "r" does "base" with ["9999-01-01"]
    When "r" does "range-start" with ["9999-01-01"]
    When "r" does "range-end" with ["9999-12-30 00:00:00"]
    Then "r" answers "occurrences" as []
    Then "r" answers "error" as ""

  Scenario: DG2-EDG-002 stepping forward in a slow pattern at the last year
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 5]
    Then "r" answers "frequency" with ["1*12:0:31--1:0:0:0"] as 0
    When "r" does "base" with ["9999-01-01"]
    When "r" does "range-start" with ["9999-01-01"]
    When "r" does "range-end" with ["9999-12-30 00:00:00"]
    Then "r" answers "following" as [null, "Not found"]
    Then "r" answers "following" as [null, "Not found"]
    Then "r" answers "preceding" as [null, "Not found"]
    Then "r" answers "error" as ""

  Scenario: DG2-EDG-003 stepping backward first at the last year
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 5]
    Then "r" answers "frequency" with ["1*12:0:31--1:0:0:0"] as 0
    When "r" does "base" with ["9999-01-01"]
    When "r" does "range-start" with ["9999-01-01"]
    When "r" does "range-end" with ["9999-12-30 00:00:00"]
    Then "r" answers "preceding" as [null, "Not found"]
    Then "r" answers "following" as [null, "Not found"]
    Then "r" answers "error" as ""

  Scenario: DG2-EDG-004 unmodified range over a day that no month has
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 5]
    Then "r" answers "frequency" with ["1*2:0:30:0:0:0"] as 0
    When "r" does "base" with ["2041-01-01"]
    Then "r" answers "occurrences" with ["2041-01-01", "2043-01-01", 1] as []
    Then "r" answers "error" as ""

  Scenario: DG2-EDG-005 unmodified range over a slow pattern with no days
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 5]
    Then "r" answers "frequency" with ["1*2:0:29--3:0:0:0"] as 0
    When "r" does "base" with ["2041-01-01"]
    Then "r" answers "occurrences" with ["2041-01-01", "2043-01-01", 1] as []
    Then "r" answers "error" as ""

  @suspected-bug
  Scenario: DG2-EDG-006 a start at a midnight the zone skips
    Given the local zone "America/Sao_Paulo"
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 5]
    Then "r" answers "frequency" with ["1:0:0:0*0:0:0"] as 0
    When "r" does "base" with ["2017-10-15 12:00:00"]
    Then "r" answers "occurrences" with ["2017-10-01", "2017-10-20"] as []
    Then "r" answers "occurrence" with [0] as [null, "Base invalid"]
    Then "r" answers "error" as ""
