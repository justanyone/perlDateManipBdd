@recurrence
Feature: Build, parse and inspect recurrences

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

  @RECUR-CREATE-EMPTY
  Scenario: Create an empty recurrence value
    When recurrence "r" is created
    Then "r" is a recurrence
    And the frequency of "r" is ""
    And the anchor of "r" is "absent"
    And the effective anchor of "r" is "absent"
    And the lower bound of "r" is "absent"
    And the upper bound of "r" is "absent"
    And the modifier list of "r" is ""
    And "r" reports no error

  @RECUR-CREATE-DERIVED
  Scenario: Create a recurrence from a date context without changing the source
    When recurrence "r" is derived from date "2040-04-13 12:34:56" with frequency "0:0:0:1:0:0:0"
    Then the source date of the derivation is "2040-04-13 12:34:56"
    And "r" is a recurrence
    And the frequency of "r" is "0:0:0:1:0:0:0"
    And "r" reports no error

  @RECUR-CREATE-TEXT
  Scenario: Create a recurrence with initial text
    When recurrence "r" is created from "0:0:0:1:0:0:0"
    Then the frequency of "r" is "0:0:0:1:0:0:0"
    And "r" reports no error

  @RECUR-CREATE-BAD
  Scenario: Initial text that is not a recurrence leaves an error
    When recurrence "r" is created from "junk"
    Then the frequency of "r" is ""
    And "r" reports an error

  @RECUR-DERIVE-BAD
  Scenario: Derivation with bad frequency text leaves an error
    When recurrence "r" is derived from date "2040-04-13 12:34:56" with frequency "junk"
    Then the frequency of "r" is ""
    And "r" reports an error

  @RECUR-PARSE-RECOVER
  Scenario: Replace a parsed recurrence after a rejected parse
    Given recurrence "r" is created
    When "r" is parsed from "0:0:0:1:0:0:0*FD1*2040-04-13 12:34:56*2040-04-13 00:00:00*2040-04-15 23:59:59"
    Then the change succeeds
    And "r" answers in order:
      | ask | event               |
      | 0   | 2040-04-14 12:34:56 |
      | 1   | 2040-04-15 12:34:56 |
    When "r" is parsed from "not a recurrence"
    Then the change reports status 1
    And "r" reports an error
    When "r" is parsed from "0:0:0:1:0:0:0**2040-04-13 12:34:56*2040-04-13 00:00:00*2040-04-15 23:59:59"
    Then the change succeeds
    And the modifier list of "r" is ""
    And "r" reports no error
    When "r" is asked for event 0
    Then the event is "2040-04-13 12:34:56"
    And the lookup is accepted

  Scenario Outline: Parse serialized recurrence <case>
    Given recurrence "r" is created
    When "r" is parsed from "<text>"
    Then the change succeeds
    And the frequency of "r" is "<frequency>"
    And the modifier list of "r" is "<modifiers>"
    And the anchor of "r" is "<anchor>"
    And the lower bound of "r" is "<lower>"
    And the upper bound of "r" is "<upper>"

    Examples:
      | case           | text                                                                                  | frequency     | modifiers | anchor              | lower               | upper               |
      | frequency only | 0:0:0:1:0:0:0                                                                         | 0:0:0:1:0:0:0 |           | absent              | absent              | absent              |
      | all parts      | 0:0:0:1:0:0:0*FD1*2040-04-13 12:34:56*2040-04-13 00:00:00*2040-04-15 23:59:59         | 0:0:0:1:0:0:0 | fd1       | 2040-04-13 12:34:56 | 2040-04-13 00:00:00 | 2040-04-15 23:59:59 |
      | spaced parts   | 0:0:0:1:0:0:0 * fd1 * 2040-04-13 12:34:56 * 2040-04-13 00:00:00 * 2040-04-15 23:59:59 | 0:0:0:1:0:0:0 | fd1       | 2040-04-13 12:34:56 | 2040-04-13 00:00:00 | 2040-04-15 23:59:59 |
      | anchor only    | 0:0:0:1:0:0:0**2040-04-13 12:34:56                                                    | 0:0:0:1:0:0:0 |           | 2040-04-13 12:34:56 | absent              | absent              |
      | modifier only  | 0:0:0:1:0:0:0*FD1                                                                     | 0:0:0:1:0:0:0 | fd1       | absent              | absent              | absent              |
      | bounds only    | 0:0:0:1:0:0:0***2040-04-13 00:00:00*2040-04-15 23:59:59                               | 0:0:0:1:0:0:0 |           | absent              | 2040-04-13 00:00:00 | 2040-04-15 23:59:59 |

  Scenario Outline: Parsed bounds control enumeration for <case>
    Given recurrence "r" is created
    When "r" is parsed from "<text>"
    And "r" is enumerated
    Then the events are "<events>"

    Examples:
      | case                          | text                                                                            | events                                                        |
      | all parts                     | 0:0:0:1:0:0:0*FD1*2040-04-13 12:34:56*2040-04-13 00:00:00*2040-04-15 23:59:59   | 2040-04-13 12:34:56, 2040-04-14 12:34:56, 2040-04-15 12:34:56 |
      | bounds apply before modifiers | 0:0:0:1:0:0:0*FD1*2040-04-13 12:34:56*2040-04-13 00:00:00*2040-04-15 23:59:59*1 | 2040-04-14 12:34:56, 2040-04-15 12:34:56, 2040-04-16 12:34:56 |
      | bounds only                   | 0:0:0:1:0:0:0***2040-04-13 00:00:00*2040-04-15 23:59:59                         | 2040-04-13 00:00:00, 2040-04-14 00:00:00, 2040-04-15 00:00:00 |

  Scenario Outline: Reject serialized recurrence <case>
    Given recurrence "r" is created
    When "r" is parsed from "<text>"
    Then the change reports status 1
    And "r" reports an error
    When "r" is asked for event 0
    Then the lookup is refused

    Examples:
      | case             | text                                                                                  |
      | too many parts   | 0:0:0:1:0:0:0*FD1*2040-04-13 12:34:56*2040-04-13 00:00:00*2040-04-15 23:59:59*0*extra |
      | bad modifier     | 0:0:0:1:0:0:0*zz                                                                      |
      | bad anchor       | 0:0:0:1:0:0:0**junk                                                                   |
      | bad lower bound  | 0:0:0:1:0:0:0***junk*2040-04-15 23:59:59                                              |
      | bad upper bound  | 0:0:0:1:0:0:0***2040-04-13 00:00:00*junk                                              |
      | not a recurrence | junk*junk*junk                                                                        |
      | two bad parts    | junk*junk                                                                             |
      | empty frequency  | *junk                                                                                 |

  Scenario Outline: Parse with separate arguments for <case>
    Given recurrence "r" is created
    When "r" is parsed from "0:0:0:1:0:0:0" with arguments "<args>"
    Then the change succeeds
    And the modifier list of "r" is "<modifiers>"
    And the anchor of "r" is "<anchor>"
    And the lower bound of "r" is "<lower>"
    And the upper bound of "r" is "<upper>"

    Examples:
      | case                | args                                                                         | modifiers | anchor              | lower               | upper               |
      | modifier            | fd1                                                                          | fd1       | absent              | absent              | absent              |
      | modifier and anchor | fd1, 2040-04-13 12:34:56                                                     | fd1       | 2040-04-13 12:34:56 | absent              | absent              |
      | all four            | fd1, 2040-04-13 12:34:56, 2040-04-13 00:00:00, 2040-04-15 23:59:59           | fd1       | 2040-04-13 12:34:56 | 2040-04-13 00:00:00 | 2040-04-15 23:59:59 |
      | date values         | date:2040-04-13 12:34:56, date:2040-04-13 00:00:00, date:2040-04-15 23:59:59 |           | 2040-04-13 12:34:56 | 2040-04-13 00:00:00 | 2040-04-15 23:59:59 |
      | one date value      | date:2040-04-13 12:34:56                                                     |           | 2040-04-13 12:34:56 | absent              | absent              |

  @compatibility @disputed
  Scenario Outline: Positional arguments after a skipped modifier are shifted for <case>
    Given recurrence "r" is created
    When "r" is parsed from "0:0:0:1:0:0:0" with arguments "<args>"
    Then the change succeeds
    And the anchor of "r" is "absent"
    And the lower bound of "r" is "2040-04-13 12:34:56"
    And the upper bound of "r" is "2040-04-13 00:00:00"
    When "r" is asked for event 0
    Then the lookup is refused

    Examples:
      | case                   | args                                                                |
      | omitted                | null, 2040-04-13 12:34:56, 2040-04-13 00:00:00, 2040-04-15 23:59:59 |
      | zero                   | 0, 2040-04-13 12:34:56, 2040-04-13 00:00:00, 2040-04-15 23:59:59    |
      | unreadable upper bound | null, 2040-04-13 12:34:56, 2040-04-13 00:00:00, junk                |

  Scenario Outline: Reject separate arguments for <case>
    Given recurrence "r" is created
    When "r" is parsed from "0:0:0:1:0:0:0" with arguments "<args>"
    Then the change reports status 1
    And "r" reports an error

    Examples:
      | case                   | args                                                                      |
      | unreadable anchor      | null, junk                                                                |
      | unreadable lower bound | null, 2040-04-13 12:34:56, junk                                           |
      | too many               | null, 2040-04-13 12:34:56, 2040-04-13 00:00:00, 2040-04-15 23:59:59, 1    |
      | far too many           | null, 2040-04-13 12:34:56, 2040-04-13 00:00:00, 2040-04-15 23:59:59, 1, x |

  @RECUR-PARSE-TEXT-SECOND-ARGUMENT @compatibility @disputed
  Scenario: A textual first optional parse argument leaves a contradictory state
    Given recurrence "r" is created
    When "r" is parsed from "0:0:0:1:0:0:0" with arguments "2040-04-13 12:34:56"
    Then the change reports status 0
    And "r" reports an error
    When "r" is asked for event 0
    Then no event is returned
    And the lookup is refused

  @RECUR-FREQ-NO-PARTS
  Scenario: Frequency text rejects appended recurrence parts
    Given recurrence "r" is created
    When the frequency of "r" is set to "0:0:0:1:0:0:0*FD1"
    Then the change reports status 1
    And "r" reports an error

  @RECUR-FIELD-RESET
  Scenario: Replacing a frequency clears the other stored recurrence fields
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the lower bound of "r" is set to "2040-04-13 00:00:00"
    And the upper bound of "r" is set to "2040-04-15 23:59:59"
    And the modifiers of "r" are set to "FD1"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When the frequency of "r" is set to "0:0:0:2:0:0:0"
    Then the change succeeds
    And the frequency of "r" is "0:0:0:2:0:0:0"
    And the anchor of "r" is "absent"
    And the lower bound of "r" is "absent"
    And the upper bound of "r" is "absent"
    And the modifier list of "r" is ""
    And "r" reports no error
