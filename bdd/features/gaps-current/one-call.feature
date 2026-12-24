@gaps-current @portable
Feature: One-call functions on unusual input

  Scenario: GAP-ONE-001 parsing with no argument
    Given the one-call functions
    Then "functions" answers "parse" as ""

  Scenario: GAP-ONE-002 parsing text with no argument
    Given the one-call functions
    Then "functions" answers "parse-text" as ""

  Scenario: GAP-ONE-003 formatting with no argument
    Given the one-call functions
    Then "functions" answers "format" as null

  Scenario: GAP-ONE-004 difference with an unreadable first value
    Given the one-call functions
    Then "functions" answers "difference" with ["junk", "1 day"] as ""

  Scenario: GAP-ONE-005 difference with an unreadable second value
    Given the one-call functions
    Then "functions" answers "difference" with ["2041-01-02", "junk"] as ""

  Scenario: GAP-ONE-006 difference with a surplus argument
    Given the one-call functions
    Then "functions" answers "difference" with ["2041-01-02", "1 day", {"nothing": true}, {"nothing": true}, 7] as ""

  Scenario: GAP-ONE-007 difference of a duration and a date
    Given the one-call functions
    Then "functions" answers "difference" with ["1 day", "2041-01-02", {"nothing": true}, 0] as ""

  Scenario: GAP-ONE-008 duration fields printed as whole and fractional totals
    Given the one-call functions
    Then "functions" answers "duration-format" with ["0:0:1:2:3:4:5", "approx", 2, "%yt %Mt %dh %yd"] as ["0.02 0.30 9.00 0.02"]

  Scenario: GAP-ONE-009 converting from an unknown zone
    Given the one-call functions
    Then "functions" answers "change-zone" with ["2041-01-02 10:00", "Nowhere/City", "Europe/London"] as ""

  Scenario: GAP-ONE-010 converting to an unknown zone
    Given the one-call functions
    Then "functions" answers "change-zone" with ["2041-01-02 10:00", "Europe/London", "Nowhere/City"] as ""

  Scenario: GAP-ONE-011 converting a skipped local time
    Given the one-call functions
    Then "functions" answers "change-zone" with ["2041-03-10 02:30", "America/New_York", "Europe/London"] as ""

  Scenario: GAP-ONE-012 comparing two day texts
    Given the one-call functions
    Then "functions" answers "compare" with ["2041-01-01", "2041-01-02"] as -1

  Scenario: GAP-ONE-013 a recurrence with listed values and no range
    Given the one-call functions
    Then "functions" answers "recurrence" with ["*2041:1,2:0:1:0:0:0"] as "*2041:1,2:0:1:0:0:0****"

  Scenario: GAP-ONE-014 a recurrence with an unreadable end
    Given the one-call functions
    Then "functions" answers "recurrence" with ["*2041:1:0:1:0:0:0", "", "", "", "junk"] as ""

  Scenario: GAP-ONE-015 event totals by name
    Given the one-call functions
    And the definitions ["*Events", "2041-01-05 = Dated", "2041-01-10 = Other"]
    Then "functions" answers "event-list" with ["2041-01-01", "2041-01-31", 1] as {"Dated": "0:0:0:0:24:0:0", "Other": "0:0:0:0:24:0:0"}

  Scenario: GAP-ONE-016 event totals by combination
    Given the one-call functions
    And the definitions ["*Events", "2041-01-05 = Dated", "2041-01-10 = Other"]
    Then "functions" answers "event-list" with ["2041-01-01", "2041-01-31", 2] as {"": "0:0:0:0:672:0:0", "Dated": "0:0:0:0:24:0:0", "Other": "0:0:0:0:24:0:0"}

  Scenario: GAP-ONE-017 event totals with an unknown kind
    Given the one-call functions
    And the definitions ["*Events", "2041-01-05 = Dated", "2041-01-10 = Other"]
    Then "functions" answers "event-list" with ["2041-01-01", "2041-01-31", 3] as []

  Scenario: GAP-ONE-018 event list with an unreadable first date
    Given the one-call functions
    And the definitions ["*Events", "2041-01-05 = Dated", "2041-01-10 = Other"]
    Then "functions" answers "event-list" with ["junk"] as []

  Scenario: GAP-ONE-019 event list with an unreadable second date
    Given the one-call functions
    And the definitions ["*Events", "2041-01-05 = Dated", "2041-01-10 = Other"]
    Then "functions" answers "event-list" with ["2041-01-01", "junk"] as []

  Scenario: GAP-ONE-020 event list of one day
    Given the one-call functions
    And the definitions ["*Events", "2041-01-05 = Dated", "2041-01-10 = Other"]
    Then "functions" answers "event-list" with ["2041-01-05", 0] as ["2041-01-05 00:00:00", ["Dated"]]
