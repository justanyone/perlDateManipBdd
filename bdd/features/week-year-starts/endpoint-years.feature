@portable @observed-reference @week-year-start
Feature: Week-year starts at supported year endpoints
  The supported endpoint results use the same fixed Gregorian week profile.

  Background:
    Given the fixed calendar-service profile is
      | property | value |
      | calendar | proleptic Gregorian |
      | first weekday | Monday, numbered 1 where Monday=1 through Sunday=7 |
      | week-one rule | jan4, meaning week one contains January 4 |
      | language | English |
      | timezone | Etc/UTC |
      | reference clock | no clock input is used by this operation |

  Scenario Outline: Read the start at a supported endpoint year
    When I request calendar.week-year-start with typed arguments <typed arguments>
    Then the returned date record is <start date>
    And the request uses profile <profile>

    Examples:
      | case | profile | typed arguments | start date |
      | WYS-YEAR1 | fixed-calendar-service | [{"kind":"integer","value":1}] | {"year":1,"month":1,"day":1} |
      | WYS-YEAR9999 | fixed-calendar-service | [{"kind":"integer","value":9999}] | {"year":9999,"month":1,"day":4} |
