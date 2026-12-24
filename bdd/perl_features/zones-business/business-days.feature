@zones-business @perl-binding @excluded-from-portable-handoff
Feature: Working-day checks and movement in every profile (Perl carriers)
  Each action and outcome is literal. An empty holiday name is an unnamed
  holiday. "present" means only that an error is recorded.

  Scenario: Operations on a value that holds no date
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "unset-value", "method": "is_business_day", "arguments": [1]} | {"value": null} |
      | {"do": "unset-value", "method": "next_business_day", "arguments": [1, 1]} | {"value": null} |
      | {"do": "unset-value", "method": "prev_business_day", "arguments": [1, 1]} | {"value": null} |
      | {"do": "unset-value", "method": "nearest_business_day", "arguments": [1]} | {"value": null} |
      | {"do": "unset-value", "method": "holiday", "arguments": []} | {"value": null} |
      | {"do": "unset-value", "method": "list_events", "arguments": []} | {"value": null} |
      | {"do": "unset-value", "method": "convert", "arguments": ["Asia/Tokyo"]} | {"value": 1} |
    Then every calendar action has its listed outcome

  Scenario: Legacy call tracing does not change results
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
      | Mar 1 | Launch Day |
      | Mar 1 | Audit Day |
      | Mar 2 |  |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "configure", "arguments": ["Debug=trace"]} | {"value": "applied"} |
      | {"do": "working", "at": "2040-03-05 10:00:00", "check_time": 0} | {"value": {"working": 1}} |
      | {"do": "holiday", "at": "2040-03-01 10:00:00"} | {"value": {"first": "Audit Day", "holiday": true, "labels": ["Audit Day"]}} |
      | {"do": "next", "at": "2040-03-01 10:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-06 09:00:00"} |
      | {"do": "previous", "at": "2040-03-01 10:00:00", "offset": 1, "check_time": 0} | {"value": "2040-02-28 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-03 10:00:00"} | {"value": "2040-03-05 10:00:00"} |
      | {"do": "events", "at": "2040-03-01 10:00:00", "span": "instant", "changes": false} | {"value": [["2040-03-01 10:00:00", ["All-Day Office Event", "One-Hour Briefing"]]]} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "+0000", "to": "+0100"} | {"value": "2040-03-10 13:00:00"} |
      | {"do": "current-zone"} | {"value": "UTC"} |
      | {"do": "erase-holidays"} | {"value": "applied"} |
    Then every calendar action has its listed outcome
