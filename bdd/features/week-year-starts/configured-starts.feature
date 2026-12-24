@portable @observed-reference @week-year-start
Feature: Week-year starts under selected valid week rules
  A week-year start is the first weekday of the configured first week.
  janN means week one contains January N, dowN means it contains the first
  occurrence of weekday N, and firstday uses the configured first weekday.

  Background:
    Given the fixed calendar-service profile is
      | property | value |
      | calendar | proleptic Gregorian |
      | first weekday | Monday, numbered 1 where Monday=1 through Sunday=7 |
      | week-one rule | jan4, meaning week one contains January 4 |
      | language | English |
      | timezone | Etc/UTC |
      | reference clock | no clock input is used by this operation |

  Scenario Outline: Read a configured week-year start
    Given the first weekday is <first weekday>
    And the week-one rule is <week-one rule>
    When I request calendar.week-year-start for <year>
    Then the returned date record is <start date>
    And the request uses profile <profile>

    Examples:
      | case | profile | first weekday | week-one rule | year | start date |
      | WYS-JAN4-MON-JAN | fixed-calendar-service | 1 | jan4 | 2024 | {"year":2024,"month":1,"day":1} |
      | WYS-JAN1-MON-DEC | fixed-calendar-service | 1 | jan1 | 2022 | {"year":2021,"month":12,"day":27} |
      | WYS-JAN7-MON-JAN | fixed-calendar-service | 1 | jan7 | 2023 | {"year":2023,"month":1,"day":2} |
      | WYS-DOW1-MON-JAN | fixed-calendar-service | 1 | dow1 | 2023 | {"year":2023,"month":1,"day":2} |
      | WYS-DOW7-MON-DEC | fixed-calendar-service | 1 | dow7 | 2023 | {"year":2022,"month":12,"day":26} |
      | WYS-FIRSTDAY-MON-JAN | fixed-calendar-service | 1 | firstday | 2023 | {"year":2023,"month":1,"day":2} |
      | WYS-FIRSTDAY-SUN-JAN | fixed-calendar-service | 7 | firstday | 2023 | {"year":2023,"month":1,"day":1} |
      | WYS-JAN4-SUN-JAN | fixed-calendar-service | 7 | jan4 | 2023 | {"year":2023,"month":1,"day":1} |
      | WYS-DOW1-SUN-JAN | fixed-calendar-service | 7 | dow1 | 2023 | {"year":2023,"month":1,"day":1} |
      | WYS-JAN1-SUN-DEC | fixed-calendar-service | 7 | jan1 | 2022 | {"year":2021,"month":12,"day":26} |
