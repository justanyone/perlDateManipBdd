@zone-names @perl-binding @excluded-from-portable-handoff
Feature: Discover the current zone from ordered methods (Perl carriers)
  Each method list is tried in order. "@dir" is a private directory that holds
  the files a scenario writes.

  Background:
    Given a fresh timezone service with named-zone data version tzdata2026c
    And zone-name matching ignores letter case

  Scenario: An incomplete or unknown method list is refused: main
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["main"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  @windows
  Scenario: Windows registry time zone key
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | registry | [{"SYSTEM": {"CurrentControlSet": {"Control": {"TimeZoneInformation": {"TimeZoneKeyName": "Asia/Tokyo<NUL>junk"}}}}}] | {"kind": "applied"} |
      | discovery methods | ["registry"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Asia/Tokyo"} |
    Then every zone-name request has its listed outcome

  @windows
  Scenario: Windows registry standard name
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | registry | [{"SYSTEM": {"CurrentControlSet": {"Control": {"TimeZoneInformation": {"StandardName": "Europe/Paris", "TimeZoneKeyName": ""}}}}}] | {"kind": "applied"} |
      | discovery methods | ["registry"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
    Then every zone-name request has its listed outcome

  @windows
  Scenario: Windows registry localized name on current systems
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | registry | [{"SOFTWARE": {"Microsoft": {"Windows NT": {"CurrentVersion": {"Time Zones": {"Romance Standard Time": {"Std": "x"}, "Tokyo Standard Time": {"Std": "Ortszeit"}}}}}}, "SYSTEM": {"CurrentControlSet": {"Control": {"TimeZoneInformation": {"StandardName": "Ortszeit", "TimeZoneKeyName": "Unknown Key"}}}}}] | {"kind": "applied"} |
      | discovery methods | ["registry"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Asia/Tokyo"} |
    Then every zone-name request has its listed outcome

  @windows
  Scenario: Windows registry localized name on older systems
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | registry | [{"SOFTWARE": {"Microsoft": {"Windows": {"CurrentVersion": {"Time Zones": {"Romance Standard Time": {"Std": "x"}, "Tokyo Standard Time": {"Std": "Ortszeit"}}}}}}, "SYSTEM": {"CurrentControlSet": {"Control": {"TimeZoneInformation": {"StandardName": "Ortszeit", "TimeZoneKeyName": "Unknown Key"}}}}}] | {"kind": "applied"} |
      | discovery methods | ["registry"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Asia/Tokyo"} |
    Then every zone-name request has its listed outcome

  @windows
  Scenario: Windows registry localized name matching no entry
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | registry | [{"SOFTWARE": {"Microsoft": {"Windows NT": {"CurrentVersion": {"Time Zones": {"Romance Standard Time": {"Std": "x"}, "Tokyo Standard Time": {"Std": "Ortszeit"}}}}}}, "SYSTEM": {"CurrentControlSet": {"Control": {"TimeZoneInformation": {"StandardName": "Sonstige", "TimeZoneKeyName": "Unknown Key"}}}}}] | {"kind": "applied"} |
      | discovery methods | ["registry", "env", "zone", "BDDZONE"] | {"kind": "applied"} |
      | set environment | ["BDDZONE", "Europe/Paris"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
    Then every zone-name request has its listed outcome

  @windows
  Scenario: Windows registry without a zone table
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | registry | [{"SYSTEM": {"CurrentControlSet": {"Control": {"TimeZoneInformation": {"StandardName": "Ortszeit"}}}}}] | {"kind": "applied"} |
      | discovery methods | ["registry", "env", "zone", "BDDZONE"] | {"kind": "applied"} |
      | set environment | ["BDDZONE", "Europe/Paris"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
    Then every zone-name request has its listed outcome

  Scenario: Diagnostics do not change the discovered zone
    Given discovery diagnostics are switched on
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set environment | ["BDDZONE", "Europe/Paris"] | {"kind": "applied"} |
      | set environment | ["BDDOFF", "3600"] | {"kind": "applied"} |
      | write file | ["timezone", "# none"] | {"kind": "applied"} |
      | write file | ["zoneinfo/Asia/Tokyo", "t"] | {"kind": "applied"} |
      | write file | ["localtime", "x"] | {"kind": "applied"} |
      | discovery methods | ["env", "zone", "BDD_UNSET", "file", "@dir/absent", "file", "@dir/timezone", "tzdata", "@dir/localtime", "@dir/zoneinfo", "command", "true", "cmdfield", "true", "0", "env", "offset", "BDDOFF"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Etc/GMT"} |
    Then every zone-name request has its listed outcome

  Scenario: Diagnostics with successful methods
    Given discovery diagnostics are switched on
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | write file | ["timezone", "Asia/Tokyo"] | {"kind": "applied"} |
      | discovery methods | ["file", "@dir/timezone"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Asia/Tokyo"} |
      | discovery methods | ["command", "echo Europe/Paris"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
      | discovery methods | ["cmdfield", "echo Europe/Paris", "0"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
      | discovery methods | ["gmtoff"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Etc/GMT"} |
      | set environment | ["BDDZONE", "Europe/Paris"] | {"kind": "applied"} |
      | discovery methods | ["env", "zone", "BDDZONE"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
      | write file | ["zoneinfo/Asia/Tokyo", "t"] | {"kind": "applied"} |
      | link file | ["localtime", "zoneinfo/Asia/Tokyo"] | {"kind": "applied"} |
      | discovery methods | ["tzdata", "@dir/localtime", "@dir/zoneinfo"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Asia/Tokyo"} |
    Then every zone-name request has its listed outcome

  @windows
  Scenario: Diagnostics with a registry result
    Given discovery diagnostics are switched on
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | registry | [{"SYSTEM": {"CurrentControlSet": {"Control": {"TimeZoneInformation": {"StandardName": "Asia/Tokyo"}}}}}] | {"kind": "applied"} |
      | discovery methods | ["registry"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Asia/Tokyo"} |
    Then every zone-name request has its listed outcome

  @windows
  Scenario: Diagnostics with an empty registry and an incomplete list
    Given discovery diagnostics are switched on
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | registry | [{"SYSTEM": {"CurrentControlSet": {"Control": {"TimeZoneInformation": {}}}}}] | {"kind": "applied"} |
      | discovery methods | ["registry", "env", "zone"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: Diagnostics refuse the list: bogus
    Given discovery diagnostics are switched on
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["bogus"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: Diagnostics refuse the list: env kind X
    Given discovery diagnostics are switched on
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["env", "kind", "X"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: Diagnostics refuse the list: file
    Given discovery diagnostics are switched on
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["file"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: Diagnostics refuse the list: tzdata
    Given discovery diagnostics are switched on
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["tzdata"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: Diagnostics refuse the list: command
    Given discovery diagnostics are switched on
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["command"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: Diagnostics refuse the list: cmdfield
    Given discovery diagnostics are switched on
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["cmdfield"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: Diagnostics refuse the list: main
    Given discovery diagnostics are switched on
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["main"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: Diagnostics refuse the list: env
    Given discovery diagnostics are switched on
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["env"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  @program
  Scenario: A program variable names the zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set program variable | ["BDD_ZONE_VAR", "Asia/Tokyo"] | {"kind": "applied"} |
      | discovery methods | ["main", "BDD_ZONE_VAR"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Asia/Tokyo"} |
    Then every zone-name request has its listed outcome

  @program
  Scenario: An unset program variable is skipped
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["main", "BDD_NO_VAR", "env", "zone", "BDDZONE"] | {"kind": "applied"} |
      | set environment | ["BDDZONE", "Europe/Paris"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
    Then every zone-name request has its listed outcome

  @program
  Scenario: Diagnostics with program variables
    Given discovery diagnostics are switched on
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set program variable | ["BDD_ZONE_VAR", "Asia/Tokyo"] | {"kind": "applied"} |
      | discovery methods | ["main", "BDD_NO_VAR", "main", "BDD_ZONE_VAR"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Asia/Tokyo"} |
    Then every zone-name request has its listed outcome

  @windows
  Scenario: A registry that cannot be opened is skipped
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | registry | [null] | {"kind": "applied"} |
      | discovery methods | ["registry", "env", "zone", "BDDZONE"] | {"kind": "applied"} |
      | set environment | ["BDDZONE", "Europe/Paris"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
    Then every zone-name request has its listed outcome
