@edge-business
Feature: Holidays that move, meet, cross years or do not exist
  Rules use the recurrence notation. DWD moves to the nearest workday, NWD to the next
  one, PWD to the one before; earlier definitions already count as closed days.

  Scenario Outline: A full set of moving holidays, year by year [<case>]
    A new year's day on a Saturday is kept on the last Friday of the old year.
    Given these holidays:
      | definition | name |
      | 1*1:0:1:0:0:0*DWD | New Year |
      | 1*1:3:1:0:0:0 | Third Monday |
      | 1*5:-1:1:0:0:0 | Last Monday |
      | 1*7:0:4:0:0:0*DWD | Summer Day |
      | 1*11:4:4:0:0:0 | Fourth Thursday |
      | 1*11:4:4:0:0:0*FD1 | Day After |
      | 1*12:0:25:0:0:0*DWD | Winter Day |
    Then the list of holidays in <year> is "<holidays>"

    Examples:
      | case        | year | holidays                                                                                                                                                                                  |
      | BUS-HOL-001 | 2021 | 2021-01-01 New Year; 2021-01-18 Third Monday; 2021-05-31 Last Monday; 2021-07-05 Summer Day; 2021-11-25 Fourth Thursday; 2021-11-26 Day After; 2021-12-24 Winter Day; 2021-12-31 New Year |
      | BUS-HOL-002 | 2022 | 2022-01-17 Third Monday; 2022-05-30 Last Monday; 2022-07-04 Summer Day; 2022-11-24 Fourth Thursday; 2022-11-25 Day After; 2022-12-26 Winter Day                                           |
      | BUS-HOL-003 | 2023 | 2023-01-02 New Year; 2023-01-16 Third Monday; 2023-05-29 Last Monday; 2023-07-04 Summer Day; 2023-11-23 Fourth Thursday; 2023-11-24 Day After; 2023-12-25 Winter Day                      |
      | BUS-HOL-004 | 2026 | 2026-01-01 New Year; 2026-01-19 Third Monday; 2026-05-25 Last Monday; 2026-07-03 Summer Day; 2026-11-26 Fourth Thursday; 2026-11-27 Day After; 2026-12-25 Winter Day                      |
      | BUS-HOL-005 | 2027 | 2027-01-01 New Year; 2027-01-18 Third Monday; 2027-05-31 Last Monday; 2027-07-05 Summer Day; 2027-11-25 Fourth Thursday; 2027-11-26 Day After; 2027-12-24 Winter Day; 2027-12-31 New Year |
      | BUS-HOL-006 | 2028 | 2028-01-17 Third Monday; 2028-05-29 Last Monday; 2028-07-04 Summer Day; 2028-11-23 Fourth Thursday; 2028-11-24 Day After; 2028-12-25 Winter Day                                           |
      | BUS-HOL-007 | 2033 | 2033-01-17 Third Monday; 2033-05-30 Last Monday; 2033-07-04 Summer Day; 2033-11-24 Fourth Thursday; 2033-11-25 Day After; 2033-12-26 Winter Day                                           |
      | BUS-HOL-008 | 2039 | 2039-01-17 Third Monday; 2039-05-30 Last Monday; 2039-07-04 Summer Day; 2039-11-24 Fourth Thursday; 2039-11-25 Day After; 2039-12-26 Winter Day                                           |
      | BUS-HOL-009 | 2040 | 2040-01-02 New Year; 2040-01-16 Third Monday; 2040-05-28 Last Monday; 2040-07-04 Summer Day; 2040-11-22 Fourth Thursday; 2040-11-23 Day After; 2040-12-25 Winter Day                      |
      | BUS-HOL-010 | 2100 | 2100-01-01 New Year; 2100-01-18 Third Monday; 2100-05-31 Last Monday; 2100-07-05 Summer Day; 2100-11-25 Fourth Thursday; 2100-11-26 Day After; 2100-12-24 Winter Day; 2100-12-31 New Year |

  Scenario Outline: Holidays counted from Easter [<case>]
    Given these holidays:
      | definition | name |
      | 1*4:0:1:0:0:0*EASTER,PD5 | Good Friday |
      | 1*4:0:1:0:0:0*EASTER | Easter |
      | 1*4:0:1:0:0:0*EASTER,FD1 | Easter Monday |
      | 1*4:0:1:0:0:0*EASTER,FD39 | Ascension |
      | 1*4:0:1:0:0:0*EASTER,FD50 | Whit Monday |
    Then the list of holidays in <year> is "<holidays>"

    Examples:
      | case        | year | holidays                                                                                                          |
      | BUS-HOL-011 | 2008 | 2008-03-21 Good Friday; 2008-03-23 Easter; 2008-03-24 Easter Monday; 2008-05-01 Ascension; 2008-05-12 Whit Monday |
      | BUS-HOL-012 | 2011 | 2011-04-22 Good Friday; 2011-04-24 Easter; 2011-04-25 Easter Monday; 2011-06-02 Ascension; 2011-06-13 Whit Monday |
      | BUS-HOL-013 | 2038 | 2038-04-23 Good Friday; 2038-04-25 Easter; 2038-04-26 Easter Monday; 2038-06-03 Ascension; 2038-06-14 Whit Monday |
      | BUS-HOL-014 | 2040 | 2040-03-30 Good Friday; 2040-04-01 Easter; 2040-04-02 Easter Monday; 2040-05-10 Ascension; 2040-05-21 Whit Monday |
      | BUS-HOL-015 | 1818 | 1818-03-20 Good Friday; 1818-03-22 Easter; 1818-03-23 Easter Monday; 1818-04-30 Ascension; 1818-05-11 Whit Monday |
      | BUS-HOL-016 | 1943 | 1943-04-23 Good Friday; 1943-04-25 Easter; 1943-04-26 Easter Monday; 1943-06-03 Ascension; 1943-06-14 Whit Monday |
      | BUS-HOL-017 | 2285 | 2285-03-20 Good Friday; 2285-03-22 Easter; 2285-03-23 Easter Monday; 2285-04-30 Ascension; 2285-05-11 Whit Monday |
      | BUS-HOL-018 | 2000 | 2000-04-21 Good Friday; 2000-04-23 Easter; 2000-04-24 Easter Monday; 2000-06-01 Ascension; 2000-06-12 Whit Monday |

  Scenario Outline: The same rule three times pushes each holiday past the one before [<case>]
    Given these holidays:
      | definition | name |
      | 1*12:0:25:0:0:0*NWD | First Day |
      | 1*12:0:25:0:0:0*NWD | Second Day |
      | 1*12:0:25:0:0:0*NWD | Third Day |
    Then the list of holidays in <year> is "<holidays>"

    Examples:
      | case        | year | holidays                                                          |
      | BUS-HOL-019 | 2037 | 2037-12-25 First Day; 2037-12-28 Second Day; 2037-12-29 Third Day |
      | BUS-HOL-020 | 2038 | 2038-12-27 First Day; 2038-12-28 Second Day; 2038-12-29 Third Day |
      | BUS-HOL-021 | 2039 | 2039-12-26 First Day; 2039-12-27 Second Day; 2039-12-28 Third Day |
      | BUS-HOL-022 | 2040 | 2040-12-25 First Day; 2040-12-26 Second Day; 2040-12-27 Third Day |
      | BUS-HOL-023 | 2041 | 2041-12-25 First Day; 2041-12-26 Second Day; 2041-12-27 Third Day |
      | BUS-HOL-024 | 2042 | 2042-12-25 First Day; 2042-12-26 Second Day; 2042-12-29 Third Day |
      | BUS-HOL-025 | 2043 | 2043-12-25 First Day; 2043-12-28 Second Day; 2043-12-29 Third Day |

  Scenario Outline: A holiday that some years do not have [<case>]
    Given these holidays:
      | definition | name |
      | Feb 29 | Leap Day |
      | 1*0:53:1:0:0:0 | Monday 53 |
      | 1*2:5:3:0:0:0 | Fifth Wednesday |
      | 1*0:0:366:0:0:0 | Day 366 |
    Then the list of holidays in <year> is "<holidays>"

    Examples:
      | case        | year | holidays                                                          |
      | BUS-HOL-026 | 2039 | none                                                              |
      | BUS-HOL-027 | 2040 | 2040-02-29 Leap Day+Fifth Wednesday; 2040-12-31 Monday 53+Day 366 |
      | BUS-HOL-028 | 2041 | none                                                              |
      | BUS-HOL-029 | 2044 | 2044-02-29 Leap Day; 2044-12-31 Day 366                           |
      | BUS-HOL-030 | 2068 | 2068-02-29 Leap Day+Fifth Wednesday; 2068-12-31 Monday 53+Day 366 |
      | BUS-HOL-031 | 2096 | 2096-02-29 Leap Day+Fifth Wednesday; 2096-12-31 Monday 53+Day 366 |
      | BUS-HOL-032 | 2100 | none                                                              |
      | BUS-HOL-033 | 2000 | 2000-02-29 Leap Day; 2000-12-31 Day 366                           |
      | BUS-HOL-034 | 2001 | 2001-12-31 Monday 53                                              |

  Scenario Outline: One holiday name with one definition per case [<case>]
    A Saturday stays, a Sunday moves to Monday.
    Given these holidays:
      | definition | name |
      | 1*6:0:19:0:0:0*IW6 | Day Off |
      | 1*6:0:19:0:0:0*IW7,FD1 | Day Off |
      | 1*6:0:19:0:0:0*IBD | Day Off |
    Then the list of holidays in <year> is "<holidays>"

    Examples:
      | case        | year | holidays           |
      | BUS-HOL-035 | 2039 | 2039-06-20 Day Off |
      | BUS-HOL-036 | 2040 | 2040-06-19 Day Off |
      | BUS-HOL-037 | 2041 | 2041-06-19 Day Off |
      | BUS-HOL-038 | 2042 | 2042-06-19 Day Off |
      | BUS-HOL-039 | 2043 | 2043-06-19 Day Off |
      | BUS-HOL-040 | 2044 | 2044-06-20 Day Off |
      | BUS-HOL-041 | 2045 | 2045-06-19 Day Off |

  Scenario Outline: Several names on one day [<case>]
    Given these holidays:
      | definition | name |
      | 2040-05-01 | First |
      | May 1 | Second |
      | 1*5:0:1:0:0:0 | Third |
      | 2040-05-01 | First |
    And the date "<date>"
    Then the list of holiday names on the date is "<names>"

    Examples:
      | case        | date                | names                |
      | BUS-HOL-042 | 2040-05-01 00:00:00 | First; Second; Third |
      | BUS-HOL-043 | 2040-05-01 23:59:59 | First; Second; Third |
      | BUS-HOL-044 | 2040-05-02 00:00:00 | none                 |
      | BUS-HOL-045 | 2041-05-01 12:00:00 | Second; Third        |
      | BUS-HOL-046 | 2039-05-01 12:00:00 | Second; Third        |

  Scenario Outline: Work Sunday to Thursday through a weekly holiday [<case>]
    Given the work week is "Monday-Sunday"
    And the holidays are "0:0:1*5,6:0:0:0"
    And the date "<date>"
    When I add "<interval>"
    Then the date is "<result>"

    Examples:
      | case        | date                | interval         | result              |
      | BUS-HOL-047 | 2040-06-07 16:00:00 | 1 business hour  | 2040-06-10 09:00:00 |
      | BUS-HOL-048 | 2040-06-07 16:00:00 | 2 business hours | 2040-06-10 10:00:00 |
      | BUS-HOL-049 | 2040-06-07 16:00:00 | 1 business day   | 2040-06-10 16:00:00 |
      | BUS-HOL-050 | 2040-06-07 16:00:00 | -1 business hour | 2040-06-07 15:00:00 |
      | BUS-HOL-051 | 2040-06-07 16:00:00 | -1 business day  | 2040-06-06 16:00:00 |
      | BUS-HOL-052 | 2040-06-07 16:00:00 | 5 business days  | 2040-06-14 16:00:00 |
      | BUS-HOL-053 | 2040-06-08 12:00:00 | 1 business hour  | 2040-06-10 10:00:00 |
      | BUS-HOL-054 | 2040-06-08 12:00:00 | 2 business hours | 2040-06-10 11:00:00 |
      | BUS-HOL-055 | 2040-06-08 12:00:00 | 1 business day   | 2040-06-11 09:00:00 |
      | BUS-HOL-056 | 2040-06-08 12:00:00 | -1 business hour | 2040-06-07 16:00:00 |
      | BUS-HOL-057 | 2040-06-08 12:00:00 | -1 business day  | 2040-06-07 09:00:00 |
      | BUS-HOL-058 | 2040-06-08 12:00:00 | 5 business days  | 2040-06-17 09:00:00 |
      | BUS-HOL-059 | 2040-06-10 09:00:00 | 1 business hour  | 2040-06-10 10:00:00 |
      | BUS-HOL-060 | 2040-06-10 09:00:00 | 2 business hours | 2040-06-10 11:00:00 |
      | BUS-HOL-061 | 2040-06-10 09:00:00 | 1 business day   | 2040-06-11 09:00:00 |
      | BUS-HOL-062 | 2040-06-10 09:00:00 | -1 business hour | 2040-06-07 16:00:00 |
      | BUS-HOL-063 | 2040-06-10 09:00:00 | -1 business day  | 2040-06-07 09:00:00 |
      | BUS-HOL-064 | 2040-06-10 09:00:00 | 5 business days  | 2040-06-17 09:00:00 |
      | BUS-HOL-065 | 2039-12-29 16:00:00 | 1 business hour  | 2040-01-01 09:00:00 |
      | BUS-HOL-066 | 2039-12-29 16:00:00 | 2 business hours | 2040-01-01 10:00:00 |
      | BUS-HOL-067 | 2039-12-29 16:00:00 | 1 business day   | 2040-01-01 16:00:00 |
      | BUS-HOL-068 | 2039-12-29 16:00:00 | -1 business hour | 2039-12-29 15:00:00 |
      | BUS-HOL-069 | 2039-12-29 16:00:00 | -1 business day  | 2039-12-28 16:00:00 |
      | BUS-HOL-070 | 2039-12-29 16:00:00 | 5 business days  | 2040-01-05 16:00:00 |

  Scenario Outline: A holiday on a weekend or beside the range changes no working time [<case>]
    Given the holidays are "<closed>"
    And the date "2040-06-08 16:00:00"
    When I add "2 business hours"
    Then the date is "<result>"

    Examples:
      | case        | closed                             | result              |
      | BUS-HOL-071 | none                               | 2040-06-11 10:00:00 |
      | BUS-HOL-072 | 2040-06-09                         | 2040-06-11 10:00:00 |
      | BUS-HOL-073 | 2040-06-10                         | 2040-06-11 10:00:00 |
      | BUS-HOL-074 | 2040-06-07                         | 2040-06-11 10:00:00 |
      | BUS-HOL-075 | 2040-06-12                         | 2040-06-11 10:00:00 |
      | BUS-HOL-076 | 2040-06-11                         | 2040-06-12 10:00:00 |
      | BUS-HOL-077 | 2040-06-09, 2040-06-10, 2040-06-11 | 2040-06-12 10:00:00 |

  @hang
  Scenario Outline: When every day is a holiday it is impossible to add a day of work: no answer in the time limit [<case>]
    No workday exists, so the request cannot have an answer.
    Given the holidays are "<rule>"
    And the date "2040-06-08 16:00:00"
    When I add "1 business day"
    Then the request is refused

    Examples:
      | case        | rule                |
      | BUS-HOL-078 | 0:0:0:1*0:0:0       |
      | BUS-HOL-079 | 1*1-12:0:1-31:0:0:0 |

  @hang
  Scenario Outline: When every day is a holiday it is impossible to step one workday: no answer in the time limit [<case>]
    No workday exists, so the request cannot have an answer.
    Given the holidays are "<rule>"
    And the date "2040-06-08 16:00:00"
    When I step forward 1 workdays
    Then the request is refused

    Examples:
      | case        | rule                |
      | BUS-HOL-080 | 0:0:0:1*0:0:0       |
      | BUS-HOL-081 | 1*1-12:0:1-31:0:0:0 |

  @hang
  Scenario Outline: When every day is a holiday it is impossible to look for the nearest workday: no answer in the time limit [<case>]
    No workday exists, so the request cannot have an answer.
    Given the holidays are "<rule>"
    And the date "2040-06-08 16:00:00"
    When I go to the nearest workday
    Then the request is refused

    Examples:
      | case        | rule                |
      | BUS-HOL-082 | 0:0:0:1*0:0:0       |
      | BUS-HOL-083 | 1*1-12:0:1-31:0:0:0 |

  @suspected-bug
  Scenario: Holidays defined after the holidays were first used
    The new holiday has no effect, although it was accepted.
    Given the date "2040-06-08 16:00:00"
    When I add "2 business hours"
    Then the date is "2040-06-11 10:00:00"
    When I define the holidays "2040-06-11"
    And I read the date "2040-06-08 16:00:00"
    And I add "2 business hours"
    Then the date is "2040-06-11 10:00:00"
    And the list of holidays in 2040 is "none"

  Scenario: Holidays forgotten and then defined anew
    Given the holidays are "2040-06-11"
    And the date "2040-06-08 16:00:00"
    When I add "2 business hours"
    Then the date is "2040-06-12 10:00:00"
    When I change the forget holidays setting to "yes"
    And I define the holidays "2040-06-12"
    And I read the date "2040-06-08 16:00:00"
    And I add "2 business hours"
    Then the date is "2040-06-11 10:00:00"
    When I add "1 business day"
    Then the date is "2040-06-13 10:00:00"
    And the list of holidays in 2040 is "2040-06-12 Closure 1"

  Scenario: Two lists of holidays defined before the first use
    When I define the holidays "2040-06-11"
    And I define the holidays "2040-06-12"
    Then the list of holidays in 2040 is "2040-06-11 Closure 1"

  Scenario: Forgotten holidays count as workdays again
    Given the holidays are "2040-06-11, 2040-06-12"
    And the date "2040-06-08 16:00:00"
    When I add "1 business day"
    Then the date is "2040-06-13 16:00:00"
    When I change the forget holidays setting to "yes"
    And I read the date "2040-06-08 16:00:00"
    And I add "1 business day"
    Then the date is "2040-06-11 16:00:00"
    And the list of holidays in 2040 is "none"

  Scenario: A date text that is no date does not disturb the holidays
    Given the holidays are "2040-06-11"
    When I read the date "2040-06-31"
    Then the request is refused
    When I step forward 1 workdays
    Then the request is refused
    When I read the date "2040-06-08 16:00:00"
    And I step forward 1 workdays
    Then the date is "2040-06-12 16:00:00"

  Scenario: New work hours apply to dates read before
    Given the date "2040-06-08 16:00:00"
    When I change the work hours setting to "08:00-16:30"
    And I add "1 business hour"
    Then the date is "2040-06-11 08:30:00"
    When I change the all-day work setting to "yes"
    And I add "1 business hour"
    Then the date is "2040-06-11 09:30:00"
    When I change the work week setting to "Monday-Sunday"
    And I read the date "2040-06-08 23:30:00"
    And I add "1 business hour"
    Then the date is "2040-06-09 00:30:00"

  Scenario: New work hours change the length of an interval in days
    Given the interval "10 business hours"
    Then the interval is "0:0:0:1:2:0:0"
    When I change the work hours setting to "09:00-14:00"
    Then the interval is "0:0:0:1:2:0:0"
    When I read the date "2040-06-08 09:00:00"
    And I add the interval to the date
    Then the date is "2040-06-11 11:00:00"
    When I add "10 business hours"
    Then the interval is "0:0:0:2:0:0:0"
