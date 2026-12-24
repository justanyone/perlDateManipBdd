@zones-business @perl-binding @excluded-from-portable-handoff
Feature: Event definition shapes and requests (Perl carriers)
  Each action and outcome is literal. An empty holiday name is an unnamed
  holiday. "present" means only that an error is recorded.

  @observed-compatibility @disputed
  Scenario: Unsupported event request arguments give an empty list
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "bad-event-request", "at": "2040-03-01 10:00:00", "arguments": ["soon"]} | {"value": 2} |
      | {"do": "bad-event-request", "at": "2040-03-01 10:00:00", "arguments": [1]} | {"value": []} |
      | {"do": "bad-event-request", "at": "2040-03-01 10:00:00", "arguments": [0, 0]} | {"value": []} |
      | {"do": "bad-event-request", "at": "2040-03-01 10:00:00", "arguments": ["dates", "x"]} | {"value": []} |
    Then every calendar action has its listed outcome

  Scenario: Too many arguments are refused (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "raw-events", "arguments": ["2040-03-01", "2040-03-02", 0, "extra"]} | {"value": []} |
    Then every calendar action has its listed outcome

  Scenario: Legacy request for a date that is not a date
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "raw-events", "arguments": ["nonsense"]} | {"value": null} |
    Then every calendar action has its listed outcome
