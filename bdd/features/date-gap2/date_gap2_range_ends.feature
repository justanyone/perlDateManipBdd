@date-gap2 @portable
Feature: Recurrence ranges that reach the last year

  @suspected-bug
  Scenario: DG2-END-001 a monthly pattern whose range reaches the last year
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 5]
    Then "r" answers "frequency" with ["0:1*0:1:0:0:0"] as 0
    When "r" does "base" with ["9999-10-01"]
    When "r" does "range-start" with ["9999-10-01"]
    When "r" does "range-end" with ["9999-12-30 00:00:00"]
    Then "r" refuses "occurrences"

  @suspected-bug
  Scenario: DG2-END-002 a slow pattern whose range reaches the last year
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 5]
    Then "r" answers "frequency" with ["1*12:0:1--5:0:0:0"] as 0
    When "r" does "base" with ["9999-01-01"]
    When "r" does "range-start" with ["9999-12-01"]
    When "r" does "range-end" with ["9999-12-30 00:00:00"]
    Then "r" refuses "occurrences"

  @suspected-bug
  Scenario: DG2-END-003 stepping back from the end of the last year
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 5]
    Then "r" answers "frequency" with ["0:1*0:1:0:0:0"] as 0
    When "r" does "base" with ["9999-10-01"]
    When "r" does "range-start" with ["9999-10-01"]
    When "r" does "range-end" with ["9999-12-30 00:00:00"]
    Then "r" refuses "preceding"

  Scenario: DG2-END-004 unmodified range of one month with no matching day
    Given a recurrence "r"
    When "r" does "configure" with ["maxrecurattempts", 5]
    Then "r" answers "frequency" with ["0:1*0:30--31:0:0:0"] as 0
    When "r" does "base" with ["2041-02-01"]
    Then "r" answers "occurrences" with ["2041-02-01", "2041-02-28", 1] as []
    Then "r" answers "error" as ""
