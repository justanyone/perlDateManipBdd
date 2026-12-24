@gaps-current @portable
Feature: Pattern parsing at the edges

  Scenario: GAP-FMT-001 twelve-hour morning time
    Given a date "d"
    Then "d" answers "parse-format" with ["%I:%M %p", "09:15 AM"] as 0
    And "d" answers "value" as "2040-02-28 09:15:00"

  Scenario: GAP-FMT-002 twelve in the morning
    Given a date "d"
    Then "d" answers "parse-format" with ["%I:%M %p", "12:00 AM"] as 0
    And "d" answers "value" as "2040-02-28 00:00:00"

  Scenario: GAP-FMT-003 year with day of year
    Given a date "d"
    Then "d" answers "parse-format" with ["%Y %j", "2041 032"] as 0
    And "d" answers "value" as "2041-02-01 00:00:00"

  Scenario: GAP-FMT-004 ISO week year with week and weekday name
    Given a date "d"
    Then "d" answers "parse-format" with ["%G %W %a", "2041 02 Mon"] as 0
    And "d" answers "value" as "2041-01-07 00:00:00"

  Scenario: GAP-FMT-005 ISO week year with week and a later weekday name
    Given a date "d"
    Then "d" answers "parse-format" with ["%G %W %a", "2041 02 Wed"] as 1
    And the error of "d" is "[parse_format] Day of week invalid"

  Scenario: GAP-FMT-006 ISO week year with week and weekday number
    Given a date "d"
    Then "d" answers "parse-format" with ["%G %W %w", "2041 02 3"] as 1
    And the error of "d" is "[parse_format] Day of week invalid"

  Scenario: GAP-FMT-007 week year given twice
    Given a date "d"
    Then "d" answers "parse-format" with ["%G %W %G", "2041 02 2041"] as "Year specified multiple times"
    And the error of "d" is ""

  Scenario: GAP-FMT-008 week number given twice
    Given a date "d"
    Then "d" answers "parse-format" with ["%G %W %W", "2041 02 02"] as "Month specified multiple times"
    And the error of "d" is ""

  Scenario: GAP-FMT-009 plain week year given twice
    Given a date "d"
    Then "d" answers "parse-format" with ["%L %U %L", "2041 02 2041"] as "Year specified multiple times"
    And the error of "d" is ""

  Scenario: GAP-FMT-010 plain week number given twice
    Given a date "d"
    Then "d" answers "parse-format" with ["%L %U %U", "2041 02 02"] as "Month specified multiple times"
    And the error of "d" is ""

  Scenario: GAP-FMT-011 epoch seconds with an offset
    Given a date "d"
    Then "d" answers "parse-format" with ["%s %z", "0 -0500"] as 0
    And "d" answers "value" as "1969-12-31 19:00:00"

  Scenario: GAP-FMT-012 GMT epoch seconds with a zone abbreviation field
    Given a date "d"
    Then "d" answers "parse-format" with ["%o %Z", "0 EST"] as 0
    And "d" answers "value" as "1970-01-01 00:00:00"

  Scenario: GAP-FMT-013 epoch seconds with a zone name
    Given a date "d"
    Then "d" answers "parse-format" with ["%s %Z", "0 America/Chicago"] as "Invalid zone"
    And the error of "d" is ""

  Scenario: GAP-FMT-014 a local time that the zone skips
    Given a date "d"
    Then "d" answers "parse-format" with ["%Y-%m-%d %H:%M %Z", "2041-03-10 02:30 America/New_York"] as 0
    And "d" answers "value" as "2041-03-10 02:30:00"

  Scenario: GAP-FMT-015 epoch seconds with a zone abbreviation in brackets
    Given a date "d"
    Then "d" answers "parse-format" with ["%s %Z", "0 (CST)"] as 1
    And the error of "d" is ""

