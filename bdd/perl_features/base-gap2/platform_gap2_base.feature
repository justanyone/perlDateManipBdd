@base-gap2 @perl
Feature: Platform, process and installation conditions behind the public calls

  Scenario Outline: base gap2 perl the system zone on the <platform> platform
    When the session does "platform" with ["<platform>"]
    And the session does "environment" with ["TZ", null]
    And the session does "environment" with ["<variable>", "America/Chicago"]
    Then the session answers "current-zone" as "America/Chicago"

    Examples:
      | platform    | variable          |
      | windows     | TZ                |
      | classic-mac | TZ                |
      | vms         | SYS$TIMEZONE_NAME |

  Scenario: base gap2 perl zone discovery while summer time is in force
    When the session does "environment" with ["TZ", "XXX0YYY,0/0,J365/25"]
    And the session does "environment" with ["ZZ", "America/New_York"]
    And the session does "discovery-methods" with ["env", "zone", "ZZ"]
    Then the session answers "rediscover-zone" as "America/New_York"

  # Suspected bug: discovery from the offset to universal time never yields a
  # zone, so GMT is used whatever the offset is.
  @suspected-bug
  Scenario Outline: base gap2 perl offset discovery when local time is on <side>
    When the session does "clock" with [<instant>]
    And the session does "environment" with ["TZ", "<zone>"]
    And the session does "discovery-methods" with ["gmtoff"]
    Then the session answers "rediscover-zone" as "Etc/GMT"
    And a Perl warning of the session contains "unable to determine Time Zone"

    Examples:
      | side                  | instant    | zone   |
      | the next month        | 1709247600 | XXX-14 |
      | the previous month    | 1709254800 | XXX12  |

  Scenario: base gap2 perl a time zone data search without a local time file
    When the session does "discovery-methods" with ["tzdata", "@dir/none", "@dir/none2", "gmtoff"]
    Then the session answers "rediscover-zone" as "Etc/GMT"

  Scenario: base gap2 perl a warning raised as an exception during the zone data search escapes
    When the session does "write-file" with ["localtime", "abc"]
    And the session does "write-file" with ["zoneinfo/Etc/UTC", "xyz"]
    And the session does "restrict-file" with ["zoneinfo/Etc/UTC"]
    And the session does "discovery-methods" with ["tzdata", "@dir/localtime", "@dir/zoneinfo"]
    And the session does "warnings-are-fatal"
    Then Perl raises on "rediscover-zone" a message containing "uninitialized value"

  Scenario: base gap2 perl a language whose data cannot be loaded raises
    Then Perl raises on "unloadable-language" with ["french"] a message containing "failed to load Date::Manip::Lang::french"

  Scenario: base gap2 perl an unopenable settings file is reported
    When the session does "config-file-without-handles" with ["DateFormat = Other"]
    Then the session answers "read-setting" with ["dateformat"] as "US"
    And a Perl warning of the session contains "unable to open file"

  Scenario: base gap2 perl a forced date inside a spring gap with zone zero is rejected
    When the session does "environment" with ["TZ", "America/New_York"]
    And the session does "setting" with ["ForceDate", "2024-03-10-02:30:00,0"]
    Then the session answers "current-zone" as "America/New_York"
    And a Perl warning of the session contains "invalid date: SetDate"

  Scenario: base gap2 perl a system clock past year 9999 cannot be converted
    When the session does "current-zone"
    And the session does "clock" with [316000000000]
    And the session does "setting" with ["SetDate", "zone,America/New_York"]
    Then the session answers "current-zone" as "Etc/UTC"
    And a Perl warning of the session contains "invalid SetDate date/offset values"

  Scenario: base gap2 perl the one call zone name after the current time is reset
    When the session does "one-call-settings" with ["SetDate=now"]
    Then the session answers "one-call-zone" as "etc/utc"

  Scenario: base gap2 perl discovery methods cannot be replaced in taint mode
    When a program in taint mode replaces the zone discovery methods
    Then the program prints "0 same" and warns "not allowed when taint checking on"
