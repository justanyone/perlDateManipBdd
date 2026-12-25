@dm-gap2 @perl
Feature: One-call functions given nothing, and zone lookup under taint checking

  Scenario: DM gap2 current functions accept missing text and refuse a changed delta mode
    When the current one-call functions [["Date_Init", "Language=English"], ["ParseDateFormat", "%Y", null], ["ParseDateDelta", null], ["DateCalc", "2040-03-05", "business 2 days", 0], ["DateCalc", "business 2 days", "2040-03-05", 0], ["DateCalc", "1 day", "2 days", 2]] are called
    Then the gap2 answer is ["", "", "", "", "", ""]

  Scenario: DM gap2 taint-checked zone lookup asks the date command
    When the legacy engine looks up its local zone with taint checking on
    Then the gap2 answer is "UTC"
