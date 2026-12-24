@navigation @functional @edge
Feature: Clock-only, boundary and weekday-name navigation through functional profiles
  The inclusion mode 0 is strict, 1 accepts the start itself, 2 accepts today only at another time.

  Scenario Outline: Both profiles agree [<case>]
    When the <profile> profile looks for the <direction> occurrence of "<input text>" with <exact arguments>
    Then the navigation outcome is <result>

    Examples:
      | case | profile | direction | input text | exact arguments | result |
      | NEXT-HOUR-PASSED-CURRENT | current | next | 2040-11-23 18:15:00 | [null, number 0, number 18] | 2040-11-24 18:00:00 |
      | NEXT-HOUR-PASSED-DM5 | dm5 | next | 2040-11-23 18:15:00 | [null, number 0, number 18] | 2040-11-24 18:00:00 |
      | PREV-HOUR-PASSED-CURRENT | current | previous | 2040-11-23 18:15:00 | [null, number 0, number 18] | 2040-11-23 18:00:00 |
      | PREV-HOUR-PASSED-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [null, number 0, number 18] | 2040-11-23 18:00:00 |
      | NEXT-HOUR-AHEAD-CURRENT | current | next | 2040-11-23 18:15:00 | [null, number 0, number 19] | 2040-11-23 19:00:00 |
      | NEXT-HOUR-AHEAD-DM5 | dm5 | next | 2040-11-23 18:15:00 | [null, number 0, number 19] | 2040-11-23 19:00:00 |
      | PREV-HOUR-AHEAD-CURRENT | current | previous | 2040-11-23 18:15:00 | [null, number 0, number 19] | 2040-11-22 19:00:00 |
      | PREV-HOUR-AHEAD-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [null, number 0, number 19] | 2040-11-22 19:00:00 |
      | NEXT-MINUTE-AHEAD-CURRENT | current | next | 2040-11-23 18:15:00 | [null, number 0, null, number 30] | 2040-11-23 18:30:00 |
      | NEXT-MINUTE-AHEAD-DM5 | dm5 | next | 2040-11-23 18:15:00 | [null, number 0, null, number 30] | 2040-11-23 18:30:00 |
      | PREV-MINUTE-AHEAD-CURRENT | current | previous | 2040-11-23 18:15:00 | [null, number 0, null, number 30] | 2040-11-23 17:30:00 |
      | PREV-MINUTE-AHEAD-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [null, number 0, null, number 30] | 2040-11-23 17:30:00 |
      | NEXT-MINUTE-PASSED-CURRENT | current | next | 2040-11-23 18:15:00 | [null, number 0, null, number 10] | 2040-11-23 19:10:00 |
      | NEXT-MINUTE-PASSED-DM5 | dm5 | next | 2040-11-23 18:15:00 | [null, number 0, null, number 10] | 2040-11-23 19:10:00 |
      | PREV-MINUTE-PASSED-CURRENT | current | previous | 2040-11-23 18:15:00 | [null, number 0, null, number 10] | 2040-11-23 18:10:00 |
      | PREV-MINUTE-PASSED-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [null, number 0, null, number 10] | 2040-11-23 18:10:00 |
      | NEXT-SECOND-AHEAD-CURRENT | current | next | 2040-11-23 18:15:00 | [null, number 0, null, null, number 30] | 2040-11-23 18:15:30 |
      | NEXT-SECOND-AHEAD-DM5 | dm5 | next | 2040-11-23 18:15:00 | [null, number 0, null, null, number 30] | 2040-11-23 18:15:30 |
      | PREV-SECOND-AHEAD-CURRENT | current | previous | 2040-11-23 18:15:00 | [null, number 0, null, null, number 30] | 2040-11-23 18:14:30 |
      | PREV-SECOND-AHEAD-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [null, number 0, null, null, number 30] | 2040-11-23 18:14:30 |
      | NEXT-SECOND-EQUAL-STRICT-CURRENT | current | next | 2040-11-23 18:15:00 | [null, number 0, null, null, number 0] | 2040-11-23 18:16:00 |
      | NEXT-SECOND-EQUAL-STRICT-DM5 | dm5 | next | 2040-11-23 18:15:00 | [null, number 0, null, null, number 0] | 2040-11-23 18:16:00 |
      | PREV-SECOND-EQUAL-INCLUSIVE-CURRENT | current | previous | 2040-11-23 18:15:00 | [null, number 1, null, null, number 0] | 2040-11-23 18:15:00 |
      | PREV-SECOND-EQUAL-INCLUSIVE-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [null, number 1, null, null, number 0] | 2040-11-23 18:15:00 |
      | NEXT-MIDNIGHT-TEXT-ZERO-CURRENT | current | next | 2040-11-23 18:15:00 | [null, number 0, text "0"] | 2040-11-24 00:00:00 |
      | NEXT-MIDNIGHT-TEXT-ZERO-DM5 | dm5 | next | 2040-11-23 18:15:00 | [null, number 0, text "0"] | 2040-11-24 00:00:00 |
      | PREV-CLOCK-TEXT-CURRENT | current | previous | 2040-11-23 18:15:00 | [number 5, number 1, text "12:30:45"] | 2040-11-23 12:30:45 |
      | PREV-CLOCK-TEXT-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [number 5, number 1, text "12:30:45"] | 2040-11-23 12:30:45 |
      | NEXT-LOWERCASE-NAME-CURRENT | current | next | 2040-11-23 18:15:00 | [text "thursday", number 0] | 2040-11-29 18:15:00 |
      | NEXT-LOWERCASE-NAME-DM5 | dm5 | next | 2040-11-23 18:15:00 | [text "thursday", number 0] | 2040-11-29 18:15:00 |
      | PREV-UPPERCASE-ABBREVIATION-CURRENT | current | previous | 2040-11-23 18:15:00 | [text "THU", number 0] | 2040-11-22 18:15:00 |
      | PREV-UPPERCASE-ABBREVIATION-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [text "THU", number 0] | 2040-11-22 18:15:00 |
      | NEXT-DIGIT-TEXT-OUT-OF-RANGE-CURRENT | current | next | 2040-11-23 18:15:00 | [text "9", number 0] | empty text |
      | NEXT-DIGIT-TEXT-OUT-OF-RANGE-DM5 | dm5 | next | 2040-11-23 18:15:00 | [text "9", number 0] | empty text |
      | NEXT-EPOCH-CURRENT | current | next | 1969-12-31 23:59:59 | [null, number 0, number 0, number 0, number 0] | 1970-01-01 00:00:00 |
      | NEXT-EPOCH-DM5 | dm5 | next | 1969-12-31 23:59:59 | [null, number 0, number 0, number 0, number 0] | 1970-01-01 00:00:00 |
      | PREV-CENTURY-WEDNESDAY-CURRENT | current | previous | 1900-03-01 | [number 3, number 0] | 1900-02-28 00:00:00 |
      | PREV-CENTURY-WEDNESDAY-DM5 | dm5 | previous | 1900-03-01 | [number 3, number 0] | 1900-02-28 00:00:00 |
      | PREV-WRITTEN-DATE-CURRENT | current | previous | February 29, 2040 | [number 3, number 1] | 2040-02-29 00:00:00 |
      | PREV-WRITTEN-DATE-DM5 | dm5 | previous | February 29, 2040 | [number 3, number 1] | 2040-02-29 00:00:00 |
      | NEXT-LEAP-SATURDAY-CURRENT | current | next | 2040022923:59:59 | [number 6, number 0] | 2040-03-03 23:59:59 |
      | NEXT-LEAP-SATURDAY-DM5 | dm5 | next | 2040022923:59:59 | [number 6, number 0] | 2040-03-03 23:59:59 |
      | NEXT-LAST-YEAR-CURRENT | current | next | 9999-12-24 | [number 5, number 0] | 9999-12-31 00:00:00 |
      | NEXT-LAST-YEAR-DM5 | dm5 | next | 9999-12-24 | [number 5, number 0] | 9999-12-31 00:00:00 |
      | PREV-CHARACTER-NAME-CURRENT | current | previous | 2040-11-23 18:15:00 | [text "F", number 0] | 2040-11-16 18:15:00 |
      | PREV-CHARACTER-NAME-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [text "F", number 0] | 2040-11-16 18:15:00 |
      | PREV-TEXT-ZERO-HOUR-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [null, number 0, text "0"] | 2040-11-23 00:00:00 |
      | PREV-COMPACT-INPUT-CURRENT | current | previous | 2040112318:15:00 | [number 5, number 0] | 2040-11-16 18:15:00 |
      | PREV-COMPACT-INPUT-DM5 | dm5 | previous | 2040112318:15:00 | [number 5, number 0] | 2040-11-16 18:15:00 |
      | PREV-INVALID-INPUT-DM5 | dm5 | previous | not a date | [number 5, number 0] | empty text |
      | PREV-UNKNOWN-NAME-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [text "Funday", number 0] | empty text |
      | PREV-SUNDAY-CURRENT | current | previous | 2040-11-23 18:15:00 | [number 7, number 0] | 2040-11-18 18:15:00 |
      | PREV-SUNDAY-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [number 7, number 0] | 2040-11-18 18:15:00 |
      | PREV-HOUR-PASSED-INCLUSIVE-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [null, number 1, number 19] | 2040-11-22 19:00:00 |
      | NEXT-HOUR-PASSED-INCLUSIVE-DM5 | dm5 | next | 2040-11-23 18:15:00 | [null, number 1, number 18] | 2040-11-24 18:00:00 |
      | NEXT-TEXT-ZERO-MINUTE-DM5 | dm5 | next | 2040-11-23 18:15:00 | [null, number 0, null, text "0"] | 2040-11-23 19:00:00 |
      | PREV-TEXT-ZERO-MINUTE-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [null, number 0, null, text "0"] | 2040-11-23 18:00:00 |
      | PREV-TEXT-ZERO-SECOND-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [null, number 0, null, null, text "0"] | 2040-11-23 18:14:00 |
      | NEXT-TEXT-ZERO-SECOND-DM5 | dm5 | next | 2040-11-23 18:15:00 | [null, number 0, null, null, text "0"] | 2040-11-23 18:16:00 |

  @observed-compatibility @disputed
  Scenario Outline: The profiles differ at boundaries [<case>]
    When the <profile> profile looks for the <direction> occurrence of "<input text>" with <exact arguments>
    Then the navigation outcome is <result>

    Examples:
      | case | profile | direction | input text | exact arguments | result |
      | NEXT-CURR2-EQUAL-CLOCK-CURRENT | current | next | 2040-11-23 18:15:00 | [number 5, number 2, number 18, number 15, number 0] | 2040-11-30 18:15:00 |
      | NEXT-CURR2-EQUAL-CLOCK-DM5 | dm5 | next | 2040-11-23 18:15:00 | [number 5, number 2, number 18, number 15, number 0] | 2040-11-23 18:15:00 |
      | PREV-CURR2-EQUAL-CLOCK-CURRENT | current | previous | 2040-11-23 18:15:00 | [number 5, number 2, number 18, number 15, number 0] | 2040-11-16 18:15:00 |
      | PREV-CURR2-EQUAL-CLOCK-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [number 5, number 2, number 18, number 15, number 0] | 2040-11-23 18:15:00 |
      | PREV-BEFORE-FIRST-YEAR-DAY-CURRENT | current | previous | 0001-01-01 | [number 1, number 0] | empty text |
      | PREV-BEFORE-FIRST-YEAR-DAY-DM5 | dm5 | previous | 0001-01-01 | [number 1, number 0] | 0000-12-25 00:00:00 |
      | PREV-INTO-FIRST-YEAR-DAY-CURRENT | current | previous | 0001-01-08 | [number 1, number 0] | empty text |
      | PREV-INTO-FIRST-YEAR-DAY-DM5 | dm5 | previous | 0001-01-08 | [number 1, number 0] | 0001-01-01 00:00:00 |
      | NEXT-END-OF-DAY-HOUR-CURRENT | current | next | 2040-11-23 18:15:00 | [null, number 0, number 24, number 0, number 0] | 2040-11-23 24:00:00 |
      | PREV-END-OF-DAY-HOUR-CURRENT | current | previous | 2040-11-23 18:15:00 | [null, number 0, number 24, number 0, number 0] | 2040-11-22 24:00:00 |
      | PREV-END-OF-DAY-HOUR-DM5 | dm5 | previous | 2040-11-23 18:15:00 | [null, number 0, number 24, number 0, number 0] | empty text |
      | NEXT-PAST-LAST-YEAR-CURRENT | current | next | 9999-12-31 | [number 5, number 0] | empty text |
      | NEXT-TOMORROW-CURRENT | current | next | tomorrow | [number 3, number 1] | 2040-02-29 00:00:00 |
      | NEXT-TOMORROW-DM5 | dm5 | next | tomorrow | [number 3, number 1] | 2040-02-29 10:20:30 |
