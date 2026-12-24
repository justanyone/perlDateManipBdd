@navigation @functional
Feature: Return previous and next occurrences through functional profiles
  English, month-first numeric dates, zone Etc/UTC, reference clock
  2040-02-28 10:20:30, weeks start Monday, omitted times are midnight.
  In the arguments, null means an absent value and a list is one argument.
  A result is written as YYYY-MM-DD HH:MM:SS.

  Scenario Outline: Functional profiles navigate weekday and partial-clock predicates [<case>]
    When the <profile> profile looks for the <direction> occurrence of "<input text>" with <exact arguments>
    Then the navigation text is "<result>"

    Examples:
      | case | profile | direction | input text | exact arguments | result |
      | NAV-DM6-NEXT-NUMERIC-CURR0 | current | next | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 0] | 2040-11-30 18:15:00 |
      | NAV-DM6-NEXT-NUMERIC-CURR1 | current | next | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 1] | 2040-11-23 18:15:00 |
      | NAV-DM6-NEXT-NUMERIC-CURR2-LATER | current | next | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 2, text "19:30:00"] | 2040-11-23 19:30:00 |
      | NAV-DM6-PREV-NUMERIC-CURR0 | current | previous | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 0] | 2040-11-16 18:15:00 |
      | NAV-DM6-PREV-NUMERIC-CURR1 | current | previous | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 1] | 2040-11-23 18:15:00 |
      | NAV-DM6-PREV-NUMERIC-CURR2-LATER | current | previous | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 2, text "19:30:00"] | 2040-11-16 19:30:00 |
      | NAV-DM6-NEXT-ABBREVIATED-WEEKDAY | current | next | 2040-11-23 18:15:00 Etc/UTC | [text "Fri", number 1] | 2040-11-23 18:15:00 |
      | NAV-DM6-PREV-FULL-WEEKDAY | current | previous | 2040-11-23 18:15:00 Etc/UTC | [text "Friday", number 1] | 2040-11-23 18:15:00 |
      | NAV-DM6-NEXT-CHAR-WEEKDAY | current | next | 2040-11-23 18:15:00 Etc/UTC | [text "F", number 1] | 2040-11-23 18:15:00 |
      | NAV-DM6-NEXT-NONMATCH | current | next | 2040-11-23 18:15:00 Etc/UTC | [number 7, number 0] | 2040-11-25 18:15:00 |
      | NAV-DM6-NEXT-WEEKDAY-TIME-TEXT | current | next | 2040-11-23 18:15:00 Etc/UTC | [number 4, number 1, text "12:30"] | 2040-11-29 12:30:00 |
      | NAV-DM6-PREV-WEEKDAY-COMPONENTS | current | previous | 2040-11-23 18:15:00 Etc/UTC | [number 4, number 1, number 12, number 30, number 45] | 2040-11-22 12:30:45 |
      | NAV-DM6-NEXT-CLOCK-TEXT-CURR0 | current | next | 2040-11-23 18:15:00 Etc/UTC | [null, number 0, text "18:15"] | 2040-11-24 18:15:00 |
      | NAV-DM6-NEXT-MINUTE-COMPONENTS | current | next | 2040-11-23 18:15:00 Etc/UTC | [null, number 0, null, number 15, null] | 2040-11-23 19:15:00 |
      | NAV-DM6-PREV-SECOND-COMPONENTS | current | previous | 2040-11-23 18:15:00 Etc/UTC | [null, number 0, null, null, number 9] | 2040-11-23 18:14:09 |
      | NAV-DM6-NEXT-CLOCK-CURR2 | current | next | 2040-11-23 18:15:00 Etc/UTC | [null, number 2, text "18:15"] | 2040-11-23 18:15:00 |
      | NAV-DM6-NEXT-LEAP-MIDNIGHT | current | next | 2040-02-28 23:59:59 Etc/UTC | [null, number 0, number 0, number 0, number 0] | 2040-02-29 00:00:00 |
      | NAV-DM6-PREV-YEAR-WEEKDAY | current | previous | 2040-01-01 00:00:00 Etc/UTC | [number 6, number 0] | 2039-12-31 00:00:00 |
      | NAV-DM5-NEXT-NUMERIC-CURR0 | compatibility | next | 2040-11-23 18:15:00 | [number 5, number 0] | 2040-11-30 18:15:00 |
      | NAV-DM5-NEXT-NUMERIC-CURR1 | compatibility | next | 2040-11-23 18:15:00 | [number 5, number 1] | 2040-11-23 18:15:00 |
      | NAV-DM5-NEXT-NUMERIC-CURR2-LATER | compatibility | next | 2040-11-23 18:15:00 | [number 5, number 2, text "19:30:00"] | 2040-11-23 19:30:00 |
      | NAV-DM5-PREV-NUMERIC-CURR0 | compatibility | previous | 2040-11-23 18:15:00 | [number 5, number 0] | 2040-11-16 18:15:00 |
      | NAV-DM5-PREV-NUMERIC-CURR1 | compatibility | previous | 2040-11-23 18:15:00 | [number 5, number 1] | 2040-11-23 18:15:00 |
      | NAV-DM5-PREV-NUMERIC-CURR2-LATER | compatibility | previous | 2040-11-23 18:15:00 | [number 5, number 2, text "19:30:00"] | 2040-11-16 19:30:00 |
      | NAV-DM5-NEXT-ABBREVIATED-WEEKDAY | compatibility | next | 2040-11-23 18:15:00 | [text "Fri", number 1] | 2040-11-23 18:15:00 |
      | NAV-DM5-PREV-FULL-WEEKDAY | compatibility | previous | 2040-11-23 18:15:00 | [text "Friday", number 1] | 2040-11-23 18:15:00 |
      | NAV-DM5-NEXT-CHAR-WEEKDAY | compatibility | next | 2040-11-23 18:15:00 | [text "F", number 1] | 2040-11-23 18:15:00 |
      | NAV-DM5-NEXT-NONMATCH | compatibility | next | 2040-11-23 18:15:00 | [number 7, number 0] | 2040-11-25 18:15:00 |
      | NAV-DM5-NEXT-WEEKDAY-TIME-TEXT | compatibility | next | 2040-11-23 18:15:00 | [number 4, number 1, text "12:30"] | 2040-11-29 12:30:00 |
      | NAV-DM5-PREV-WEEKDAY-COMPONENTS | compatibility | previous | 2040-11-23 18:15:00 | [number 4, number 1, number 12, number 30, number 45] | 2040-11-22 12:30:45 |
      | NAV-DM5-NEXT-CLOCK-TEXT-CURR0 | compatibility | next | 2040-11-23 18:15:00 | [null, number 0, text "18:15"] | 2040-11-24 18:15:00 |
      | NAV-DM5-NEXT-MINUTE-COMPONENTS | compatibility | next | 2040-11-23 18:15:00 | [null, number 0, null, number 15, null] | 2040-11-23 19:15:00 |
      | NAV-DM5-PREV-SECOND-COMPONENTS | compatibility | previous | 2040-11-23 18:15:00 | [null, number 0, null, null, number 9] | 2040-11-23 18:14:09 |
      | NAV-DM5-NEXT-CLOCK-CURR2 | compatibility | next | 2040-11-23 18:15:00 | [null, number 2, text "18:15"] | 2040-11-23 18:15:00 |
      | NAV-DM5-NEXT-LEAP-MIDNIGHT | compatibility | next | 2040-02-28 23:59:59 | [null, number 0, number 0, number 0, number 0] | 2040-02-29 00:00:00 |
      | NAV-DM5-PREV-YEAR-WEEKDAY | compatibility | previous | 2040-01-01 00:00:00 | [number 6, number 0] | 2039-12-31 00:00:00 |

  Scenario Outline: Invalid source and weekday inputs return empty text [<case>]
    When the <profile> profile looks for the <direction> occurrence of "<input text>" with <exact arguments>
    Then the navigation text is empty

    Examples:
      | case | profile | direction | input text | exact arguments |
      | NAV-DM6-NEXT-INVALID-DATE | current | next | not a valid date phrase | [number 5, number 1] |
      | NAV-DM6-PREV-DOW-EIGHT | current | previous | 2040-11-23 18:15:00 Etc/UTC | [number 8, number 1] |
      | NAV-DM6-NEXT-UNKNOWN-WEEKDAY | current | next | 2040-11-23 18:15:00 Etc/UTC | [text "Funday", number 1] |
      | NAV-DM6-PREV-MISSING-PREDICATE | current | previous | 2040-11-23 18:15:00 Etc/UTC | [null, number 0] |
      | NAV-DM5-NEXT-INVALID-DATE | compatibility | next | not a valid date phrase | [number 5, number 1] |
      | NAV-DM5-PREV-DOW-EIGHT | compatibility | previous | 2040-11-23 18:15:00 | [number 8, number 1] |
      | NAV-DM5-NEXT-UNKNOWN-WEEKDAY | compatibility | next | 2040-11-23 18:15:00 | [text "Funday", number 1] |
      | NAV-DM5-NEXT-BAD-TIME | compatibility | next | 2040-11-23 18:15:00 | [number 5, number 1, text "25:00"] |

  @observed-compatibility @disputed
  Scenario Outline: Extra clock components differ between functional profiles [<case>]
    When the <profile> profile looks for the <direction> occurrence of "<input text>" with <exact arguments>
    Then the navigation outcome is <result>

    Examples:
      | case | profile | direction | input text | exact arguments | result |
      | NAV-DM6-NEXT-EXTRA-COMPONENT | current | next | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 1, number 12, number 0, number 0, number 9] | empty text |
      | NAV-DM5-NEXT-EXTRA-COMPONENT | compatibility | next | 2040-11-23 18:15:00 | [number 5, number 1, number 12, number 0, number 0, number 9] | 2040-11-23 12:00:00 |
