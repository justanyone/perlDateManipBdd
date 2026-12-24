@zones-business
Feature: List the holidays of a year
  Each action and outcome is literal. An empty holiday name is an unnamed
  holiday. "present" means only that an error is recorded.

  Scenario: No year and no date uses the reference year
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": []} | {"value": [{"date": "2040-01-02 00:00:00", "labels": ["Winter meeting", "Second winter label"]}, {"date": "2040-12-31 00:00:00", "labels": ["Special archive closing", "Archive closing"]}]} |
    Then every calendar action has its listed outcome

  Scenario: No year uses the year of the stored date
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [], "at": "2039-08-17 13:20:00"} | {"value": [{"date": "2039-01-02 00:00:00", "labels": ["Winter meeting", "Second winter label"]}, {"date": "2039-12-30 00:00:00", "labels": ["Observed year opening"]}, {"date": "2039-12-31 00:00:00", "labels": ["Archive closing"]}]} |
    Then every calendar action has its listed outcome

  Scenario: An explicit year wins over the stored date
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [2040], "at": "2039-08-17 13:20:00"} | {"value": [{"date": "2040-01-02 00:00:00", "labels": ["Winter meeting", "Second winter label"]}, {"date": "2040-12-31 00:00:00", "labels": ["Special archive closing", "Archive closing"]}]} |
    Then every calendar action has its listed outcome

  Scenario: A common year
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [2039]} | {"value": [{"date": "2039-01-02 00:00:00", "labels": ["Winter meeting", "Second winter label"]}, {"date": "2039-12-30 00:00:00", "labels": ["Observed year opening"]}, {"date": "2039-12-31 00:00:00", "labels": ["Archive closing"]}]} |
    Then every calendar action has its listed outcome

  Scenario: The year after a leap year
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [2041]} | {"value": [{"date": "2041-01-01 00:00:00", "labels": ["Observed year opening"]}, {"date": "2041-01-02 00:00:00", "labels": ["Winter meeting", "Second winter label"]}, {"date": "2041-12-31 00:00:00", "labels": ["Archive closing"]}]} |
    Then every calendar action has its listed outcome

  Scenario: A null year uses the stored date
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [null], "at": "2039-08-17 13:20:00"} | {"value": [{"date": "2039-01-02 00:00:00", "labels": ["Winter meeting", "Second winter label"]}, {"date": "2039-12-30 00:00:00", "labels": ["Observed year opening"]}, {"date": "2039-12-31 00:00:00", "labels": ["Archive closing"]}]} |
    Then every calendar action has its listed outcome

  Scenario: Year zero uses the stored date
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [0], "at": "2039-08-17 13:20:00"} | {"value": [{"date": "2039-01-02 00:00:00", "labels": ["Winter meeting", "Second winter label"]}, {"date": "2039-12-30 00:00:00", "labels": ["Observed year opening"]}, {"date": "2039-12-31 00:00:00", "labels": ["Archive closing"]}]} |
    Then every calendar action has its listed outcome

  Scenario: An empty year uses the stored date
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [""], "at": "2039-08-17 13:20:00"} | {"value": [{"date": "2039-01-02 00:00:00", "labels": ["Winter meeting", "Second winter label"]}, {"date": "2039-12-30 00:00:00", "labels": ["Observed year opening"]}, {"date": "2039-12-31 00:00:00", "labels": ["Archive closing"]}]} |
    Then every calendar action has its listed outcome

  Scenario: A stored invalid date uses the reference year
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [], "at": "not a date"} | {"value": [{"date": "2040-01-02 00:00:00", "labels": ["Winter meeting", "Second winter label"]}, {"date": "2040-12-31 00:00:00", "labels": ["Special archive closing", "Archive closing"]}]} |
    Then every calendar action has its listed outcome

  Scenario: Year 1
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [1]} | {"value": []} |
    Then every calendar action has its listed outcome

  Scenario: Year 9999
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [9999]} | {"value": [{"date": "9999-01-02 00:00:00", "labels": ["Winter meeting", "Second winter label"]}, {"date": "9999-12-31 00:00:00", "labels": ["Archive closing"]}]} |
    Then every calendar action has its listed outcome

  Scenario: A negative year
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [-1]} | {"value": []} |
    Then every calendar action has its listed outcome

  Scenario: Year 10000
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [10000]} | {"value": []} |
    Then every calendar action has its listed outcome

  @observed-compatibility @disputed
  Scenario: A fractional year
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [2040.5]} | {"value": [{"date": "2040.5123100:00:00", "labels": ["Special archive closing"]}]} |
    Then every calendar action has its listed outcome

  @observed-compatibility @disputed
  Scenario: A text year
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": ["year"]} | {"value": [{"date": null, "labels": [null]}]} |
    Then every calendar action has its listed outcome

  Scenario: A leap-day definition in a common year
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Feb 29 | Leap observance |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [2039]} | {"value": [{"date": "2039-01-02 00:00:00", "labels": ["Winter meeting", "Second winter label"]}, {"date": "2039-12-30 00:00:00", "labels": ["Observed year opening"]}, {"date": "2039-12-31 00:00:00", "labels": ["Archive closing"]}]} |
    Then every calendar action has its listed outcome

  Scenario: A leap-day definition in a leap year
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Dec 31 | Archive closing |
      | Jan 2 | Winter meeting |
      | Feb 29 | Leap observance |
      | Jan 2 | Second winter label |
      | 2040-12-31 | Special archive closing |
      | 1*1:0:1:0:0:0*DWD | Observed year opening |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [2040]} | {"value": [{"date": "2040-01-02 00:00:00", "labels": ["Winter meeting", "Second winter label"]}, {"date": "2040-02-29 00:00:00", "labels": ["Leap observance"]}, {"date": "2040-12-31 00:00:00", "labels": ["Special archive closing", "Archive closing"]}]} |
    Then every calendar action has its listed outcome

  Scenario: No definitions
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": []} | {"value": []} |
    Then every calendar action has its listed outcome
