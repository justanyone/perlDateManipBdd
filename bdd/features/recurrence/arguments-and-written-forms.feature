@recurrence
Feature: Parse arguments, further written forms and empty fields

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

  @RECUR-PARSE-ARGS-SKIPPED
  Scenario Outline: Skipped and trailing parse arguments for <case>
    Given recurrence "r" is created
    When "r" is parsed from "0:0:0:1:0:0:0" with arguments "<args>"
    Then the change succeeds
    And the anchor of "r" is "<anchor>"
    And the lower bound of "r" is "<lower>"
    And the upper bound of "r" is "<upper>"

    Examples:
      | case              | args                                                                  | anchor              | lower               | upper               |
      | empty lower bound | fd1, 2040-04-13 12:34:56, , 2040-04-15 23:59:59                       | 2040-04-13 12:34:56 | absent              | 2040-04-15 23:59:59 |
      | empty anchor      | fd1, , 2040-04-13 00:00:00, 2040-04-15 23:59:59                       | absent              | 2040-04-13 00:00:00 | 2040-04-15 23:59:59 |
      | fifth argument    | fd1, 2040-04-13 12:34:56, 2040-04-13 00:00:00, 2040-04-15 23:59:59, 1 | 2040-04-13 12:34:56 | 2040-04-13 00:00:00 | 2040-04-15 23:59:59 |
      | empty bounds      | null, 2040-04-13 12:34:56, ,                                          | absent              | 2040-04-13 12:34:56 | absent              |

  @RECUR-PARSE-ARGS-SIXTH
  Scenario: A sixth separate argument is refused
    Given recurrence "r" is created
    When "r" is parsed from "0:0:0:1:0:0:0" with arguments "fd1, 2040-04-13 12:34:56, 2040-04-13 00:00:00, 2040-04-15 23:59:59, 1, x"
    Then the change reports status 1
    And "r" reports an error

  @RECUR-PARSE-ARGS-WORD
  Scenario: An unknown word as the first argument is read as an anchor and refused
    Given recurrence "r" is created
    When "r" is parsed from "0:0:0:1:0:0:0" with arguments "zz"
    Then the change reports status 1
    And "r" reports an error

  @RECUR-PARSE-ARGS-BAD-DATE-VALUE @disputed
  Scenario: An unreadable date value as anchor is accepted and fails later
    Given recurrence "r" is created
    When "r" is parsed from "0:0:0:1:0:0:0" with arguments "date:junk"
    Then the change succeeds
    When "r" is asked for event 0
    Then no event is returned
    And the lookup is refused

  @RECUR-PARSE-EMPTY-POSITIONS
  Scenario Outline: Serialized text with empty positions for <case>
    Given recurrence "r" is created
    When "r" is parsed from "<text>"
    Then the change succeeds
    And the lower bound of "r" is "<lower>"
    And the upper bound of "r" is "<upper>"

    Examples:
      | case             | text                                                        | lower               | upper               |
      | empty upper      | 0:0:0:1:0:0:0***2040-04-13 00:00:00*                        | 2040-04-13 00:00:00 | absent              |
      | upper only       | 0:0:0:1:0:0:0****2040-04-15 23:59:59                        | absent              | 2040-04-15 23:59:59 |
      | empty last field | 0:0:0:1:0:0:0*FD1**2040-04-13 00:00:00*2040-04-15 23:59:59* | 2040-04-13 00:00:00 | 2040-04-15 23:59:59 |

  @RECUR-PARSE-BAD-FREQUENCY
  Scenario Outline: Serialized text with an invalid frequency for <case>
    Given recurrence "r" is created
    When "r" is parsed from "<text>"
    Then the change reports status 1
    And "r" reports an error

    Examples:
      | case             | text                                   |
      | month            | 1*13:0:1:0:0:0*fd1                     |
      | month and anchor | 1*13:0:1:0:0:0*fd1*2040-04-13 12:34:56 |

  @RECUR-WRITTEN-MORE
  Scenario Outline: Written form <case> expands to a count
    Given recurrence "r" has frequency "<text>"
    Then the frequency of "r" is "<stored>"
    When "r" is enumerated
    Then there are <count> events from "<first>" to "<last>"

    Examples:
      | case                         | text                                 | stored                | count | first               | last                |
      | every Nth day of every month | every 2nd day of every month in 2040 | 0:1*0:2:0:0:0         | 12    | 2040-01-02 00:00:00 | 2040-12-02 00:00:00 |
      | each month                   | 15th day of each month 2040          | 0:1*0:15:0:0:0        | 12    | 2040-01-15 00:00:00 | 2040-12-15 00:00:00 |
      | every Nth days               | every 3 days in 2040                 | 0:0:0:3*0:0:0         | 122   | 2040-01-01 00:00:00 | 2040-12-29 00:00:00 |
      | abbreviated weekday          | every Tue in June 2040               | 1*6:1,2,3,4,5:2:0:0:0 | 4     | 2040-06-05 00:00:00 | 2040-06-26 00:00:00 |
      | abbreviated month            | every Tuesday in Jun 2040            | 1*6:1,2,3,4,5:2:0:0:0 | 4     | 2040-06-05 00:00:00 | 2040-06-26 00:00:00 |
      | first as a word              | first Monday in June 2040            | 1*6:1:1:0:0:0         | 1     | 2040-06-04 00:00:00 | 2040-06-04 00:00:00 |

  @RECUR-WRITTEN-REFUSED
  Scenario Outline: Written form <case> is not understood
    Given recurrence "r" is created
    When the frequency of "r" is set to "<text>"
    Then the change reports status 1

    Examples:
      | case                         | text                        |
      | days of a month              | every day of June 2040      |
      | last day of a month          | last day of June 2040       |
      | numbered day of a month      | 2nd day of June 2040        |
      | days of every month by count | every 3 days of every month |

  @RECUR-EMPTY-DAY
  Scenario Outline: An empty day or weekday field follows the first weekday <first> for <case>
    Given the setting "first weekday" is "<first>"
    And recurrence "r" has frequency "<text>"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    Then events 0 to 1 of "r" are "<events>"

    Examples:
      | case                        | first    | text         | events                                   |
      | month week-Monday           | Monday   | 0:1*2::0:0:0 | 2040-04-09 00:00:00, 2040-05-14 00:00:00 |
      | month week-Thursday         | Thursday | 0:1*2::0:0:0 | 2040-04-12 00:00:00, 2040-05-10 00:00:00 |
      | year week-Monday            | Monday   | 1:0*2::0:0:0 | 2040-01-09 00:00:00, 2041-01-07 00:00:00 |
      | year week-Thursday          | Thursday | 1:0*2::0:0:0 | 2040-01-05 00:00:00, 2041-01-10 00:00:00 |
      | weekly-Monday               | Monday   | 0:0:1*::0:0  | 2040-04-09 00:00:00, 2040-04-16 00:00:00 |
      | weekly-Thursday             | Thursday | 0:0:1*::0:0  | 2040-04-12 00:00:00, 2040-04-19 00:00:00 |
      | month of year week-Monday   | Monday   | 1*6:2::0:0:0 | 2040-06-11 00:00:00, 2041-06-10 00:00:00 |
      | month of year week-Thursday | Thursday | 1*6:2::0:0:0 | 2040-06-14 00:00:00, 2041-06-13 00:00:00 |

  @RECUR-FIRST-WEEKDAY
  Scenario Outline: Weekly lists are ordered from the first weekday <first>
    Given the setting "first weekday" is "<first>"
    And recurrence "r" has frequency "<text>"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    Then events 0 to 3 of "r" are "<events>"

    Examples:
      | first    | text              | events                                                                             |
      | Thursday | 0:0:1*1,3,5:0:0:0 | 2040-04-13 00:00:00, 2040-04-16 00:00:00, 2040-04-18 00:00:00, 2040-04-20 00:00:00 |
      | Sunday   | 0:0:1*1,7:0:0:0   | 2040-04-08 00:00:00, 2040-04-09 00:00:00, 2040-04-15 00:00:00, 2040-04-16 00:00:00 |

  @RECUR-DATES-BAD-STORED
  Scenario Outline: Temporary limits replace an unreadable stored <field>
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the <field> of "r" is set to "junk"
    When "r" is enumerated from "2040-04-13" through "2040-04-14"
    Then the events are "2040-04-13 00:00:00, 2040-04-14 00:00:00"

    Examples:
      | field       |
      | lower bound |
      | anchor      |

  @RECUR-DATES-BAD-VALUES
  Scenario: Unreadable date values as temporary limits give no events
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When "r" is enumerated from "junk" through "junk" as date values
    Then there are no events

  @RECUR-LAY-SUBDAY
  Scenario Outline: Sub-day layouts for <case>
    Given recurrence "r" has frequency "<text>"
    And the <field> of "r" is set to "2040-04-13 12:34:56"
    Then events -1 to 1 of "r" are "<events>"

    Examples:
      | case                                                 | text             | field       | events                                                        |
      | every two hours at quarter past from anchor          | 0:0:0:0:2*15:0   | anchor      | 2040-04-13 10:15:00, 2040-04-13 12:15:00, 2040-04-13 14:15:00 |
      | every two hours at quarter past from lower bound     | 0:0:0:0:2*15:0   | lower bound | 2040-04-13 10:15:00, 2040-04-13 12:15:00, 2040-04-13 14:15:00 |
      | every five minutes at second thirty from anchor      | 0:0:0:0:0:5*30   | anchor      | 2040-04-13 12:29:30, 2040-04-13 12:34:30, 2040-04-13 12:39:30 |
      | every five minutes at second thirty from lower bound | 0:0:0:0:0:5*30   | lower bound | 2040-04-13 12:29:30, 2040-04-13 12:34:30, 2040-04-13 12:39:30 |
      | every thirty seconds from anchor                     | 0:0:0:0:0:0:30   | anchor      | 2040-04-13 12:34:26, 2040-04-13 12:34:56, 2040-04-13 12:35:26 |
      | every thirty seconds from lower bound                | 0:0:0:0:0:0:30   | lower bound | 2040-04-13 12:34:26, 2040-04-13 12:34:56, 2040-04-13 12:35:26 |
      | every six hours on the hour from anchor              | 0:0:0:0:6*0:0    | anchor      | 2040-04-13 06:00:00, 2040-04-13 12:00:00, 2040-04-13 18:00:00 |
      | every six hours on the hour from lower bound         | 0:0:0:0:6*0:0    | lower bound | 2040-04-13 06:00:00, 2040-04-13 12:00:00, 2040-04-13 18:00:00 |
      | every fifteen minutes on the minute from anchor      | 0:0:0:0:0:15*0   | anchor      | 2040-04-13 12:19:00, 2040-04-13 12:34:00, 2040-04-13 12:49:00 |
      | every fifteen minutes on the minute from lower bound | 0:0:0:0:0:15*0   | lower bound | 2040-04-13 12:19:00, 2040-04-13 12:34:00, 2040-04-13 12:49:00 |
      | two times every other day from anchor                | 0:0:0:2*6,18:0:0 | anchor      | 2040-04-11 18:00:00, 2040-04-13 06:00:00, 2040-04-13 18:00:00 |
      | two times every other day from lower bound           | 0:0:0:2*6,18:0:0 | lower bound | 2040-04-11 18:00:00, 2040-04-13 06:00:00, 2040-04-13 18:00:00 |

  @RECUR-MOD-WD-FIRSTDAY
  Scenario Outline: The weekday modifier <modifier> stays in the week that starts on Thursday
    Given the setting "first weekday" is "Thursday"
    And recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "<modifier>"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When "r" is asked for event 0
    Then the event is "<event>"

    Examples:
      | modifier | event               |
      | wd1      | 2040-04-16 12:34:56 |
      | wd3      | 2040-04-18 12:34:56 |
      | wd4      | 2040-04-12 12:34:56 |
      | wd5      | 2040-04-13 12:34:56 |
      | wd7      | 2040-04-15 12:34:56 |
