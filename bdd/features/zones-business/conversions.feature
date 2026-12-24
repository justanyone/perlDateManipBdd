@zones-business
Feature: Zone conversion through functions, wrappers and date values
  Each action and outcome is literal. An empty holiday name is an unnamed
  holiday. "present" means only that an error is recorded.

  Scenario: Direct conversion covers gaps, overlaps and odd offsets
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "convert", "at": "2040-03-11 01:59:59", "from": "America/New_York", "to": "Etc/UTC"} | {"value": {"abbreviation": "UTC", "dst": 0, "offset": "+00:00:00", "result": "2040-03-11 06:59:59", "status": 0}} |
      | {"do": "convert", "at": "2040-03-11 03:00:00", "from": "America/New_York", "to": "Etc/UTC"} | {"value": {"abbreviation": "UTC", "dst": 0, "offset": "+00:00:00", "result": "2040-03-11 07:00:00", "status": 0}} |
      | {"do": "convert", "at": "2040-11-04 01:30:00", "from": "America/New_York", "to": "Europe/London", "dst": 0} | {"value": {"abbreviation": "GMT", "dst": 0, "offset": "+00:00:00", "result": "2040-11-04 06:30:00", "status": 0}} |
      | {"do": "convert", "at": "2040-11-04 01:30:00", "from": "America/New_York", "to": "Europe/London", "dst": 1} | {"value": {"abbreviation": "GMT", "dst": 0, "offset": "+00:00:00", "result": "2040-11-04 05:30:00", "status": 0}} |
      | {"do": "convert", "at": "2040-04-01 01:45:00", "from": "Australia/Lord_Howe", "to": "Etc/UTC", "dst": 0} | {"value": {"abbreviation": "UTC", "dst": 0, "offset": "+00:00:00", "result": "2040-03-31 15:15:00", "status": 0}} |
      | {"do": "convert", "at": "2040-04-01 01:45:00", "from": "Australia/Lord_Howe", "to": "Etc/UTC", "dst": 1} | {"value": {"abbreviation": "UTC", "dst": 0, "offset": "+00:00:00", "result": "2040-03-31 14:45:00", "status": 0}} |
      | {"do": "convert", "at": "1883-11-18 18:00:00", "from": "Etc/UTC", "to": "America/Chicago"} | {"value": {"abbreviation": "CST", "dst": 0, "offset": "-06:00:00", "result": "1883-11-18 12:00:00", "status": 0}} |
      | {"do": "convert", "at": "1880-01-01 12:00:00", "from": "Etc/UTC", "to": "America/Chicago"} | {"value": {"abbreviation": "LMT", "dst": 0, "offset": "-05:50:36", "result": "1880-01-01 06:09:24", "status": 0}} |
      | {"do": "convert", "at": "1880-01-01 12:00:00", "from": "Europe/Dublin", "to": "Asia/Kolkata"} | {"value": {"abbreviation": "MMT", "dst": 0, "offset": "+05:21:10", "result": "1880-01-01 17:46:31", "status": 0}} |
      | {"do": "convert", "at": "2011-12-30 12:00:00", "from": "Pacific/Apia", "to": "Etc/UTC"} | {"value": {"status": 4}} |
      | {"do": "convert", "at": "2040-06-01 12:00:00", "from": "Europe/Paris", "to": "Europe/Paris"} | {"value": {"abbreviation": "CEST", "dst": null, "offset": "+02:00:00", "result": "2040-06-01 12:00:00", "status": 0}} |
      | {"do": "convert", "at": "2040-06-01 12:00:00", "from": "Etc/GMT", "to": "Europe/Paris"} | {"value": {"abbreviation": "CEST", "dst": 1, "offset": "+02:00:00", "result": "2040-06-01 14:00:00", "status": 0}} |
      | {"do": "convert", "at": "2040-06-01 12:00:00", "from": "Europe/Paris", "to": "Etc/GMT"} | {"value": {"abbreviation": "GMT", "dst": 0, "offset": "+00:00:00", "result": "2040-06-01 10:00:00", "status": 0}} |
      | {"do": "convert", "at": "2040-06-01 12:00:00", "from": "US/Eastern", "to": "Asia/Calcutta"} | {"value": {"abbreviation": "IST", "dst": 0, "offset": "+05:30:00", "result": "2040-06-01 21:30:00", "status": 0}} |
      | {"do": "convert", "at": "2040-06-01 12:00:00", "from": "No/Such_Zone", "to": "Etc/UTC"} | {"value": {"status": 2}} |
      | {"do": "convert", "at": "2040-06-01 12:00:00", "from": "Etc/UTC", "to": "No/Such_Zone"} | {"value": {"status": 3}} |
      | {"do": "convert", "at": "2040-06-01 12:00:00", "from": "No/Such_Zone", "to": "No/Such_Zone"} | {"value": {"abbreviation": null, "dst": null, "offset": null, "result": "2040-06-01 12:00:00", "status": 0}} |
      | {"do": "convert", "at": "2040-03-11 02:00:00", "from": "America/New_York", "to": "Etc/UTC", "dst": 1} | {"value": {"status": 4}} |
    Then every calendar action has its listed outcome

  Scenario: Wrapper argument forms default to the local zone or universal time
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "convert-wrapper", "wrapper": "to-utc", "at": "2040-07-01 12:00:00", "arguments": []} | {"value": {"abbreviation": "GMT", "dst": 0, "offset": "+00:00:00", "result": "2040-07-01 12:00:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "to-utc", "at": "2040-07-01 12:00:00", "arguments": [0]} | {"value": {"abbreviation": "GMT", "dst": 0, "offset": "+00:00:00", "result": "2040-07-01 12:00:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "to-utc", "at": "2040-07-01 12:00:00", "arguments": [1]} | {"value": {"abbreviation": "GMT", "dst": 0, "offset": "+00:00:00", "result": "2040-07-01 12:00:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "to-utc", "at": "2040-07-01 12:00:00", "arguments": ["Asia/Kathmandu"]} | {"value": {"abbreviation": "GMT", "dst": 0, "offset": "+00:00:00", "result": "2040-07-01 06:15:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "to-utc", "at": "2040-07-01 12:00:00", "arguments": ["Asia/Kathmandu", 1]} | {"value": {"abbreviation": "GMT", "dst": 0, "offset": "+00:00:00", "result": "2040-07-01 06:15:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "to-utc", "at": "2040-07-01 12:00:00", "arguments": ["Asia/Kathmandu", 0, "extra"]} | {"value": {"status": 1}} |
      | {"do": "convert-wrapper", "wrapper": "from-utc", "at": "2040-07-01 12:00:00", "arguments": []} | {"value": {"abbreviation": "UTC", "dst": 0, "offset": "+00:00:00", "result": "2040-07-01 12:00:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "from-utc", "at": "2040-07-01 12:00:00", "arguments": [0]} | {"value": {"abbreviation": "UTC", "dst": 0, "offset": "+00:00:00", "result": "2040-07-01 12:00:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "from-utc", "at": "2040-07-01 12:00:00", "arguments": [1]} | {"value": {"abbreviation": "UTC", "dst": 0, "offset": "+00:00:00", "result": "2040-07-01 12:00:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "from-utc", "at": "2040-07-01 12:00:00", "arguments": ["Asia/Kathmandu"]} | {"value": {"abbreviation": "+0545", "dst": 0, "offset": "+05:45:00", "result": "2040-07-01 17:45:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "from-utc", "at": "2040-07-01 12:00:00", "arguments": ["Asia/Kathmandu", 1]} | {"value": {"abbreviation": "+0545", "dst": 0, "offset": "+05:45:00", "result": "2040-07-01 17:45:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "from-utc", "at": "2040-07-01 12:00:00", "arguments": ["Asia/Kathmandu", 0, "extra"]} | {"value": {"status": 1}} |
      | {"do": "convert-wrapper", "wrapper": "to-local", "at": "2040-07-01 12:00:00", "arguments": []} | {"value": {"abbreviation": "UTC", "dst": 0, "offset": "+00:00:00", "result": "2040-07-01 12:00:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "to-local", "at": "2040-07-01 12:00:00", "arguments": [0]} | {"value": {"abbreviation": "UTC", "dst": 0, "offset": "+00:00:00", "result": "2040-07-01 12:00:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "to-local", "at": "2040-07-01 12:00:00", "arguments": [1]} | {"value": {"abbreviation": "UTC", "dst": 0, "offset": "+00:00:00", "result": "2040-07-01 12:00:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "to-local", "at": "2040-07-01 12:00:00", "arguments": ["Asia/Kathmandu"]} | {"value": {"abbreviation": "UTC", "dst": 0, "offset": "+00:00:00", "result": "2040-07-01 06:15:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "to-local", "at": "2040-07-01 12:00:00", "arguments": ["Asia/Kathmandu", 1]} | {"value": {"abbreviation": "UTC", "dst": 0, "offset": "+00:00:00", "result": "2040-07-01 06:15:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "to-local", "at": "2040-07-01 12:00:00", "arguments": ["Asia/Kathmandu", 0, "extra"]} | {"value": {"status": 1}} |
      | {"do": "convert-wrapper", "wrapper": "from-local", "at": "2040-07-01 12:00:00", "arguments": []} | {"value": {"abbreviation": "GMT", "dst": 0, "offset": "+00:00:00", "result": "2040-07-01 12:00:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "from-local", "at": "2040-07-01 12:00:00", "arguments": [0]} | {"value": {"abbreviation": "GMT", "dst": 0, "offset": "+00:00:00", "result": "2040-07-01 12:00:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "from-local", "at": "2040-07-01 12:00:00", "arguments": [1]} | {"value": {"abbreviation": "GMT", "dst": 0, "offset": "+00:00:00", "result": "2040-07-01 12:00:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "from-local", "at": "2040-07-01 12:00:00", "arguments": ["Asia/Kathmandu"]} | {"value": {"abbreviation": "+0545", "dst": 0, "offset": "+05:45:00", "result": "2040-07-01 17:45:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "from-local", "at": "2040-07-01 12:00:00", "arguments": ["Asia/Kathmandu", 1]} | {"value": {"abbreviation": "+0545", "dst": 0, "offset": "+05:45:00", "result": "2040-07-01 17:45:00", "status": 0}} |
      | {"do": "convert-wrapper", "wrapper": "from-local", "at": "2040-07-01 12:00:00", "arguments": ["Asia/Kathmandu", 0, "extra"]} | {"value": {"status": 1}} |
    Then every calendar action has its listed outcome

  Scenario: Wrappers accept a date as text and refuse bad text
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "convert-wrapper", "wrapper": "to-utc", "at": "2040-07-01 12:00:00", "arguments": ["Asia/Tokyo"], "as_text": true} | {"value": {"status": 4}} |
      | {"do": "convert-wrapper", "wrapper": "from-utc", "at": "2040-07-01 12:00:00", "arguments": ["Asia/Tokyo"], "as_text": true} | {"value": {"status": 4}} |
      | {"do": "convert-wrapper", "wrapper": "to-utc", "at": "not a date", "arguments": ["Asia/Tokyo"], "as_text": true} | {"value": {"status": 4}} |
      | {"do": "convert-wrapper", "wrapper": "to-utc", "at": "2040-03-11 02:30:00", "arguments": ["America/Chicago"]} | {"value": {"status": 4}} |
      | {"do": "convert-wrapper", "wrapper": "to-local", "at": "2040-07-01 12:00:00", "arguments": ["No/Such_Zone"]} | {"value": {"status": 2}} |
      | {"do": "convert-wrapper", "wrapper": "from-local", "at": "2040-07-01 12:00:00", "arguments": ["No/Such_Zone"]} | {"value": {"status": 3}} |
    Then every calendar action has its listed outcome

  Scenario: Text conversion between zone spellings (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "America/New_York", "to": "Europe/London"} | {"value": "2040-03-10 17:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "EST", "to": "PST"} | {"value": "2040-03-10 09:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "-0500", "to": "+0530"} | {"value": "2040-03-10 22:30:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "+0530", "to": "-0500"} | {"value": "2040-03-10 01:30:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "+0100", "to": "-0800"} | {"value": "2040-03-10 03:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "+1400", "to": "-1200"} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "-0800", "to": "-0330"} | {"value": "2040-03-10 16:30:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "Etc/UTC", "to": "Etc/UTC"} | {"value": "2040-03-10 12:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "", "to": "Asia/Tokyo"} | {"value": "2040-03-10 21:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "Asia/Tokyo", "to": ""} | {"value": "2040-03-10 03:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "", "to": ""} | {"value": "2040-03-10 12:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "No/Such_Zone", "to": "Etc/UTC"} | {"value": ""} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "Etc/UTC", "to": "No/Such_Zone"} | {"value": ""} |
    Then every calendar action has its listed outcome

  Scenario: Text conversion that crosses a year (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "convert-text", "at": "2040-12-31 23:30:00", "from": "+0000", "to": "+0545"} | {"value": "2041-01-01 05:15:00"} |
      | {"do": "convert-text", "at": "2040-01-01 00:15:00", "from": "+0545", "to": "+0000"} | {"value": "2039-12-31 18:30:00"} |
      | {"do": "convert-text", "at": "2040-02-28 23:30:00", "from": "-0100", "to": "+0100"} | {"value": "2040-02-29 01:30:00"} |
    Then every calendar action has its listed outcome

  Scenario: Text conversion of unparsable input (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "convert-text", "at": "not a date", "from": "+0000", "to": "+0100", "raw": true} | {"value": ""} |
    Then every calendar action has its listed outcome

  Scenario: The configured zone of the text interface (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "current-zone"} | {"value": "etc/utc"} |
    Then every calendar action has its listed outcome

  @observed-compatibility @disputed
  Scenario: Text conversion between zone spellings (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "America/New_York", "to": "Europe/London"} | {"value": "2040-03-10 12:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "EST", "to": "PST"} | {"value": "2040-03-10 09:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "-0500", "to": "+0530"} | {"value": "2040-03-10 22:30:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "+0530", "to": "-0500"} | {"value": "2040-03-10 01:30:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "+0100", "to": "-0800"} | {"value": "2040-03-10 03:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "+1400", "to": "-1200"} | {"value": "2040-03-09 10:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "-0800", "to": "-0330"} | {"value": "2040-03-10 16:30:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "Etc/UTC", "to": "Etc/UTC"} | {"value": "2040-03-10 12:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "", "to": "Asia/Tokyo"} | {"value": "2040-03-10 12:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "Asia/Tokyo", "to": ""} | {"value": "2040-03-10 12:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "", "to": ""} | {"value": "2040-03-10 12:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "No/Such_Zone", "to": "Etc/UTC"} | {"value": "2040-03-10 12:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "Etc/UTC", "to": "No/Such_Zone"} | {"value": "2040-03-10 12:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: Text conversion that crosses a year (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "convert-text", "at": "2040-12-31 23:30:00", "from": "+0000", "to": "+0545"} | {"value": "2041-01-01 05:15:00"} |
      | {"do": "convert-text", "at": "2040-01-01 00:15:00", "from": "+0545", "to": "+0000"} | {"value": "2039-12-31 18:30:00"} |
      | {"do": "convert-text", "at": "2040-02-28 23:30:00", "from": "-0100", "to": "+0100"} | {"value": "2040-02-29 01:30:00"} |
    Then every calendar action has its listed outcome

  Scenario: Text conversion of unparsable input (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "convert-text", "at": "not a date", "from": "+0000", "to": "+0100", "raw": true} | {"value": ""} |
    Then every calendar action has its listed outcome

  Scenario: The configured zone of the text interface (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "current-zone"} | {"value": "UTC"} |
    Then every calendar action has its listed outcome

  Scenario: Changing a date value to an unknown zone records an error
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "change-zone", "at": "2040-07-01 12:00:00", "to": "No/Such_Zone"} | {"value": {"error": "present", "result": null, "status": 1, "stored": null}} |
      | {"do": "change-zone", "at": "not a date", "to": "Asia/Tokyo"} | {"value": {"error": "present", "result": null, "status": 1, "stored": null}} |
      | {"do": "change-zone", "at": "2040-07-01 12:00:00", "to": "Asia/Kathmandu"} | {"value": {"error": "", "result": "2040-07-01 17:45:00", "status": 0, "stored": "2040-07-01 17:45:00"}} |
      | {"do": "change-zone", "at": "2040-07-01 12:00:00 America/Chicago", "to": "Europe/London"} | {"value": {"error": "", "result": "2040-07-01 18:00:00", "status": 0, "stored": "2040-07-01 18:00:00"}} |
    Then every calendar action has its listed outcome

  Scenario: Abbreviations out of season still convert (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "convert-text", "at": "2040-01-15 12:00:00", "from": "EDT", "to": "Etc/UTC"} | {"value": "2040-01-15 17:00:00"} |
      | {"do": "convert-text", "at": "2040-07-15 12:00:00", "from": "CST", "to": "PDT"} | {"value": "2040-07-14 21:00:00"} |
      | {"do": "convert-text", "at": "2040-01-15 12:00:00", "from": "Etc/UTC", "to": "BST"} | {"value": "2040-01-15 12:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: The legacy configured zone spelled +0530
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "configure", "arguments": ["TZ=+0530"]} | {"value": "applied"} |
      | {"do": "current-zone"} | {"value": "+0530"} |
    Then every calendar action has its listed outcome

  Scenario: The legacy configured zone spelled -05:00
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "configure", "arguments": ["TZ=-05:00"]} | {"value": "applied"} |
      | {"do": "current-zone"} | {"value": "-0500"} |
    Then every calendar action has its listed outcome

  Scenario: The legacy configured zone spelled +05
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "configure", "arguments": ["TZ=+05"]} | {"value": "applied"} |
      | {"do": "current-zone"} | {"value": "+0500"} |
    Then every calendar action has its listed outcome

  Scenario: The legacy configured zone spelled EST
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "configure", "arguments": ["TZ=EST"]} | {"value": "applied"} |
      | {"do": "current-zone"} | {"value": "EST"} |
    Then every calendar action has its listed outcome

  Scenario: The legacy configured zone spelled EST5EDT
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "configure", "arguments": ["TZ=EST5EDT"]} | {"value": "applied"} |
      | {"do": "current-zone"} | {"value": "EST"} |
    Then every calendar action has its listed outcome

  Scenario: The legacy configured zone spelled CST6CDT
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "configure", "arguments": ["TZ=CST6CDT"]} | {"value": "applied"} |
      | {"do": "current-zone"} | {"value": "CST"} |
    Then every calendar action has its listed outcome

  Scenario: The legacy configured zone spelled GMT
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "configure", "arguments": ["TZ=GMT"]} | {"value": "applied"} |
      | {"do": "current-zone"} | {"value": "GMT"} |
    Then every calendar action has its listed outcome

  @observed-compatibility @disputed
  Scenario: The legacy configured zone spelled No/Such_Zone
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "configure", "arguments": ["TZ=No/Such_Zone"]} | {"value": "applied"} |
      | {"do": "current-zone"} | {"value": "UTC"} |
    Then every calendar action has its listed outcome

  Scenario: Legacy conversion defaults to the configured conversion zone
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "configure", "arguments": ["ConvTZ=+0530"]} | {"value": "applied"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "", "to": ""} | {"value": "2040-03-10 23:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "-0500", "to": ""} | {"value": "2040-03-11 04:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "", "to": "-0500"} | {"value": "2040-03-10 07:00:00"} |
      | {"do": "configure", "arguments": ["ConvTZ=IGNORE"]} | {"value": "applied"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "", "to": ""} | {"value": "2040-03-10 12:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "-0500", "to": ""} | {"value": "2040-03-10 12:00:00"} |
    Then every calendar action has its listed outcome

  Scenario: Legacy conversion across the end of a short month
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "convert-text", "at": "2040-02-29 23:30:00", "from": "+0000", "to": "+0100"} | {"value": "2040-03-01 00:30:00"} |
      | {"do": "convert-text", "at": "2040-04-30 23:30:00", "from": "+0000", "to": "+0100"} | {"value": "2040-05-01 00:30:00"} |
      | {"do": "convert-text", "at": "2040-03-31 23:30:00", "from": "+0000", "to": "+0100"} | {"value": "2040-04-01 00:30:00"} |
      | {"do": "convert-text", "at": "2040-03-01 00:30:00", "from": "+0100", "to": "+0000"} | {"value": "2040-02-29 23:30:00"} |
      | {"do": "convert-text", "at": "2039-02-28 23:30:00", "from": "+0000", "to": "+0100"} | {"value": "2039-03-01 00:30:00"} |
      | {"do": "convert-text", "at": "2040-12-30 23:30:00", "from": "+0000", "to": "+0100"} | {"value": "2040-12-31 00:30:00"} |
    Then every calendar action has its listed outcome

  Scenario: Legacy conversion between a zone and itself
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "+0100", "to": "+0100"} | {"value": "2040-03-10 12:00:00"} |
      | {"do": "convert-text", "at": "2040-03-10 12:00:00", "from": "EST", "to": "-0500"} | {"value": "2040-03-10 12:00:00"} |
    Then every calendar action has its listed outcome
