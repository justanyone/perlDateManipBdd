@gaps-current @perl-only
Feature: Perl warnings and exceptions at unexercised edges

  Scenario: GAP-PL-001 an argument that is a code reference
    Given the one-call functions
    Then "functions" answers "parse" with [{"raw": "code"}] as ""

  Scenario: GAP-PL-002 reading an unknown setting warns
    Then "root" answers "setting" with ["nonexistent"] as ""
    And a Perl warning contains "invalid config variable: nonexistent"

  Scenario: GAP-PL-003 periods of an unknown zone warn and give nothing
    Then "root" answers "year-periods" with ["Nowhere/City", 2041] as []
    And a Perl warning contains "[periods] Invalid zone"

  Scenario: GAP-PL-004 a period of an unknown zone warns
    Then "root" answers "period-at" with [[2041, 1, 1, 0, 0, 0], "Nowhere/City"] as null
    And a Perl warning contains "[date_period] Invalid zone"

  Scenario: GAP-PL-005 a fixed clock on a skipped local time warns
    When "root" does "configure" with ["setdate", "2041-03-10-02:30:00,America/New_York"]
    Then "root" answers "error" as ""
    And a Perl warning contains "invalid zone in SetDate"

  Scenario: GAP-PL-006 an event definition with a bare month name warns
    Given the definitions ["*Events", "Mar = WholeMonth"]
    And a date "a"
    When "a" does "parse" with ["2041-03-10"]
    Then "a" answers "events" as []
    And a Perl warning contains "invalid event definition"

  Scenario: GAP-PL-007 reading universal time after a rejected year-limit parse raises
    Given a date "d"
    Then "d" answers "parse" with ["0001-01-01 00:00 Asia/Tokyo"] as 1
    And Perl raises on "d" "value" with ["gmt"] a message containing "as an ARRAY reference"

  Scenario: GAP-PL-008 a zone given to replace as an offset raises
    Given a date "d"
    When "d" does "parse" with ["2041-01-02 03:04:05"]
    Then Perl raises on "d" "replace" with ["zone", "+13:33"] a message containing "__zone"

  Scenario: GAP-PL-009 a monthly range counted from both ends with a weekday filter warns
    Given a recurrence "r"
    When "r" does "frequency" with ["0:1*0:30--1:0:0:0"]
    And "r" does "base" with ["2041-01-10"]
    And "r" does "modifiers" with ["ibd"]
    Then "r" answers "occurrences" with ["2041-03-02", "2041-03-03", 1] as []
    And a Perl warning contains "uninitialized value"

  Scenario: GAP-PL-010 event listing with arguments it does not know
    Given a date "a"
    When "a" does "parse" with ["2041-01-02"]
    Then "a" answers "events" with [1, 2, 3] as [[]]
    And a Perl warning contains "[list_events] unknown argument list"

  Scenario: GAP-PL-011 event listing on a value with no date
    Given a date "a"
    Then "a" answers "events" as [null]
    And a Perl warning contains "must contain a valid date"

  Scenario: GAP-PL-012 an unknown conversion flag for event totals warns
    Given the one-call functions
    Then "functions" answers "event-list" with ["2041-01-01", "2041-01-31", 3] as []
    And a Perl warning contains "Invalid flag 3"
