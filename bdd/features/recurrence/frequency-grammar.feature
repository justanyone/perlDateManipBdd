@recurrence
Feature: Interpret recurrence frequency and field inputs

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

  Scenario Outline: Interpret frequency form <case>
    Given recurrence "r" has frequency "<text>"
    Then the change succeeds
    And the frequency of "r" is "<stored>"
    When the anchor of "r" is set to "<anchor>"
    And "r" is asked for event 0
    Then the event is "<event>"
    And the lookup is accepted

    Examples:
      | case                         | text           | anchor              | stored         | event               |
      | RECUR-GRAMMAR-DAILY-INTERVAL | 0:0:0:2:0:0:0  | 2040-04-13 12:34:56 | 0:0:0:2:0:0:0  | 2040-04-13 12:34:56 |
      | RECUR-GRAMMAR-MONTHLY-DAY    | 0:1*0:31:0:0:0 | 2040-01-31 12:34:56 | 0:1*0:31:0:0:0 | 2040-01-31 00:00:00 |
      | RECUR-GRAMMAR-WEEKLY-DAY     | 0:0:1*5:0:0:0  | 2040-04-13 12:34:56 | 0:0:1*5:0:0:0  | 2040-04-13 00:00:00 |

  Scenario Outline: Interpret self-contained frequency form <case>
    Given recurrence "r" has frequency "<text>"
    Then the change succeeds
    And the frequency of "r" is "<stored>"
    When "r" is asked for event 0
    Then the event is "<event>"
    And the lookup is accepted

    Examples:
      | case                          | text                            | stored                | event               |
      | RECUR-GRAMMAR-FIXED-DATE      | *2040:4:0:13:12:34:56           | *2040:4:0:13:12:34:56 | 2040-04-13 12:34:56 |
      | RECUR-GRAMMAR-WRITTEN-WEEK    | every Tuesday in June 2040      | 1*6:1,2,3,4,5:2:0:0:0 | 2040-06-05 00:00:00 |
      | RECUR-GRAMMAR-WRITTEN-ORDINAL | 2nd Tuesday in June 2040        | 1*6:2:2:0:0:0         | 2040-06-12 00:00:00 |
      | RECUR-GRAMMAR-WRITTEN-LAST    | last day of every month in 2040 | 0:1*0:-1:0:0:0        | 2040-01-31 00:00:00 |
      | RECUR-GRAMMAR-WRITTEN-EVERY   | every 2nd day in 2040           | 0:0:0:2*0:0:0         | 2040-01-01 00:00:00 |

  Scenario Outline: Lay out events for <case>
    Given recurrence "r" has frequency "<text>"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    Then the frequency of "r" is "<stored>"
    And events -2 to 3 of "r" are "<events>"

    Examples:
      | case                            | text              | stored                  | events                                                                                                                       |
      | RECUR-LAY-EVERY-2-DAYS          | 0:0:0:2:0:0:0     | 0:0:0:2:0:0:0           | 2040-04-09 12:34:56, 2040-04-11 12:34:56, 2040-04-13 12:34:56, 2040-04-15 12:34:56, 2040-04-17 12:34:56, 2040-04-19 12:34:56 |
      | RECUR-LAY-90-MINUTES            | 0:0:0:0:1:30:0    | 0:0:0:0:1:30:0          | 2040-04-13 09:34:56, 2040-04-13 11:04:56, 2040-04-13 12:34:56, 2040-04-13 14:04:56, 2040-04-13 15:34:56, 2040-04-13 17:04:56 |
      | RECUR-LAY-DAILY-AT-TIME         | 0:0:0:1*12:30:0   | 0:0:0:1*12:30:0         | 2040-04-11 12:30:00, 2040-04-12 12:30:00, 2040-04-13 12:30:00, 2040-04-14 12:30:00, 2040-04-15 12:30:00, 2040-04-16 12:30:00 |
      | RECUR-LAY-FORTNIGHT             | 0:0:2:0:0:0:0     | 0:0:2:0:0:0:0           | 2040-03-16 12:34:56, 2040-03-30 12:34:56, 2040-04-13 12:34:56, 2040-04-27 12:34:56, 2040-05-11 12:34:56, 2040-05-25 12:34:56 |
      | RECUR-LAY-WEEKDAY-LIST          | 0:0:1*1,3,5:0:0:0 | 0:0:1*1,3,5:0:0:0       | 2040-04-04 00:00:00, 2040-04-06 00:00:00, 2040-04-09 00:00:00, 2040-04-11 00:00:00, 2040-04-13 00:00:00, 2040-04-16 00:00:00 |
      | RECUR-LAY-WEEKDAY-RANGE         | 0:0:1*5-7:0:0:0   | 0:0:1*5,6,7:0:0:0       | 2040-04-07 00:00:00, 2040-04-08 00:00:00, 2040-04-13 00:00:00, 2040-04-14 00:00:00, 2040-04-15 00:00:00, 2040-04-20 00:00:00 |
      | RECUR-LAY-WEEKDAY-ZERO          | 0:0:1*0:8:0:0     | 0:0:1*0:8:0:0           | 2040-03-26 08:00:00, 2040-04-02 08:00:00, 2040-04-09 08:00:00, 2040-04-16 08:00:00, 2040-04-23 08:00:00, 2040-04-30 08:00:00 |
      | RECUR-LAY-MONTH-DAY-31          | 0:1*0:31:0:0:0    | 0:1*0:31:0:0:0          | absent, 2040-03-31 00:00:00, absent, 2040-05-31 00:00:00, absent, 2040-07-31 00:00:00                                        |
      | RECUR-LAY-MONTH-LAST-DAY        | 0:1*0:-1:0:0:0    | 0:1*0:-1:0:0:0          | 2040-02-29 00:00:00, 2040-03-31 00:00:00, 2040-04-30 00:00:00, 2040-05-31 00:00:00, 2040-06-30 00:00:00, 2040-07-31 00:00:00 |
      | RECUR-LAY-MONTH-31ST-FROM-END   | 0:1*0:-31:0:0:0   | 0:1*0:-31:0:0:0         | absent, 2040-03-01 00:00:00, absent, 2040-05-01 00:00:00, absent, 2040-07-01 00:00:00                                        |
      | RECUR-LAY-MONTH-DAY-LIST        | 0:1*0:1,15:0:0:0  | 0:1*0:1,15:0:0:0        | 2040-03-01 00:00:00, 2040-03-15 00:00:00, 2040-04-01 00:00:00, 2040-04-15 00:00:00, 2040-05-01 00:00:00, 2040-05-15 00:00:00 |
      | RECUR-LAY-MONTH-NEGATIVE-RANGE  | 0:1*0:-3--1:0:0:0 | 0:1*0:-3,-2,-1:0:0:0    | 2040-03-30 00:00:00, 2040-03-31 00:00:00, 2040-04-28 00:00:00, 2040-04-29 00:00:00, 2040-04-30 00:00:00, 2040-05-29 00:00:00 |
      | RECUR-LAY-MONTH-LATE-RANGE      | 0:1*0:28-31:0:0:0 | 0:1*0:28,29,30,31:0:0:0 | 2040-03-30 00:00:00, 2040-03-31 00:00:00, 2040-04-28 00:00:00, 2040-04-29 00:00:00, 2040-04-30 00:00:00, absent              |
      | RECUR-LAY-MONTH-MIXED-RANGE     | 0:1*0:27--1:0:0:0 | 0:1*0:27--1:0:0:0       | 2040-03-30 00:00:00, 2040-03-31 00:00:00, 2040-04-27 00:00:00, 2040-04-28 00:00:00, 2040-04-29 00:00:00, 2040-04-30 00:00:00 |
      | RECUR-LAY-SECOND-TUESDAY        | 0:1*2:2:0:0:0     | 0:1*2:2:0:0:0           | 2040-02-14 00:00:00, 2040-03-13 00:00:00, 2040-04-10 00:00:00, 2040-05-08 00:00:00, 2040-06-12 00:00:00, 2040-07-10 00:00:00 |
      | RECUR-LAY-LAST-FRIDAY           | 0:1*-1:5:0:0:0    | 0:1*-1:5:0:0:0          | 2040-02-24 00:00:00, 2040-03-30 00:00:00, 2040-04-27 00:00:00, 2040-05-25 00:00:00, 2040-06-29 00:00:00, 2040-07-27 00:00:00 |
      | RECUR-LAY-FIFTH-MONDAY          | 0:1*5:1:0:0:0     | 0:1*5:1:0:0:0           | absent, absent, 2040-04-30 00:00:00, absent, absent, 2040-07-30 00:00:00                                                     |
      | RECUR-LAY-FIFTH-MONDAY-FROM-END | 0:1*-5:1:0:0:0    | 0:1*-5:1:0:0:0          | absent, absent, 2040-04-02 00:00:00, absent, absent, 2040-07-02 00:00:00                                                     |
      | RECUR-LAY-WEEK-RANGE            | 0:1*1-2:1:0:0:0   | 0:1*1,2:1:0:0:0         | 2040-03-05 00:00:00, 2040-03-12 00:00:00, 2040-04-02 00:00:00, 2040-04-09 00:00:00, 2040-05-07 00:00:00, 2040-05-14 00:00:00 |
      | RECUR-LAY-SECOND-WEEK-DAY-ZERO  | 0:1*2:0:0:0:0     | 0:1*2:0:0:0:0           | 2040-02-13 00:00:00, 2040-03-12 00:00:00, 2040-04-09 00:00:00, 2040-05-14 00:00:00, 2040-06-11 00:00:00, 2040-07-09 00:00:00 |

  Scenario Outline: Lay out yearly events for <case>
    Given recurrence "r" has frequency "<text>"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    Then the frequency of "r" is "<stored>"
    And events -2 to 3 of "r" are "<events>"

    Examples:
      | case                            | text            | stored            | events                                                                                                                       |
      | RECUR-LAY-NEW-YEAR              | 1:0*0:1:0:0:0   | 1*0:0:1:0:0:0     | 2038-01-01 00:00:00, 2039-01-01 00:00:00, 2040-01-01 00:00:00, 2041-01-01 00:00:00, 2042-01-01 00:00:00, 2043-01-01 00:00:00 |
      | RECUR-LAY-DAY-60                | 1*0:0:60:0:0:0  | 1*0:0:60:0:0:0    | 2038-03-01 00:00:00, 2039-03-01 00:00:00, 2040-02-29 00:00:00, 2041-03-01 00:00:00, 2042-03-01 00:00:00, 2043-03-01 00:00:00 |
      | RECUR-LAY-LAST-DAY-OF-YEAR      | 1*0:0:-1:0:0:0  | 1*0:0:-1:0:0:0    | 2038-12-31 00:00:00, 2039-12-31 00:00:00, 2040-12-31 00:00:00, 2041-12-31 00:00:00, 2042-12-31 00:00:00, 2043-12-31 00:00:00 |
      | RECUR-LAY-DAY-366               | 1*0:0:366:0:0:0 | 1*0:0:366:0:0:0   | absent, absent, 2040-12-31 00:00:00, absent, absent, absent                                                                  |
      | RECUR-LAY-YEAR-DAY-RANGE        | 1*0:0:1-3:0:0:0 | 1*0:0:1,2,3:0:0:0 | 2039-01-02 00:00:00, 2039-01-03 00:00:00, 2040-01-01 00:00:00, 2040-01-02 00:00:00, 2040-01-03 00:00:00, 2041-01-01 00:00:00 |
      | RECUR-LAY-WEEK-20               | 1*0:20:0:0:0:0  | 1*0:20:0:0:0:0    | 2038-05-17 00:00:00, 2039-05-16 00:00:00, 2040-05-14 00:00:00, 2041-05-13 00:00:00, 2042-05-12 00:00:00, 2043-05-11 00:00:00 |
      | RECUR-LAY-LAST-WEEK             | 1*0:-1:0:0:0:0  | 1*0:-1:0:0:0:0    | 2038-12-27 00:00:00, 2039-12-26 00:00:00, 2040-12-24 00:00:00, 2041-12-23 00:00:00, 2042-12-22 00:00:00, 2043-12-28 00:00:00 |
      | RECUR-LAY-WEEK-53               | 1*0:53:0:0:0:0  | 1*0:53:0:0:0:0    | absent, absent, absent, absent, absent, 2043-12-28 00:00:00                                                                  |
      | RECUR-LAY-WEEK-20-WEDNESDAY     | 1*0:20:3:0:0:0  | 1*0:20:3:0:0:0    | 2038-05-19 00:00:00, 2039-05-18 00:00:00, 2040-05-16 00:00:00, 2041-05-15 00:00:00, 2042-05-14 00:00:00, 2043-05-20 00:00:00 |
      | RECUR-LAY-LAST-WEEK-FRIDAY      | 1*0:-1:5:0:0:0  | 1*0:-1:5:0:0:0    | 2038-12-31 00:00:00, 2039-12-30 00:00:00, 2040-12-28 00:00:00, 2041-12-27 00:00:00, 2042-12-26 00:00:00, 2043-12-25 00:00:00 |
      | RECUR-LAY-WEEK-53-SATURDAY      | 1*0:53:6:0:0:0  | 1*0:53:6:0:0:0    | absent, 2039-12-31 00:00:00, absent, absent, absent, absent                                                                  |
      | RECUR-LAY-MONTH-OF-YEAR         | 1*6:0:0:0:0:0   | 1*6:0:0:0:0:0     | 2038-06-01 00:00:00, 2039-06-01 00:00:00, 2040-06-01 00:00:00, 2041-06-01 00:00:00, 2042-06-01 00:00:00, 2043-06-01 00:00:00 |
      | RECUR-LAY-LAST-WEEK-OF-JUNE     | 1*6:-1:0:0:0:0  | 1*6:-1:0:0:0:0    | 2038-06-28 00:00:00, 2039-06-27 00:00:00, 2040-06-25 00:00:00, 2041-06-24 00:00:00, 2042-06-30 00:00:00, 2043-06-29 00:00:00 |
      | RECUR-LAY-FIRST-WEEK-OF-JUNE    | 1*6:1:0:0:0:0   | 1*6:1:0:0:0:0     | 2038-06-07 00:00:00, 2039-06-06 00:00:00, 2040-06-04 00:00:00, 2041-06-03 00:00:00, 2042-06-02 00:00:00, 2043-06-01 00:00:00 |
      | RECUR-LAY-FIFTH-MONDAY-OF-JUNE  | 1*6:5:1:0:0:0   | 1*6:5:1:0:0:0     | absent, absent, absent, absent, 2042-06-30 00:00:00, 2043-06-29 00:00:00                                                     |
      | RECUR-LAY-TWO-MONTHS            | 1*1,7:0:1:0:0:0 | 1*1,7:0:1:0:0:0   | 2039-01-01 00:00:00, 2039-07-01 00:00:00, 2040-01-01 00:00:00, 2040-07-01 00:00:00, 2041-01-01 00:00:00, 2041-07-01 00:00:00 |
      | RECUR-LAY-SPRING-SECOND-TUESDAY | 1*3-4:2:2:0:0:0 | 1*3,4:2:2:0:0:0   | 2039-03-08 00:00:00, 2039-04-12 00:00:00, 2040-03-13 00:00:00, 2040-04-10 00:00:00, 2041-03-12 00:00:00, 2041-04-09 00:00:00 |
      | RECUR-LAY-THANKSGIVING          | 1*11:4:4:0:0:0  | 1*11:4:4:0:0:0    | 2038-11-25 00:00:00, 2039-11-24 00:00:00, 2040-11-22 00:00:00, 2041-11-28 00:00:00, 2042-11-27 00:00:00, 2043-11-26 00:00:00 |

  Scenario Outline: A fixed selection has a finite event list for <case>
    Given recurrence "r" has frequency "<text>"
    Then the frequency of "r" is "<stored>"
    And events 0 to <next> of "r" are "<events>"

    Examples:
      | case                      | text                    | stored                      | next | events                                                                                     |
      | RECUR-FIXED-DAY-OF-YEAR   | *2040:0:0:100:0:0:0     | *2040:0:0:100:0:0:0         | 1    | 2040-04-09 00:00:00, absent                                                                |
      | RECUR-FIXED-LAST-WEEK-DAY | *2040:0:-2:1:0:0:0      | *2040:0:-2:1:0:0:0          | 1    | 2040-12-24 00:00:00, absent                                                                |
      | RECUR-FIXED-WEEK          | *2040:0:20:0:0:0:0      | *2040:0:20:0:0:0:0          | 1    | 2040-05-14 00:00:00, absent                                                                |
      | RECUR-FIXED-MONTH-RANGE   | *2040:1-3:0:0:0:0:0     | *2040:1,2,3:0:0:0:0:0       | 3    | 2040-01-01 00:00:00, 2040-02-01 00:00:00, 2040-03-01 00:00:00, absent                      |
      | RECUR-FIXED-YEAR-ONLY     | *2040:0:0:0:0:0:0       | *2040:0:0:0:0:0:0           | 1    | 2040-01-01 00:00:00, absent                                                                |
      | RECUR-FIXED-YEAR-RANGE    | *2040-2042:1:0:1:0:0:0  | *2040,2041,2042:1:0:1:0:0:0 | 3    | 2040-01-01 00:00:00, 2041-01-01 00:00:00, 2042-01-01 00:00:00, absent                      |
      | RECUR-FIXED-TIME-LISTS    | *2040:6:2:2:6,18:0,30:0 | *2040:6:2:2:6,18:0,30:0     | 4    | 2040-06-12 06:00:00, 2040-06-12 06:30:00, 2040-06-12 18:00:00, 2040-06-12 18:30:00, absent |
      | RECUR-FIXED-ANY-YEAR      | *:6:0:1:0:0:0           | *0:6:0:1:0:0:0              | 1    | 2040-06-01 00:00:00, absent                                                                |

  @RECUR-FIXED-NO-MATCH
  Scenario: A fixed date that does not exist has no event
    Given recurrence "r" has frequency "*2040:2:0:30:0:0:0"
    When "r" is asked for event 0
    Then no event is returned
    And the lookup is accepted

  Scenario Outline: Accept the edge layout <case>
    Given recurrence "r" has frequency "<text>"
    Then the change succeeds
    And the frequency of "r" is "<stored>"
    When the anchor of "r" is set to "2040-04-13 12:34:56"
    And "r" is asked for event 0
    Then the event is "<event>"

    Examples:
      | case                      | text          | stored        | event               |
      | RECUR-EDGE-ALL-ZERO       | 0:0:0:0:0:0:0 | 0:0:0:0:0:0:1 | 2040-04-13 12:34:56 |
      | RECUR-EDGE-ALL-EMPTY      | ::::::        | 0:0:0:0:0:0:1 | 2040-04-13 12:34:56 |
      | RECUR-EDGE-ALL-FIELDS     | 1:2:3:4:5:6:7 | 1:2:3:4:5:6:7 | 2040-04-13 12:34:56 |
      | RECUR-EDGE-EMPTY-FIELDS   | ::1*1:0:0:0   | 0:0:1*1:0:0:0 | 2040-04-09 00:00:00 |
      | RECUR-EDGE-MONTH-ZERO-DAY | 0:1*0:0:0:0:0 | 0:1*0:0:0:0:0 | 2040-04-01 00:00:00 |
      | RECUR-EDGE-SPLIT-DAY      | 0:1:0*1:0:0:0 | 0:1*0:1:0:0:0 | 2040-04-01 00:00:00 |
      | RECUR-EDGE-YEAR-ALL-ZERO  | 1:0:0*0:0:0:0 | 1*0:0:0:0:0:0 | 2040-01-01 00:00:00 |

  Scenario Outline: Interpret written form <case>
    Given recurrence "r" has frequency "<text>"
    Then the change succeeds
    And the frequency of "r" is "<stored>"
    When "r" is enumerated
    Then there are <count> events from "<first>" to "<last>"

    Examples:
      | case                            | text                                | stored                | count | first               | last                |
      | RECUR-WRITTEN-LAST-TUESDAY      | last Tuesday in June 2040           | 1*6:-1:2:0:0:0        | 1     | 2040-06-26 00:00:00 | 2040-06-26 00:00:00 |
      | RECUR-WRITTEN-EVERY-OF          | every Tue of Jun 2040               | 1*6:1,2,3,4,5:2:0:0:0 | 4     | 2040-06-05 00:00:00 | 2040-06-26 00:00:00 |
      | RECUR-WRITTEN-FIRST-MONDAY      | 1st Monday of every month in 2040   | 0:1*1:1:0:0:0         | 12    | 2040-01-02 00:00:00 | 2040-12-03 00:00:00 |
      | RECUR-WRITTEN-LAST-FRIDAY       | last Friday of every month in 2040  | 0:1*-1:5:0:0:0        | 12    | 2040-01-27 00:00:00 | 2040-12-28 00:00:00 |
      | RECUR-WRITTEN-EVERY-SUNDAY      | every Sunday of every month in 2040 | 0:1*1,2,3,4,5:7:0:0:0 | 53    | 2040-01-01 00:00:00 | 2040-12-30 00:00:00 |
      | RECUR-WRITTEN-EVERY-DAY-MONTHLY | every day of every month in 2040    | 0:0:0:1*0:0:0         | 366   | 2040-01-01 00:00:00 | 2040-12-31 00:00:00 |
      | RECUR-WRITTEN-15TH              | 15th day of every month in 2040     | 0:1*0:15:0:0:0        | 12    | 2040-01-15 00:00:00 | 2040-12-15 00:00:00 |
      | RECUR-WRITTEN-31ST              | 31st day of every month in 2040     | 0:1*0:31:0:0:0        | 7     | 2040-01-31 00:00:00 | 2040-12-31 00:00:00 |
      | RECUR-WRITTEN-EVERY-DAY-IN      | every day in 2040                   | 0:0:0:1*0:0:0         | 366   | 2040-01-01 00:00:00 | 2040-12-31 00:00:00 |
      | RECUR-WRITTEN-SHORT-YEAR        | every Monday in June 99             | 1*6:1,2,3,4,5:1:0:0:0 | 4     | 1999-06-07 00:00:00 | 1999-06-28 00:00:00 |

  Scenario Outline: A written form without a year needs an anchor or bounds for <case>
    Given recurrence "r" has frequency "<text>"
    Then the change succeeds
    And the frequency of "r" is "<stored>"
    When "r" is asked for event 0
    Then no event is returned
    And the lookup is refused

    Examples:
      | case                              | text                       | stored                |
      | RECUR-WRITTEN-OPEN-EACH           | each day                   | 0:0:0:1*0:0:0         |
      | RECUR-WRITTEN-OPEN-EVERY-3        | every 3 days               | 0:0:0:3*0:0:0         |
      | RECUR-WRITTEN-OPEN-EVERY-3RD      | every 3rd day              | 0:0:0:3*0:0:0         |
      | RECUR-WRITTEN-OPEN-SECOND-TUESDAY | 2nd Tuesday of every month | 0:1*2:2:0:0:0         |
      | RECUR-WRITTEN-OPEN-JUNE           | every Tuesday in June      | 1*6:1,2,3,4,5:2:0:0:0 |
      | RECUR-WRITTEN-OPEN-LAST           | last Tuesday in June       | 1*6:-1:2:0:0:0        |
      | RECUR-WRITTEN-OPEN-FIFTH          | 5th Monday of every month  | 0:1*5:1:0:0:0         |
      | RECUR-WRITTEN-OPEN-FIRST-DAY      | first day of every month   | 0:1*0:1:0:0:0         |

  Scenario Outline: Reject invalid frequency form <case>
    Given recurrence "r" is created
    When the frequency of "r" is set to "<text>"
    Then the change reports status 1
    And the frequency of "r" is ""
    And "r" reports an error
    When "r" is asked for event 0
    Then no event is returned
    And the lookup is refused

    Examples:
      | case                               | text               |
      | RECUR-FREQ-INVALID-TOKEN           | 0:0:0:bad:0:0:0    |
      | RECUR-FREQ-INVALID-FIELDS          | 0:0:0:1:0:0        |
      | RECUR-FREQ-INVALID-SPLITS          | 0:0*0:1*0:0:0:0    |
      | RECUR-FREQ-INVALID-WEEKDAY         | 0:0:1*9:0:0:0      |
      | RECUR-FREQ-INVALID-MONTH           | 1*13:0:1:0:0:0     |
      | RECUR-FREQ-INVALID-MONTH-FIXED     | *2040:13:0:1:0:0:0 |
      | RECUR-FREQ-INVALID-WEEK            | 1*0:54:1:0:0:0     |
      | RECUR-FREQ-INVALID-MONTH-WEEK      | 1*1:6:1:0:0:0      |
      | RECUR-FREQ-INVALID-MONTHLY-WEEK    | 0:1*6:1:0:0:0      |
      | RECUR-FREQ-INVALID-YEAR-DAY        | 1*0:0:367:0:0:0    |
      | RECUR-FREQ-INVALID-YEAR-DAY-ZERO   | 1*0:0:0-5:0:0:0    |
      | RECUR-FREQ-INVALID-MONTH-DAY       | 1*1:0:32:0:0:0     |
      | RECUR-FREQ-INVALID-MONTH-DAY-LOW   | 0:1*0:-32:0:0:0    |
      | RECUR-FREQ-INVALID-MONTH-DAY-RANGE | 0:1*0:1-0:0:0:0    |
      | RECUR-FREQ-INVALID-MONTH-DAY-ZERO  | 0:1*0:0-1:0:0:0    |
      | RECUR-FREQ-INVALID-HOUR            | 0:0:0:1*24:0:0     |
      | RECUR-FREQ-INVALID-HOUR-NEGATIVE   | 0:0:0:1*-1:0:0     |
      | RECUR-FREQ-INVALID-MINUTE          | 0:0:0:1*0:60:0     |
      | RECUR-FREQ-INVALID-SECOND          | 0:0:0:1*0:0:60     |
      | RECUR-FREQ-INVALID-SECOND-WEEKLY   | 0:0:1*1:0:0:61     |
      | RECUR-FREQ-INVALID-YEAR            | *10000:1:0:1:0:0:0 |
      | RECUR-FREQ-INVALID-REVERSED        | 1*5-3:0:1:0:0:0    |
      | RECUR-FREQ-INVALID-LIST-DASH       | 1*1,-:0:1:0:0:0    |
      | RECUR-FREQ-INVALID-LIST-LETTER     | 1*0:0:1,x:0:0:0    |
      | RECUR-FREQ-INVALID-INTERVAL-LIST   | :1:*1,2:0:0:0:0    |
      | RECUR-FREQ-INVALID-WORDS-1         | every day in 040   |
      | RECUR-FREQ-INVALID-WORDS-2         | every week         |
      | RECUR-FREQ-INVALID-WORDS-3         | tuesday            |
      | RECUR-FREQ-INVALID-WORDS-4         | every 2 weeks      |
      | RECUR-FREQ-INVALID-WORDS-5         | last day in 2040   |
      | RECUR-FREQ-INVALID-WORDS-6         | every foo          |
      | RECUR-FREQ-INVALID-WORDS-7         | every              |
      | RECUR-FREQ-INVALID-WORDS-8         | on the of          |
      | RECUR-FREQ-INVALID-WORDS-9         |                    |
      | RECUR-FREQ-INVALID-WORDS-10        | :::::::            |

  @RECUR-FREQ-RECOVERY
  Scenario: A valid replacement clears a rejected frequency error
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    When the frequency of "r" is set to "0:0:0:bad:0:0:0"
    Then the change reports status 1
    And the frequency of "r" is ""
    And "r" reports an error
    When the frequency of "r" is set to "0:0:0:2:0:0:0"
    Then the change succeeds
    And the frequency of "r" is "0:0:0:2:0:0:0"
    And "r" reports no error

  Scenario Outline: Store an equivalent date field for <case>
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    When the <field> of "r" is set to "<input>" as <carrier>
    Then the change succeeds
    And the <field> of "r" is "<stored>"
    And "r" reports no error

    Examples:
      | case                     | field       | carrier      | input               | stored              |
      | RECUR-SETTER-START-TEXT  | lower bound | date text    | 2040-04-13 00:00:00 | 2040-04-13 00:00:00 |
      | RECUR-SETTER-START-TYPED | lower bound | a date value | 2040-04-13 00:00:00 | 2040-04-13 00:00:00 |
      | RECUR-SETTER-END-TEXT    | upper bound | date text    | 2040-04-15 23:59:59 | 2040-04-15 23:59:59 |
      | RECUR-SETTER-END-TYPED   | upper bound | a date value | 2040-04-15 23:59:59 | 2040-04-15 23:59:59 |
      | RECUR-SETTER-BASE-TEXT   | anchor      | date text    | 2040-04-13 12:34:56 | 2040-04-13 12:34:56 |
      | RECUR-SETTER-BASE-TYPED  | anchor      | a date value | 2040-04-13 12:34:56 | 2040-04-13 12:34:56 |

  Scenario Outline: Reject invalid date field <case>
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    When the <field> of "r" is set to "<value>"
    Then the change reports status 1
    And the <field> of "r" is "absent"
    And "r" reports an error
    When "r" is asked for event 0
    Then the lookup is refused

    Examples:
      | case                       | field       | value      |
      | RECUR-SETTER-START-INVALID | lower bound | not a date |
      | RECUR-SETTER-END-INVALID   | upper bound | not a date |
      | RECUR-SETTER-BASE-INVALID  | anchor      | not a date |
      | RECUR-SETTER-START-EMPTY   | lower bound |            |

  @RECUR-SETTER-UNUSABLE
  Scenario: A date field rejects a value that is neither text nor date
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    When the anchor of "r" is set to "x" as an unusable value
    Then the change reports status 1
    And the anchor of "r" is "absent"
    And "r" reports an error

  @RECUR-RANGE-DAY-DEFAULT
  Scenario: A day-sized default range uses the fixed reference date
    Given the setting "recurrence range" is "day"
    And recurrence "r" is created
    When "r" is parsed from "0:0:0:1:0:0:0"
    Then the change succeeds
    And the lower bound of "r" is "2040-02-28 00:00:00"
    And the upper bound of "r" is "2040-02-28 23:59:59"
    When "r" is enumerated
    Then the events are "2040-02-28 00:00:00"

  Scenario Outline: The default range setting <range> bounds a recurrence without dates
    Given the setting "recurrence range" is "<range>"
    And recurrence "r" is created
    When "r" is parsed from "0:0:0:1:0:0:0"
    Then the lower bound of "r" is "<lower>"
    And the upper bound of "r" is "<upper>"
    When "r" is enumerated
    Then there are <count> events from "<first>" to "<last>"

    Examples:
      | range | lower               | upper               | count | first               | last                |
      | year  | 2040-01-01 00:00:00 | 2040-12-31 23:59:59 | 366   | 2040-01-01 00:00:00 | 2040-12-31 00:00:00 |
      | month | 2040-02-01 00:00:00 | 2040-02-29 23:59:59 | 29    | 2040-02-01 00:00:00 | 2040-02-29 00:00:00 |
      | week  | 2040-02-27 00:00:00 | 2040-03-04 23:59:59 | 7     | 2040-02-27 00:00:00 | 2040-03-04 00:00:00 |

  @RECUR-RANGE-ALL
  Scenario: The unlimited default range spans the whole supported calendar
    Given the setting "recurrence range" is "all"
    And recurrence "r" is created
    When "r" is parsed from "0:0:0:1:0:0:0"
    Then the lower bound of "r" is "0001-02-01 00:00:00"
    And the upper bound of "r" is "9999-11-30 23:59:59"
    When "r" is asked for event 0
    Then the event is "0001-02-01 00:00:00"

  @RECUR-RANGE-NONE
  Scenario: No default range leaves the recurrence incomplete
    Given the setting "recurrence range" is "none"
    And recurrence "r" is created
    When "r" is parsed from "0:0:0:1:0:0:0"
    Then the lower bound of "r" is "absent"
    When "r" is asked for event 0
    Then no event is returned
    And the lookup is refused

  @RECUR-MAX-ATTEMPTS-EXCEPTION @compatibility @disputed
  Scenario: A one-attempt impossible February selection does not complete its public lookup
    Given the setting "maximum attempts" is "1"
    And recurrence "r" has frequency "1*2:0:30:0:0:0"
    And the anchor of "r" is set to "2040-02-01 00:00:00"
    When "r" moves to the next event
    Then the call does not complete

  @RECUR-MAX-ATTEMPTS-ENUMERATE
  Scenario: The attempt limit ends an impossible enumeration with an error
    Given the setting "maximum attempts" is "3"
    And recurrence "r" has frequency "1*2:0:30:0:0:0"
    And the anchor of "r" is set to "2040-02-01 00:00:00"
    When "r" is enumerated from "2040-01-01 00:00:00" through "2040-12-31 00:00:00"
    Then there are no events
    And "r" reports an error
    When "r" is asked for event 0
    Then no event is returned
    And the lookup is refused

  @RECUR-MAX-ATTEMPTS-ENOUGH
  Scenario: A possible selection completes with one attempt
    Given the setting "maximum attempts" is "1"
    And recurrence "r" has frequency "1*2:0:29:0:0:0"
    And the anchor of "r" is set to "2040-02-01 00:00:00"
    Then "r" answers in order:
      | ask  | event               |
      | next | 2040-02-29 00:00:00 |
      | next | 2044-02-29 00:00:00 |
