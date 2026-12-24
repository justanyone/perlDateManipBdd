@gaps-current @portable
Feature: Far-future zone rules and zone lookups

  Scenario: GAP-ZON-001 a change on a weekday on or before a day in 2100
    Then "root" answers "year-periods" with ["Asia/Gaza", 2100] as ["2100-03-27 03:00:00 +03:00:00 EEST", "2100-10-30 01:00:00 +02:00:00 EET"]

  Scenario: GAP-ZON-002 changes set in standard time in 2100
    Then "root" answers "year-periods" with ["Australia/Sydney", 2100] as ["2100-04-04 02:00:00 +10:00:00 AEST", "2100-10-03 03:00:00 +11:00:00 AEDT"]

  Scenario: GAP-ZON-003 a western zone with changes set in standard time in 2100
    Then "root" answers "year-periods" with ["America/Havana", 2100] as ["2100-03-14 01:00:00 -04:00:00 CDT", "2100-11-07 00:00:00 -05:00:00 CST"]

  Scenario: GAP-ZON-004 a last-weekday change in standard time in 2100
    Then "root" answers "year-periods" with ["Pacific/Auckland", 2100] as ["2100-04-04 02:00:00 +12:00:00 NZST", "2100-09-26 03:00:00 +13:00:00 NZDT"]

  Scenario: GAP-ZON-005 changes set in universal time in 2100
    Then "root" answers "year-periods" with ["Europe/Dublin", 2100] as ["2100-03-28 02:00:00 +01:00:00 IST", "2100-10-31 01:00:00 +00:00:00 GMT"]

  Scenario: GAP-ZON-006 periods of a span that crosses the last listed year
    Then "root" answers "year-periods" with ["Europe/London", 2036, 2038] as ["2036-03-30 02:00:00 +01:00:00 BST", "2036-10-26 01:00:00 +00:00:00 GMT", "2037-03-29 02:00:00 +01:00:00 BST", "2037-10-25 01:00:00 +00:00:00 GMT", "2038-03-28 02:00:00 +01:00:00 BST", "2038-10-31 01:00:00 +00:00:00 GMT"]

  Scenario: GAP-ZON-007 two dates given to one lookup
    Then "root" answers "zone-lookup" with ["2041-01-01", "2041-01-02"] as null

  Scenario: GAP-ZON-008 a lookup with two daylight words
    Then "root" answers "zone-lookup" with ["std", "dst"] as null

  Scenario: GAP-ZON-009 an abbreviation alone
    Then "root" answers "zone-lookup" with ["EST"] as "America/Panama"

  Scenario: GAP-ZON-010 an abbreviation restricted to standard time
    Then "root" answers "zone-lookup" with ["cet", "std"] as "Europe/Brussels"

  Scenario: GAP-ZON-011 the period of a summer wall time
    Then "root" answers "period-at" with [[2041, 7, 1, 12, 0, 0], "America/Chicago", 1] as "-05:00:00 CDT"

  Scenario: GAP-ZON-012 an abbreviation used as the zone of the fixed clock
    Given a date "d"
    When "root" does "configure" with ["setdate", "now,CEST"]
    Then "d" answers "parse" with ["now"] as 0
    Then "d" answers "value" as "2040-02-28 10:20:30"

  Scenario: GAP-ZON-013 a fixed clock on a skipped local time
    Given a date "d"
    When "root" does "configure" with ["setdate", "2041-03-10-02:30:00,America/New_York"]
    Then "d" answers "parse" with ["now"] as 0
    Then "d" answers "value" as "2040-02-28 10:20:30"

  Scenario: GAP-ZON-014 finding the system zone through a command that cannot start
    Then "root" answers "zone-methods" with ["command", "/nonexistent/command"] as "Etc/GMT"

  Scenario: GAP-ZON-015 finding the system zone in a data folder that does not exist
    Then "root" answers "zone-methods" with ["tzdata", "/nonexistent/localtime", "/nonexistent/zoneinfo"] as "Etc/GMT"

  Scenario: GAP-ZON-016 a change on a weekday on or before a day, found in an earlier week
    Then "root" answers "year-periods" with ["Asia/Gaza", 2099] as ["2099-03-28 03:00:00 +03:00:00 EEST", "2099-10-24 01:00:00 +02:00:00 EET"]

  Scenario: GAP-ZON-017 two full date texts given to one lookup
    Then "root" answers "zone-lookup" with ["2041010100:00:00", "2041010200:00:00"] as null

  Scenario: GAP-ZON-018 a fixed clock given without a zone
    Given a date "d"
    When "root" does "configure" with ["setdate", "2041-01-02-03:04:05"]
    Then "d" answers "parse" with ["now"] as 0
    And "d" answers "value" as "2041-01-02 03:04:05"

