@calendar @edge
Feature: Week-one rules and repeated week queries
  Settings name the rule that selects week one and the first weekday (Monday 1).

  Scenario Outline: Week-year queries under settings [<case>]
    When the <profile> profile computes <function> of <arguments> with settings <settings>
    Then the computed value is <value>

    Examples:
      | case | profile | function | arguments | settings | value |
      | WEEK-RULE-DOW4-1-2040 | calendar-service | week-year-start | [2040] | {"week_one_rule": "dow4", "first_weekday": 1} | [2040, 1, 2] |
      | WEEK-RULE-DOW1-1-2040 | calendar-service | week-year-start | [2040] | {"week_one_rule": "dow1", "first_weekday": 1} | [2040, 1, 2] |
      | WEEK-RULE-DOW7-1-2040 | calendar-service | week-year-start | [2040] | {"week_one_rule": "dow7", "first_weekday": 1} | [2039, 12, 26] |
      | WEEK-RULE-DOW1-7-2040 | calendar-service | week-year-start | [2040] | {"week_one_rule": "dow1", "first_weekday": 7} | [2040, 1, 1] |
      | WEEK-RULE-DOW7-7-2040 | calendar-service | week-year-start | [2040] | {"week_one_rule": "dow7", "first_weekday": 7} | [2040, 1, 1] |
      | WEEK-RULE-FIRSTDAY-1-2040 | calendar-service | week-year-start | [2040] | {"week_one_rule": "firstday", "first_weekday": 1} | [2040, 1, 2] |
      | WEEK-RULE-FIRSTDAY-7-2041 | calendar-service | week-year-start | [2041] | {"week_one_rule": "firstday", "first_weekday": 7} | [2041, 1, 6] |
      | WEEK-RULE-DOW3-5-2041 | calendar-service | week-year-start | [2041] | {"week_one_rule": "dow3", "first_weekday": 5} | [2040, 12, 28] |
      | WEEK-RULE-JAN1-7-2041 | calendar-service | week-year-start | [2041] | {"week_one_rule": "jan1", "first_weekday": 7} | [2040, 12, 30] |
      | WEEK-START-REPEATED | calendar-service | week-year-start | [2040] | {"repeat": true} | [2040, 1, 2] |
      | WEEK-COUNT-REPEATED | calendar-service | weeks-in-year | [2040] | {"repeat": true} | 52 |
