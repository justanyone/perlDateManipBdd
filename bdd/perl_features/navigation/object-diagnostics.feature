@perl-binding @excluded-from-portable-handoff @navigation
Feature: Native error and warning text of stored-date navigation

  Scenario Outline: Invalid predicates report failure while preserving a valid carrier [<case>]
    When the stored date "<initial receiver>" moves <direction> with <exact arguments>
    Then the error text is "<call error>"

    Examples:
      | case | direction | initial receiver | exact arguments | call error |
      | NAV-OO-NEXT-DOW-EIGHT | next | 2040-11-23 18:15:00 Etc/UTC | [number 8, number 1] | [next] Invalid DOW: 8 |
      | NAV-OO-PREV-STRING-WEEKDAY | previous | 2040-11-23 18:15:00 Etc/UTC | [text "Friday", number 1] | [prev] Invalid DOW: Friday |
      | NAV-OO-NEXT-MISSING-PREDICATE | next | 2040-11-23 18:15:00 Etc/UTC | [null, number 0] | [next] Either DoW or time (or both) required |
      | NAV-OO-PREV-SHORT-CLOCK | previous | 2040-11-23 18:15:00 Etc/UTC | [null, number 0, list [number 18, number 15]] | [prev] invalid time argument |
      | NAV-OO-NEXT-BAD-CLOCK | next | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 0, list [number 25]] | [next] invalid time argument |

  Scenario Outline: An unset or error-bearing receiver cannot navigate [<case>]
    When a date prepared as "<receiver preparation>" moves <direction> with <exact arguments>
    Then the error text is "<call error>"
    And reading the unset date sets error "[value] Object does not contain a date"

    Examples:
      | case | direction | receiver preparation | exact arguments | call error |
      | NAV-OO-NEXT-UNSET | next | a new unset date receiver | [number 5, number 1] | empty |
      | NAV-OO-PREV-ERROR | previous | parse "not a valid date phrase" into a receiver initially equal to "2040-02-29 16:05:09 Etc/UTC" | [number 5, number 1] | [parse] Invalid date string |

  Scenario Outline: A navigation into the New York spring gap reports success after losing the carrier [<case>]
    When the stored date "<initial receiver>" moves <direction> with <exact arguments>
    Then the error text is "[set] Invalid date/timezone"
    And reading the unset date sets error "[value] Object does not contain a date"

    Examples:
      | case | direction | initial receiver | exact arguments |
      | NAV-OO-NEXT-DST-GAP | next | 2024-03-10 01:30:00 America/New_York | [null, number 0, list [number 2, number 30, number 0]] |
      | NAV-OO-PREV-DST-GAP | previous | 2024-03-10 03:30:00 America/New_York | [null, number 0, list [number 2, number 30, number 0]] |

  @disputed
  Scenario: Omitted inclusion mode is strict and warns twice
    When the stored date "2040-11-23 18:15:00 Etc/UTC" moves next with [number 5]
    Then the stored wall value is "2040-11-30 18:15:00"
    And the move emits exactly 2 inclusion-mode warnings
