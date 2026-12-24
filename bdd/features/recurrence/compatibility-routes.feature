@recurrence @compatibility
Feature: Recurrence functions of the two profiles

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

  Scenario Outline: Functional recurrence routes keep their profile-specific endpoint rule for <case>
    When the <profile> recurrence function lists "0:0:0:1:0:0:0 ; 2040-04-13 12:34:56 ; 2040-04-13 12:34:56 ; 2040-04-15 12:34:56"
    Then the events are "<events>"

    Examples:
      | case                    | profile | events                                                        |
      | RECUR-FUNC-DM5-ENDPOINT | legacy  | 2040-04-13 12:34:56, 2040-04-14 12:34:56                      |
      | RECUR-FUNC-DM6-ENDPOINT | current | 2040-04-13 12:34:56, 2040-04-14 12:34:56, 2040-04-15 12:34:56 |

  Scenario Outline: Functional description mode preserves the normalized recurrence text for <case>
    When the <profile> recurrence function describes "0:0:0:1:0:0:0"
    Then the description is "0:0:0:1:0:0:0****"

    Examples:
      | case                       | profile |
      | RECUR-FUNC-DM5-DESCRIPTION | legacy  |
      | RECUR-FUNC-DM6-DESCRIPTION | current |

  @RECUR-FUNC-DM6-BOUNDED
  Scenario: The current function describes and lists a bounded recurrence
    When the current recurrence function describes "0:0:0:1:0:0:0 ; 2040-04-13 12:34:56 ; 2040-04-13 00:00:00 ; 2040-04-15 23:59:59"
    Then the description is "0:0:0:1:0:0:0**2040041312:34:56*2040041300:00:00*2040041523:59:59"
    When the current recurrence function lists "0:0:0:1:0:0:0 ; 2040-04-13 12:34:56 ; 2040-04-13 00:00:00 ; 2040-04-15 23:59:59"
    Then the events are "2040-04-13 12:34:56, 2040-04-14 12:34:56, 2040-04-15 12:34:56"

  @RECUR-FUNC-DM6-WRITTEN
  Scenario: The current function lists written weekdays
    When the current recurrence function lists "every Tuesday in June 2040"
    Then the events are "2040-06-05 00:00:00, 2040-06-12 00:00:00, 2040-06-19 00:00:00, 2040-06-26 00:00:00"

  @RECUR-FUNC-DM6-INVALID
  Scenario Outline: The current function returns no description for <case>
    When the current recurrence function describes "<text>"
    Then the description is ""
    When the current recurrence function lists "<text>"
    Then the function returns one empty item

    Examples:
      | case | text |
      | junk | junk |

  @RECUR-FUNC-DM6-BAD-ANCHOR
  Scenario: The current function returns one empty item for an unreadable anchor
    When the current recurrence function lists "0:0:0:1:0:0:0 ; junk ; 2040-04-13 00:00:00 ; 2040-04-15 23:59:59"
    Then the function returns one empty item

  @RECUR-FUNC-DM5-BOUNDED
  Scenario: The legacy function describes and lists a bounded recurrence
    When the legacy recurrence function describes "0:0:0:1:0:0:0 ; 2040-04-13 12:34:56 ; 2040-04-13 00:00:00 ; 2040-04-15 23:59:59"
    Then the description is "0:0:0:1:0:0:0**2040041312:34:56*2040041300:00:00*2040041523:59:59"
    When the legacy recurrence function lists "0:0:0:1:0:0:0 ; 2040-04-13 12:34:56 ; 2040-04-13 00:00:00 ; 2040-04-15 23:59:59"
    Then the events are "2040-04-13 12:34:56, 2040-04-14 12:34:56, 2040-04-15 12:34:56"

  @RECUR-FUNC-DM5-WRITTEN
  Scenario: The legacy function lists written weekdays
    When the legacy recurrence function lists "every Tuesday in June 2040"
    Then the events are "2040-06-05 00:00:00, 2040-06-12 00:00:00, 2040-06-19 00:00:00, 2040-06-26 00:00:00"

  @RECUR-FUNC-DM5-INVALID
  Scenario Outline: The legacy function returns no description for <case>
    When the legacy recurrence function describes "<text>"
    Then the description is ""
    When the legacy recurrence function lists "<text>"
    Then the function returns one empty item

    Examples:
      | case | text |
      | junk | junk |

  @RECUR-FUNC-DM5-BAD-ANCHOR
  Scenario: The legacy function returns one empty item for an unreadable anchor
    When the legacy recurrence function lists "0:0:0:1:0:0:0 ; junk ; 2040-04-13 00:00:00 ; 2040-04-15 23:59:59"
    Then the function returns one empty item

  Scenario Outline: The two function profiles differ for <case>
    When the <profile> recurrence function describes "every Tuesday in June 2040"
    Then the description is "<text>"

    Examples:
      | case                 | profile | text                                                              |
      | current written text | current | 1*6:1,2,3,4,5:2:0:0:0***2040010100:00:00*2040123123:59:59         |
      | legacy written text  | legacy  | 0:0:1*2:0:0:0**2040053100:00:00*2040060100:00:00*2040070100:00:00 |

  Scenario Outline: A serialized recurrence with modifiers lists differently for <case>
    When the <profile> recurrence function lists "0:0:0:1:0:0:0*FD1*2040-04-13 12:34:56*2040-04-13 00:00:00*2040-04-15 23:59:59"
    Then the events are "<events>"

    Examples:
      | case    | profile | events                                                        |
      | current | current | 2040-04-13 12:34:56, 2040-04-14 12:34:56, 2040-04-15 12:34:56 |
      | legacy  | legacy  | 2040-04-14 12:34:56, 2040-04-15 12:34:56, 2040-04-16 12:34:56 |

  Scenario Outline: A monthly function call honours its limits for <case>
    When the <profile> recurrence function lists "0:1*0:31:0:0:0 ; 2040-04-13 12:34:56 ; 2040-01-01 00:00:00 ; 2040-05-31 00:00:00"
    Then the events are "<events>"

    Examples:
      | case    | profile | events                                                        |
      | current | current | 2040-01-31 00:00:00, 2040-03-31 00:00:00, 2040-05-31 00:00:00 |
      | legacy  | legacy  | 2040-01-31 00:00:00, 2040-03-31 00:00:00                      |

  @RECUR-FUNC-DM6-FLAGS
  Scenario Outline: The current recurrence function accepts a modifier argument <case>
    When the current recurrence function describes "0:0:0:1:0:0:0 ; 2040-04-13 12:34:56 ; 2040-04-13 00:00:00 ; 2040-04-15 23:59:59 ; <flags>"
    Then the description is "<text>"
    When the current recurrence function lists "0:0:0:1:0:0:0 ; 2040-04-13 12:34:56 ; 2040-04-13 00:00:00 ; 2040-04-15 23:59:59 ; <flags>"
    Then the events are "<events>"

    Examples:
      | case     | flags | text                                                                 | events                                                        |
      | empty    |       | 0:0:0:1:0:0:0**2040041312:34:56*2040041300:00:00*2040041523:59:59    | 2040-04-13 12:34:56, 2040-04-14 12:34:56, 2040-04-15 12:34:56 |
      | zero     | 0     | 0:0:0:1:0:0:0**2040041312:34:56*2040041300:00:00*2040041523:59:59    | 2040-04-13 12:34:56, 2040-04-14 12:34:56, 2040-04-15 12:34:56 |
      | modifier | fd1   | 0:0:0:1:0:0:0*fd1*2040041312:34:56*2040041300:00:00*2040041523:59:59 | 2040-04-13 12:34:56, 2040-04-14 12:34:56, 2040-04-15 12:34:56 |
