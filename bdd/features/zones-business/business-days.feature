@zones-business
Feature: Working-day checks and movement in every profile
  Each action and outcome is literal. An empty holiday name is an unnamed
  holiday. "present" means only that an error is recorded.

  Scenario: Working-day checks with and without the clock (current-value)
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Mar 1 | Launch Day |
      | Mar 1 | Audit Day |
      | Mar 2 |  |
      | Dec 31 | Year End Closure |
      | 1*1:0:1:0:0:0*DWD | Observed New Year |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "working", "at": "2040-03-05 08:59:59", "check_time": 0} | {"value": {"error": "", "parse_status": 0, "working": 1}} |
      | {"do": "working", "at": "2040-03-05 08:59:59", "check_time": 1} | {"value": {"error": "", "parse_status": 0, "working": 0}} |
      | {"do": "working", "at": "2040-03-05 09:00:00", "check_time": 1} | {"value": {"error": "", "parse_status": 0, "working": 1}} |
      | {"do": "working", "at": "2040-03-05 16:59:59", "check_time": 1} | {"value": {"error": "", "parse_status": 0, "working": 1}} |
      | {"do": "working", "at": "2040-03-05 17:00:00", "check_time": 1} | {"value": {"error": "", "parse_status": 0, "working": 1}} |
      | {"do": "working", "at": "2040-03-05 17:00:01", "check_time": 1} | {"value": {"error": "", "parse_status": 0, "working": 0}} |
      | {"do": "working", "at": "2040-03-03 12:00:00", "check_time": 0} | {"value": {"error": "", "parse_status": 0, "working": 0}} |
      | {"do": "working", "at": "2040-03-04 12:00:00", "check_time": 0} | {"value": {"error": "", "parse_status": 0, "working": 0}} |
      | {"do": "working", "at": "2040-03-02 12:00:00", "check_time": 0} | {"value": {"error": "", "parse_status": 0, "working": 0}} |
      | {"do": "working", "at": "2040-03-01 12:00:00", "check_time": 0} | {"value": {"error": "", "parse_status": 0, "working": 0}} |
    Then every calendar action has its listed outcome

  Scenario: Next and previous working days across closures (current-value)
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Mar 1 | Launch Day |
      | Mar 1 | Audit Day |
      | Mar 2 |  |
      | Dec 31 | Year End Closure |
      | 1*1:0:1:0:0:0*DWD | Observed New Year |
      | Mar 5 | First Closure |
      | Mar 6 | Second Closure |
      | Mar 7 | Third Closure |
      | Mar 10 | Saturday Holiday |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-12 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 3, "check_time": 0} | {"value": "2040-03-14 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 3, "check_time": 0} | {"value": "2040-02-28 10:00:00"} |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-12 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 3, "check_time": 1} | {"value": "2040-03-14 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 3, "check_time": 1} | {"value": "2040-02-28 10:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 1, "check_time": 0} | {"value": "2040-02-29 10:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 3, "check_time": 0} | {"value": "2040-03-13 10:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 3, "check_time": 0} | {"value": "2040-02-27 10:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-08 09:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-08 09:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-09 09:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 1, "check_time": 1} | {"value": "2040-02-29 09:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 3, "check_time": 1} | {"value": "2040-03-13 09:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 3, "check_time": 1} | {"value": "2040-02-27 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 18:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 18:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-12 18:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-08 18:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 3, "check_time": 0} | {"value": "2040-03-14 18:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 3, "check_time": 0} | {"value": "2040-02-28 18:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-12 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-12 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-13 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-09 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 3, "check_time": 1} | {"value": "2040-03-15 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 3, "check_time": 1} | {"value": "2040-02-29 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 07:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 07:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-12 07:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-08 07:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 3, "check_time": 0} | {"value": "2040-03-14 07:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 3, "check_time": 0} | {"value": "2040-02-28 07:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-09 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-09 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-12 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-08 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 3, "check_time": 1} | {"value": "2040-03-14 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 3, "check_time": 1} | {"value": "2040-02-28 09:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: Nearest working day around consecutive holidays (current-value)
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Mar 5 | First Closure |
      | Mar 6 | Second Closure |
      | Mar 7 | Third Closure |
      | Mar 10 | Saturday Holiday |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "nearest", "at": "2040-03-03 10:00:00", "later": 0} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-03 10:00:00", "later": 1} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-03 10:00:00"} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-04 10:00:00", "later": 0} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-04 10:00:00", "later": 1} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-04 10:00:00"} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-07 10:00:00", "later": 0} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-07 10:00:00", "later": 1} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-07 10:00:00"} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-06 10:00:00", "later": 0} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-06 10:00:00", "later": 1} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-06 10:00:00"} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-09 10:00:00", "later": 0} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-09 10:00:00", "later": 1} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-09 10:00:00"} | {"value": "2040-03-09 10:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: Tomorrow-first setting breaks a nearest-day tie (current-value)
    Given the calendar profile "current-value"
    And these calendar settings:
      | name | value |
      | TomorrowFirst | 1 |
    And these holidays:
      | definition | name |
      | Mar 7 | Midweek |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "nearest", "at": "2040-03-07 10:00:00"} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-06 10:00:00"} | {"value": "2040-03-06 10:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: Around-the-clock working days (current-value)
    Given the calendar profile "current-value"
    And these calendar settings:
      | name | value |
      | WorkDay24Hr | 1 |
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "working", "at": "2040-03-05 00:00:00", "check_time": 1} | {"value": {"error": "", "parse_status": 0, "working": 1}} |
      | {"do": "working", "at": "2040-03-05 23:59:59", "check_time": 1} | {"value": {"error": "", "parse_status": 0, "working": 1}} |
      | {"do": "next", "at": "2040-03-03 23:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-05 00:00:00"} |
      | {"do": "previous", "at": "2040-03-04 23:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-02 00:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: A shortened work week and work day (current-value)
    Given the calendar profile "current-value"
    And these calendar settings:
      | name | value |
      | WorkWeekBeg | 2 |
      | WorkWeekEnd | 4 |
      | WorkDayBeg | 10:00 |
      | WorkDayEnd | 15:30 |
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "working", "at": "2040-03-05 12:00:00", "check_time": 0} | {"value": {"error": "", "parse_status": 0, "working": 0}} |
      | {"do": "working", "at": "2040-03-06 09:30:00", "check_time": 1} | {"value": {"error": "", "parse_status": 0, "working": 0}} |
      | {"do": "working", "at": "2040-03-06 10:30:00", "check_time": 1} | {"value": {"error": "", "parse_status": 0, "working": 1}} |
      | {"do": "next", "at": "2040-03-08 17:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-13 10:00:00"} |
      | {"do": "next", "at": "2040-03-08 12:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-13 12:00:00"} |
      | {"do": "previous", "at": "2040-03-06 12:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-01 12:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: Holiday labels on named, unnamed, shared and ordinary days (current-value)
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Mar 1 | Launch Day |
      | Mar 1 | Audit Day |
      | Mar 2 |  |
      | Dec 31 | Year End Closure |
      | 1*1:0:1:0:0:0*DWD | Observed New Year |
      | Mar 10 | Saturday Holiday |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "holiday", "at": "2040-03-01 10:00:00"} | {"value": {"first": "Launch Day", "holiday": true, "labels": ["Launch Day", "Audit Day"]}} |
      | {"do": "holiday", "at": "2040-03-02 10:00:00"} | {"value": {"first": "", "holiday": true, "labels": [""]}} |
      | {"do": "holiday", "at": "2040-03-03 10:00:00"} | {"value": {"first": null, "holiday": false, "labels": []}} |
      | {"do": "holiday", "at": "2040-03-05 10:00:00"} | {"value": {"first": null, "holiday": false, "labels": []}} |
      | {"do": "holiday", "at": "2040-12-31 10:00:00"} | {"value": {"first": "Year End Closure", "holiday": true, "labels": ["Year End Closure"]}} |
      | {"do": "holiday", "at": "2040-01-02 10:00:00"} | {"value": {"first": "Observed New Year", "holiday": true, "labels": ["Observed New Year"]}} |
      | {"do": "holiday", "at": "2040-03-10 10:00:00"} | {"value": {"first": "Saturday Holiday", "holiday": true, "labels": ["Saturday Holiday"]}} |
    Then every calendar action has its listed outcome

  Scenario: Unparsable input is not a date (current-value)
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
      | Mar 1 | Launch Day |
      | Mar 1 | Audit Day |
      | Mar 2 |  |
      | Dec 31 | Year End Closure |
      | 1*1:0:1:0:0:0*DWD | Observed New Year |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "working", "at": "not a date", "check_time": 0} | {"value": {"error": "present", "parse_status": 1, "working": null}} |
    Then every calendar action has its listed outcome

  Scenario: Working-day checks with and without the clock (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
      | Mar 1 | Launch Day |
      | Mar 1 | Audit Day |
      | Mar 2 |  |
      | Dec 31 | Year End Closure |
      | 1*1:0:1:0:0:0*DWD | Observed New Year |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "working", "at": "2040-03-05 08:59:59", "check_time": 0} | {"value": {"working": 1}} |
      | {"do": "working", "at": "2040-03-05 08:59:59", "check_time": 1} | {"value": {"working": 0}} |
      | {"do": "working", "at": "2040-03-05 09:00:00", "check_time": 1} | {"value": {"working": 1}} |
      | {"do": "working", "at": "2040-03-05 16:59:59", "check_time": 1} | {"value": {"working": 1}} |
      | {"do": "working", "at": "2040-03-05 17:00:00", "check_time": 1} | {"value": {"working": 1}} |
      | {"do": "working", "at": "2040-03-05 17:00:01", "check_time": 1} | {"value": {"working": 0}} |
      | {"do": "working", "at": "2040-03-03 12:00:00", "check_time": 0} | {"value": {"working": 0}} |
      | {"do": "working", "at": "2040-03-04 12:00:00", "check_time": 0} | {"value": {"working": 0}} |
      | {"do": "working", "at": "2040-03-02 12:00:00", "check_time": 0} | {"value": {"working": 0}} |
      | {"do": "working", "at": "2040-03-01 12:00:00", "check_time": 0} | {"value": {"working": 0}} |
    Then every calendar action has its listed outcome

  Scenario: Next and previous working days across closures (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
      | Mar 1 | Launch Day |
      | Mar 1 | Audit Day |
      | Mar 2 |  |
      | Dec 31 | Year End Closure |
      | 1*1:0:1:0:0:0*DWD | Observed New Year |
      | Mar 5 | First Closure |
      | Mar 6 | Second Closure |
      | Mar 7 | Third Closure |
      | Mar 10 | Saturday Holiday |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-12 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 3, "check_time": 0} | {"value": "2040-03-14 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 3, "check_time": 0} | {"value": "2040-02-28 10:00:00"} |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-12 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 3, "check_time": 1} | {"value": "2040-03-14 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 3, "check_time": 1} | {"value": "2040-02-28 10:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 1, "check_time": 0} | {"value": "2040-02-29 10:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 3, "check_time": 0} | {"value": "2040-03-13 10:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 3, "check_time": 0} | {"value": "2040-02-27 10:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-08 09:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-08 09:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-09 09:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 1, "check_time": 1} | {"value": "2040-02-29 09:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 3, "check_time": 1} | {"value": "2040-03-13 09:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 3, "check_time": 1} | {"value": "2040-02-27 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 18:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 18:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-12 18:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-08 18:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 3, "check_time": 0} | {"value": "2040-03-14 18:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 3, "check_time": 0} | {"value": "2040-02-28 18:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-12 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-12 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-13 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-09 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 3, "check_time": 1} | {"value": "2040-03-15 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 3, "check_time": 1} | {"value": "2040-02-29 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 07:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 07:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-12 07:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-08 07:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 3, "check_time": 0} | {"value": "2040-03-14 07:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 3, "check_time": 0} | {"value": "2040-02-28 07:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-09 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-09 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-12 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-08 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 3, "check_time": 1} | {"value": "2040-03-14 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 3, "check_time": 1} | {"value": "2040-02-28 09:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: Nearest working day around consecutive holidays (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
      | Mar 5 | First Closure |
      | Mar 6 | Second Closure |
      | Mar 7 | Third Closure |
      | Mar 10 | Saturday Holiday |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "nearest", "at": "2040-03-03 10:00:00", "later": 0} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-03 10:00:00", "later": 1} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-03 10:00:00"} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-04 10:00:00", "later": 0} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-04 10:00:00", "later": 1} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-04 10:00:00"} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-07 10:00:00", "later": 0} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-07 10:00:00", "later": 1} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-07 10:00:00"} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-06 10:00:00", "later": 0} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-06 10:00:00", "later": 1} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-06 10:00:00"} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-09 10:00:00", "later": 0} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-09 10:00:00", "later": 1} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-09 10:00:00"} | {"value": "2040-03-09 10:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: Tomorrow-first setting breaks a nearest-day tie (current-text)
    Given the calendar profile "current-text"
    And these calendar settings:
      | name | value |
      | TomorrowFirst | 1 |
    And these holidays:
      | definition | name |
      | Mar 7 | Midweek |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "nearest", "at": "2040-03-07 10:00:00"} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-06 10:00:00"} | {"value": "2040-03-06 10:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: Around-the-clock working days (current-text)
    Given the calendar profile "current-text"
    And these calendar settings:
      | name | value |
      | WorkDay24Hr | 1 |
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "working", "at": "2040-03-05 00:00:00", "check_time": 1} | {"value": {"working": 1}} |
      | {"do": "working", "at": "2040-03-05 23:59:59", "check_time": 1} | {"value": {"working": 1}} |
      | {"do": "next", "at": "2040-03-03 23:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-05 00:00:00"} |
      | {"do": "previous", "at": "2040-03-04 23:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-02 00:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: A shortened work week and work day (current-text)
    Given the calendar profile "current-text"
    And these calendar settings:
      | name | value |
      | WorkWeekBeg | 2 |
      | WorkWeekEnd | 4 |
      | WorkDayBeg | 10:00 |
      | WorkDayEnd | 15:30 |
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "working", "at": "2040-03-05 12:00:00", "check_time": 0} | {"value": {"working": 0}} |
      | {"do": "working", "at": "2040-03-06 09:30:00", "check_time": 1} | {"value": {"working": 0}} |
      | {"do": "working", "at": "2040-03-06 10:30:00", "check_time": 1} | {"value": {"working": 1}} |
      | {"do": "next", "at": "2040-03-08 17:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-13 10:00:00"} |
      | {"do": "next", "at": "2040-03-08 12:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-13 12:00:00"} |
      | {"do": "previous", "at": "2040-03-06 12:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-01 12:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: Holiday labels on named, unnamed, shared and ordinary days (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
      | Mar 1 | Launch Day |
      | Mar 1 | Audit Day |
      | Mar 2 |  |
      | Dec 31 | Year End Closure |
      | 1*1:0:1:0:0:0*DWD | Observed New Year |
      | Mar 10 | Saturday Holiday |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "holiday", "at": "2040-03-01 10:00:00"} | {"value": {"first": "Launch Day", "holiday": true, "labels": ["Launch Day", "Audit Day"]}} |
      | {"do": "holiday", "at": "2040-03-02 10:00:00"} | {"value": {"first": "", "holiday": true, "labels": [""]}} |
      | {"do": "holiday", "at": "2040-03-03 10:00:00"} | {"value": {"first": null, "holiday": false, "labels": []}} |
      | {"do": "holiday", "at": "2040-03-05 10:00:00"} | {"value": {"first": null, "holiday": false, "labels": []}} |
      | {"do": "holiday", "at": "2040-12-31 10:00:00"} | {"value": {"first": "Year End Closure", "holiday": true, "labels": ["Year End Closure"]}} |
      | {"do": "holiday", "at": "2040-01-02 10:00:00"} | {"value": {"first": "Observed New Year", "holiday": true, "labels": ["Observed New Year"]}} |
      | {"do": "holiday", "at": "2040-03-10 10:00:00"} | {"value": {"first": "Saturday Holiday", "holiday": true, "labels": ["Saturday Holiday"]}} |
    Then every calendar action has its listed outcome

  Scenario: Unparsable input is not a date (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
      | Mar 1 | Launch Day |
      | Mar 1 | Audit Day |
      | Mar 2 |  |
      | Dec 31 | Year End Closure |
      | 1*1:0:1:0:0:0*DWD | Observed New Year |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "working", "at": "not a date", "check_time": 0} | {"value": {"working": ""}} |
      | {"do": "holiday", "at": "not a date"} | {"value": {"first": null, "holiday": false, "labels": []}} |
    Then every calendar action has its listed outcome

  Scenario: Unparsable input gives no moved date (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
      | Mar 1 | Launch Day |
      | Mar 1 | Audit Day |
      | Mar 2 |  |
      | Dec 31 | Year End Closure |
      | 1*1:0:1:0:0:0*DWD | Observed New Year |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "next", "at": "not a date", "offset": 1, "check_time": 0} | {"value": ""} |
      | {"do": "previous", "at": "not a date", "offset": 1, "check_time": 0} | {"value": ""} |
      | {"do": "nearest", "at": "not a date"} | {"value": ""} |
    Then every calendar action has its listed outcome

  Scenario: Working-day checks with and without the clock (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
      | Mar 1 | Launch Day |
      | Mar 1 | Audit Day |
      | Mar 2 |  |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "working", "at": "2040-03-05 08:59:59", "check_time": 0} | {"value": {"working": 1}} |
      | {"do": "working", "at": "2040-03-05 08:59:59", "check_time": 1} | {"value": {"working": 0}} |
      | {"do": "working", "at": "2040-03-05 09:00:00", "check_time": 1} | {"value": {"working": 1}} |
      | {"do": "working", "at": "2040-03-05 16:59:59", "check_time": 1} | {"value": {"working": 1}} |
      | {"do": "working", "at": "2040-03-05 17:00:00", "check_time": 1} | {"value": {"working": 0}} |
      | {"do": "working", "at": "2040-03-05 17:00:01", "check_time": 1} | {"value": {"working": 0}} |
      | {"do": "working", "at": "2040-03-03 12:00:00", "check_time": 0} | {"value": {"working": 0}} |
      | {"do": "working", "at": "2040-03-04 12:00:00", "check_time": 0} | {"value": {"working": 0}} |
      | {"do": "working", "at": "2040-03-02 12:00:00", "check_time": 0} | {"value": {"working": 0}} |
      | {"do": "working", "at": "2040-03-01 12:00:00", "check_time": 0} | {"value": {"working": 0}} |
    Then every calendar action has its listed outcome

  Scenario: Next and previous working days across closures (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
      | Mar 1 | Launch Day |
      | Mar 1 | Audit Day |
      | Mar 2 |  |
      | Mar 5 | First Closure |
      | Mar 6 | Second Closure |
      | Mar 7 | Third Closure |
      | Mar 10 | Saturday Holiday |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-12 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 3, "check_time": 0} | {"value": "2040-03-14 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 3, "check_time": 0} | {"value": "2040-02-28 10:00:00"} |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-12 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "next", "at": "2040-03-09 10:00:00", "offset": 3, "check_time": 1} | {"value": "2040-03-14 10:00:00"} |
      | {"do": "previous", "at": "2040-03-09 10:00:00", "offset": 3, "check_time": 1} | {"value": "2040-02-28 10:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 0, "check_time": 0} | {"value": "2040-02-29 10:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 1, "check_time": 0} | {"value": "2040-02-28 10:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 3, "check_time": 0} | {"value": "2040-03-13 10:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 3, "check_time": 0} | {"value": "2040-02-24 10:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-08 09:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-08 09:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-09 09:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 1, "check_time": 1} | {"value": "2040-02-29 09:00:00"} |
      | {"do": "next", "at": "2040-03-03 10:00:00", "offset": 3, "check_time": 1} | {"value": "2040-03-13 09:00:00"} |
      | {"do": "previous", "at": "2040-03-03 10:00:00", "offset": 3, "check_time": 1} | {"value": "2040-02-27 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 18:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 18:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-12 18:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-08 18:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 3, "check_time": 0} | {"value": "2040-03-14 18:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 3, "check_time": 0} | {"value": "2040-02-28 18:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-12 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-12 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-13 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-09 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 18:00:00", "offset": 3, "check_time": 1} | {"value": "2040-03-15 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 18:00:00", "offset": 3, "check_time": 1} | {"value": "2040-02-29 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 07:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 0, "check_time": 0} | {"value": "2040-03-09 07:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-12 07:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-08 07:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 3, "check_time": 0} | {"value": "2040-03-14 07:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 3, "check_time": 0} | {"value": "2040-02-28 07:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-09 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-09 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-12 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-08 09:00:00"} |
      | {"do": "next", "at": "2040-03-09 07:00:00", "offset": 3, "check_time": 1} | {"value": "2040-03-14 09:00:00"} |
      | {"do": "previous", "at": "2040-03-09 07:00:00", "offset": 3, "check_time": 1} | {"value": "2040-02-28 09:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: Nearest working day around consecutive holidays (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
      | Mar 5 | First Closure |
      | Mar 6 | Second Closure |
      | Mar 7 | Third Closure |
      | Mar 10 | Saturday Holiday |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "nearest", "at": "2040-03-03 10:00:00", "later": 0} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-03 10:00:00", "later": 1} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-03 10:00:00"} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-04 10:00:00", "later": 0} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-04 10:00:00", "later": 1} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-04 10:00:00"} | {"value": "2040-03-02 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-07 10:00:00", "later": 0} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-07 10:00:00", "later": 1} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-07 10:00:00"} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-06 10:00:00", "later": 0} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-06 10:00:00", "later": 1} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-06 10:00:00"} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-09 10:00:00", "later": 0} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-09 10:00:00", "later": 1} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-09 10:00:00"} | {"value": "2040-03-09 10:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: Tomorrow-first setting breaks a nearest-day tie (legacy-text)
    Given the calendar profile "legacy-text"
    And these calendar settings:
      | name | value |
      | TomorrowFirst | 1 |
    And these holidays:
      | definition | name |
      | Mar 7 | Midweek |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "nearest", "at": "2040-03-07 10:00:00"} | {"value": "2040-03-08 10:00:00"} |
      | {"do": "nearest", "at": "2040-03-06 10:00:00"} | {"value": "2040-03-06 10:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: Around-the-clock working days (legacy-text)
    Given the calendar profile "legacy-text"
    And these calendar settings:
      | name | value |
      | WorkDay24Hr | 1 |
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "working", "at": "2040-03-05 00:00:00", "check_time": 1} | {"value": {"working": 1}} |
      | {"do": "working", "at": "2040-03-05 23:59:59", "check_time": 1} | {"value": {"working": 0}} |
      | {"do": "next", "at": "2040-03-03 23:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-05 00:00:00"} |
      | {"do": "previous", "at": "2040-03-04 23:00:00", "offset": 1, "check_time": 1} | {"value": "2040-03-02 00:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: A shortened work week and work day (legacy-text)
    Given the calendar profile "legacy-text"
    And these calendar settings:
      | name | value |
      | WorkWeekBeg | 2 |
      | WorkWeekEnd | 4 |
      | WorkDayBeg | 10:00 |
      | WorkDayEnd | 15:30 |
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "working", "at": "2040-03-05 12:00:00", "check_time": 0} | {"value": {"working": 0}} |
      | {"do": "working", "at": "2040-03-06 09:30:00", "check_time": 1} | {"value": {"working": 0}} |
      | {"do": "working", "at": "2040-03-06 10:30:00", "check_time": 1} | {"value": {"working": 1}} |
      | {"do": "next", "at": "2040-03-08 17:00:00", "offset": 0, "check_time": 1} | {"value": "2040-03-13 10:00:00"} |
      | {"do": "next", "at": "2040-03-08 12:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-13 12:00:00"} |
      | {"do": "previous", "at": "2040-03-06 12:00:00", "offset": 1, "check_time": 0} | {"value": "2040-03-01 12:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: Holiday labels on named, unnamed, shared and ordinary days (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
      | Mar 1 | Launch Day |
      | Mar 1 | Audit Day |
      | Mar 2 |  |
      | Mar 10 | Saturday Holiday |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "holiday", "at": "2040-03-01 10:00:00"} | {"value": {"first": "Audit Day", "holiday": true, "labels": ["Audit Day"]}} |
      | {"do": "holiday", "at": "2040-03-02 10:00:00"} | {"value": {"first": "", "holiday": true, "labels": [""]}} |
      | {"do": "holiday", "at": "2040-03-03 10:00:00"} | {"value": {"first": null, "holiday": false, "labels": []}} |
      | {"do": "holiday", "at": "2040-03-05 10:00:00"} | {"value": {"first": null, "holiday": false, "labels": []}} |
      | {"do": "holiday", "at": "2040-12-31 10:00:00"} | {"value": {"first": null, "holiday": false, "labels": []}} |
      | {"do": "holiday", "at": "2040-01-02 10:00:00"} | {"value": {"first": null, "holiday": false, "labels": []}} |
      | {"do": "holiday", "at": "2040-03-10 10:00:00"} | {"value": {"first": "Saturday Holiday", "holiday": true, "labels": ["Saturday Holiday"]}} |
    Then every calendar action has its listed outcome

  Scenario: Unparsable input is not a date (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
      | Mar 1 | Launch Day |
      | Mar 1 | Audit Day |
      | Mar 2 |  |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "working", "at": "not a date", "check_time": 0} | {"value": {"working": ""}} |
      | {"do": "holiday", "at": "not a date"} | {"value": {"first": null, "holiday": false, "labels": []}} |
    Then every calendar action has its listed outcome

  Scenario: Unparsable input gives no moved date (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
      | Mar 1 | Launch Day |
      | Mar 1 | Audit Day |
      | Mar 2 |  |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "next", "at": "not a date", "offset": 1, "check_time": 0} | {"interrupted": true} |
      | {"do": "previous", "at": "not a date", "offset": 1, "check_time": 0} | {"interrupted": true} |
      | {"do": "nearest", "at": "not a date"} | {"interrupted": true} |
    Then every calendar action has its listed outcome
