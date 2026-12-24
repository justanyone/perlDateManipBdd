@edge-calendar
Feature: Replace one field of a date
  A replacement never rolls over: the new combination must exist.

  @suspected-bug
  Scenario Outline: Replace a field with a value at its limit: differs from the independent answer [<case>]
    Given the date "<date>"
    When I set the <field> to "<value>"
    Then the request is "<result>"

    Examples:
      | case        | date                | field  | value | result              | independent result |
      | CAL-SET-001 | 2040-01-31 10:20:30 | month  | 2     | 2040-02-31 10:20:30 | refused            |
      | CAL-SET-002 | 2040-01-31 10:20:30 | month  | 4     | 2040-04-31 10:20:30 | refused            |
      | CAL-SET-003 | 2040-01-31 10:20:30 | month  | 0     | 2040-00-31 10:20:30 | refused            |
      | CAL-SET-004 | 2040-01-31 10:20:30 | month  | 13    | 2040-13-31 10:20:30 | refused            |
      | CAL-SET-005 | 2040-01-31 10:20:30 | day    | 32    | 2040-01-32 10:20:30 | refused            |
      | CAL-SET-006 | 2040-01-31 10:20:30 | day    | 0     | 2040-01-00 10:20:30 | refused            |
      | CAL-SET-007 | 2040-01-31 10:20:30 | hour   | 24    | 2040-01-31 24:20:30 | refused            |
      | CAL-SET-008 | 2040-01-31 10:20:30 | hour   | -1    | 2040-01-31 -1:20:30 | refused            |
      | CAL-SET-009 | 2040-01-31 10:20:30 | minute | 60    | 2040-01-31 10:60:30 | refused            |
      | CAL-SET-010 | 2040-01-31 10:20:30 | second | 60    | 2040-01-31 10:20:60 | refused            |
      | CAL-SET-011 | 2040-02-29 10:20:30 | year   | 2039  | 2039-02-29 10:20:30 | refused            |
      | CAL-SET-012 | 2040-02-29 10:20:30 | year   | 2100  | 2100-02-29 10:20:30 | refused            |
      | CAL-SET-013 | 2040-02-29 10:20:30 | year   | 1900  | 1900-02-29 10:20:30 | refused            |
      | CAL-SET-014 | 2040-02-29 10:20:30 | day    | 30    | 2040-02-30 10:20:30 | refused            |
      | CAL-SET-015 | 2040-12-31 23:59:59 | month  | 11    | 2040-11-31 23:59:59 | refused            |
      | CAL-SET-016 | 2039-02-28 00:00:00 | day    | 29    | 2039-02-29 00:00:00 | refused            |

  Scenario Outline: Replace a field with a value at its limit [<case>]
    Given the date "<date>"
    When I set the <field> to "<value>"
    Then the request is "<result>"

    Examples:
      | case        | date                | field  | value | result              |
      | CAL-SET-017 | 2040-01-31 10:20:30 | month  | 3     | 2040-03-31 10:20:30 |
      | CAL-SET-018 | 2040-01-31 10:20:30 | month  | 12    | 2040-12-31 10:20:30 |
      | CAL-SET-019 | 2040-01-31 10:20:30 | day    | 31    | 2040-01-31 10:20:30 |
      | CAL-SET-020 | 2040-01-31 10:20:30 | day    | 1     | 2040-01-01 10:20:30 |
      | CAL-SET-021 | 2040-01-31 10:20:30 | hour   | 23    | 2040-01-31 23:20:30 |
      | CAL-SET-022 | 2040-01-31 10:20:30 | hour   | 0     | 2040-01-31 00:20:30 |
      | CAL-SET-023 | 2040-01-31 10:20:30 | minute | 59    | 2040-01-31 10:59:30 |
      | CAL-SET-024 | 2040-01-31 10:20:30 | minute | 0     | 2040-01-31 10:00:30 |
      | CAL-SET-025 | 2040-01-31 10:20:30 | second | 59    | 2040-01-31 10:20:59 |
      | CAL-SET-026 | 2040-01-31 10:20:30 | second | 0     | 2040-01-31 10:20:00 |
      | CAL-SET-027 | 2040-01-31 10:20:30 | year   | 1     | 0001-01-31 10:20:30 |
      | CAL-SET-028 | 2040-01-31 10:20:30 | year   | 9999  | 9999-01-31 10:20:30 |
      | CAL-SET-029 | 2040-02-29 10:20:30 | year   | 2044  | 2044-02-29 10:20:30 |
      | CAL-SET-030 | 2040-02-29 10:20:30 | year   | 2400  | 2400-02-29 10:20:30 |
      | CAL-SET-031 | 2040-02-29 10:20:30 | year   | 2000  | 2000-02-29 10:20:30 |
      | CAL-SET-032 | 2040-02-29 10:20:30 | day    | 28    | 2040-02-28 10:20:30 |
      | CAL-SET-033 | 2040-02-29 10:20:30 | month  | 4     | 2040-04-29 10:20:30 |
      | CAL-SET-034 | 2040-02-29 10:20:30 | month  | 1     | 2040-01-29 10:20:30 |
      | CAL-SET-035 | 2040-12-31 23:59:59 | month  | 10    | 2040-10-31 23:59:59 |

  Scenario Outline: Replace a field with a value at its limit: refused [<case>]
    Given the date "<date>"
    When I set the <field> to "<value>"
    Then the request is refused

    Examples:
      | case        | date                | field | value |
      | CAL-SET-036 | 2040-01-31 10:20:30 | year  | 0     |
      | CAL-SET-037 | 2040-01-31 10:20:30 | year  | 10000 |

  Scenario Outline: Replace the whole clock [<case>]
    Given the date "2040-02-29 10:20:30"
    When I set the time to "<time>"
    Then the request is "<result>"

    Examples:
      | case        | time     | result              |
      | CAL-SET-038 | 00:00:00 | 2040-02-29 00:00:00 |
      | CAL-SET-039 | 23:59:59 | 2040-02-29 23:59:59 |

  @suspected-bug
  Scenario Outline: Replace the whole clock: differs from the independent answer [<case>]
    A date text reads hour 24 as the next midnight.
    Given the date "2040-02-29 10:20:30"
    When I set the time to "<time>"
    Then the request is "<result>"

    Examples:
      | case        | time     | result              | independent result |
      | CAL-SET-040 | 24:00:00 | 2040-02-29 24:00:00 | refused            |

  Scenario Outline: Replace the whole clock: refused [<case>]
    Given the date "2040-02-29 10:20:30"
    When I set the time to "<time>"
    Then the request is refused

    Examples:
      | case        | time     |
      | CAL-SET-041 | 24:00:01 |
      | CAL-SET-042 | 23:59:60 |
      | CAL-SET-043 | 12:60:00 |

  @suspected-bug
  Scenario: The date after setting a month without that day, then a repair
    Given the date "2040-01-31 10:20:30"
    When I set the month to "2"
    Then the date is "2040-02-31 10:20:30"
    And the date in universal time is "2040-03-02 10:20:30"
    When I set the day to "15"
    Then the date is "2040-02-15 10:20:30"
    When I read the date "2041-03-04 05:06:07"
    Then the date is "2041-03-04 05:06:07"
    When I set the day to "31"
    Then the date is "2041-03-31 05:06:07"

  @suspected-bug
  Scenario: The date after setting an hour past the day, then a repair
    Given the date "2040-01-31 10:20:30"
    When I set the hour to "25"
    Then the date is "2040-01-31 25:20:30"
    And the date in universal time is "2040-02-01 01:20:30"
    When I set the day to "15"
    Then the date is "2040-01-15 25:20:30"
    When I read the date "2041-03-04 05:06:07"
    Then the date is "2041-03-04 05:06:07"
    When I set the day to "31"
    Then the date is "2041-03-31 05:06:07"

  Scenario: A failed reading and then a good one
    Given the date "2040-01-31 10:20:30"
    When I read the date "2040-02-30"
    Then the request is refused
    And the date is refused
    When I set the day to "1"
    Then the request is refused
    When I seek forward strictly to Monday
    Then the request is refused
    When I read the date "2040-02-29"
    Then the date is "2040-02-29 00:00:00"
    And the date in universal time is "2040-02-29 00:00:00"

  Scenario: Month and day are replaced in the order that keeps each step real
    Given the date "2040-01-31 00:00:00"
    When I set the day to "29"
    And I set the month to "2"
    Then the date is "2040-02-29 00:00:00"
    When I read the date "2040-01-31 00:00:00"
    And I set the day to "1"
    And I set the month to "4"
    And I set the day to "30"
    Then the date is "2040-04-30 00:00:00"

  Scenario Outline: Replace a field so that the clock falls in or beside a skipped hour: refused [<case>]
    Given the clock is "2040-02-28 10:20:30 America/New_York"
    And the date "<date>"
    When I set the <field> to "<value>"
    Then the request is refused

    Examples:
      | case        | date                | field | value |
      | CAL-SET-044 | 2040-03-10 02:30:00 | day   | 11    |
      | CAL-SET-045 | 2040-03-11 01:30:00 | hour  | 2     |
      | CAL-SET-046 | 2040-02-11 02:30:00 | month | 3     |
      | CAL-SET-047 | 2041-03-11 02:30:00 | year  | 2040  |

  Scenario Outline: Replace a field so that the clock falls in or beside a skipped hour [<case>]
    Given the clock is "2040-02-28 10:20:30 America/New_York"
    And the date "<date>"
    When I set the <field> to "<value>"
    Then the request is "<result>"

    Examples:
      | case        | date                | field | value | result              |
      | CAL-SET-048 | 2040-03-11 01:30:00 | hour  | 3     | 2040-03-11 03:30:00 |
      | CAL-SET-049 | 2040-03-11 01:59:59 | hour  | 1     | 2040-03-11 01:59:59 |
      | CAL-SET-050 | 2040-03-11 03:00:00 | hour  | 1     | 2040-03-11 01:00:00 |

  Scenario Outline: Choose the side of a repeated hour while replacing a field [<case>]
    Given the clock is "2040-02-28 10:20:30 America/New_York"
    And the date "<date>"
    When I set the <field> to "<value>" in <kind> time
    Then the date with its zone is "<result>"

    Examples:
      | case        | date                | field  | value | kind     | result                        |
      | CAL-SET-051 | 2040-11-04 03:30:00 | hour   | 1     | daylight | 2040-11-04 01:30:00 EDT -0400 |
      | CAL-SET-052 | 2040-11-04 01:30:00 | minute | 59    | daylight | 2040-11-04 01:59:00 EDT -0400 |
      | CAL-SET-053 | 2040-11-03 01:30:00 | day    | 4     | daylight | 2040-11-04 01:30:00 EDT -0400 |
      | CAL-SET-054 | 2040-11-04 03:30:00 | hour   | 1     | standard | 2040-11-04 01:30:00 EST -0500 |
      | CAL-SET-055 | 2040-11-04 01:30:00 | minute | 59    | standard | 2040-11-04 01:59:00 EST -0500 |
      | CAL-SET-056 | 2040-11-03 01:30:00 | day    | 4     | standard | 2040-11-04 01:30:00 EST -0500 |
