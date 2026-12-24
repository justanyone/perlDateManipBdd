@edge-parsing @portable @reference-observed
Feature: One value and one context after refused text
  The kept value is one receiver that is used again and again.
  Cell notation: {U+000A} is that character and {nothing} is empty text.

  Background:
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"

  Scenario: An impossible date clears the value, and later text starts clean
    When the kept value reads "2041-10-17 05:06:07"
    Then the result is "2041-10-17 05:06:07"
    When the kept value reads "2041-02-30"
    Then it is refused
    And the kept value is unset
    When the kept value reads the time "08:09"
    Then the result is "2040-02-28 08:09:00"
    When the kept value reads "2042-01-02"
    Then the result is "2042-01-02 00:00:00"

  Scenario: Senseless text clears the value, and later text starts clean
    When the kept value reads "2041-10-17 05:06:07"
    Then the result is "2041-10-17 05:06:07"
    When the kept value reads "rubbish"
    Then it is refused
    And the kept value is unset
    When the kept value reads the time "08:09"
    Then the result is "2040-02-28 08:09:00"
    When the kept value reads "2042-01-02"
    Then the result is "2042-01-02 00:00:00"

  Scenario: Empty text clears the value, and later text starts clean
    When the kept value reads "2041-10-17 05:06:07"
    Then the result is "2041-10-17 05:06:07"
    When the kept value reads "{nothing}"
    Then it is refused
    And the kept value is unset
    When the kept value reads the time "08:09"
    Then the result is "2040-02-28 08:09:00"
    When the kept value reads "2042-01-02"
    Then the result is "2042-01-02 00:00:00"

  Scenario: An impossible time put on its date clears the value, and later text starts clean
    When the kept value reads "2041-10-17 05:06:07"
    Then the result is "2041-10-17 05:06:07"
    When the kept value reads the time "25:00"
    Then it is refused
    And the kept value is unset
    When the kept value reads the time "08:09"
    Then the result is "2040-02-28 08:09:00"
    When the kept value reads "2042-01-02"
    Then the result is "2042-01-02 00:00:00"

  Scenario: An impossible date put on its time clears the value, and later text starts clean
    When the kept value reads "2041-10-17 05:06:07"
    Then the result is "2041-10-17 05:06:07"
    When the kept value reads the date "2041-02-30"
    Then it is refused
    And the kept value is unset
    When the kept value reads the time "08:09"
    Then the result is "2040-02-28 08:09:00"
    When the kept value reads "2042-01-02"
    Then the result is "2042-01-02 00:00:00"

  Scenario: An impossible date read by pattern clears the value, and later text starts clean
    When the kept value reads "2041-10-17 05:06:07"
    Then the result is "2041-10-17 05:06:07"
    When the kept value reads by pattern "%Y-%m-%d" the text "2041-13-01"
    Then it is refused
    And the kept value is unset
    When the kept value reads the time "08:09"
    Then the result is "2040-02-28 08:09:00"
    When the kept value reads "2042-01-02"
    Then the result is "2042-01-02 00:00:00"

  Scenario: Text that does not fit its pattern clears the value, and later text starts clean
    When the kept value reads "2041-10-17 05:06:07"
    Then the result is "2041-10-17 05:06:07"
    When the kept value reads by pattern "%Y" the text "x"
    Then it is refused
    And the kept value is unset
    When the kept value reads the time "08:09"
    Then the result is "2040-02-28 08:09:00"
    When the kept value reads "2042-01-02"
    Then the result is "2042-01-02 00:00:00"

  Scenario: An unknown zone clears the value, and later text starts clean
    When the kept value reads "2041-10-17 05:06:07"
    Then the result is "2041-10-17 05:06:07"
    When the kept value reads "2041-10-17 12:00 Nowhere/City"
    Then it is refused
    And the kept value is unset
    When the kept value reads the time "08:09"
    Then the result is "2040-02-28 08:09:00"
    When the kept value reads "2042-01-02"
    Then the result is "2042-01-02 00:00:00"

  Scenario: An offset beyond the calendar clears the value, and later text starts clean
    When the kept value reads "2041-10-17 05:06:07"
    Then the result is "2041-10-17 05:06:07"
    When the kept value reads "in 99999 years"
    Then it is refused
    And the kept value is unset
    When the kept value reads the time "08:09"
    Then the result is "2040-02-28 08:09:00"
    When the kept value reads "2042-01-02"
    Then the result is "2042-01-02 00:00:00"

  Scenario: A weekday that contradicts the date clears the value, and later text starts clean
    When the kept value reads "2041-10-17 05:06:07"
    Then the result is "2041-10-17 05:06:07"
    When the kept value reads "Friday 17 October 2041"
    Then it is refused
    And the kept value is unset
    When the kept value reads the time "08:09"
    Then the result is "2040-02-28 08:09:00"
    When the kept value reads "2042-01-02"
    Then the result is "2042-01-02 00:00:00"

  Scenario: A time read first is kept when a date follows
    When the kept value reads the time "08:09:10"
    Then the result is "2040-02-28 08:09:10"
    When the kept value reads the date "2041-10-17"
    Then the result is "2041-10-17 08:09:10"

  Scenario: A date read first is kept when times follow
    When the kept value reads the date "2041-10-17"
    Then the result is "2041-10-17 00:00:00"
    When the kept value reads the time "08:09:10"
    Then the result is "2041-10-17 08:09:10"
    When the kept value reads the time "noon"
    Then the result is "2041-10-17 12:00:00"
    When the kept value reads the date "tomorrow"
    Then the result is "2040-02-29 12:00:00"

  Scenario: A refused leap day in a common year can be followed by its neighbour
    When the kept value reads "2040-02-29"
    Then the result is "2040-02-29 00:00:00"
    When the kept value reads the date "2041-02-29"
    Then it is refused
    And the kept value is unset
    When the kept value reads the date "2041-02-28"
    Then the result is "2041-02-28 00:00:00"

  @suspected-bug
  Scenario: The end of the day put on a date stays on that date
    When the kept value reads "2041-10-17 05:06:07"
    Then the result is "2041-10-17 05:06:07"
    When the kept value reads the time "24:00"
    Then the result is "2041-10-17 00:00:00"

  Scenario: A whole new text replaces date and time
    When the kept value reads "2041-10-17 05:06:07"
    Then the result is "2041-10-17 05:06:07"
    When the kept value reads "2042-01-02"
    Then the result is "2042-01-02 00:00:00"
    And the kept value is "2042-01-02 00:00:00"

  Scenario: A stored value does not change with the clock
    When the kept value reads "now"
    Then the result is "2040-02-28 10:20:30"
    When I change the setting "ForceDate" to "2041-10-17-05:06:07,Asia/Tokyo"
    Then the setting is accepted
    And the kept value is "2040-02-28 10:20:30"
    When the kept value reads "now"
    Then the result is "2041-10-17 05:06:07"
    When the kept value reads "today"
    Then the result is "2041-10-17 00:00:00"

  Scenario: A refused moment leaves relative words as they were
    When I read the text "tomorrow"
    Then the result is "2040-02-29 00:00:00"
    When I change the setting "ForceDate" to "garbage"
    Then the setting is refused
    When I read the text "tomorrow"
    Then the result is "2040-02-29 00:00:00"
    When I change the setting "ForceDate" to "2041-12-31-23:00:00,Etc/UTC"
    Then the setting is accepted
    When I read the text "tomorrow"
    Then the result is "2042-01-01 00:00:00"

  Scenario: A refused pattern does not spoil the next patterns
    When the kept value reads by pattern "%Y-%y" the text "2041-41"
    Then it is refused
    When the kept value reads by pattern "%Y-%m-%d" the text "2041-10-17"
    Then the result is "2041-10-17 00:00:00"
    When the kept value reads by pattern "%Y-%y" the text "2041-41"
    Then it is refused
    When the kept value reads by pattern "%m/%d" the text "10/17"
    Then the result is "2040-10-17 00:00:00"

  Scenario: A refused duration does not spoil the next duration
    When I read the duration "rubbish"
    Then it is refused
    When I read the duration "1:2:3"
    Then the duration is "0:0:0:0:1:2:3" of kind "standard"

  Scenario: A refused repetition does not spoil the next repetition
    When I list the repetition "rubbish" from "2041-01-01" to "2041-01-02"
    Then it is refused
    When I list the repetition "every day" from "2041-01-01" to "2041-01-02"
    Then the dates are "2041-01-01, 2041-01-02"

  Scenario: Text, time, date and pattern may follow each other on one value
    When the kept value reads "2041-10-17"
    Then the result is "2041-10-17 00:00:00"
    When the kept value reads the time "5:06"
    Then the result is "2041-10-17 05:06:00"
    When the kept value reads by pattern "%Y-%m-%d" the text "2042-01-02"
    Then the result is "2042-01-02 00:00:00"
    When the kept value reads the time "5:06"
    Then the result is "2042-01-02 05:06:00"
