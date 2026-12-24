@navigation @edge
Feature: Stored-date navigation with partial clocks and at the limits
  A clock list is hour, minute, second; null leaves a leading field unchanged.

  Scenario Outline: Partial clocks and boundary dates [<case>]
    When the stored date "<initial receiver>" moves <direction> with <exact arguments>
    Then the move succeeds without error or warning
    And the stored wall value is "<wall result>"

    Examples:
      | case | direction | initial receiver | exact arguments | wall result |
      | NEXT-HOUR-ONLY | next | 2040-11-23 18:15:00 | [null, number 0, list [number 18, null, null]] | 2040-11-24 18:00:00 |
      | PREV-HOUR-ONLY | previous | 2040-11-23 18:15:00 | [null, number 0, list [number 18, null, null]] | 2040-11-23 18:00:00 |
      | PREV-CLOCK | previous | 2040-11-23 18:15:00 | [null, number 0, list [number 18, number 15, null]] | 2040-11-22 18:15:00 |
      | NEXT-CLOCK-AHEAD | next | 2040-11-23 18:15:00 | [null, number 0, list [number 19, null, null]] | 2040-11-23 19:00:00 |
      | NEXT-MINUTE-AHEAD | next | 2040-11-23 18:15:00 | [null, number 0, list [null, number 30, null]] | 2040-11-23 18:30:00 |
      | PREV-MINUTE-AHEAD | previous | 2040-11-23 18:15:00 | [null, number 0, list [null, number 30, null]] | 2040-11-23 17:30:00 |
      | NEXT-MINUTE-PASSED | next | 2040-11-23 18:15:00 | [null, number 0, list [null, number 10, null]] | 2040-11-23 19:10:00 |
      | PREV-MINUTE-PASSED | previous | 2040-11-23 18:15:00 | [null, number 0, list [null, number 10, null]] | 2040-11-23 18:10:00 |
      | PREV-MINUTE-EQUAL-STRICT | previous | 2040-11-23 18:15:00 | [null, number 0, list [null, number 15, null]] | 2040-11-23 17:15:00 |
      | PREV-MINUTE-EQUAL-INCLUSIVE | previous | 2040-11-23 18:15:00 | [null, number 1, list [null, number 15, null]] | 2040-11-23 18:15:00 |
      | NEXT-SECOND-AHEAD | next | 2040-11-23 18:15:00 | [null, number 0, list [null, null, number 30]] | 2040-11-23 18:15:30 |
      | PREV-SECOND-AHEAD | previous | 2040-11-23 18:15:00 | [null, number 0, list [null, null, number 30]] | 2040-11-23 18:14:30 |
      | NEXT-SECOND-EQUAL-STRICT | next | 2040-11-23 18:15:00 | [null, number 0, list [null, null, number 0]] | 2040-11-23 18:16:00 |
      | NEXT-SECOND-EQUAL-INCLUSIVE | next | 2040-11-23 18:15:00 | [null, number 1, list [null, null, number 0]] | 2040-11-23 18:15:00 |
      | NEXT-ALL-NULL-CLOCK | next | 2040-11-23 18:15:00 | [null, number 0, list [null, null, null]] | 2040-11-23 18:16:00 |
      | PREV-ALL-NULL-CLOCK | previous | 2040-11-23 18:15:00 | [null, number 0, list [null, null, null]] | 2040-11-23 18:14:00 |
      | NEXT-CURR2-HOUR-ONLY | next | 2040-11-23 18:15:00 | [number 5, number 2, list [number 18, null, null]] | 2040-11-30 18:00:00 |
      | PREV-CURR2-HOUR-ONLY | previous | 2040-11-23 18:15:00 | [number 5, number 2, list [number 18, null, null]] | 2040-11-23 18:00:00 |
      | NEXT-DOW-ZERO-IS-CLOCK | next | 2040-11-23 18:15:00 | [number 0, number 0, list [number 1, number 2, number 3]] | 2040-11-24 01:02:03 |
      | NEXT-END-OF-DAY | next | 2040-11-23 18:15:00 | [null, number 0, list [number 24, number 0, number 0]] | 2040-11-23 24:00:00 |
      | NEXT-DIGIT-TEXT | next | 2040-11-23 18:15:00 | [text "1", number 0] | 2040-11-26 18:15:00 |
      | NEXT-OVER-2038 | next | 2038-01-19 03:14:07 | [null, number 0, list [null, null, number 8]] | 2038-01-19 03:14:08 |
      | NEXT-EPOCH | next | 1969-12-31 23:59:59 | [null, number 0, list [number 0, number 0, number 0]] | 1970-01-01 00:00:00 |
      | NEXT-CENTURY | next | 1900-02-28 12:00:00 | [number 4, number 0] | 1900-03-01 12:00:00 |
      | NEXT-SECOND-PASSED | next | 2040-11-23 18:15:30 | [null, number 0, list [null, null, number 10]] | 2040-11-23 18:16:10 |
      | PREV-SECOND-LATER | previous | 2040-11-23 18:15:30 | [null, number 0, list [null, null, number 40]] | 2040-11-23 18:14:40 |
      | PREV-SUNDAY | previous | 2040-11-23 18:15:00 | [number 7, number 0] | 2040-11-18 18:15:00 |
      | PREV-SECOND-EARLIER | previous | 2040-11-23 18:15:30 | [null, number 0, list [null, null, number 10]] | 2040-11-23 18:15:10 |
      | PREV-WEEKDAY-CLOCK | previous | 2040-11-23 18:15:00 | [number 6, number 0, list [number 1, number 2, number 3]] | 2040-11-17 01:02:03 |

  @observed-compatibility @suspected-bug
  Scenario Outline: An impossible target reports success but loses the value [<case>]
    When the stored date "<initial receiver>" moves <direction> with <exact arguments>
    Then the move reports success but leaves an error set
    And the date exposes no value even after clearing the error

    Examples:
      | case | direction | initial receiver | exact arguments |
      | NEXT-HOUR-25 | next | 2040-11-23 18:15:00 | [null, number 0, list [number 25, number 0, number 0]] |
      | PREV-HOUR-25 | previous | 2040-11-23 18:15:00 | [null, number 0, list [number 25, number 0, number 0]] |
      | NEXT-PAST-LAST-YEAR | next | 9999-12-31 00:00:00 | [number 6, number 0] |

  Scenario Outline: Invalid weekday or weekday clock is rejected [<case>]
    When the stored date "<initial receiver>" moves <direction> with <exact arguments>
    Then the move fails with an error set
    And the date exposes no value while the error remains

    Examples:
      | case | direction | initial receiver | exact arguments |
      | NEXT-FRACTION-WEEKDAY | next | 2040-11-23 18:15:00 | [number 1.5, number 0] |
      | PREV-FRACTION-WEEKDAY | previous | 2040-11-23 18:15:00 | [number 1.5, number 0] |
      | NEXT-DOW-WITH-HOUR-25 | next | 2040-11-23 18:15:00 | [number 1, number 0, list [number 25, number 0, number 0]] |
