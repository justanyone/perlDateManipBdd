@edge-config @portable @reference-observed
Feature: Working time under unusual working hours
  Short, long, empty and missing working days.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EC-WORK Working days under other working hours, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "WorkWeekBeg" is "1"
    And the setting "WorkWeekEnd" is "7"
    And the setting "WorkWeekBeg" is "<first>"
    And the setting "WorkWeekEnd" is "<last>"
    And the setting "WorkDayBeg" is "00:00"
    And the setting "WorkDayEnd" is "<close>"
    And the setting "WorkDayBeg" is "<open>"
    When I move "<date>" by "<amount>"
    Then the result is "<result>"

    Examples:
      | case | first | last | open | close | date | amount | result |
      | EC-WORK-001 | 1 | 5 | 08:00 | 17:00 | 2041-10-18 16:59:59 | 0:0:0:0:0:0:1 business | 2041-10-21 08:00:00 |
      | EC-WORK-002 | 1 | 5 | 08:00 | 17:00 | 2041-10-18 16:59:58 | 0:0:0:0:0:0:1 business | 2041-10-18 16:59:59 |
      | EC-WORK-003 | 1 | 5 | 09:30 | 16:45 | 2041-10-17 16:00:00 | 0:0:0:0:1:0:0 business | 2041-10-18 09:45:00 |
      | EC-WORK-004 | 1 | 6 | 08:00 | 17:00 | 2041-10-18 10:00:00 | 0:0:0:1:0:0:0 business | 2041-10-19 10:00:00 |
      | EC-WORK-005 | 1 | 7 | 08:00 | 17:00 | 2041-10-19 10:00:00 | 0:0:0:1:0:0:0 business | 2041-10-20 10:00:00 |
      | EC-WORK-006 | 2 | 6 | 08:00 | 17:00 | 2041-10-19 10:00:00 | 0:0:0:1:0:0:0 business | 2041-10-22 10:00:00 |
      | EC-WORK-007 | 1 | 2 | 08:00 | 17:00 | 2041-10-22 10:00:00 | 0:0:0:1:0:0:0 business | 2041-10-28 10:00:00 |
      | EC-WORK-008 | 6 | 7 | 08:00 | 17:00 | 2041-10-20 10:00:00 | 0:0:0:1:0:0:0 business | 2041-10-26 10:00:00 |
      | EC-WORK-009 | 1 | 5 | 00:00 | 24:00 | 2041-10-18 23:00:00 | 0:0:0:0:2:0:0 business | 2041-10-21 01:00:00 |
      | EC-WORK-010 | 1 | 5 | 00:00 | 24:00 | 2041-10-18 23:59:59 | 0:0:0:0:0:0:1 business | 2041-10-21 00:00:00 |
      | EC-WORK-011 | 1 | 5 | 00:00 | 24:00 | 2041-10-21 00:00:00 | 0:0:0:0:0:0:-1 business | 2041-10-18 23:59:59 |
      | EC-WORK-012 | 1 | 5 | 12:00 | 12:00:01 | 2041-10-17 12:00:00 | 0:0:0:0:0:0:1 business | 2041-10-18 12:00:00 |
      | EC-WORK-013 | 1 | 5 | 12:00 | 12:00:01 | 2041-10-17 12:00:00 | 0:0:0:0:0:0:3 business | 2041-10-22 12:00:00 |
      | EC-WORK-014 | 1 | 5 | 08:00 | 17:00 | 2041-10-21 08:00:00 | 0:0:0:0:0:0:-1 business | 2041-10-18 16:59:59 |
      | EC-WORK-015 | 1 | 5 | 08:00 | 17:00 | 2041-10-19 12:00:00 | 0:0:0:0:1:0:0 business | 2041-10-21 09:00:00 |

  @suspected-bug
  Scenario Outline: EC-ZERO A working day that ends when it begins - suspected defects (no result), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "WorkDayEnd" is "<close>"
    When I move "<date>" by "<amount>"
    Then it gives no result

    Examples:
      | case | close | date | amount | note |
      | EC-ZERO-001 | 08:00 | 2041-10-17 12:00:00 | 0:0:0:1:0:0:0 business | the call raises instead of reporting a refusal; expected a refusal |
      | EC-ZERO-002 | 08:00 | 2041-10-17 08:00:00 | 0:0:0:0:1:0:0 business | the call raises instead of reporting a refusal; expected a refusal |
      | EC-ZERO-003 | 08:00 | 2041-10-17 08:00:00 | 0:0:0:0:0:0:-1 business | the call raises instead of reporting a refusal; expected a refusal |

  @hang @suspected-bug
  Scenario Outline: EC-NOWORK Every day is a holiday - calls that do not come back (no result), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    Given a configuration file with the text "*Holidays{U+000A}0:0:0:1*0:0:0 = Always"
    And at most 10 seconds are allowed for a call
    When I move "<date>" by "<amount>"
    Then it gives no result

    Examples:
      | case | date | amount | note |
      | EC-NOWORK-001 | 2041-10-17 12:00:00 | 0:0:0:1:0:0:0 business | the call does not come back in reasonable time |
      | EC-NOWORK-002 | 2041-10-17 12:00:00 | 0:0:0:-1:0:0:0 business | the call does not come back in reasonable time |
      | EC-NOWORK-003 | 2041-10-17 12:00:00 | 0:0:0:0:1:0:0 business | the call does not come back in reasonable time |
