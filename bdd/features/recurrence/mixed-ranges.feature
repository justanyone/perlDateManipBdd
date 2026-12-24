@recurrence
Feature: Recurrences whose day range mixes counting from both ends, and filtered navigation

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

  @RECUR-RANGE-MIXED-NTH
  Scenario: A mixed-sign day range is indexed from the anchor
    Given recurrence "r" has frequency "0:1*0:27--1:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    Then "r" answers in order:
      | ask | event               |
      | 0   | 2040-04-27 00:00:00 |
      | 1   | 2040-04-28 00:00:00 |
      | 5   | 2040-05-28 00:00:00 |
      | 20  | 2040-08-29 00:00:00 |
      | -1  | 2040-03-31 00:00:00 |
      | -8  | 2040-02-27 00:00:00 |
      | -30 | 2039-09-28 00:00:00 |

  @RECUR-RANGE-MIXED-NAV
  Scenario: A mixed-sign day range is navigated forward and back
    Given recurrence "r" has frequency "0:1*0:27--1:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    Then "r" answers in order:
      | ask      | event               |
      | next     | 2040-04-27 00:00:00 |
      | next     | 2040-04-28 00:00:00 |
      | next     | 2040-04-29 00:00:00 |
      | previous | 2040-04-28 00:00:00 |
      | previous | 2040-04-27 00:00:00 |
      | previous | 2040-03-31 00:00:00 |
      | previous | 2040-03-30 00:00:00 |

  @RECUR-RANGE-MIXED-BACK
  Scenario: A mixed-sign day range can be navigated backward first
    Given recurrence "r" has frequency "0:1*0:27--1:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    Then "r" answers in order:
      | ask      | event               |
      | previous | 2040-03-31 00:00:00 |
      | previous | 2040-03-30 00:00:00 |
      | previous | 2040-03-29 00:00:00 |
      | next     | 2040-03-30 00:00:00 |

  @RECUR-RANGE-MIXED-BOUNDS
  Scenario: Forward navigation of a mixed-sign range starts at the lower bound
    Given recurrence "r" has frequency "0:1*0:27--1:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    And the lower bound of "r" is set to "2040-02-01 00:00:00"
    And the upper bound of "r" is set to "2040-03-31 00:00:00"
    Then "r" answers in order:
      | ask  | event               |
      | next | 2040-02-27 00:00:00 |
      | next | 2040-02-28 00:00:00 |
      | next | 2040-02-29 00:00:00 |
      | next | 2040-03-27 00:00:00 |
      | next | 2040-03-28 00:00:00 |
      | next | 2040-03-29 00:00:00 |
      | next | 2040-03-30 00:00:00 |
      | next | 2040-03-31 00:00:00 |
      | next | 2040-04-27 00:00:00 |

  @RECUR-RANGE-MIXED-BOUNDS-BACK
  Scenario: Backward navigation of a mixed-sign range starts at the upper bound
    Given recurrence "r" has frequency "0:1*0:27--1:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    And the lower bound of "r" is set to "2040-02-01 00:00:00"
    And the upper bound of "r" is set to "2040-03-31 00:00:00"
    Then "r" answers in order:
      | ask      | event               |
      | previous | 2040-03-31 00:00:00 |
      | previous | 2040-03-30 00:00:00 |
      | previous | 2040-03-29 00:00:00 |
      | previous | 2040-03-28 00:00:00 |
      | previous | 2040-03-27 00:00:00 |
      | previous | 2040-02-29 00:00:00 |
      | previous | 2040-02-28 00:00:00 |
      | previous | 2040-02-27 00:00:00 |
      | previous | 2040-01-31 00:00:00 |

  @RECUR-RANGE-MIXED-DATES
  Scenario Outline: Enumerate a mixed-sign range for <case>
    Given recurrence "r" has frequency "0:1*0:27--1:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When "r" is enumerated from "<first>" through "<last>" <how>
    Then the events are "<events>"

    Examples:
      | case                                          | first               | last                | how                                  | events                                                                                                                                            |
      | around the anchor month                       | 2040-01-28 00:00:00 | 2040-02-28 00:00:00 |                                      | 2040-01-28 00:00:00, 2040-01-29 00:00:00, 2040-01-30 00:00:00, 2040-01-31 00:00:00, 2040-02-27 00:00:00, 2040-02-28 00:00:00                      |
      | around the anchor month before modifiers      | 2040-01-28 00:00:00 | 2040-02-28 00:00:00 | with limits applied before modifiers | 2040-02-27 00:00:00, 2040-02-28 00:00:00, 2040-02-29 00:00:00                                                                                     |
      | two years back                                | 2038-01-01 00:00:00 | 2038-02-01 00:00:00 |                                      | 2038-01-27 00:00:00, 2038-01-28 00:00:00, 2038-01-29 00:00:00, 2038-01-30 00:00:00, 2038-01-31 00:00:00                                           |
      | two years back before modifiers               | 2038-01-01 00:00:00 | 2038-02-01 00:00:00 | with limits applied before modifiers | 2038-01-27 00:00:00, 2038-01-28 00:00:00, 2038-01-29 00:00:00, 2038-01-30 00:00:00, 2038-01-31 00:00:00, 2038-02-27 00:00:00, 2038-02-28 00:00:00 |
      | three years on                                | 2043-02-01 00:00:00 | 2043-02-28 00:00:00 |                                      | 2043-02-27 00:00:00, 2043-02-28 00:00:00                                                                                                          |
      | three years on before modifiers               | 2043-02-01 00:00:00 | 2043-02-28 00:00:00 | with limits applied before modifiers | 2043-02-27 00:00:00, 2043-02-28 00:00:00                                                                                                          |
      | before the days of the month                  | 2040-04-01 00:00:00 | 2040-04-10 00:00:00 |                                      |                                                                                                                                                   |
      | before the days of the month before modifiers | 2040-04-01 00:00:00 | 2040-04-10 00:00:00 | with limits applied before modifiers | 2040-04-27 00:00:00, 2040-04-28 00:00:00, 2040-04-29 00:00:00, 2040-04-30 00:00:00                                                                |
      | a single day                                  | 2040-04-28 00:00:00 | 2040-04-28 00:00:00 |                                      | 2040-04-28 00:00:00                                                                                                                               |
      | a single day before modifiers                 | 2040-04-28 00:00:00 | 2040-04-28 00:00:00 | with limits applied before modifiers |                                                                                                                                                   |

  @RECUR-RANGE-MIXED-REUSE
  Scenario: Enumeration after indexed lookups reuses a mixed-sign range
    Given recurrence "r" has frequency "0:1*0:27--1:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    Then "r" answers in order:
      | ask | event               |
      | 3   | 2040-04-30 00:00:00 |
      | -3  | 2040-03-29 00:00:00 |
    When "r" is enumerated from "2040-02-01 00:00:00" through "2040-02-28 00:00:00"
    Then the events are "2040-02-27 00:00:00, 2040-02-28 00:00:00"

  @RECUR-RANGE-MIXED-IBD
  Scenario: A ibd filter thins a mixed-sign range
    Given recurrence "r" has frequency "0:1*0:27--1:0:0:0"
    And the modifiers of "r" are set to "ibd"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When "r" is enumerated from "2040-01-01 00:00:00" through "2040-02-28 00:00:00"
    Then the events are "2040-01-27 00:00:00, 2040-01-30 00:00:00, 2040-01-31 00:00:00, 2040-02-27 00:00:00, 2040-02-28 00:00:00"
    Given recurrence "s" has frequency "0:1*0:27--1:0:0:0"
    And the modifiers of "s" are set to "ibd"
    And the anchor of "s" is set to "2040-04-13 12:34:56"
    Then "s" answers in order:
      | ask      | event               |
      | next     | 2040-04-27 00:00:00 |
      | next     | 2040-04-30 00:00:00 |
      | previous | 2040-04-27 00:00:00 |
      | previous | 2040-03-30 00:00:00 |

  @RECUR-RANGE-MIXED-IW1
  Scenario: A iw1 filter thins a mixed-sign range
    Given recurrence "r" has frequency "0:1*0:27--1:0:0:0"
    And the modifiers of "r" are set to "iw1"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When "r" is enumerated from "2040-01-01 00:00:00" through "2040-02-28 00:00:00"
    Then the events are "2040-01-30 00:00:00, 2040-02-27 00:00:00"
    Given recurrence "s" has frequency "0:1*0:27--1:0:0:0"
    And the modifiers of "s" are set to "iw1"
    And the anchor of "s" is set to "2040-04-13 12:34:56"
    Then "s" answers in order:
      | ask      | event               |
      | next     | 2040-04-30 00:00:00 |
      | next     | 2040-05-28 00:00:00 |
      | previous | 2040-04-30 00:00:00 |
      | previous | 2040-02-27 00:00:00 |

  @RECUR-RANGE-MIXED-NBD
  Scenario: A nbd filter thins a mixed-sign range
    Given recurrence "r" has frequency "0:1*0:27--1:0:0:0"
    And the modifiers of "r" are set to "nbd"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When "r" is enumerated from "2040-01-01 00:00:00" through "2040-02-28 00:00:00"
    Then the events are "2040-01-28 00:00:00, 2040-01-29 00:00:00"
    Given recurrence "s" has frequency "0:1*0:27--1:0:0:0"
    And the modifiers of "s" are set to "nbd"
    And the anchor of "s" is set to "2040-04-13 12:34:56"
    Then "s" answers in order:
      | ask      | event               |
      | next     | 2040-04-28 00:00:00 |
      | next     | 2040-04-29 00:00:00 |
      | previous | 2040-04-28 00:00:00 |
      | previous | 2040-03-31 00:00:00 |

  @RECUR-RANGE-MIXED-LEAP
  Scenario Outline: A leap-day range is found by enumeration for <case>
    Given the setting "maximum attempts" is "3"
    And recurrence "r" has frequency "1*2:0:29--1:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When "r" is enumerated from "<first>" through "<last>" <how>
    Then the events are "<event>"

    Examples:
      | case                            | first               | last                | how                                  | event               |
      | this leap year                  | 2040-01-01 00:00:00 | 2040-12-31 00:00:00 |                                      | 2040-02-29 00:00:00 |
      | this leap year before modifiers | 2040-01-01 00:00:00 | 2040-12-31 00:00:00 | with limits applied before modifiers | 2040-02-29 00:00:00 |
      | next leap year                  | 2044-01-01 00:00:00 | 2044-12-31 00:00:00 |                                      | 2044-02-29 00:00:00 |

  @RECUR-RANGE-MIXED-IMPOSSIBLE
  Scenario: An impossible mixed-sign range reports the attempt limit
    Given the setting "maximum attempts" is "3"
    And recurrence "r" has frequency "1*2:0:30--1:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When "r" is enumerated from "2040-01-01 00:00:00" through "2040-12-31 00:00:00"
    Then there are no events
    And "r" reports an error

  @RECUR-FILTER-NAV
  Scenario Outline: Filters on a regular recurrence navigate past rejected events for <case>
    Given the setting "maximum attempts" is "5"
    And recurrence "r" has frequency "<text>"
    And the modifiers of "r" are set to "<modifier>"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    Then "r" answers in order:
      | ask      | event |
      | next     | <a>   |
      | next     | <b>   |
      | previous | <c>   |
      | previous | <d>   |

    Examples:
      | case                 | text           | modifier | a                   | b                   | c                   | d                   |
      | daily working days   | 0:0:0:1:0:0:0  | ibd      | 2040-04-13 12:34:56 | 2040-04-16 12:34:56 | 2040-04-13 12:34:56 | 2040-04-12 12:34:56 |
      | monthly working days | 0:1*0:13:0:0:0 | ibd      | 2040-04-13 00:00:00 | 2040-06-13 00:00:00 | 2040-04-13 00:00:00 | 2040-03-13 00:00:00 |
      | daily Mondays        | 0:0:0:1:0:0:0  | iw1      | 2040-04-16 12:34:56 | 2040-04-23 12:34:56 | 2040-04-16 12:34:56 | 2040-04-09 12:34:56 |
      | monthly Mondays      | 0:1*0:13:0:0:0 | iw1      | 2040-08-13 00:00:00 | 2041-05-13 00:00:00 | 2040-08-13 00:00:00 | 2040-02-13 00:00:00 |

  @RECUR-FILTER-NONE
  Scenario Outline: Filters that reject every event for <case>
    Given the setting "maximum attempts" is "5"
    And recurrence "r" has frequency "<text>"
    And modifiers "iw1" and "iw2" are given to "r"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When "r" is enumerated from "2040-04-01 00:00:00" through "2040-04-30 00:00:00" <how>
    Then there are no events

    Examples:
      | case                     | text           | how                                  |
      | daily                    | 0:0:0:1:0:0:0  |                                      |
      | daily before modifiers   | 0:0:0:1:0:0:0  | with limits applied before modifiers |
      | monthly                  | 0:1*0:13:0:0:0 |                                      |
      | monthly before modifiers | 0:1*0:13:0:0:0 | with limits applied before modifiers |
