@recurrence
Feature: Retrieve recurrence events by index, navigation and enumeration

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

  @RECUR-NTH-MISSING
  Scenario: An absent calendar position has no event without a lookup error
    Given recurrence "r" has frequency "0:1*0:31:0:0:0"
    And the anchor of "r" is set to "2040-01-31 12:34:56"
    Then "r" answers in order:
      | ask | event               |
      | -1  | 2039-12-31 00:00:00 |
      | 0   | 2040-01-31 00:00:00 |
      | 1   | absent              |
      | 2   | 2040-03-31 00:00:00 |
    When "r" is asked for event 1
    Then no event is returned
    And the lookup is accepted

  @RECUR-NAV-SKIP
  Scenario: Navigation skips missing monthly positions and changes direction from its cursor
    Given recurrence "r" has frequency "0:1*0:31:0:0:0"
    And the anchor of "r" is set to "2040-01-31 12:34:56"
    And the lower bound of "r" is set to "2040-01-01 00:00:00"
    And the upper bound of "r" is set to "2040-05-31 23:59:59"
    Then "r" answers in order:
      | ask      | event               |
      | next     | 2040-01-31 00:00:00 |
      | next     | 2040-03-31 00:00:00 |
      | next     | 2040-05-31 00:00:00 |
      | previous | 2040-03-31 00:00:00 |
      | previous | 2040-01-31 00:00:00 |
    When "r" is asked for event 0
    Then the lookup is accepted

  @RECUR-NAV-ERRORS
  Scenario: Every navigation step is free of a lookup error
    Given recurrence "r" has frequency "0:1*0:31:0:0:0"
    And the anchor of "r" is set to "2040-01-31 12:34:56"
    And the lower bound of "r" is set to "2040-01-01 00:00:00"
    And the upper bound of "r" is set to "2040-05-31 23:59:59"
    When "r" moves to the next event
    Then the event is "2040-01-31 00:00:00"
    And the lookup is accepted
    When "r" moves to the previous event
    Then the lookup is accepted

  @RECUR-NAV-DAILY
  Scenario: Navigate forward and back from a daily cursor
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the anchor of "r" is set to "2040-01-31 12:34:56"
    Then "r" answers in order:
      | ask      | event               |
      | next     | 2040-01-31 12:34:56 |
      | next     | 2040-02-01 12:34:56 |
      | previous | 2040-01-31 12:34:56 |
      | previous | 2040-01-30 12:34:56 |
      | previous | 2040-01-29 12:34:56 |
      | next     | 2040-01-30 12:34:56 |

  @RECUR-NAV-DAILY-BACK
  Scenario: Navigate backward first from a daily anchor
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the anchor of "r" is set to "2040-01-31 12:34:56"
    Then "r" answers in order:
      | ask      | event               |
      | previous | 2040-01-30 12:34:56 |
      | previous | 2040-01-29 12:34:56 |
      | previous | 2040-01-28 12:34:56 |
      | previous | 2040-01-27 12:34:56 |

  Scenario Outline: Navigate <case> from its anchor
    Given recurrence "r" has frequency "<text>"
    And the anchor of "r" is set to "2040-01-31 12:34:56"
    When "r" moves to the <way> event
    Then the event is "<first>"
    When "r" moves to the <way> event
    Then the event is "<second>"
    When "r" moves to the <way> event
    Then the event is "<third>"

    Examples:
      | case                | text                  | way      | first               | second              | third               |
      | monthly-next        | 0:1*0:31:0:0:0        | next     | 2040-01-31 00:00:00 | 2040-03-31 00:00:00 | 2040-05-31 00:00:00 |
      | monthly-previous    | 0:1*0:31:0:0:0        | previous | 2039-12-31 00:00:00 | 2039-10-31 00:00:00 | 2039-08-31 00:00:00 |
      | leap-next           | 1*2:0:29:0:0:0        | next     | 2040-02-29 00:00:00 | 2044-02-29 00:00:00 | 2048-02-29 00:00:00 |
      | leap-previous       | 1*2:0:29:0:0:0        | previous | 2036-02-29 00:00:00 | 2032-02-29 00:00:00 | 2028-02-29 00:00:00 |
      | fixed-list-next     | *2040:4:0:1,3,5:0:0:0 | next     | 2040-04-01 00:00:00 | 2040-04-03 00:00:00 | 2040-04-05 00:00:00 |
      | fixed-list-previous | *2040:4:0:1,3,5:0:0:0 | previous | 2040-04-05 00:00:00 | 2040-04-03 00:00:00 | 2040-04-01 00:00:00 |

  @RECUR-NAV-EXHAUSTED
  Scenario: Navigation past the end of a finite selection returns nothing
    Given recurrence "r" has frequency "*2040:4:0:13:12:34:56"
    Then "r" answers in order:
      | ask  | event               |
      | next | 2040-04-13 12:34:56 |
      | next | absent              |
      | next | absent              |
    When "r" moves to the next event
    Then no event is returned
    And the lookup is accepted

  @RECUR-BOUNDS-ANCHOR-BEFORE
  Scenario: An anchor before the bounds starts navigation at the lower bound
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the anchor of "r" is set to "2040-01-01 00:00:00"
    And the lower bound of "r" is set to "2040-04-13 00:00:00"
    And the upper bound of "r" is set to "2040-04-15 23:59:59"
    Then "r" answers in order:
      | ask  | event               |
      | 0    | 2040-01-01 00:00:00 |
      | next | 2040-04-13 00:00:00 |
      | next | 2040-04-14 00:00:00 |
    When "r" is enumerated
    Then the events are "2040-04-13 00:00:00, 2040-04-14 00:00:00, 2040-04-15 00:00:00"

  @RECUR-BOUNDS-ANCHOR-AFTER
  Scenario: An anchor after the bounds starts backward navigation at the upper bound
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the anchor of "r" is set to "2040-09-01 00:00:00"
    And the lower bound of "r" is set to "2040-04-13 00:00:00"
    And the upper bound of "r" is set to "2040-04-15 23:59:59"
    Then "r" answers in order:
      | ask      | event               |
      | previous | 2040-04-15 00:00:00 |
      | previous | 2040-04-14 00:00:00 |

  @RECUR-BOUNDS-LOWER-ONLY
  Scenario: A lower bound alone serves as the effective anchor
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the lower bound of "r" is set to "2040-04-13 00:00:00"
    Then the anchor of "r" is "absent"
    And "r" answers in order:
      | ask      | event               |
      | 0        | 2040-04-13 00:00:00 |
      | 1        | 2040-04-14 00:00:00 |
      | next     | 2040-04-13 00:00:00 |
      | next     | 2040-04-14 00:00:00 |
      | previous | 2040-04-13 00:00:00 |
    And the effective anchor of "r" is "2040-04-13 00:00:00"
    When "r" is enumerated
    Then there are no events

  @RECUR-NTH-OUTSIDE-BOUNDS
  Scenario: Indexed lookup is not limited by the bounds
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the lower bound of "r" is set to "2040-04-13 00:00:00"
    And the upper bound of "r" is set to "2040-04-15 23:59:59"
    Then "r" answers in order:
      | ask | event               |
      | -1  | 2040-04-12 00:00:00 |
      | 0   | 2040-04-13 00:00:00 |
      | 2   | 2040-04-15 00:00:00 |
      | 3   | 2040-04-16 00:00:00 |

  @RECUR-NTH-DISTANT
  Scenario: Distant indexed events
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    Then "r" answers in order:
      | ask    | event               |
      | 1000   | 2043-01-08 12:34:56 |
      | -1000  | 2037-07-18 12:34:56 |
      | 100000 | 2314-01-28 12:34:56 |

  @RECUR-NTH-CALENDAR-END @disputed
  Scenario: An event past year 9999 does not complete
    Given recurrence "r" has frequency "1:0:0:0:0:0:0"
    And the anchor of "r" is set to "9998-06-01 00:00:00"
    Then "r" answers in order:
      | ask | event               |
      | 0   | 9998-06-01 00:00:00 |
      | 1   | 9999-06-01 00:00:00 |
    When "r" is asked for event 2
    Then the call does not complete

  Scenario Outline: Navigate without enough information for <case>
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    When "r" <ask>
    Then no event is returned
    And the lookup is refused
    When "r" is enumerated
    Then there are no events

    Examples:
      | case     | ask                         |
      | index    | is asked for event 0        |
      | forward  | moves to the next event     |
      | backward | moves to the previous event |

  Scenario Outline: A recurrence without a frequency yields nothing when <case>
    Given recurrence "r" is created
    When "r" <ask>
    Then no event is returned
    And the lookup is accepted
    When "r" is enumerated from "2040-01-01 00:00:00" through "2040-02-01 00:00:00"
    Then there are no events

    Examples:
      | case            | ask                         |
      | indexed         | is asked for event 0        |
      | moving forward  | moves to the next event     |
      | moving backward | moves to the previous event |

  Scenario Outline: Bounds in reverse order refuse <case>
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the lower bound of "r" is set to "2040-04-15 00:00:00"
    And the upper bound of "r" is set to "2040-04-13 00:00:00"
    When "r" <ask>
    Then no event is returned
    And the lookup is refused
    When "r" is enumerated
    Then there are no events

    Examples:
      | case                | ask                         |
      | indexed lookup      | is asked for event 0        |
      | forward navigation  | moves to the next event     |
      | backward navigation | moves to the previous event |

  @RECUR-NAV-NO-MATCH
  Scenario: A window with no match reports nothing on navigation
    Given recurrence "r" has frequency "0:1*0:31:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    And the lower bound of "r" is set to "2040-04-01 00:00:00"
    And the upper bound of "r" is set to "2040-04-30 23:59:59"
    When "r" is enumerated
    Then there are no events
    And "r" reports no error
    When "r" moves to the next event
    Then no event is returned
    And the lookup is refused
    When "r" moves to the previous event
    Then no event is returned
    And the lookup is refused

  @RECUR-DATES-TEMPORARY
  Scenario: Temporary enumeration limits do not change stored bounds
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the lower bound of "r" is set to "2040-04-13 00:00:00"
    And the upper bound of "r" is set to "2040-04-16 23:59:59"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When "r" is enumerated from "2040-04-14 00:00:00" through "2040-04-15 23:59:59"
    Then the events are "2040-04-14 12:34:56, 2040-04-15 12:34:56"
    When "r" is enumerated
    Then the events are "2040-04-13 12:34:56, 2040-04-14 12:34:56, 2040-04-15 12:34:56, 2040-04-16 12:34:56"
    And the lower bound of "r" is "2040-04-13 00:00:00"
    And the upper bound of "r" is "2040-04-16 23:59:59"

  @RECUR-DATES-EMPTY
  Scenario: A finite filter can produce an empty collection without an object error
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "NBD"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When "r" is enumerated from "2040-04-13 00:00:00" through "2040-04-13 23:59:59"
    Then there are no events
    And "r" reports no error

  Scenario Outline: Enumeration endpoints are inclusive for <case>
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:00:00"
    When "r" is enumerated from "<first>" through "<last>"
    Then the events are "<events>"

    Examples:
      | case              | first               | last                | events                                                        |
      | exact endpoints   | 2040-04-13 12:00:00 | 2040-04-15 12:00:00 | 2040-04-13 12:00:00, 2040-04-14 12:00:00, 2040-04-15 12:00:00 |
      | one second inside | 2040-04-13 12:00:01 | 2040-04-15 11:59:59 | 2040-04-14 12:00:00                                           |
      | a single instant  | 2040-04-13 12:00:00 | 2040-04-13 12:00:00 | 2040-04-13 12:00:00                                           |

  @RECUR-DATES-TYPED
  Scenario: Temporary limits can be date values
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:00:00"
    When "r" is enumerated from "2040-04-13 00:00:00" through "2040-04-14 23:59:59" as date values
    Then the events are "2040-04-13 12:00:00, 2040-04-14 12:00:00"

  Scenario Outline: Unusable temporary limits give no events for <case>
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:00:00"
    When "r" is enumerated from "<first>" through "<last>" <how>
    Then there are no events

    Examples:
      | case                | first               | last                | how                 |
      | unreadable first    | junk                | 2040-04-15          |                     |
      | unreadable last     | 2040-04-13          | junk                |                     |
      | reversed limits     | 2040-05-31 00:00:00 | 2040-01-01 00:00:00 |                     |
      | wrong kind of value | x                   | y                   |  as unusable values |

  @RECUR-DATES-ONE-LOWER
  Scenario: A single temporary lower limit combines with the stored bound
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the lower bound of "r" is set to "2040-04-13 00:00:00"
    And the upper bound of "r" is set to "2040-04-15 00:00:00"
    When "r" is enumerated with only a lower limit "2040-04-14 00:00:00"
    Then the events are "2040-04-14 00:00:00, 2040-04-15 00:00:00"

  @RECUR-DATES-ONE-UPPER
  Scenario: A single temporary upper limit combines with the stored bound
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the lower bound of "r" is set to "2040-04-13 00:00:00"
    And the upper bound of "r" is set to "2040-04-15 00:00:00"
    When "r" is enumerated with only a upper limit "2040-04-14 00:00:00"
    Then the events are "2040-04-13 00:00:00, 2040-04-14 00:00:00"

  @RECUR-DATES-NO-ANCHOR
  Scenario: Temporary limits supply the anchor when none is stored
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    When "r" is enumerated from "2040-04-13 00:00:00" through "2040-04-15 23:59:59"
    Then the events are "2040-04-13 00:00:00, 2040-04-14 00:00:00, 2040-04-15 00:00:00"
    And the effective anchor of "r" is "2040-04-13 00:00:00"
    And the lower bound of "r" is "absent"

  Scenario Outline: A calendar selection enumerates within limits for <case>
    Given recurrence "r" has frequency "<text>"
    And the anchor of "r" is set to "2040-01-31 12:34:56"
    When "r" is enumerated from "<first>" through "<last>"
    Then the events are "<events>"

    Examples:
      | case                      | text                  | first               | last                | events                                                        |
      | monthly                   | 0:1*0:31:0:0:0        | 2040-01-01 00:00:00 | 2040-05-31 23:59:59 | 2040-01-31 00:00:00, 2040-03-31 00:00:00, 2040-05-31 00:00:00 |
      | monthly before the anchor | 0:1*0:31:0:0:0        | 2038-01-01 00:00:00 | 2038-03-31 23:59:59 | 2038-01-31 00:00:00, 2038-03-31 00:00:00                      |
      | leap day                  | 1*2:0:29:0:0:0        | 2040-01-01 00:00:00 | 2040-05-31 23:59:59 | 2040-02-29 00:00:00                                           |
      | fixed list                | *2040:4:0:1,3,5:0:0:0 | 2040-01-01 00:00:00 | 2040-05-31 23:59:59 | 2040-04-01 00:00:00, 2040-04-03 00:00:00, 2040-04-05 00:00:00 |

  Scenario Outline: Changing clocks skip or keep daily events in <case>
    Given the setting "zone" is "<zone>"
    And recurrence "r" has frequency "<text>"
    And the anchor of "r" is set to "<anchor>"
    Then events 0 to 2 of "r" are "<events>"

    Examples:
      | case                     | zone             | text           | anchor              | events                                                        |
      | spring gap by interval   | America/New_York | 0:0:0:1:0:0:0  | 2040-03-10 02:30:00 | 2040-03-10 02:30:00, 2040-03-11 03:30:00, 2040-03-12 02:30:00 |
      | spring gap by clock time | America/New_York | 0:0:0:1*2:30:0 | 2040-03-10 02:30:00 | 2040-03-10 02:30:00, absent, 2040-03-12 02:30:00              |
      | autumn overlap           | America/New_York | 0:0:0:1:0:0:0  | 2040-11-03 01:30:00 | 2040-11-03 01:30:00, 2040-11-04 01:30:00, 2040-11-05 01:30:00 |
      | London spring gap        | Europe/London    | 0:0:0:1:0:0:0  | 2040-03-24 01:30:00 | 2040-03-24 01:30:00, 2040-03-25 02:30:00, 2040-03-26 01:30:00 |

  Scenario Outline: Interval recurrences clamp month ends and count weeks from the anchor for <case>
    Given recurrence "r" has frequency "<text>"
    And the anchor of "r" is set to "<anchor>"
    Then "r" answers in order:
      | ask | event |
      | 0   | <e0>  |
      | 1   | <e1>  |
      | 2   | <e2>  |
      | 3   | <e3>  |

    Examples:
      | case      | text          | anchor              | e0                  | e1                  | e2                  | e3                  |
      | month end | 0:1:0:0:0:0:0 | 2040-01-31 10:00:00 | 2040-01-31 10:00:00 | 2040-02-29 10:00:00 | 2040-03-31 10:00:00 | 2040-04-30 10:00:00 |

  Scenario Outline: Negative indexes of interval recurrences for <case>
    Given recurrence "r" has frequency "<text>"
    And the anchor of "r" is set to "<anchor>"
    Then events -3 to -1 of "r" are "<events>"

    Examples:
      | case                           | text          | anchor              | events                                                        |
      | monthly                        | 0:1:0:0:0:0:0 | 2040-04-13 12:00:00 | 2040-01-13 12:00:00, 2040-02-13 12:00:00, 2040-03-13 12:00:00 |
      | yearly                         | 1:0:0:0:0:0:0 | 2040-04-13 12:00:00 | 2037-04-13 12:00:00, 2038-04-13 12:00:00, 2039-04-13 12:00:00 |
      | weekly                         | 0:0:1:0:0:0:0 | 2040-04-13 12:00:00 | 2040-03-23 12:00:00, 2040-03-30 12:00:00, 2040-04-06 12:00:00 |
      | month end with a missing clamp | 0:1:0:0:0:0:0 | 2040-03-31 12:00:00 | 2039-12-31 12:00:00, 2040-01-31 12:00:00, absent              |

  @RECUR-LEAP-INTERVAL @disputed
  Scenario: Leap-day years have no preceding clamped event
    Given recurrence "r" has frequency "1:0:0:0:0:0:0"
    And the anchor of "r" is set to "2040-02-29 10:00:00"
    Then "r" answers in order:
      | ask | event               |
      | 0   | 2040-02-29 10:00:00 |
      | 1   | 2041-02-28 10:00:00 |
      | -1  | absent              |
      | 4   | 2044-02-29 10:00:00 |

  Scenario Outline: Compound layouts choose events for <case>
    Given recurrence "r" has frequency "<text>"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    Then "r" answers in order:
      | ask | event |
      | 0   | <e0>  |
      | 1   | <e1>  |
      | -1  | <em>  |

    Examples:
      | case                                  | text           | e0                  | e1                  | em                  |
      | every second month on the 15th at six | 0:2*0:15:6:0:0 | 2040-04-15 06:00:00 | 2040-06-15 06:00:00 | 2040-02-15 06:00:00 |
      | every second year in week ten         | 2*0:10:1:0:0:0 | 2040-03-05 00:00:00 | 2042-03-10 00:00:00 | 2038-03-08 00:00:00 |

  @RECUR-TIME-LISTS
  Scenario: Several times of day expand in order
    Given recurrence "r" has frequency "0:0:0:1*9,17:0,30:0"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    Then "r" answers in order:
      | ask | event               |
      | 0   | 2040-04-13 09:00:00 |
      | 1   | 2040-04-13 09:30:00 |
      | 3   | 2040-04-13 17:30:00 |
      | 4   | 2040-04-14 09:00:00 |
      | -1  | 2040-04-12 17:30:00 |
