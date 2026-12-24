@navigation
Feature: Move a stored date to a previous or next weekday or clock occurrence
  English, zone Etc/UTC, reference clock 2040-02-28 10:20:30, weeks start Monday,
  Monday is weekday 1. In the arguments, null means an absent value and a list
  is one argument. A value is written as YYYY-MM-DD HH:MM:SS.

  Scenario Outline: Navigate valid weekday and clock predicates [<case>]
    When the stored date "<initial receiver>" moves <direction> with <exact arguments>
    Then the move succeeds without error or warning
    And the stored wall value is "<wall result>"
    And the stored UTC value is "<GMT result>"

    Examples:
      | case | direction | initial receiver | exact arguments | wall result | GMT result |
      | NAV-OO-NEXT-WEEKDAY-MATCH-CURR0 | next | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 0] | 2040-11-30 18:15:00 | 2040-11-30 18:15:00 |
      | NAV-OO-NEXT-WEEKDAY-MATCH-CURR1 | next | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 1] | 2040-11-23 18:15:00 | 2040-11-23 18:15:00 |
      | NAV-OO-NEXT-WEEKDAY-MATCH-CURR2 | next | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 2] | 2040-11-30 18:15:00 | 2040-11-30 18:15:00 |
      | NAV-OO-NEXT-WEEKDAY-CURR2-LATER | next | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 2, list [number 19, number 30, number 0]] | 2040-11-23 19:30:00 | 2040-11-23 19:30:00 |
      | NAV-OO-PREV-WEEKDAY-MATCH-CURR0 | previous | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 0] | 2040-11-16 18:15:00 | 2040-11-16 18:15:00 |
      | NAV-OO-PREV-WEEKDAY-MATCH-CURR1 | previous | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 1] | 2040-11-23 18:15:00 | 2040-11-23 18:15:00 |
      | NAV-OO-PREV-WEEKDAY-MATCH-CURR2 | previous | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 2] | 2040-11-16 18:15:00 | 2040-11-16 18:15:00 |
      | NAV-OO-PREV-WEEKDAY-CURR2-EARLIER | previous | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 2, list [number 12, number 30, number 0]] | 2040-11-23 12:30:00 | 2040-11-23 12:30:00 |
      | NAV-OO-PREV-WEEKDAY-CURR2-LATER | previous | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 2, list [number 19, number 30, number 0]] | 2040-11-16 19:30:00 | 2040-11-16 19:30:00 |
      | NAV-OO-NEXT-WEEKDAY-NONMATCH | next | 2040-11-23 18:15:00 Etc/UTC | [number 7, number 0] | 2040-11-25 18:15:00 | 2040-11-25 18:15:00 |
      | NAV-OO-PREV-WEEKDAY-NONMATCH | previous | 2040-11-23 18:15:00 Etc/UTC | [number 4, number 1] | 2040-11-22 18:15:00 | 2040-11-22 18:15:00 |
      | NAV-OO-NEXT-WEEKDAY-FULL-CLOCK | next | 2040-11-23 18:15:00 Etc/UTC | [number 4, number 1, list [number 12, number 30, number 45]] | 2040-11-29 12:30:45 | 2040-11-29 12:30:45 |
      | NAV-OO-PREV-WEEKDAY-SHORT-CLOCK | previous | 2040-11-23 18:15:00 Etc/UTC | [number 4, number 1, list [number 12, number 30]] | 2040-11-22 12:30:00 | 2040-11-22 12:30:00 |
      | NAV-OO-NEXT-CLOCK-EXACT-CURR0 | next | 2040-11-23 18:15:00 Etc/UTC | [null, number 0, list [number 18, number 15, null]] | 2040-11-24 18:15:00 | 2040-11-24 18:15:00 |
      | NAV-OO-NEXT-CLOCK-EXACT-CURR1 | next | 2040-11-23 18:15:00 Etc/UTC | [null, number 1, list [number 18, number 15, null]] | 2040-11-23 18:15:00 | 2040-11-23 18:15:00 |
      | NAV-OO-NEXT-CLOCK-EXACT-CURR2 | next | 2040-11-23 18:15:00 Etc/UTC | [null, number 2, list [number 18, number 15, null]] | 2040-11-23 18:15:00 | 2040-11-23 18:15:00 |
      | NAV-OO-PREV-CLOCK-EXACT-CURR0 | previous | 2040-11-23 18:15:00 Etc/UTC | [null, number 0, list [number 18, number 15, null]] | 2040-11-22 18:15:00 | 2040-11-22 18:15:00 |
      | NAV-OO-PREV-CLOCK-EXACT-CURR1 | previous | 2040-11-23 18:15:00 Etc/UTC | [null, number 1, list [number 18, number 15, null]] | 2040-11-23 18:15:00 | 2040-11-23 18:15:00 |
      | NAV-OO-NEXT-MINUTE-EXACT-CURR0 | next | 2040-11-23 18:15:00 Etc/UTC | [null, number 0, list [null, number 15, null]] | 2040-11-23 19:15:00 | 2040-11-23 19:15:00 |
      | NAV-OO-NEXT-MINUTE-EXACT-CURR1 | next | 2040-11-23 18:15:00 Etc/UTC | [null, number 1, list [null, number 15, null]] | 2040-11-23 18:15:00 | 2040-11-23 18:15:00 |
      | NAV-OO-PREV-SECOND-CURR0 | previous | 2040-11-23 18:15:00 Etc/UTC | [null, number 0, list [null, null, number 9]] | 2040-11-23 18:14:09 | 2040-11-23 18:14:09 |
      | NAV-OO-NEXT-HOUR-PASSED | next | 2040-11-23 18:15:00 Etc/UTC | [null, number 1, list [number 18, null, null]] | 2040-11-24 18:00:00 | 2040-11-24 18:00:00 |
      | NAV-OO-NEXT-LEAP-MIDNIGHT | next | 2040-02-28 23:59:59 Etc/UTC | [null, number 0, list [number 0, number 0, number 0]] | 2040-02-29 00:00:00 | 2040-02-29 00:00:00 |
      | NAV-OO-PREV-LEAP-MIDNIGHT | previous | 2040-03-01 00:00:00 Etc/UTC | [null, number 0, list [number 0, number 0, number 0]] | 2040-02-29 00:00:00 | 2040-02-29 00:00:00 |
      | NAV-OO-NEXT-YEAR-WEEKDAY | next | 2039-12-31 23:59:59 Etc/UTC | [number 7, number 0] | 2040-01-01 23:59:59 | 2040-01-01 23:59:59 |
      | NAV-OO-NEXT-DST-OVERLAP | next | 2024-11-03 00:30:00 America/New_York | [null, number 0, list [number 1, number 30, number 0]] | 2024-11-03 01:30:00 | 2024-11-03 06:30:00 |

  Scenario Outline: Invalid predicates report failure while preserving a valid carrier [<case>]
    When the stored date "<initial receiver>" moves <direction> with <exact arguments>
    Then the move fails with an error set
    And the date exposes no value while the error remains
    And after clearing the error the value is "2040-11-23 18:15:00" again

    Examples:
      | case | direction | initial receiver | exact arguments |
      | NAV-OO-NEXT-DOW-EIGHT | next | 2040-11-23 18:15:00 Etc/UTC | [number 8, number 1] |
      | NAV-OO-PREV-STRING-WEEKDAY | previous | 2040-11-23 18:15:00 Etc/UTC | [text "Friday", number 1] |
      | NAV-OO-NEXT-MISSING-PREDICATE | next | 2040-11-23 18:15:00 Etc/UTC | [null, number 0] |
      | NAV-OO-PREV-SHORT-CLOCK | previous | 2040-11-23 18:15:00 Etc/UTC | [null, number 0, list [number 18, number 15]] |
      | NAV-OO-NEXT-BAD-CLOCK | next | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 0, list [number 25]] |

  Scenario Outline: An unset or error-bearing receiver cannot navigate [<case>]
    When a date prepared as "<receiver preparation>" moves <direction> with <exact arguments>
    Then the move fails
    And the date exposes no value even after clearing the error

    Examples:
      | case | direction | receiver preparation | exact arguments |
      | NAV-OO-NEXT-UNSET | next | a new unset date receiver | [number 5, number 1] |
      | NAV-OO-PREV-ERROR | previous | parse "not a valid date phrase" into a receiver initially equal to "2040-02-29 16:05:09 Etc/UTC" | [number 5, number 1] |

  @observed-compatibility @disputed
  Scenario Outline: A navigation into the New York spring gap reports success after losing the carrier [<case>]
    When the stored date "<initial receiver>" moves <direction> with <exact arguments>
    Then the move reports success but leaves an error set
    And the date exposes no value even after clearing the error

    Examples:
      | case | direction | initial receiver | exact arguments |
      | NAV-OO-NEXT-DST-GAP | next | 2024-03-10 01:30:00 America/New_York | [null, number 0, list [number 2, number 30, number 0]] |
      | NAV-OO-PREV-DST-GAP | previous | 2024-03-10 03:30:00 America/New_York | [null, number 0, list [number 2, number 30, number 0]] |

  @observed-compatibility @disputed
  Scenario: An extra argument is ignored
    When the stored date "2040-11-23 18:15:00 Etc/UTC" moves next with [number 5, number 1, list [number 12, number 0, number 0], text "extra"]
    Then the move succeeds without error or warning
    And the stored wall value is "2040-11-23 12:00:00"
