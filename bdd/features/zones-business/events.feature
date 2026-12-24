@zones-business
Feature: Event definition shapes and requests
  Each action and outcome is literal. An empty holiday name is an unnamed
  holiday. "present" means only that an error is recorded.

  Scenario: Every definition shape read as records
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
      | 2040-03-05 | Whole Day |
      | Mar 6 ; Mar 8 | Partial Range |
      | 2040-03-08 09:00 ; 2040-03-08 10:00 | Timed Range |
      | 1*3:0:12:9:0:0 | Recurring Standup |
      | Mar 13 at 14:00 | Yearly Call |
      | 2040-03-14 at 14:00 ; 1:30:00 | Long Call |
      | Mar 15 at 08:00 ; Mar 15 at 09:30 | Yearly Window |
      | Mar 16 14:00 ; 1:30:00 | Yearly Delta |
      | 2040-03-19 at 09:00 | Dated Instant |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": false, "end": "2040-03-31 23:59:59"} | {"value": [["2040-03-01 00:00:00", "2040-03-01 23:59:59", "All-Day Office Event"], ["2040-03-01 10:00:00", "2040-03-01 10:59:59", "One-Hour Briefing"], ["2040-03-01 13:00:00", "2040-03-01 14:59:59", "Two-Hour Review"], ["2040-03-05 00:00:00", "2040-03-05 23:59:59", "Whole Day"], ["2040-03-06 00:00:00", "2040-03-08 23:59:59", "Partial Range"], ["2040-03-08 09:00:00", "2040-03-08 10:00:00", "Timed Range"], ["2040-03-12 09:00:00", "2040-03-12 09:59:59", "Recurring Standup"], ["2040-03-13 14:00:00", "2040-03-13 14:59:59", "Yearly Call"], ["2040-03-15 08:00:00", "2040-03-15 09:30:00", "Yearly Window"], ["2040-03-19 09:00:00", "2040-03-19 09:59:59", "Dated Instant"]]} |
    Then every calendar action has its listed outcome

  Scenario: Every definition shape read as state changes
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
      | 2040-03-05 | Whole Day |
      | Mar 6 ; Mar 8 | Partial Range |
      | 2040-03-08 09:00 ; 2040-03-08 10:00 | Timed Range |
      | 1*3:0:12:9:0:0 | Recurring Standup |
      | Mar 13 at 14:00 | Yearly Call |
      | 2040-03-14 at 14:00 ; 1:30:00 | Long Call |
      | Mar 15 at 08:00 ; Mar 15 at 09:30 | Yearly Window |
      | Mar 16 14:00 ; 1:30:00 | Yearly Delta |
      | 2040-03-19 at 09:00 | Dated Instant |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": true, "end": "2040-03-31 23:59:59"} | {"value": [["2040-03-01 00:00:00", ["All-Day Office Event"]], ["2040-03-01 10:00:00", ["All-Day Office Event", "One-Hour Briefing"]], ["2040-03-01 11:00:00", ["All-Day Office Event"]], ["2040-03-01 13:00:00", ["All-Day Office Event", "Two-Hour Review"]], ["2040-03-01 15:00:00", ["All-Day Office Event"]], ["2040-03-02 00:00:00", []], ["2040-03-05 00:00:00", ["Whole Day"]], ["2040-03-06 00:00:00", ["Partial Range"]], ["2040-03-08 09:00:00", ["Partial Range", "Timed Range"]], ["2040-03-08 10:00:01", ["Partial Range"]], ["2040-03-09 00:00:00", []], ["2040-03-12 09:00:00", ["Recurring Standup"]], ["2040-03-12 10:00:00", []], ["2040-03-13 14:00:00", ["Yearly Call"]], ["2040-03-13 15:00:00", []], ["2040-03-15 08:00:00", ["Yearly Window"]], ["2040-03-15 09:30:01", []], ["2040-03-19 09:00:00", ["Dated Instant"]], ["2040-03-19 10:00:00", []]]} |
    Then every calendar action has its listed outcome

  Scenario: Events that overlap and touch
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | 2040-04-02 09:00 ; 2040-04-02 11:00 | Alpha |
      | 2040-04-02 10:00 ; 2040-04-02 12:00 | Beta |
      | 2040-04-02 11:00 ; 2040-04-02 11:30 | Gamma |
      | 2040-04-02 09:00 ; 2040-04-02 11:00 | Alpha Twin |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-04-02 10:00:00", "span": "instant", "changes": false} | {"value": [["2040-04-02 09:00:00", "2040-04-02 11:00:00", "Alpha"], ["2040-04-02 09:00:00", "2040-04-02 11:00:00", "Alpha Twin"], ["2040-04-02 10:00:00", "2040-04-02 12:00:00", "Beta"]]} |
      | {"do": "events", "at": "2040-04-02 11:00:00", "span": "day", "changes": true} | {"value": [["2040-04-02 00:00:00", []], ["2040-04-02 09:00:00", ["Alpha", "Alpha Twin"]], ["2040-04-02 10:00:00", ["Alpha", "Alpha Twin", "Beta"]], ["2040-04-02 11:00:00", ["Alpha", "Alpha Twin", "Beta", "Gamma"]], ["2040-04-02 11:00:01", ["Beta", "Gamma"]], ["2040-04-02 11:30:01", ["Beta"]], ["2040-04-02 12:00:01", []]]} |
      | {"do": "events", "at": "2040-04-02 09:30:00", "span": "interval", "changes": true, "end": "2040-04-02 11:30:00"} | {"value": [["2040-04-02 09:30:00", ["Alpha", "Alpha Twin"]], ["2040-04-02 10:00:00", ["Alpha", "Alpha Twin", "Beta"]], ["2040-04-02 11:00:00", ["Alpha", "Alpha Twin", "Beta", "Gamma"]], ["2040-04-02 11:00:01", ["Beta", "Gamma"]]]} |
    Then every calendar action has its listed outcome

  Scenario: Interval endpoints may be given in either order
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 14:00:00", "span": "interval", "changes": true, "end": "2040-03-01 10:00:00"} | {"value": [["2040-03-01 10:00:00", ["All-Day Office Event", "One-Hour Briefing"]], ["2040-03-01 11:00:00", ["All-Day Office Event"]], ["2040-03-01 13:00:00", ["All-Day Office Event", "Two-Hour Review"]]]} |
      | {"do": "events", "at": "2040-03-01 14:00:00", "span": "interval", "changes": false, "end": "2040-03-01 10:00:00"} | {"value": [["2040-03-01 00:00:00", "2040-03-01 23:59:59", "All-Day Office Event"], ["2040-03-01 10:00:00", "2040-03-01 10:59:59", "One-Hour Briefing"], ["2040-03-01 13:00:00", "2040-03-01 14:59:59", "Two-Hour Review"]]} |
    Then every calendar action has its listed outcome

  Scenario: Inclusive event endpoints
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | 2040-03-01 10:00 | One-Hour Briefing |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 09:59:59", "span": "instant", "changes": false} | {"value": []} |
      | {"do": "events", "at": "2040-03-01 10:00:00", "span": "instant", "changes": false} | {"value": [["2040-03-01 10:00:00", "2040-03-01 10:59:59", "One-Hour Briefing"]]} |
      | {"do": "events", "at": "2040-03-01 10:59:59", "span": "instant", "changes": false} | {"value": [["2040-03-01 10:00:00", "2040-03-01 10:59:59", "One-Hour Briefing"]]} |
      | {"do": "events", "at": "2040-03-01 11:00:00", "span": "instant", "changes": false} | {"value": []} |
    Then every calendar action has its listed outcome

  Scenario: No events in a quiet span
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-05-01 10:00:00", "span": "instant", "changes": false} | {"value": []} |
      | {"do": "events", "at": "2040-05-01 10:00:00", "span": "day", "changes": true} | {"value": []} |
      | {"do": "events", "at": "2040-05-01 00:00:00", "span": "interval", "changes": false, "end": "2040-05-02 00:00:00"} | {"value": []} |
      | {"do": "events", "at": "2040-05-01 10:00:00", "span": "instant", "changes": true} | {"value": []} |
    Then every calendar action has its listed outcome

  Scenario: A yearly event is listed in each year of a span
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-12-31 00:00:00", "span": "interval", "changes": false, "end": "2041-03-02 00:00:00"} | {"value": [["2041-03-01 00:00:00", "2041-03-01 23:59:59", "All-Day Office Event"]]} |
    Then every calendar action has its listed outcome

  Scenario: A recurrence with its own range
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | 1*4:0:2:0:0:0**2040-01-01*2040-12-31 | Ranged |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-01-01 00:00:00", "span": "interval", "changes": false, "end": "2040-12-31 00:00:00"} | {"value": [["2040-04-02 00:00:00", "2040-04-02 00:59:59", "Ranged"]]} |
    Then every calendar action has its listed outcome

  Scenario: An unusable event definition is skipped
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | whenever | Vague |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 10:00:00", "span": "instant", "changes": false} | {"value": [["2040-03-01 00:00:00", "2040-03-01 23:59:59", "All-Day Office Event"], ["2040-03-01 10:00:00", "2040-03-01 10:59:59", "One-Hour Briefing"]]} |
    Then every calendar action has its listed outcome

  Scenario: State changes of an interval (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": true, "end": "2040-03-02 00:00:00"} | {"value": [["2040-03-01 00:00:00", ["All-Day Office Event"]], ["2040-03-01 10:00:00", ["All-Day Office Event", "One-Hour Briefing"]], ["2040-03-01 11:00:00", ["All-Day Office Event"]], ["2040-03-01 13:00:00", ["All-Day Office Event", "Two-Hour Review"]], ["2040-03-01 15:00:00", ["All-Day Office Event"]]]} |
    Then every calendar action has its listed outcome

  @observed-compatibility @disputed
  Scenario: State changes of an interval (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": false, "end": "2040-03-02 00:00:00"} | {"value": [["2040-03-01 00:00:00", ["All-Day Office Event", "Two-Hour Review"]], ["2040-03-01 10:00:00", ["All-Day Office Event", "One-Hour Briefing", "Two-Hour Review"]], ["2040-03-01 11:00:00", ["All-Day Office Event", "Two-Hour Review"]], ["2040-03-01 13:00:00", ["All-Day Office Event"]]]} |
    Then every calendar action has its listed outcome

  Scenario: Total duration of each event (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": true, "end": "2040-03-02 00:00:00", "total": 1} | {"value": {"All-Day Office Event": "0:0:0:0:24:0:0", "One-Hour Briefing": "0:0:0:0:1:0:0", "Two-Hour Review": "0:0:0:0:2:0:0"}} |
    Then every calendar action has its listed outcome

  @observed-compatibility @disputed
  Scenario: Total duration of each event (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": false, "end": "2040-03-02 00:00:00", "total": 1} | {"value": {"All-Day Office Event": "+0:0:0:1:0:0:0", "One-Hour Briefing": "+0:0:0:0:1:0:0", "Two-Hour Review": "+0:0:0:0:13:0:0"}} |
    Then every calendar action has its listed outcome

  Scenario: Total duration of each combination (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": true, "end": "2040-03-02 00:00:00", "total": 2} | {"value": {"All-Day Office Event": "0:0:0:0:21:0:0", "All-Day Office Event+One-Hour Briefing": "0:0:0:0:1:0:0", "All-Day Office Event+Two-Hour Review": "0:0:0:0:2:0:0"}} |
    Then every calendar action has its listed outcome

  @observed-compatibility @disputed
  Scenario: Total duration of each combination (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": false, "end": "2040-03-02 00:00:00", "total": 2} | {"value": {"All-Day Office Event": "+0:0:0:0:11:0:0", "All-Day Office Event+One-Hour Briefing+Two-Hour Review": "+0:0:0:0:1:0:0", "All-Day Office Event+Two-Hour Review": "+0:0:0:0:12:0:0"}} |
    Then every calendar action has its listed outcome

  Scenario: An unsupported total selector (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": true, "end": "2040-03-02 00:00:00", "total": 3} | {"value": []} |
    Then every calendar action has its listed outcome

  Scenario: An unsupported total selector (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": false, "end": "2040-03-02 00:00:00", "total": 3} | {"value": null} |
    Then every calendar action has its listed outcome

  Scenario: Events at an instant, on a day and between reversed endpoints (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 10:30:00", "span": "instant", "changes": false} | {"value": [["2040-03-01 10:30:00", ["All-Day Office Event", "One-Hour Briefing"]]]} |
      | {"do": "events", "at": "2040-03-01 10:30:00", "span": "day", "changes": false} | {"value": [["2040-03-01 00:00:00", ["All-Day Office Event"]], ["2040-03-01 10:00:00", ["All-Day Office Event", "One-Hour Briefing"]], ["2040-03-01 11:00:00", ["All-Day Office Event"]], ["2040-03-01 13:00:00", ["All-Day Office Event", "Two-Hour Review"]], ["2040-03-01 15:00:00", ["All-Day Office Event"]]]} |
      | {"do": "events", "at": "2040-03-01 14:00:00", "span": "interval", "changes": false, "end": "2040-03-01 10:00:00"} | {"value": [["2040-03-01 10:00:00", ["All-Day Office Event", "One-Hour Briefing"]], ["2040-03-01 11:00:00", ["All-Day Office Event"]], ["2040-03-01 13:00:00", ["All-Day Office Event", "Two-Hour Review"]]]} |
    Then every calendar action has its listed outcome

  Scenario: Unparsable event dates (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "not a date", "span": "instant", "changes": false} | {"value": []} |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": false, "end": "not a date"} | {"value": []} |
    Then every calendar action has its listed outcome

  Scenario: Events with a year and month-day definitions (current-text)
    Given the calendar profile "current-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
      | 2040-03-05 | Whole Day |
      | Mar 6 ; Mar 8 | Partial Range |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": false, "end": "2040-03-31 23:59:59"} | {"value": [["2040-03-01 00:00:00", ["All-Day Office Event"]], ["2040-03-01 10:00:00", ["All-Day Office Event", "One-Hour Briefing"]], ["2040-03-01 11:00:00", ["All-Day Office Event"]], ["2040-03-01 13:00:00", ["All-Day Office Event", "Two-Hour Review"]], ["2040-03-01 15:00:00", ["All-Day Office Event"]], ["2040-03-02 00:00:00", []], ["2040-03-05 00:00:00", ["Whole Day"]], ["2040-03-06 00:00:00", ["Partial Range"]], ["2040-03-09 00:00:00", []]]} |
    Then every calendar action has its listed outcome

  @observed-compatibility @disputed
  Scenario: Events at an instant, on a day and between reversed endpoints (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 10:30:00", "span": "instant", "changes": false} | {"value": [["2040-03-01 10:30:00", ["All-Day Office Event", "One-Hour Briefing", "Two-Hour Review"]]]} |
      | {"do": "events", "at": "2040-03-01 10:30:00", "span": "day", "changes": false} | {"value": [["2040-03-01 00:00:00", ["All-Day Office Event", "Two-Hour Review"]], ["2040-03-01 10:00:00", ["All-Day Office Event", "One-Hour Briefing", "Two-Hour Review"]], ["2040-03-01 11:00:00", ["All-Day Office Event", "Two-Hour Review"]], ["2040-03-01 13:00:00", ["All-Day Office Event"]]]} |
      | {"do": "events", "at": "2040-03-01 14:00:00", "span": "interval", "changes": false, "end": "2040-03-01 10:00:00"} | {"value": [["2040-03-01 10:00:00", ["All-Day Office Event", "One-Hour Briefing", "Two-Hour Review"]], ["2040-03-01 11:00:00", ["All-Day Office Event", "Two-Hour Review"]], ["2040-03-01 13:00:00", ["All-Day Office Event"]]]} |
    Then every calendar action has its listed outcome

  Scenario: Unparsable event dates (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "not a date", "span": "instant", "changes": false} | {"value": null} |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": false, "end": "not a date"} | {"value": null} |
    Then every calendar action has its listed outcome

  @observed-compatibility @disputed
  Scenario: Events with a year and month-day definitions (legacy-text)
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
      | 2040-03-05 | Whole Day |
      | Mar 6 ; Mar 8 | Partial Range |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": false, "end": "2040-03-31 23:59:59"} | {"value": [["2040-03-01 00:00:00", ["All-Day Office Event", "Two-Hour Review"]], ["2040-03-01 10:00:00", ["All-Day Office Event", "One-Hour Briefing", "Two-Hour Review"]], ["2040-03-01 11:00:00", ["All-Day Office Event", "Two-Hour Review"]], ["2040-03-01 13:00:00", ["All-Day Office Event"]], ["2040-03-02 00:00:00", []], ["2040-03-05 00:00:00", ["Whole Day"]], ["2040-03-06 00:00:00", ["Partial Range"]], ["2040-03-09 00:00:00", []]]} |
    Then every calendar action has its listed outcome

  Scenario: Date ranges, recurrences with a length and rejected definitions
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | 2040-03-20 ; 2040-03-22 | Three Days |
      | Mar 1 ; 2040-03-03 | Mixed Dates |
      | 2040-03-01 ; Mar 3 | Mixed Reverse |
      | Mar 1 at 10:00 ; 2040-03-01 at 11:00 | Mixed Times |
      | 1*3:0:16:9:0:0 ; 1:00:00 | Recurring With Length |
      | 1*4:0:2:9:0:0***2040-01-01*2040-12-31 ; 2:00:00 | Bounded With Length |
      | 1*4:0:3:9:0:0***2040-01-01*2040-12-31 | Bounded Recurrence |
      | 1*3:0:17:9:0:0 ; nonsense | Bad Length |
      | whenever ; whatever | Bad Pair |
      | 2040-03-25 at 08:00 ; 2040-03-25 at 08:30 | Dated Times |
      | Mar 26 ; Mar 26 | Same Day |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": false, "end": "2040-04-30 23:59:59"} | {"value": [["2040-03-16 09:00:00", "2040-03-16 09:59:59", "Recurring With Length"], ["2040-03-20 00:00:00", "2040-03-22 23:59:59", "Three Days"], ["2040-03-25 08:00:00", "2040-03-25 08:30:00", "Dated Times"], ["2040-03-26 00:00:00", "2040-03-26 23:59:59", "Same Day"], ["2040-04-02 09:00:00", "2040-04-02 10:59:59", "Bounded With Length"], [null, "2040-04-03 09:59:59", "Bounded Recurrence"]]} |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": true, "end": "2040-03-31 23:59:59"} | {"value": [[null, ["Bounded Recurrence"]]]} |
    Then every calendar action has its listed outcome

  Scenario: Two events with the same start and end are ordered by name
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | 2040-03-01 10:00 | Zulu |
      | 2040-03-01 10:00 | Alpha |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 10:00:00", "span": "instant", "changes": false} | {"value": [["2040-03-01 10:00:00", "2040-03-01 10:59:59", "Alpha"], ["2040-03-01 10:00:00", "2040-03-01 10:59:59", "Zulu"]]} |
      | {"do": "events", "at": "2040-03-01 10:00:00", "span": "instant", "changes": true} | {"value": [["2040-03-01 10:00:00", ["Alpha", "Zulu"]]]} |
    Then every calendar action has its listed outcome

  Scenario: A repeated request gives the same events
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | Mar 1 | All-Day Office Event |
      | 2040-03-01 10:00 | One-Hour Briefing |
      | 2040-03-01 13:00 ; 2 hours | Two-Hour Review |
      | 2040-03-05 | Whole Day |
      | Mar 6 ; Mar 8 | Partial Range |
      | 2040-03-08 09:00 ; 2040-03-08 10:00 | Timed Range |
      | 1*3:0:12:9:0:0 | Recurring Standup |
      | Mar 13 at 14:00 | Yearly Call |
      | 2040-03-14 at 14:00 ; 1:30:00 | Long Call |
      | Mar 15 at 08:00 ; Mar 15 at 09:30 | Yearly Window |
      | Mar 16 14:00 ; 1:30:00 | Yearly Delta |
      | 2040-03-19 at 09:00 | Dated Instant |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 10:00:00", "span": "instant", "changes": false} | {"value": [["2040-03-01 00:00:00", "2040-03-01 23:59:59", "All-Day Office Event"], ["2040-03-01 10:00:00", "2040-03-01 10:59:59", "One-Hour Briefing"]]} |
      | {"do": "events", "at": "2040-03-01 10:00:00", "span": "instant", "changes": false} | {"value": [["2040-03-01 00:00:00", "2040-03-01 23:59:59", "All-Day Office Event"], ["2040-03-01 10:00:00", "2040-03-01 10:59:59", "One-Hour Briefing"]]} |
    Then every calendar action has its listed outcome

  Scenario: Legacy event definition shapes over a month
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | 2040-03-01 ; 2040-03-03 | Dated Span |
      | Mar 5 2040 10:00 ; Mar 5 2040 12:00 | Timed Span |
      | Mar 7 2040 ; + 2 days | Span By Length |
      | Mar 10 ; Mar 11 | Yearly Span |
      | 1*3:0:13:0:0:0 | Recurring Day |
      | 1*3:0:14:9:0:0 | Recurring Hour |
      | 1*3:0:15:9:0:0 ; + 3 hours | Recurring Span |
      | 2040-03-18 ; nonsense | Bad End |
      | nonsense ; 2040-03-18 | Bad Start |
      | whenever | Bad Single |
      | a ; b ; c | Too Many |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": false, "end": "2040-04-01 00:00:00"} | {"value": [["2040-03-01 00:00:00", ["Dated Span"]], ["2040-03-02 10:20:30", ["Dated Span", "Span By Length"]], ["2040-03-04 00:00:00", ["Span By Length"]], ["2040-03-05 10:00:00", ["Span By Length", "Timed Span"]], ["2040-03-05 12:00:00", ["Span By Length"]], ["2040-03-07 00:00:00", []], ["2040-03-10 00:00:00", ["Yearly Span"]], ["2040-03-12 00:00:00", []]]} |
    Then every calendar action has its listed outcome

  Scenario: Legacy event definition shapes over reversed endpoints
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | 2040-03-01 ; 2040-03-03 | Dated Span |
      | Mar 5 2040 10:00 ; Mar 5 2040 12:00 | Timed Span |
      | Mar 7 2040 ; + 2 days | Span By Length |
      | Mar 10 ; Mar 11 | Yearly Span |
      | 1*3:0:13:0:0:0 | Recurring Day |
      | 1*3:0:14:9:0:0 | Recurring Hour |
      | 1*3:0:15:9:0:0 ; + 3 hours | Recurring Span |
      | 2040-03-18 ; nonsense | Bad End |
      | nonsense ; 2040-03-18 | Bad Start |
      | whenever | Bad Single |
      | a ; b ; c | Too Many |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-16 00:00:00", "span": "interval", "changes": false, "end": "2040-03-01 00:00:00"} | {"value": [["2040-03-01 00:00:00", ["Dated Span"]], ["2040-03-02 10:20:30", ["Dated Span", "Span By Length"]], ["2040-03-04 00:00:00", ["Span By Length"]], ["2040-03-05 10:00:00", ["Span By Length", "Timed Span"]], ["2040-03-05 12:00:00", ["Span By Length"]], ["2040-03-07 00:00:00", []], ["2040-03-10 00:00:00", ["Yearly Span"]], ["2040-03-12 00:00:00", []]]} |
    Then every calendar action has its listed outcome

  Scenario: Legacy event definition shapes over one day
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | 2040-03-01 ; 2040-03-03 | Dated Span |
      | Mar 5 2040 10:00 ; Mar 5 2040 12:00 | Timed Span |
      | Mar 7 2040 ; + 2 days | Span By Length |
      | Mar 10 ; Mar 11 | Yearly Span |
      | 1*3:0:13:0:0:0 | Recurring Day |
      | 1*3:0:14:9:0:0 | Recurring Hour |
      | 1*3:0:15:9:0:0 ; + 3 hours | Recurring Span |
      | 2040-03-18 ; nonsense | Bad End |
      | nonsense ; 2040-03-18 | Bad Start |
      | whenever | Bad Single |
      | a ; b ; c | Too Many |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-02 00:00:00", "span": "day", "changes": false} | {"value": [["2040-03-02 00:00:00", ["Dated Span"]], ["2040-03-02 10:20:30", ["Dated Span", "Span By Length"]]]} |
    Then every calendar action has its listed outcome

  Scenario: Legacy event definition shapes over a narrow window
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | 2040-03-01 ; 2040-03-03 | Dated Span |
      | Mar 5 2040 10:00 ; Mar 5 2040 12:00 | Timed Span |
      | Mar 7 2040 ; + 2 days | Span By Length |
      | Mar 10 ; Mar 11 | Yearly Span |
      | 1*3:0:13:0:0:0 | Recurring Day |
      | 1*3:0:14:9:0:0 | Recurring Hour |
      | 1*3:0:15:9:0:0 ; + 3 hours | Recurring Span |
      | 2040-03-18 ; nonsense | Bad End |
      | nonsense ; 2040-03-18 | Bad Start |
      | whenever | Bad Single |
      | a ; b ; c | Too Many |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-05 10:30:00", "span": "interval", "changes": false, "end": "2040-03-05 11:00:00"} | {"value": [["2040-03-05 10:30:00", ["Span By Length", "Timed Span"]]]} |
    Then every calendar action has its listed outcome

  Scenario: Definitions with an unusable part are left out
    Given the calendar profile "current-value"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | 2040-03-18 ; nonsense | Bad End |
      | Mar 19 2040 at 10:00 ; nonsense | Bad Length Too |
      | Mar 5 ; Mar 6 | Yearless Span |
      | a ; b ; c | Too Many |
      | whenever | Bad Single |
      | 2040-03-21 | Dated Single |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": false, "end": "2040-03-31 23:59:59"} | {"value": [["2040-03-05 00:00:00", "2040-03-06 23:59:59", "Yearless Span"], ["2040-03-21 00:00:00", "2040-03-21 23:59:59", "Dated Single"]]} |
    Then every calendar action has its listed outcome

  Scenario: Legacy recurrence spellings and unusable lengths
    Given the calendar profile "legacy-text"
    And these holidays:
      | definition | name |
    And these events:
      | definition | name |
      | 1*3:0:15:9:0:0 ; nonsense | Recurring Bad Length |
      | 2040-03-01 ; whenever | Good Then Bad |
      | *2040:3:0:16:9:0:0 | Starred Recurrence |
      | 2040:3:0:17:9:0:0* | Trailing Star |
      | 2040-03-20 | Dated Single |
    When I perform these calendar actions:
      | action | outcome |
      | {"do": "events", "at": "2040-03-01 00:00:00", "span": "interval", "changes": false, "end": "2040-03-31 23:59:59"} | {"value": [["2040-03-20 00:00:00", ["Dated Single"]], ["2040-03-21 00:00:00", []]]} |
    Then every calendar action has its listed outcome
