@zones-business
Feature: Holiday definition shapes
  Each action and outcome is literal. An empty holiday name is an unnamed
  holiday. "present" means only that an error is recorded.

  Scenario: Holidays defined by date, partial date and recurrence
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | 2040-06-15 | One Off |
      | Jun 16 | Every June |
      | 1*11:4:4:0:0:0 | Fourth Thursday |
      | Jun 16 | Second June Label |
      | 2040-12-25 |  |
      | Feb 29 | Leap Day |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [2039]} | {"value": [{"date": "2039-06-16 00:00:00", "labels": ["Every June", "Second June Label"]}, {"date": "2039-11-24 00:00:00", "labels": ["Fourth Thursday"]}]} |
      | {"do": "list-holidays", "arguments": [2040]} | {"value": [{"date": "2040-02-29 00:00:00", "labels": ["Leap Day"]}, {"date": "2040-06-15 00:00:00", "labels": ["One Off"]}, {"date": "2040-06-16 00:00:00", "labels": ["Every June", "Second June Label"]}, {"date": "2040-11-22 00:00:00", "labels": ["Fourth Thursday"]}, {"date": "2040-12-25 00:00:00", "labels": [""]}]} |
      | {"do": "list-holidays", "arguments": [2041]} | {"value": [{"date": "2041-06-16 00:00:00", "labels": ["Every June", "Second June Label"]}, {"date": "2041-11-28 00:00:00", "labels": ["Fourth Thursday"]}]} |
    Then every calendar action has its listed outcome

  Scenario: A recurrence with its own range applies only inside it
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | 1*7:0:4:0:0:0**2040-01-01*2040-12-31 | Ranged |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [2039]} | {"value": [{"date": "2039-07-04 00:00:00", "labels": ["Ranged"]}]} |
      | {"do": "list-holidays", "arguments": [2040]} | {"value": [{"date": "2040-07-04 00:00:00", "labels": ["Ranged"]}]} |
      | {"do": "list-holidays", "arguments": [2041]} | {"value": [{"date": "2041-07-04 00:00:00", "labels": ["Ranged"]}]} |
    Then every calendar action has its listed outcome

  Scenario: The same named fixed date given twice in a year keeps the first
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Jun 12 2040 | Founders |
      | Jun 13 2040 | Founders |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [2040]} | {"value": [{"date": "2040-06-12 00:00:00", "labels": ["Founders"]}]} |
    Then every calendar action has its listed outcome

  Scenario: An unusable definition is skipped
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | sometime soon | Vague |
      | Jun 16 | Every June |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [2040]} | {"value": [{"date": "2040-06-16 00:00:00", "labels": ["Every June"]}]} |
    Then every calendar action has its listed outcome

  Scenario: Two labels on one recurring date
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | 1*11:4:4:0:0:0 | Thursday Feast |
      | 1*11:4:4:0:0:0 | Second Feast |
      | Nov 22 2040 | Dated Feast |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "holiday", "at": "2040-11-22 10:00:00"} | {"value": {"first": "Dated Feast", "holiday": true, "labels": ["Dated Feast", "Thursday Feast", "Second Feast"]}} |
      | {"do": "holiday", "at": "2040-11-23 10:00:00"} | {"value": {"first": null, "holiday": false, "labels": []}} |
    Then every calendar action has its listed outcome

  Scenario: A holiday moved by its rule across the year boundary
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | 1*1:0:1:0:0:0*DWD | Observed New Year |
      | 1*12:0:31:0:0:0*IBD | Last Business Day |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [2044]} | {"value": [{"date": "2044-01-01 00:00:00", "labels": ["Observed New Year"]}]} |
      | {"do": "working", "at": "2043-12-31 10:00:00", "check_time": 0} | {"value": {"error": "", "parse_status": 0, "working": 0}} |
      | {"do": "list-holidays", "arguments": [2045]} | {"value": [{"date": "2045-01-02 00:00:00", "labels": ["Observed New Year"]}]} |
    Then every calendar action has its listed outcome

  Scenario: Two differently named holidays on one fixed date
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Jun 12 2040 | Founders |
      | Jun 12 2040 | Builders |
      | 1*6:0:12:0:0:0 | Recurring |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "holiday", "at": "2040-06-12 10:00:00"} | {"value": {"first": "Founders", "holiday": true, "labels": ["Founders", "Builders", "Recurring"]}} |
    Then every calendar action has its listed outcome

  Scenario: A dated definition takes the place of a yearly one of the same name
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Jun 12 2040 | Fair |
      | Jul 20 | Fair |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [2040]} | {"value": [{"date": "2040-06-12 00:00:00", "labels": ["Fair"]}]} |
      | {"do": "list-holidays", "arguments": [2041]} | {"value": [{"date": "2041-07-20 00:00:00", "labels": ["Fair"]}]} |
    Then every calendar action has its listed outcome

  Scenario: A recurrence with start and end dates of its own
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | 1*7:0:4:0:0:0***2040-01-01*2040-12-31 | Bounded |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "list-holidays", "arguments": [2039]} | {"value": []} |
      | {"do": "list-holidays", "arguments": [2040]} | {"value": [{"date": "2040-07-04 00:00:00", "labels": ["Bounded", "Bounded", "Bounded", "Bounded"]}]} |
      | {"do": "list-holidays", "arguments": [2041]} | {"value": []} |
    Then every calendar action has its listed outcome

  Scenario: A holiday name stands for its date when parsed
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Mar 1 | Launch Day |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "parse", "at": "Launch Day"} | {"value": {"result": "2040-03-01 00:00:00", "status": 0}} |
      | {"do": "parse", "at": "Launch Day 2041"} | {"value": {"result": "2041-03-01 00:00:00", "status": 0}} |
      | {"do": "parse", "at": "2042 Launch Day"} | {"value": {"result": "2042-03-01 00:00:00", "status": 0}} |
      | {"do": "parse", "at": "No Such Day"} | {"value": {"result": null, "status": 1}} |
      | {"do": "parse", "at": "Launch Day 10:30:00"} | {"value": {"result": "2040-03-01 10:30:00", "status": 0}} |
    Then every calendar action has its listed outcome

  Scenario: Legacy holiday definitions by date, offset and recurrence
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
      | 1/1 + 1 business day | Day After New Year |
      | Mar 1 + 1 day | Day After Launch |
      | 1*4:0:2:0:0:0 | First April Recurrence |
      | 1*5:-1:1:0:0:0 | Last May Monday |
      | 1*11:4:4:0:0:0 | Fourth Thursday |
      | 1*11:4:4:0:0:0 + 1 day | Day After |
      | Jul 4 | Fourth |
      | 2040-06-12 | Dated |
      | nonsense | Ignored |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "holiday", "at": "2040-01-02 10:00:00"} | {"value": {"first": null, "holiday": false, "labels": []}} |
      | {"do": "holiday", "at": "2040-03-02 10:00:00"} | {"value": {"first": "Day After Launch", "holiday": true, "labels": ["Day After Launch"]}} |
      | {"do": "holiday", "at": "2040-04-02 10:00:00"} | {"value": {"first": "First April Recurrence", "holiday": true, "labels": ["First April Recurrence"]}} |
      | {"do": "holiday", "at": "2040-05-28 10:00:00"} | {"value": {"first": "Last May Monday", "holiday": true, "labels": ["Last May Monday"]}} |
      | {"do": "holiday", "at": "2040-11-22 10:00:00"} | {"value": {"first": "Fourth Thursday", "holiday": true, "labels": ["Fourth Thursday"]}} |
      | {"do": "holiday", "at": "2040-11-23 10:00:00"} | {"value": {"first": null, "holiday": false, "labels": []}} |
      | {"do": "holiday", "at": "2040-07-04 10:00:00"} | {"value": {"first": "Fourth", "holiday": true, "labels": ["Fourth"]}} |
      | {"do": "holiday", "at": "2040-07-05 10:00:00"} | {"value": {"first": null, "holiday": false, "labels": []}} |
      | {"do": "holiday", "at": "2040-06-12 10:00:00"} | {"value": {"first": null, "holiday": false, "labels": []}} |
      | {"do": "holiday", "at": "2041-07-04 10:00:00"} | {"value": {"first": "Fourth", "holiday": true, "labels": ["Fourth"]}} |
      | {"do": "next", "at": "2040-11-21 10:00:00", "offset": 1, "check_time": 0} | {"value": "2040-11-23 10:00:00"} |
    Then every calendar action has its listed outcome
