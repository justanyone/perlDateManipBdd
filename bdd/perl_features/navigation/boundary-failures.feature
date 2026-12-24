@perl-binding @excluded-from-portable-handoff @navigation @edge
Feature: Legacy navigation exceptions at boundaries

  @suspected-bug
  Scenario Outline: Legacy boundary requests raise [<case>]
    When the <profile> profile looks for the <direction> occurrence of "<input text>" with <exact arguments>
    Then the call raises an exception beginning "<prefix>"

    Examples:
      | case | profile | direction | input text | exact arguments | prefix |
      | NEXT-AFTER-LAST-YEAR | dm5 | next | 9999-12-31 | [number 5, number 0] | ERROR: Invalid year (10000) |
      | NEXT-END-OF-DAY-HOUR | dm5 | next | 2040-11-23 18:15:00 | [null, number 0, number 24, number 0, number 0] | bad date '' |
      | NEXT-MISSING-PREDICATE | dm5 | next | 2040-11-23 18:15:00 | [null, number 0] | ERROR: invalid arguments in Date_GetNext. |

  @suspected-bug
  Scenario Outline: A stored date crashes on clock text or before the first year [<case>]
    When the stored date "<initial>" moves <direction> with <arguments> and crashes
    Then the crash message begins "<prefix>"

    Examples:
      | case | initial | direction | arguments | prefix |
      | CLOCK-TEXT-NEXT | 2040-11-23 18:15:00 | next | [number 5, number 0, text "12:30:00"] | Can't use string ("12:30:00") as an ARRAY ref |
      | CLOCK-TEXT-PREV | 2040-11-23 18:15:00 | previous | [number 5, number 0, text "12:30:00"] | Can't use string ("12:30:00") as an ARRAY ref |
      | BEFORE-FIRST-YEAR | 0001-01-01 00:00:00 | previous | [number 7, number 0] | Can't use an undefined value as an ARRAY reference |
