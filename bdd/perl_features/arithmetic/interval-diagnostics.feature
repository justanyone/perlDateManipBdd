@arithmetic @delta @perl-binding @excluded-from-portable-handoff
Feature: Perl error texts for interval changes and calculations

  Background:
    Given the configuration:
      | setting       | value               |
      | language      | English             |
      | zone          | Etc/UTC             |
      | now           | 2040-02-28 10:20:30 |
      | date order    | month-day           |
      | omitted time  | midnight            |
      | first weekday | Monday              |
      | work week     | Monday-Friday       |
      | work hours    | 09:00-17:00         |
      | all-day work  | no                  |

  @DELTA-SET-REJECT
  Scenario: Perl names the change with an entry given twice in different case
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value |
      | year  | 1     |
      | Type  | exact |
      | type  | exact |
    Then the native error of "a" is "[set] Invalid option: type entered twice"

  @DELTA-SET-REJECT
  Scenario: Perl names the change with an unknown entry
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value |
      | bogus | 1     |
    Then the native error of "a" is "[set] Unknown option: bogus"

  @DELTA-SET-REJECT
  Scenario: Perl names the change with a full list and a field together
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value         |
      | delta | 1:2:3:4:5:6:7 |
      | year  | 1             |
    Then the native error of "a" is "[set] Fields set multiple times"

  @DELTA-SET-REJECT
  Scenario: Perl names the change with an unknown mode
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value |
      | mode  | x     |
    Then the native error of "a" is "[set] Unknown value for mode: x"

  @DELTA-SET-REJECT
  Scenario: Perl names the change with an unknown type
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value |
      | type  | x     |
    Then the native error of "a" is "[set] Unknown value for type: x"

  @DELTA-SET-REJECT
  Scenario: Perl names the change with a mode named twice
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field    | value         |
      | mode     | business      |
      | business | 0:0:0:1:0:0:0 |
    Then the native error of "a" is "[set] Mode set multiple times"

  @DELTA-SET-REJECT
  Scenario: Perl names the change with a mode named twice for standard
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field    | value         |
      | mode     | standard      |
      | standard | 0:0:0:1:0:0:0 |
    Then the native error of "a" is "[set] Mode set multiple times"

  @DELTA-SET-REJECT
  Scenario: Perl names the change with a full list that is one number
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value |
      | delta | 5     |
    Then the native error of "a" is "[set] Option delta requires an array value"

  @DELTA-SET-REJECT
  Scenario: Perl names the change with a field that is a list
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value  |
      | year  | list 1 |
    Then the native error of "a" is "[set] Option y requires a scalar value"

  @DELTA-SET-REJECT
  Scenario: Perl names the change with a field that is not a number
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value |
      | year  | x     |
    Then the native error of "a" is "[set] Option y requires a numerical value"

  @DELTA-SET-REJECT
  Scenario: Perl names the change with a list with a non-numeric field
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value         |
      | delta | 0:0:0:0:0:0:x |
    Then the native error of "a" is "[set] Non-numerical field"

  @DELTA-SET-REJECT
  Scenario: Perl names the change with an exact type for a month interval
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value |
      | type  | exact |
    Then the native error of "a" is "[set] Type must be approx/estimated"

  @DELTA-SET-REJECT
  Scenario: Perl names the change with a semi type for a month interval
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value |
      | type  | semi  |
    Then the native error of "a" is "[set] Type must be approx/estimated"

  @DELTA-CALC-INVALID
  Scenario Outline: Perl names the refused calculation with <case>
    Given interval "b" is parsed from "junk"
    And interval "g" is parsed from "1 day"
    And date "e" is parsed from "junk"
    When "r" is calculated from "<left>" and "<right>"
    Then the first value error of "r" is "<error>"

    Examples:
      | case                          | left | right | error                                |
      | an unreadable first interval  | b    | g     | [calc] First object invalid (delta)  |
      | an unreadable second interval | g    | b     | [calc] Second object invalid (delta) |
      | an unreadable second date     | g    | e     | [calc] Second object invalid (date)  |

  @DELTA-CALC-PLAIN-TEXT
  Scenario: Perl names a calculation with plain text
    Given interval "g" is parsed from "1 day"
    When "r" is calculated from "g" and the plain text "x"
    Then the first value error of "r" is "[calc] Second object must be a Date/Delta object"

  @DELTA-CALC-UNKNOWN-ARGS
  Scenario: Perl names unknown calculation arguments
    Given interval "x" is parsed from "1 day"
    And interval "y" is parsed from "2 days"
    When "r" is calculated from "x" and "y" using "1,1,1"
    Then the native error of "r" is "Unknown args in calc"
