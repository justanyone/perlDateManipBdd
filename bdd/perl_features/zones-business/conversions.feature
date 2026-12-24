@zones-business @perl-binding @excluded-from-portable-handoff
Feature: Zone conversion through functions, wrappers and date values (Perl carriers)
  Each action and outcome is literal. An empty holiday name is an unnamed
  holiday. "present" means only that an error is recorded.

  Scenario: Legacy conversion of text that is not a stored date
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "raw-convert", "arguments": ["nonsense", "+0000", "+0100", 0]} | {"interrupted": true} |
      | {"do": "raw-convert", "arguments": ["nonsense", "+0000", "+0100", 1]} | {"value": ""} |
      | {"do": "raw-convert", "arguments": ["nonsense", "+0000", "+0100", 2]} | {"value": ""} |
    Then every calendar action has its listed outcome

  Scenario: The legacy zone taken from the environment as EST
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "configure", "arguments": ["TZ="]} | {"value": "applied"} |
      | {"do": "environment", "arguments": ["TZ", "EST"]} | {"value": "applied"} |
      | {"do": "current-zone"} | {"value": "EST"} |
    Then every calendar action has its listed outcome

  Scenario: The legacy zone taken from the environment as est5edt
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "configure", "arguments": ["TZ="]} | {"value": "applied"} |
      | {"do": "environment", "arguments": ["TZ", "est5edt"]} | {"value": "applied"} |
      | {"do": "current-zone"} | {"value": "EST"} |
    Then every calendar action has its listed outcome

  Scenario: The legacy zone taken from the environment as -05:00
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "configure", "arguments": ["TZ="]} | {"value": "applied"} |
      | {"do": "environment", "arguments": ["TZ", "-05:00"]} | {"value": "applied"} |
      | {"do": "current-zone"} | {"value": "-0500"} |
    Then every calendar action has its listed outcome

  Scenario: The legacy zone taken from the environment as +05
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "configure", "arguments": ["TZ="]} | {"value": "applied"} |
      | {"do": "environment", "arguments": ["TZ", "+05"]} | {"value": "applied"} |
      | {"do": "current-zone"} | {"value": "+0500"} |
    Then every calendar action has its listed outcome

  Scenario: The legacy zone taken from the environment as CST6CDT4
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "configure", "arguments": ["TZ="]} | {"value": "applied"} |
      | {"do": "environment", "arguments": ["TZ", "CST6CDT4"]} | {"value": "applied"} |
      | {"do": "current-zone"} | {"value": "CST"} |
    Then every calendar action has its listed outcome

  Scenario: The legacy zone taken from the environment as Bogus
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "configure", "arguments": ["TZ="]} | {"value": "applied"} |
      | {"do": "environment", "arguments": ["TZ", "Bogus"]} | {"value": "applied"} |
      | {"do": "current-zone"} | {"value": "UTC"} |
    Then every calendar action has its listed outcome
