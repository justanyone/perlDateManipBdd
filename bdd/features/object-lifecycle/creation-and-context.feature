@object-lifecycle @portable
Feature: Constructing typed values and sharing their configuration context

  English ASCII profile, non-US numeric date order, fixed local clock
  2040-02-28 10:20:30 Etc/UTC. Date fields are year, month, day, hour, minute,
  second. Duration fields are year, month, week, day, hour, minute, second.

  Scenario: OBJ-001 Each direct construction parses an initial value
    Given I construct a date "d" from "2040-02-29 16:05:09"
    And I construct a duration "du" from "0:0:0:1:2:3:4"
    And I construct a recurrence "r" from "0:0:1:0:0:0:0"
    Then "d" is a date value
    And "du" is a duration value
    And "r" is a recurrence value
    And reading the serialized text of "d" gives "2040022916:05:09"
    And reading the ordered fields of "d" gives [2040, 2, 29, 16, 5, 9]
    And reading the serialized text of "du" gives "0:0:0:1:2:3:4"
    And reading the ordered fields of "du" gives [0, 0, 0, 1, 2, 3, 4]
    And reading the frequency of "r" gives "0:0:1:0:0:0:0"
    And the error of "d" is ""
    And the error of "du" is ""
    And the error of "r" is ""

  Scenario: OBJ-002 A child of the same kind starts empty
    Given I construct a date "d" from "2040-02-29 16:05:09"
    And I construct a duration "du" from "0:0:0:1:2:3:4"
    And I construct a recurrence "r" from "0:0:1:0:0:0:0"
    When "d" creates a child "dc"
    And "du" creates a child "duc"
    And "r" creates a child "rc"
    Then "dc" is a date value
    And reading the serialized text of "dc" gives ""
    And reading the ordered fields of "dc" gives []
    And the error of "dc" is "[value] Object does not contain a date"
    And "duc" is a duration value
    And reading the serialized text of "duc" gives "0:0:0:0:0:0:0"
    And reading the ordered fields of "duc" gives [0, 0, 0, 0, 0, 0, 0]
    And "rc" is a recurrence value
    And reading the frequency of "rc" gives ""
    And reading the serialized text of "d" gives "2040022916:05:09"
    And reading the serialized text of "du" gives "0:0:0:1:2:3:4"
    And reading the frequency of "r" gives "0:0:1:0:0:0:0"

  Scenario: OBJ-003 A date value creates every kind through shortcuts
    Given I construct a date "src" from "2040-02-29 16:05:09"
    When "src" creates a date "new-date" by shortcut
    And "src" creates a duration "new-duration" by shortcut
    And "src" creates a recurrence "new-recurrence" by shortcut
    Then "new-date" is a date value
    And "new-duration" is a duration value
    And "new-recurrence" is a recurrence value

  Scenario: OBJ-003 A duration value creates every kind through shortcuts
    Given I construct a duration "src" from "0:0:0:1:2:3:4"
    When "src" creates a date "new-date" by shortcut
    And "src" creates a duration "new-duration" by shortcut
    And "src" creates a recurrence "new-recurrence" by shortcut
    Then "new-date" is a date value
    And "new-duration" is a duration value
    And "new-recurrence" is a recurrence value

  Scenario: OBJ-003 A recurrence value creates every kind through shortcuts
    Given I construct a recurrence "src" from "0:0:1:0:0:0:0"
    When "src" creates a date "new-date" by shortcut
    And "src" creates a duration "new-duration" by shortcut
    And "src" creates a recurrence "new-recurrence" by shortcut
    Then "new-date" is a date value
    And "new-duration" is a duration value
    And "new-recurrence" is a recurrence value

  Scenario: OBJ-004 Shortcuts parse their initial text
    Given I construct a date "d" from "2040-02-29 16:05:09"
    And I construct a duration "du" from "0:0:0:1:2:3:4"
    And I construct a recurrence "r" from "0:0:1:0:0:0:0"
    When "d" creates a duration "x" by shortcut from "0:0:0:2:3:4:5"
    And "du" creates a recurrence "y" by shortcut from "0:0:0:1:0:0:0"
    And "r" creates a date "z" by shortcut from "2040-03-01 05:06:07"
    Then reading the serialized text of "x" gives "0:0:0:2:3:4:5"
    And reading the ordered fields of "x" gives [0, 0, 0, 2, 3, 4, 5]
    And reading the frequency of "y" gives "0:0:0:1:0:0:0"
    And reading the serialized text of "z" gives "2040030105:06:07"
    And reading the ordered fields of "z" gives [2040, 3, 1, 5, 6, 7]

  Scenario: OBJ-005 A constructor takes its context from a value of another kind
    Given I construct a date "d" from "2040-02-29 16:05:09"
    And I construct a duration "du" from "0:0:0:1:2:3:4"
    And I construct a recurrence "r" from "0:0:1:0:0:0:0"
    When I construct a date "x" from "2040-03-02 06:07:08" with context from "du"
    And I construct a duration "y" from "0:0:0:3:4:5:6" with context from "r"
    And I construct a recurrence "z" from "0:0:0:1:0:0:0" with context from "d"
    Then reading the serialized text of "x" gives "2040030206:07:08"
    And reading the serialized text of "y" gives "0:0:0:3:4:5:6"
    And reading the frequency of "z" gives "0:0:0:1:0:0:0"

  Scenario: OBJ-006 A date child shares configuration changes with its source
    Given I construct a date "src" from "2040-02-29 16:05:09"
    And "src" sets numeric date order to "US"
    When "src" creates a child "c"
    And "c" sets numeric date order to "non-US"
    Then the numeric date order of "src" is "non-US"
    And the numeric date order of "c" is "non-US"
    When "src" sets numeric date order to "US"
    Then the numeric date order of "src" is "US"
    And the numeric date order of "c" is "US"
    And the error of "src" is ""
    And the error of "c" is ""

  Scenario: OBJ-007 Shortcut values share the configuration of their date source
    Given I construct a date "src" from "2040-02-29 16:05:09"
    And "src" sets numeric date order to "US"
    When "src" creates a date "new-date" by shortcut
    And "src" creates a duration "new-duration" by shortcut
    And "src" creates a recurrence "new-recurrence" by shortcut
    And "new-date" sets numeric date order to "non-US"
    Then the numeric date order of "src" is "non-US"
    And the numeric date order of "new-date" is "non-US"
    And the numeric date order of "new-duration" is "non-US"
    And the numeric date order of "new-recurrence" is "non-US"
    And the error of "src" is ""

  Scenario: OBJ-008 An independent date value is isolated from its source
    Given I construct a date "src" from "2040-02-29 16:05:09"
    And "src" sets numeric date order to "US"
    When "src" creates an independent child "c" with numeric date order "non-US"
    Then the numeric date order of "src" is "US"
    And the numeric date order of "c" is "non-US"
    When "c" sets numeric date order to "US"
    Then the numeric date order of "src" is "US"
    And the numeric date order of "c" is "US"
    When "src" sets numeric date order to "non-US"
    Then the numeric date order of "src" is "non-US"
    And the numeric date order of "c" is "US"
    And the error of "src" is ""
    And the error of "c" is ""

  Scenario: OBJ-006 A duration child shares configuration changes with its source
    Given I construct a duration "src" from "0:0:0:1:2:3:4"
    And "src" sets numeric date order to "US"
    When "src" creates a child "c"
    And "c" sets numeric date order to "non-US"
    Then the numeric date order of "src" is "non-US"
    And the numeric date order of "c" is "non-US"
    When "src" sets numeric date order to "US"
    Then the numeric date order of "src" is "US"
    And the numeric date order of "c" is "US"
    And the error of "src" is ""
    And the error of "c" is ""

  Scenario: OBJ-007 Shortcut values share the configuration of their duration source
    Given I construct a duration "src" from "0:0:0:1:2:3:4"
    And "src" sets numeric date order to "US"
    When "src" creates a date "new-date" by shortcut
    And "src" creates a duration "new-duration" by shortcut
    And "src" creates a recurrence "new-recurrence" by shortcut
    And "new-date" sets numeric date order to "non-US"
    Then the numeric date order of "src" is "non-US"
    And the numeric date order of "new-date" is "non-US"
    And the numeric date order of "new-duration" is "non-US"
    And the numeric date order of "new-recurrence" is "non-US"
    And the error of "src" is ""

  Scenario: OBJ-008 An independent duration value is isolated from its source
    Given I construct a duration "src" from "0:0:0:1:2:3:4"
    And "src" sets numeric date order to "US"
    When "src" creates an independent child "c" with numeric date order "non-US"
    Then the numeric date order of "src" is "US"
    And the numeric date order of "c" is "non-US"
    When "c" sets numeric date order to "US"
    Then the numeric date order of "src" is "US"
    And the numeric date order of "c" is "US"
    When "src" sets numeric date order to "non-US"
    Then the numeric date order of "src" is "non-US"
    And the numeric date order of "c" is "US"
    And the error of "src" is ""
    And the error of "c" is ""

  Scenario: OBJ-006 A recurrence child shares configuration changes with its source
    Given I construct a recurrence "src" from "0:0:1:0:0:0:0"
    And "src" sets numeric date order to "US"
    When "src" creates a child "c"
    And "c" sets numeric date order to "non-US"
    Then the numeric date order of "src" is "non-US"
    And the numeric date order of "c" is "non-US"
    When "src" sets numeric date order to "US"
    Then the numeric date order of "src" is "US"
    And the numeric date order of "c" is "US"
    And the error of "src" is ""
    And the error of "c" is ""

  Scenario: OBJ-007 Shortcut values share the configuration of their recurrence source
    Given I construct a recurrence "src" from "0:0:1:0:0:0:0"
    And "src" sets numeric date order to "US"
    When "src" creates a date "new-date" by shortcut
    And "src" creates a duration "new-duration" by shortcut
    And "src" creates a recurrence "new-recurrence" by shortcut
    And "new-date" sets numeric date order to "non-US"
    Then the numeric date order of "src" is "non-US"
    And the numeric date order of "new-date" is "non-US"
    And the numeric date order of "new-duration" is "non-US"
    And the numeric date order of "new-recurrence" is "non-US"
    And the error of "src" is ""

  Scenario: OBJ-008 An independent recurrence value is isolated from its source
    Given I construct a recurrence "src" from "0:0:1:0:0:0:0"
    And "src" sets numeric date order to "US"
    When "src" creates an independent child "c" with numeric date order "non-US"
    Then the numeric date order of "src" is "US"
    And the numeric date order of "c" is "non-US"
    When "c" sets numeric date order to "US"
    Then the numeric date order of "src" is "US"
    And the numeric date order of "c" is "US"
    When "src" sets numeric date order to "non-US"
    Then the numeric date order of "src" is "non-US"
    And the numeric date order of "c" is "US"
    And the error of "src" is ""
    And the error of "c" is ""

  Scenario: OBJ-019 Invalid construction text leaves typed values with errors
    Given I construct a date "d" from "not a valid date phrase"
    And I construct a duration "du" from "not a valid delta phrase"
    And I construct a recurrence "r" from "not a valid recurrence phrase"
    Then "d" is a date value
    And "du" is a duration value
    And "r" is a recurrence value
    And the error of "d" is "[parse] Invalid date string"
    And reading the serialized text of "d" gives ""
    And the error of "d" is "[value] Object does not contain a date"
    And the error of "du" is "[parse] Invalid delta string"
    And reading the serialized text of "du" gives ""
    And the error of "du" is "[parse] Invalid delta string"
    And the error of "r" is "[parse] Invalid frequency string"
    And reading the frequency of "r" gives ""
    And the error of "r" is "[parse] Invalid frequency string"
