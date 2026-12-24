@object-lifecycle @value-carrier @portable
Feature: Value representations, mutation state and errors

  Scenario: OBJ-009 Date reading with selector omitted
    Given I construct a date "d" from "2040-02-29 16:05:09 America/New_York"
    Then reading the serialized text of "d" gives "2040022916:05:09"
    And reading the ordered fields of "d" gives [2040, 2, 29, 16, 5, 9]
    And the error of "d" is ""

  @observed-compatibility
  Scenario: OBJ-009 Date reading with selector empty text
    Given I construct a date "d" from "2040-02-29 16:05:09 America/New_York"
    Then reading the serialized text of "d" with selector "" gives "2040022916:05:09"
    And reading the ordered fields of "d" with selector "" gives [2040, 2, 29, 16, 5, 9]
    And the error of "d" is ""

  @observed-compatibility
  Scenario: OBJ-009 Date reading with selector unrecognized text OTHER
    Given I construct a date "d" from "2040-02-29 16:05:09 America/New_York"
    Then reading the serialized text of "d" with selector "OTHER" gives "2040022916:05:09"
    And reading the ordered fields of "d" with selector "OTHER" gives [2040, 2, 29, 16, 5, 9]
    And the error of "d" is ""

  Scenario: OBJ-009 Date reading with selector local
    Given I construct a date "d" from "2040-02-29 16:05:09 America/New_York"
    Then reading the serialized text of "d" with selector "local" gives "2040022921:05:09"
    And reading the ordered fields of "d" with selector "local" gives [2040, 2, 29, 21, 5, 9]
    And the error of "d" is ""

  Scenario: OBJ-009 Date reading with selector gmt
    Given I construct a date "d" from "2040-02-29 16:05:09 America/New_York"
    Then reading the serialized text of "d" with selector "gmt" gives "2040022921:05:09"
    And reading the ordered fields of "d" with selector "gmt" gives [2040, 2, 29, 21, 5, 9]
    And the error of "d" is ""

  Scenario: OBJ-010 An unset date reads as empty text and an empty record
    Given I construct an unset date "a"
    And I construct an unset date "b"
    Then reading the serialized text of "a" gives ""
    And reading the ordered fields of "b" gives []
    And the error of "a" is "[value] Object does not contain a date"
    And the error of "b" is "[value] Object does not contain a date"

  Scenario: OBJ-011 Durations expose seven ordered fields
    Given I construct a duration "v" from "0:0:0:1:2:3:4"
    And I construct an unset duration "f"
    Then reading the serialized text of "v" gives "0:0:0:1:2:3:4"
    And reading the ordered fields of "v" gives [0, 0, 0, 1, 2, 3, 4]
    And the error of "v" is ""
    And reading the serialized text of "f" gives "0:0:0:0:0:0:0"
    And reading the ordered fields of "f" gives [0, 0, 0, 0, 0, 0, 0]
    And the error of "f" is ""

  Scenario: OBJ-012 A failed duration parse leaves empty readings
    Given I construct an unset duration "a"
    And I construct an unset duration "b"
    When "a" parses "not a valid delta phrase"
    Then the status of the last change is 1
    And the error of "a" is "[parse] Invalid delta string"
    And reading the serialized text of "a" gives ""
    And the error of "a" is "[parse] Invalid delta string"
    When "b" parses "not a valid delta phrase"
    Then the status of the last change is 1
    And reading the ordered fields of "b" gives []
    And the error of "b" is "[parse] Invalid delta string"

  Scenario: OBJ-013 Recurrence component readings keep absent values
    Given I construct a recurrence "p" from "0:0:1:0:0:0:0"
    And I construct an unset recurrence "f"
    Then reading the frequency of "p" gives "0:0:1:0:0:0:0"
    And reading the frequency list of "p" gives ["0:0:1:0:0:0:0"]
    And reading the frequency of "f" gives ""
    And reading the start of "p" gives null
    And reading the end of "p" gives null
    And reading the start of "f" gives null
    And reading the end of "f" gives null
    And reading the base dates of "p" gives [null, null]
    And reading the base dates of "f" gives [null, null]
    And reading the modifiers of "p" gives []
    And reading the modifiers of "f" gives []
    And the error of "p" is ""
    And the error of "f" is ""

  @observed-compatibility @suspected-bug
  Scenario: OBJ-014 Replacing the day with 1
    Given I construct a date "d" from "2040-02-29 16:05:09"
    Then reading the serialized text of "d" gives "2040022916:05:09"
    When "d" sets field "d" to 1
    Then the status of the last change is 0
    And the error of "d" is ""
    And reading the serialized text of "d" gives "2040020116:05:09"

  @observed-compatibility @suspected-bug
  Scenario: OBJ-014 Replacing only the day accepts 31 in February
    Given I construct a date "d" from "2040-02-29 16:05:09"
    When "d" sets field "d" to 31
    Then the status of the last change is 0
    And the error of "d" is ""
    And reading the serialized text of "d" gives "2040023116:05:09"

  Scenario: OBJ-014 Replacing the whole date validates the day
    Given I construct a date "d" from "2040-02-29 16:05:09"
    When "d" replaces the whole date with fields [2040, 2, 31, 16, 5, 9]
    Then the status of the last change is 1
    And the error of "d" is "[set] Invalid date argument"
    And reading the serialized text of "d" gives ""
    And the error of "d" is "[value] Object does not contain a date"

  Scenario: OBJ-014 Replacing an unknown date field fails
    Given I construct a date "d" from "2040-02-29 16:05:09"
    When "d" sets field "bogus" to 1
    Then the status of the last change is 1
    And the error of "d" is "[set] Invalid field"
    And reading the serialized text of "d" gives ""
    And the error of "d" is "[value] Object does not contain a date"

  Scenario: OBJ-015 Replacing a duration field
    Given I construct a duration "du" from "0:0:0:1:2:3:4"
    Then reading the serialized text of "du" gives "0:0:0:1:2:3:4"
    And the error of "du" is ""
    When "du" sets field "h" to 5
    Then the status of the last change is 0
    And the error of "du" is ""
    And reading the serialized text of "du" gives "0:0:0:1:5:3:4"

  Scenario: OBJ-015 Replacing an unknown duration field fails
    Given I construct a duration "du" from "0:0:0:1:2:3:4"
    Then reading the serialized text of "du" gives "0:0:0:1:2:3:4"
    And the error of "du" is ""
    When "du" sets field "bogus" to 9
    Then the status of the last change is 1
    And the error of "du" is "[set] Unknown option: bogus"
    And reading the serialized text of "du" gives ""
    And the error of "du" is "[set] Unknown option: bogus"

  Scenario: OBJ-016 Reading a date error clears it only for a true request
    Given I construct a date "v" from "2040-02-29 16:05:09"
    When "v" parses "not a valid date phrase"
    Then the status of the last change is 1
    And the error of "v" is "[parse] Invalid date string"
    And reading the error of "v" with clear request 0 gives "[parse] Invalid date string"
    And the error of "v" is "[parse] Invalid date string"
    And reading the error of "v" with clear request 1 gives null
    And the error of "v" is ""

  Scenario: OBJ-017 A date child parse error leaves the source error empty
    Given I construct a date "v" from "2040-02-29 16:05:09"
    When "v" creates a child "c"
    And "c" parses "not a valid date phrase"
    Then the status of the last change is 1
    And the error of "c" is "[parse] Invalid date string"
    And the error of "v" is ""

  Scenario: OBJ-016 Reading a duration error clears it only for a true request
    Given I construct a duration "v" from "0:0:0:1:2:3:4"
    When "v" parses "not a valid delta phrase"
    Then the status of the last change is 1
    And the error of "v" is "[parse] Invalid delta string"
    And reading the error of "v" with clear request 0 gives "[parse] Invalid delta string"
    And the error of "v" is "[parse] Invalid delta string"
    And reading the error of "v" with clear request 1 gives null
    And the error of "v" is ""

  Scenario: OBJ-017 A duration child parse error leaves the source error empty
    Given I construct a duration "v" from "0:0:0:1:2:3:4"
    When "v" creates a child "c"
    And "c" parses "not a valid delta phrase"
    Then the status of the last change is 1
    And the error of "c" is "[parse] Invalid delta string"
    And the error of "v" is ""

  Scenario: OBJ-016 Reading a recurrence error clears it only for a true request
    Given I construct a recurrence "v" from "0:0:1:0:0:0:0"
    When "v" parses "not a valid recurrence phrase"
    Then the status of the last change is 1
    And the error of "v" is "[parse] Invalid frequency string"
    And reading the error of "v" with clear request 0 gives "[parse] Invalid frequency string"
    And the error of "v" is "[parse] Invalid frequency string"
    And reading the error of "v" with clear request 1 gives null
    And the error of "v" is ""

  Scenario: OBJ-017 A recurrence child parse error leaves the source error empty
    Given I construct a recurrence "v" from "0:0:1:0:0:0:0"
    When "v" creates a child "c"
    And "c" parses "not a valid recurrence phrase"
    Then the status of the last change is 1
    And the error of "c" is "[parse] Invalid frequency string"
    And the error of "v" is ""

  Scenario: OBJ-020 Recurrence component changes
    Given I construct an unset recurrence "r"
    When "r" sets its frequency to "0:0:0:1:0:0:0"
    Then the status of the last change is 0
    When "r" sets its start to "2040-03-01 08:00:00"
    Then the status of the last change is 0
    When "r" sets its end to "2040-03-05 08:00:00"
    Then the status of the last change is 0
    When "r" sets its base to "2040-02-29 08:00:00"
    Then the status of the last change is 0
    And reading the start of "r" gives "2040-03-01 08:00:00"
    And reading the end of "r" gives "2040-03-05 08:00:00"
    And reading the base dates of "r" gives ["2040-02-29 08:00:00", null]
    And the error of "r" is ""

  Scenario: OBJ-020 New modifiers keep start and end and clear the bases
    Given I construct an unset recurrence "r"
    When "r" sets its frequency to "0:0:0:1:0:0:0"
    Then the status of the last change is 0
    When "r" sets its start to "2040-03-01 08:00:00"
    Then the status of the last change is 0
    When "r" sets its end to "2040-03-05 08:00:00"
    Then the status of the last change is 0
    When "r" sets its base to "2040-02-29 08:00:00"
    Then the status of the last change is 0
    And reading the start of "r" gives "2040-03-01 08:00:00"
    And reading the end of "r" gives "2040-03-05 08:00:00"
    And reading the base dates of "r" gives ["2040-02-29 08:00:00", null]
    When "r" sets its modifiers to ["fd1", "bd2"]
    Then the status of the last change is 0
    And reading the frequency of "r" gives "0:0:0:1:0:0:0"
    And reading the modifiers of "r" gives ["fd1", "bd2"]
    And reading the start of "r" gives "2040-03-01 08:00:00"
    And reading the end of "r" gives "2040-03-05 08:00:00"
    And reading the base dates of "r" gives [null, null]
    And the error of "r" is ""

  Scenario: OBJ-020 A new frequency clears start, end, bases and modifiers
    Given I construct an unset recurrence "r"
    When "r" sets its frequency to "0:0:0:1:0:0:0"
    Then the status of the last change is 0
    When "r" sets its start to "2040-03-01 08:00:00"
    Then the status of the last change is 0
    When "r" sets its end to "2040-03-05 08:00:00"
    Then the status of the last change is 0
    When "r" sets its base to "2040-02-29 08:00:00"
    Then the status of the last change is 0
    And reading the start of "r" gives "2040-03-01 08:00:00"
    And reading the end of "r" gives "2040-03-05 08:00:00"
    And reading the base dates of "r" gives ["2040-02-29 08:00:00", null]
    When "r" sets its modifiers to ["fd1", "bd2"]
    And "r" sets its frequency to "0:0:0:2:0:0:0"
    Then the status of the last change is 0
    And reading the frequency of "r" gives "0:0:0:2:0:0:0"
    And reading the start of "r" gives null
    And reading the end of "r" gives null
    And reading the base dates of "r" gives [null, null]
    And reading the modifiers of "r" gives []
    And the error of "r" is ""
