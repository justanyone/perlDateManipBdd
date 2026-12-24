@calendar @edge
Feature: Calendar boundaries of the supported years
  Day number 1 is 0001-01-01 in the calendar service and current profiles.
  The legacy profile counts from a year 0000, so its numbers are larger.

  Scenario Outline: Convert between civil dates and day numbers [<case>]
    When the <profile> profile computes <function> of <arguments>
    Then the computed value is <value>

    Examples:
      | case | profile | function | arguments | value |
      | DAY-NUMBER-1 | calendar-service | days-since-epoch-origin | [[1, 1, 1]] | 1 |
      | DAY-NUMBER-2 | calendar-service | days-since-epoch-origin | [[1970, 1, 1]] | 719163 |
      | DAY-NUMBER-3 | calendar-service | days-since-epoch-origin | [[9999, 12, 31]] | 3652059 |
      | DAY-NUMBER-INVERSE-1 | calendar-service | days-since-epoch-origin | [1] | [1, 1, 1] |
      | DAY-NUMBER-INVERSE-2 | calendar-service | days-since-epoch-origin | [366] | [2, 1, 1] |
      | DAY-NUMBER-INVERSE-3 | calendar-service | days-since-epoch-origin | [1461] | [4, 12, 31] |
      | DAY-NUMBER-INVERSE-4 | calendar-service | days-since-epoch-origin | [36524] | [100, 12, 31] |
      | DAY-NUMBER-INVERSE-5 | calendar-service | days-since-epoch-origin | [146097] | [400, 12, 31] |
      | DAY-NUMBER-INVERSE-6 | calendar-service | days-since-epoch-origin | [719163] | [1970, 1, 1] |
      | DAY-NUMBER-INVERSE-7 | calendar-service | days-since-epoch-origin | [730485] | [2000, 12, 31] |
      | DAY-NUMBER-INVERSE-8 | calendar-service | days-since-epoch-origin | [730486] | [2001, 1, 1] |
      | DAY-NUMBER-INVERSE-9 | calendar-service | days-since-epoch-origin | [3652059] | [9999, 12, 31] |
      | DAY-NUMBER-CURRENT-FIRST | current functional | days-since-epoch-origin | [1, 1, 1] | 1 |
      | DAY-NUMBER-CURRENT-LAST | current functional | days-since-epoch-origin | [12, 31, 9999] | 3652059 |

  @observed-compatibility
  Scenario Outline: Legacy day numbers count a year zero [<case>]
    When the <profile> profile computes <function> of <arguments>
    Then the computed value is <value>

    Examples:
      | case | profile | function | arguments | value |
      | DAY-NUMBER-LEGACY-FIRST | legacy functional | days-since-epoch-origin | [1, 1, "0001"] | 367 |
      | DAY-NUMBER-LEGACY-1970 | legacy functional | days-since-epoch-origin | [1, 1, 1970] | 719529 |
      | DAY-NUMBER-LEGACY-LAST | legacy functional | days-since-epoch-origin | [12, 31, 9999] | 3652425 |

  Scenario Outline: Weekday, ordinal and year length at the limits [<case>]
    When the <profile> profile computes <function> of <arguments>
    Then the computed value is <value>

    Examples:
      | case | profile | function | arguments | value |
      | WEEKDAY-FIRST-SERVICE | calendar-service | weekday | [[1, 1, 1]] | 1 |
      | WEEKDAY-LAST-SERVICE | calendar-service | weekday | [[9999, 12, 31]] | 5 |
      | ORDINAL-CENTURY-SERVICE | calendar-service | day-of-year | [[1900, 3, 1]] | 60 |
      | ORDINAL-400-SERVICE | calendar-service | day-of-year | [[2000, 3, 1]] | 61 |
      | ORDINAL-LAST-SERVICE | calendar-service | day-of-year | [[9999, 12, 31]] | 365 |
      | DAYS-1600-SERVICE | calendar-service | days-in-year | [1600] | 366 |
      | DAYS-1700-SERVICE | calendar-service | days-in-year | [1700] | 365 |
      | DAYS-9999-SERVICE | calendar-service | days-in-year | [9999] | 365 |
      | DAYS-0001-SERVICE | calendar-service | days-in-year | ["0001"] | 365 |
      | WEEKDAY-FIRST-CURRENT | current functional | weekday | [1, 1, 1] | 1 |
      | WEEKDAY-LAST-CURRENT | current functional | weekday | [12, 31, 9999] | 5 |
      | ORDINAL-CENTURY-CURRENT | current functional | day-of-year | [3, 1, 1900] | 60 |
      | ORDINAL-400-CURRENT | current functional | day-of-year | [3, 1, 2000] | 61 |
      | ORDINAL-LAST-CURRENT | current functional | day-of-year | [12, 31, 9999] | 365 |
      | DAYS-1600-CURRENT | current functional | days-in-year | [1600] | 366 |
      | DAYS-1700-CURRENT | current functional | days-in-year | [1700] | 365 |
      | DAYS-9999-CURRENT | current functional | days-in-year | [9999] | 365 |
      | DAYS-0001-CURRENT | current functional | days-in-year | ["0001"] | 365 |
      | WEEKDAY-FIRST-LEGACY | legacy functional | weekday | [1, 1, "0001"] | 1 |
      | WEEKDAY-LAST-LEGACY | legacy functional | weekday | [12, 31, 9999] | 5 |
      | ORDINAL-CENTURY-LEGACY | legacy functional | day-of-year | [3, 1, 1900] | 60 |
      | ORDINAL-400-LEGACY | legacy functional | day-of-year | [3, 1, 2000] | 61 |
      | ORDINAL-LAST-LEGACY | legacy functional | day-of-year | [12, 31, 9999] | 365 |
      | DAYS-1600-LEGACY | legacy functional | days-in-year | [1600] | 366 |
      | DAYS-1700-LEGACY | legacy functional | days-in-year | [1700] | 365 |
      | DAYS-9999-LEGACY | legacy functional | days-in-year | [9999] | 365 |
      | DAYS-0001-LEGACY | legacy functional | days-in-year | ["0001"] | 365 |

  Scenario Outline: Week-year starts and week counts at the limits [<case>]
    When the <profile> profile computes <function> of <arguments>
    Then the computed value is <value>

    Examples:
      | case | profile | function | arguments | value |
      | WEEK-START-1 | calendar-service | week-year-start | [1] | [1, 1, 1] |
      | WEEK-START-2 | calendar-service | week-year-start | [2] | [1, 12, 31] |
      | WEEK-START-1900 | calendar-service | week-year-start | [1900] | [1900, 1, 1] |
      | WEEK-START-2000 | calendar-service | week-year-start | [2000] | [2000, 1, 3] |
      | WEEK-START-9999 | calendar-service | week-year-start | [9999] | [9999, 1, 4] |
      | WEEK-COUNT-1 | calendar-service | weeks-in-year | [1] | 52 |
      | WEEK-COUNT-4 | calendar-service | weeks-in-year | [4] | 53 |
      | WEEK-COUNT-1900 | calendar-service | weeks-in-year | [1900] | 52 |
      | WEEK-COUNT-2004 | calendar-service | weeks-in-year | [2004] | 53 |
      | WEEK-COUNT-9998 | calendar-service | weeks-in-year | [9998] | 53 |
