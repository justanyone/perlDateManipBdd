@recurrence
Feature: Apply recurrence modifiers to candidate events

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

  Scenario Outline: Apply modifier family <case>
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "<modifier>"
    And the anchor of "r" is set to "<anchor>"
    When "r" is asked for event 0
    Then the lookup is accepted
    And the event is "<event>"

    Examples:
      | case             | anchor              | modifier | event               |
      | RECUR-MOD-PD     | 2040-04-13 12:34:56 | PD1      | 2040-04-09 12:34:56 |
      | RECUR-MOD-PT     | 2040-04-13 12:34:56 | PT5      | 2040-04-13 12:34:56 |
      | RECUR-MOD-ND     | 2040-04-13 12:34:56 | ND1      | 2040-04-16 12:34:56 |
      | RECUR-MOD-NT     | 2040-04-13 12:34:56 | NT5      | 2040-04-13 12:34:56 |
      | RECUR-MOD-WD     | 2040-04-13 12:34:56 | WD1      | 2040-04-09 12:34:56 |
      | RECUR-MOD-FD     | 2040-04-13 12:34:56 | FD1      | 2040-04-14 12:34:56 |
      | RECUR-MOD-BD     | 2040-04-13 12:34:56 | BD1      | 2040-04-12 12:34:56 |
      | RECUR-MOD-FW     | 2040-04-13 12:34:56 | FW1      | 2040-04-16 12:34:56 |
      | RECUR-MOD-BW     | 2040-04-15 12:34:56 | BW1      | 2040-04-13 12:34:56 |
      | RECUR-MOD-CWD    | 2040-04-14 12:34:56 | CWD      | 2040-04-13 12:34:56 |
      | RECUR-MOD-CWN    | 2040-04-14 12:34:56 | CWN      | 2040-04-13 12:34:56 |
      | RECUR-MOD-CWP    | 2040-04-14 12:34:56 | CWP      | 2040-04-13 12:34:56 |
      | RECUR-MOD-NWD    | 2040-04-14 12:34:56 | NWD      | 2040-04-16 12:34:56 |
      | RECUR-MOD-PWD    | 2040-04-14 12:34:56 | PWD      | 2040-04-13 12:34:56 |
      | RECUR-MOD-DWD    | 2040-04-14 12:34:56 | DWD      | 2040-04-13 12:34:56 |
      | RECUR-MOD-IBD    | 2040-04-13 12:34:56 | IBD      | 2040-04-13 12:34:56 |
      | RECUR-MOD-NBD    | 2040-04-14 12:34:56 | NBD      | 2040-04-14 12:34:56 |
      | RECUR-MOD-IW     | 2040-04-13 12:34:56 | IW5      | 2040-04-13 12:34:56 |
      | RECUR-MOD-EASTER | 2040-04-13 12:34:56 | EASTER   | 2040-04-01 12:34:56 |

  Scenario Outline: Move or filter a Friday and a Saturday with <case>
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "<modifier>"
    And the anchor of "r" is set to "<anchor>"
    When "r" is asked for event 0
    Then the lookup is accepted
    And the event is "<event>"

    Examples:
      | case                 | anchor              | modifier | event               |
      | RECUR-MOD-PD5-ON-13  | 2040-04-13 12:34:56 | PD5      | 2040-04-06 12:34:56 |
      | RECUR-MOD-PD5-ON-14  | 2040-04-14 12:34:56 | PD5      | 2040-04-13 12:34:56 |
      | RECUR-MOD-PD7-ON-13  | 2040-04-13 12:34:56 | PD7      | 2040-04-08 12:34:56 |
      | RECUR-MOD-PD7-ON-14  | 2040-04-14 12:34:56 | PD7      | 2040-04-08 12:34:56 |
      | RECUR-MOD-PT4-ON-13  | 2040-04-13 12:34:56 | PT4      | 2040-04-12 12:34:56 |
      | RECUR-MOD-PT4-ON-14  | 2040-04-14 12:34:56 | PT4      | 2040-04-12 12:34:56 |
      | RECUR-MOD-ND5-ON-13  | 2040-04-13 12:34:56 | ND5      | 2040-04-20 12:34:56 |
      | RECUR-MOD-ND5-ON-14  | 2040-04-14 12:34:56 | ND5      | 2040-04-20 12:34:56 |
      | RECUR-MOD-ND7-ON-13  | 2040-04-13 12:34:56 | ND7      | 2040-04-15 12:34:56 |
      | RECUR-MOD-ND7-ON-14  | 2040-04-14 12:34:56 | ND7      | 2040-04-15 12:34:56 |
      | RECUR-MOD-NT4-ON-13  | 2040-04-13 12:34:56 | NT4      | 2040-04-19 12:34:56 |
      | RECUR-MOD-NT4-ON-14  | 2040-04-14 12:34:56 | NT4      | 2040-04-19 12:34:56 |
      | RECUR-MOD-WD5-ON-13  | 2040-04-13 12:34:56 | WD5      | 2040-04-13 12:34:56 |
      | RECUR-MOD-WD5-ON-14  | 2040-04-14 12:34:56 | WD5      | 2040-04-13 12:34:56 |
      | RECUR-MOD-WD7-ON-13  | 2040-04-13 12:34:56 | WD7      | 2040-04-15 12:34:56 |
      | RECUR-MOD-WD7-ON-14  | 2040-04-14 12:34:56 | WD7      | 2040-04-15 12:34:56 |
      | RECUR-MOD-FD2-ON-13  | 2040-04-13 12:34:56 | FD2      | 2040-04-15 12:34:56 |
      | RECUR-MOD-FD2-ON-14  | 2040-04-14 12:34:56 | FD2      | 2040-04-16 12:34:56 |
      | RECUR-MOD-FD10-ON-13 | 2040-04-13 12:34:56 | FD10     | 2040-04-23 12:34:56 |
      | RECUR-MOD-FD10-ON-14 | 2040-04-14 12:34:56 | FD10     | 2040-04-24 12:34:56 |
      | RECUR-MOD-FW3-ON-13  | 2040-04-13 12:34:56 | FW3      | 2040-04-18 12:34:56 |
      | RECUR-MOD-FW3-ON-14  | 2040-04-14 12:34:56 | FW3      | 2040-04-19 12:34:56 |
      | RECUR-MOD-BW3-ON-13  | 2040-04-13 12:34:56 | BW3      | 2040-04-10 12:34:56 |
      | RECUR-MOD-BW3-ON-14  | 2040-04-14 12:34:56 | BW3      | 2040-04-11 12:34:56 |
      | RECUR-MOD-BD1-ON-13  | 2040-04-13 12:34:56 | BD1      | 2040-04-12 12:34:56 |
      | RECUR-MOD-BD1-ON-14  | 2040-04-14 12:34:56 | BD1      | 2040-04-13 12:34:56 |
      | RECUR-MOD-PD1-ON-13  | 2040-04-13 12:34:56 | PD1      | 2040-04-09 12:34:56 |
      | RECUR-MOD-PD1-ON-14  | 2040-04-14 12:34:56 | PD1      | 2040-04-09 12:34:56 |
      | RECUR-MOD-ND1-ON-13  | 2040-04-13 12:34:56 | ND1      | 2040-04-16 12:34:56 |
      | RECUR-MOD-ND1-ON-14  | 2040-04-14 12:34:56 | ND1      | 2040-04-16 12:34:56 |
      | RECUR-MOD-NT5-ON-13  | 2040-04-13 12:34:56 | NT5      | 2040-04-13 12:34:56 |
      | RECUR-MOD-NT5-ON-14  | 2040-04-14 12:34:56 | NT5      | 2040-04-20 12:34:56 |
      | RECUR-MOD-CWD-ON-13  | 2040-04-13 12:34:56 | CWD      | 2040-04-12 12:34:56 |
      | RECUR-MOD-CWD-ON-14  | 2040-04-14 12:34:56 | CWD      | 2040-04-13 12:34:56 |
      | RECUR-MOD-CWN-ON-13  | 2040-04-13 12:34:56 | CWN      | 2040-04-12 12:34:56 |
      | RECUR-MOD-CWN-ON-14  | 2040-04-14 12:34:56 | CWN      | 2040-04-13 12:34:56 |
      | RECUR-MOD-CWP-ON-13  | 2040-04-13 12:34:56 | CWP      | 2040-04-12 12:34:56 |
      | RECUR-MOD-CWP-ON-14  | 2040-04-14 12:34:56 | CWP      | 2040-04-13 12:34:56 |
      | RECUR-MOD-NWD-ON-13  | 2040-04-13 12:34:56 | NWD      | 2040-04-13 12:34:56 |
      | RECUR-MOD-NWD-ON-14  | 2040-04-14 12:34:56 | NWD      | 2040-04-16 12:34:56 |
      | RECUR-MOD-PWD-ON-13  | 2040-04-13 12:34:56 | PWD      | 2040-04-13 12:34:56 |
      | RECUR-MOD-PWD-ON-14  | 2040-04-14 12:34:56 | PWD      | 2040-04-13 12:34:56 |
      | RECUR-MOD-DWD-ON-13  | 2040-04-13 12:34:56 | DWD      | 2040-04-13 12:34:56 |
      | RECUR-MOD-DWD-ON-14  | 2040-04-14 12:34:56 | DWD      | 2040-04-13 12:34:56 |
      | RECUR-MOD-IBD-ON-13  | 2040-04-13 12:34:56 | IBD      | 2040-04-13 12:34:56 |
      | RECUR-MOD-IBD-ON-14  | 2040-04-14 12:34:56 | IBD      | absent              |
      | RECUR-MOD-NBD-ON-13  | 2040-04-13 12:34:56 | NBD      | absent              |
      | RECUR-MOD-NBD-ON-14  | 2040-04-14 12:34:56 | NBD      | 2040-04-14 12:34:56 |
      | RECUR-MOD-IW6-ON-13  | 2040-04-13 12:34:56 | IW6      | absent              |
      | RECUR-MOD-IW6-ON-14  | 2040-04-14 12:34:56 | IW6      | 2040-04-14 12:34:56 |
      | RECUR-MOD-NW6-ON-13  | 2040-04-13 12:34:56 | NW6      | 2040-04-13 12:34:56 |
      | RECUR-MOD-NW6-ON-14  | 2040-04-14 12:34:56 | NW6      | absent              |
      | RECUR-MOD-NW5-ON-13  | 2040-04-13 12:34:56 | NW5      | absent              |
      | RECUR-MOD-NW5-ON-14  | 2040-04-14 12:34:56 | NW5      | 2040-04-14 12:34:56 |

  Scenario Outline: Filter an indexed candidate with <case>
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "<modifier>"
    And the anchor of "r" is set to "<anchor>"
    When "r" is asked for event 0
    Then the lookup is accepted
    And no event is returned

    Examples:
      | case         | anchor              | modifier |
      | RECUR-MOD-NW | 2040-04-13 12:34:56 | NW5      |

  Scenario Outline: Holidays count as non-working days for <case>
    Given the holiday "2040-04-13" is named "Fri Off"
    And the holiday "2040-04-16" is named "Mon Off"
    And recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "<modifier>"
    And the anchor of "r" is set to "<anchor>"
    When "r" is asked for event 0
    Then the event is "<event>"

    Examples:
      | case   | modifier | anchor              | event               |
      | cwd-15 | CWD      | 2040-04-15 12:34:56 | 2040-04-17 12:34:56 |
      | cwd-13 | CWD      | 2040-04-13 12:34:56 | 2040-04-12 12:34:56 |
      | cwd-16 | CWD      | 2040-04-16 12:34:56 | 2040-04-17 12:34:56 |
      | cwn-15 | CWN      | 2040-04-15 12:34:56 | 2040-04-17 12:34:56 |
      | cwp-15 | CWP      | 2040-04-15 12:34:56 | 2040-04-17 12:34:56 |
      | dwd-15 | DWD      | 2040-04-15 12:34:56 | 2040-04-17 12:34:56 |
      | nwd-13 | NWD      | 2040-04-13 12:34:56 | 2040-04-17 12:34:56 |
      | pwd-16 | PWD      | 2040-04-16 12:34:56 | 2040-04-12 12:34:56 |
      | fw1-13 | FW1      | 2040-04-13 12:34:56 | 2040-04-18 12:34:56 |
      | bw1-16 | BW1      | 2040-04-16 12:34:56 | 2040-04-12 12:34:56 |

  @RECUR-MOD-HOLIDAY-IBD
  Scenario: A holiday removes an event from a working-day filter
    Given the holiday "2040-04-16" is named "Off"
    And recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "ibd"
    And the anchor of "r" is set to "2040-04-16 12:00:00"
    Then "r" answers in order:
      | ask  | event               |
      | 0    | absent              |
      | next | 2040-04-17 12:00:00 |
      | next | 2040-04-18 12:00:00 |

  @RECUR-MOD-HOLIDAY-NBD
  Scenario: A holiday is kept by a non-working-day filter
    Given the holiday "2040-04-16" is named "Off"
    And recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "nbd"
    And the anchor of "r" is set to "2040-04-16 12:00:00"
    Then "r" answers in order:
      | ask  | event               |
      | 0    | 2040-04-16 12:00:00 |
      | next | 2040-04-16 12:00:00 |
      | next | 2040-04-21 12:00:00 |

  Scenario Outline: The nearest working day depends on the tie preference for <case>
    Given the holiday "2040-04-11" is named "W"
    And the setting "tomorrow first" is "<first>"
    And recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "<modifier>"
    And the anchor of "r" is set to "2040-04-11 12:00:00"
    When "r" is asked for event 0
    Then the event is "<event>"

    Examples:
      | case    | first | modifier | event               |
      | cwd-yes | yes   | cwd      | 2040-04-12 12:00:00 |
      | dwd-yes | yes   | dwd      | 2040-04-12 12:00:00 |
      | cwn-yes | yes   | cwn      | 2040-04-12 12:00:00 |
      | cwp-yes | yes   | cwp      | 2040-04-10 12:00:00 |
      | cwd-no  | no    | cwd      | 2040-04-10 12:00:00 |
      | dwd-no  | no    | dwd      | 2040-04-10 12:00:00 |
      | cwn-no  | no    | cwn      | 2040-04-12 12:00:00 |
      | cwp-no  | no    | cwp      | 2040-04-10 12:00:00 |

  Scenario Outline: Easter is computed for the year <year>
    Given recurrence "r" has frequency "1*0:0:1:0:0:0"
    And the modifiers of "r" are set to "easter"
    And the anchor of "r" is set to "<year>-06-01 00:00:00"
    When "r" is asked for event 0
    Then the event is "<easter>"

    Examples:
      | year | easter              |
      | 1583 | 1583-04-10 00:00:00 |
      | 1700 | 1700-04-11 00:00:00 |
      | 1818 | 1818-03-22 00:00:00 |
      | 1900 | 1900-04-15 00:00:00 |
      | 1954 | 1954-04-18 00:00:00 |
      | 1981 | 1981-04-19 00:00:00 |
      | 2000 | 2000-04-23 00:00:00 |
      | 2019 | 2019-04-21 00:00:00 |
      | 2038 | 2038-04-25 00:00:00 |
      | 2049 | 2049-04-18 00:00:00 |
      | 2076 | 2076-04-19 00:00:00 |
      | 2100 | 2100-03-28 00:00:00 |
      | 2200 | 2200-04-06 00:00:00 |
      | 9999 | 9999-03-28 00:00:00 |

  @RECUR-MOD-EASTER-YEARS
  Scenario: Easter moves with each yearly event
    Given recurrence "r" has frequency "1*0:0:1:0:0:0"
    And the modifiers of "r" are set to "easter"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    Then "r" answers in order:
      | ask | event               |
      | 0   | 2040-04-01 00:00:00 |
      | 1   | 2041-04-21 00:00:00 |
      | -1  | 2039-04-10 00:00:00 |

  @RECUR-MOD-CARRIER-UPPERCASE @compatibility @disputed
  Scenario: Modifier carrier and case can change the outcome
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When the modifiers of "r" are set to "FD1,ND2"
    Then the modifier list of "r" is "fd1, nd2"
    When the anchor of "r" is set to "2040-04-13 12:34:56"
    And "r" is asked for event 0
    Then the event is "2040-04-17 12:34:56"
    Given recurrence "s" has frequency "0:0:0:1:0:0:0"
    And the anchor of "s" is set to "2040-04-13 12:34:56"
    When modifiers "FD1" and "ND2" are given to "s"
    Then the change reports status 1
    And the modifier list of "s" is ""
    When the anchor of "s" is set to "2040-04-13 12:34:56"
    And "s" is asked for event 0
    Then no event is returned
    And the lookup is refused

  @RECUR-MOD-CLEARS-ANCHOR @compatibility @disputed
  Scenario: Replacing modifiers after an anchor clears the requested anchor
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When the modifiers of "r" are set to "FD1"
    Then the change succeeds
    And the anchor of "r" is "absent"
    When "r" is asked for event 0
    Then no event is returned
    And the lookup is refused

  Scenario Outline: Reject modifier parameter <case>
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "<modifier>"
    Then the change reports status 1
    And "r" reports an error
    When the anchor of "r" is set to "2040-04-13 12:34:56"
    And "r" is asked for event 0
    Then no event is returned
    And the lookup is refused

    Examples:
      | case                   | modifier |
      | RECUR-MOD-PD-ZERO      | PD0      |
      | RECUR-MOD-PD-EIGHT     | PD8      |
      | RECUR-MOD-IW-ZERO      | IW0      |
      | RECUR-MOD-IW-EIGHT     | IW8      |
      | RECUR-MOD-PD-NINE      | PD9      |
      | RECUR-MOD-FD-NO-NUMBER | FD       |
      | RECUR-MOD-WD-EIGHT     | WD8      |
      | RECUR-MOD-UNKNOWN      | XX       |

  Scenario Outline: Accept a zero day count for <case>
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "<modifier>"
    Then the change succeeds
    And "r" reports no error
    When the anchor of "r" is set to "2040-04-13 12:34:56"
    And "r" is asked for event 0
    Then the event is "2040-04-13 12:34:56"
    And the lookup is accepted

    Examples:
      | case              | modifier |
      | RECUR-MOD-FD-ZERO | FD0      |
      | RECUR-MOD-FW-ZERO | FW0      |

  Scenario Outline: Modifier order changes a candidate outcome for <case>
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "<modifiers>"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When "r" is asked for event 0
    Then the lookup is accepted
    And the event is "<event>"

    Examples:
      | case                        | modifiers | event               |
      | RECUR-MOD-ORDER-MOVE-FILTER | fd1,ibd   | absent              |
      | RECUR-MOD-ORDER-FILTER-MOVE | ibd,fd1   | 2040-04-14 12:34:56 |
      | RECUR-MOD-REPEATED          | fd1,fd1   | 2040-04-15 12:34:56 |

  @RECUR-MOD-APPEND
  Scenario: Append lower-case modifier arguments to an existing list
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "FD1"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When modifier "nd2" is appended to "r"
    Then the modifier list of "r" is "fd1, nd2"
    When the anchor of "r" is set to "2040-04-13 12:34:56"
    And "r" is asked for event 0
    Then the event is "2040-04-17 12:34:56"
    And the lookup is accepted

  @RECUR-MOD-APPEND-EMPTY
  Scenario: Appending to an empty list installs the modifier
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    When modifier "fd1" is appended to "r"
    Then the modifier list of "r" is "fd1"
    When the anchor of "r" is set to "2040-04-13 12:34:56"
    And "r" is asked for event 0
    Then the event is "2040-04-14 12:34:56"

  @RECUR-MOD-APPEND-STRING
  Scenario: A leading plus in one string appends
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "fd1"
    When the modifiers of "r" are set to "+,bd2"
    Then the modifier list of "r" is "fd1, bd2"

  @RECUR-MOD-REPLACE
  Scenario: A second modifier list replaces the first
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "fd1"
    When the modifiers of "r" are set to "bd1"
    Then the modifier list of "r" is "bd1"
    When the anchor of "r" is set to "2040-04-13 12:34:56"
    And "r" is asked for event 0
    Then the event is "2040-04-12 12:34:56"

  @RECUR-MOD-EMPTY-STRING
  Scenario: An empty modifier string clears the list
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "fd1"
    When the modifiers of "r" are set to ""
    Then the change succeeds
    And the modifier list of "r" is ""

  @RECUR-MOD-NO-ARGUMENTS
  Scenario: Giving no modifier arguments is refused and keeps the list
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "fd1"
    When "r" is given no modifier arguments
    Then the change reports status 1
    And the modifier list of "r" is "fd1"

  @RECUR-MOD-REJECTED-RECOVERY @compatibility @disputed
  Scenario: A rejected modifier update leaves an error until full recurrence replacement
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "FD1"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When modifier "nd2" is appended to "r"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    And "r" is asked for event 0
    And the modifiers of "r" are set to "unknown"
    Then the change reports status 1
    And the modifier list of "r" is "fd1, nd2"
    And "r" reports an error
    When the modifiers of "r" are set to "BD1"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    Then "r" reports an error
    When "r" is asked for event 0
    Then no event is returned
    And the lookup is refused
    When the frequency of "r" is set to "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "bd1"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    Then "r" reports no error
    When "r" is asked for event 0
    Then the event is "2040-04-12 12:34:56"
    And the lookup is accepted

  Scenario Outline: Temporary limits apply to events after or before modification for <case>
    Given recurrence "r" has frequency "<text>"
    And the modifiers of "r" are set to "<modifier>"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When "r" is enumerated from "2040-04-01 00:00:00" through "2040-04-30 23:59:59" <how>
    Then there are <count> events from "<first>" to "<last>"

    Examples:
      | case                     | text              | modifier | how                                   | count | first               | last                |
      | daily-forward            | 0:0:0:1:0:0:0     | fd1      |                                       | 30    | 2040-04-01 12:34:56 | 2040-04-30 12:34:56 |
      | daily-forward-before     | 0:0:0:1:0:0:0     | fd1      |  with limits applied before modifiers | 30    | 2040-04-02 12:34:56 | 2040-05-01 12:34:56 |
      | daily-back               | 0:0:0:1:0:0:0     | bd3      |                                       | 30    | 2040-04-01 12:34:56 | 2040-04-30 12:34:56 |
      | daily-back-before        | 0:0:0:1:0:0:0     | bd3      |  with limits applied before modifiers | 30    | 2040-03-29 12:34:56 | 2040-04-27 12:34:56 |
      | monthly-forward          | 0:1*0:1-31:0:0:0  | fd1      |                                       | 30    | 2040-04-01 00:00:00 | 2040-04-30 00:00:00 |
      | monthly-forward-before   | 0:1*0:1-31:0:0:0  | fd1      |  with limits applied before modifiers | 30    | 2040-04-02 00:00:00 | 2040-05-01 00:00:00 |
      | monthly-back             | 0:1*0:1-31:0:0:0  | bd3      |                                       | 30    | 2040-04-01 00:00:00 | 2040-04-30 00:00:00 |
      | monthly-back-before      | 0:1*0:1-31:0:0:0  | bd3      |  with limits applied before modifiers | 30    | 2040-03-29 00:00:00 | 2040-04-27 00:00:00 |
      | month-end-forward        | 0:1*0:27--1:0:0:0 | fd1      |                                       | 4     | 2040-04-01 00:00:00 | 2040-04-30 00:00:00 |
      | month-end-forward-before | 0:1*0:27--1:0:0:0 | fd1      |  with limits applied before modifiers | 4     | 2040-04-28 00:00:00 | 2040-05-01 00:00:00 |
      | month-end-back           | 0:1*0:27--1:0:0:0 | bd3      |                                       | 4     | 2040-04-24 00:00:00 | 2040-04-27 00:00:00 |
      | month-end-back-before    | 0:1*0:27--1:0:0:0 | bd3      |  with limits applied before modifiers | 4     | 2040-04-24 00:00:00 | 2040-04-27 00:00:00 |

  Scenario Outline: A stored lower bound can apply before modification for <case>
    Given recurrence "r" has frequency "<text>"
    And the modifiers of "r" are set to "<modifier>"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    And the lower bound of "r" is set to "2040-04-01 00:00:00" with limits applied before modifiers
    And the upper bound of "r" is set to "2040-04-30 23:59:59"
    Then "r" answers in order:
      | ask  | event    |
      | next | <first>  |
      | next | <second> |

    Examples:
      | case          | text           | modifier | first               | second              |
      | daily forward | 0:0:0:1:0:0:0  | fd1      | 2040-04-02 12:34:56 | 2040-04-03 12:34:56 |
      | daily back    | 0:0:0:1:0:0:0  | bd3      | 2040-03-29 12:34:56 | 2040-03-30 12:34:56 |
      | last Friday   | 0:1*-1:5:0:0:0 | fd1      | 2040-04-28 00:00:00 | 2040-05-26 00:00:00 |

  @RECUR-MOD-FIXED
  Scenario: A modified fixed selection is filtered by the window
    Given recurrence "r" has frequency "*2040:4:0:13:12:34:56"
    And the modifiers of "r" are set to "bd3"
    When "r" is enumerated from "2040-04-01 00:00:00" through "2040-04-30 23:59:59"
    Then the events are "2040-04-10 12:34:56"
