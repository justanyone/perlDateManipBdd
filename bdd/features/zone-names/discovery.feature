@zone-names
Feature: Discover the current zone from ordered methods
  Each method list is tried in order. "@dir" is a private directory that holds
  the files a scenario writes.

  Background:
    Given a fresh timezone service with named-zone data version tzdata2026c
    And zone-name matching ignores letter case

  Scenario: The configured zone is reported without rediscovery
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | current zone | [] | {"kind": "current zone", "value": "Etc/UTC"} |
      | current zone | [1] | {"kind": "current zone", "value": "Etc/UTC"} |
    Then every zone-name request has its listed outcome

  Scenario: Environment variable naming a zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set environment | ["BDDZONE", "Asia/Kathmandu"] | {"kind": "applied"} |
      | discovery methods | ["env", "zone", "BDDZONE"] | {"kind": "applied"} |
      | current zone | [] | {"kind": "current zone", "value": "Etc/UTC"} |
      | current zone | [1] | {"kind": "current zone", "value": "Asia/Kathmandu"} |
      | current zone | [] | {"kind": "current zone", "value": "Asia/Kathmandu"} |
    Then every zone-name request has its listed outcome

  @observed-compatibility @disputed
  Scenario: Environment variable giving seconds east of UTC
    # Suspected defect: an offset result never selects a zone.
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set environment | ["BDDOFF", "20700"] | {"kind": "applied"} |
      | discovery methods | ["env", "offset", "BDDOFF"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Etc/GMT"} |
      | set environment | ["BDDOFF", "-12600"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Etc/GMT"} |
    Then every zone-name request has its listed outcome

  Scenario: An absent variable falls through to the next method
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["env", "zone", "BDD_UNSET", "env", "zone", "BDDZONE"] | {"kind": "applied"} |
      | set environment | ["BDDZONE", "EDT"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "America/New_York"} |
      | set environment | ["BDDZONE", ":Europe/Paris"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
    Then every zone-name request has its listed outcome

  @observed-compatibility @disputed
  Scenario: A variable holding an offset text
    # Suspected defect: an offset result never selects a zone.
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set environment | ["BDDZONE", "+05:45"] | {"kind": "applied"} |
      | discovery methods | ["env", "zone", "BDDZONE"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Etc/GMT"} |
    Then every zone-name request has its listed outcome

  Scenario: An unusable result leaves the universal zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set environment | ["BDDZONE", "No/Such_Zone"] | {"kind": "applied"} |
      | discovery methods | ["env", "zone", "BDDZONE"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Etc/GMT"} |
    Then every zone-name request has its listed outcome

  Scenario: No methods leaves the universal zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | [] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Etc/GMT"} |
    Then every zone-name request has its listed outcome

  Scenario: Zone name read from a one-line file
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | write file | ["timezone", "# comment", "", "  'Asia/Kathmandu'  "] | {"kind": "applied"} |
      | discovery methods | ["file", "@dir/timezone"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Asia/Kathmandu"} |
    Then every zone-name request has its listed outcome

  Scenario: Zone name with a blank instead of an underscore
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | write file | ["timezone", "America/New York"] | {"kind": "applied"} |
      | discovery methods | ["file", "@dir/timezone"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "America/New_York"} |
    Then every zone-name request has its listed outcome

  Scenario: Assignment line with a quoted zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | write file | ["clock", "UTC=true", "ZONE='Europe/Paris' # main"] | {"kind": "applied"} |
      | discovery methods | ["file", "@dir/clock"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
    Then every zone-name request has its listed outcome

  Scenario: Assignment line with a bare zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | write file | ["clock", "first", "TZ=Asia/Tokyo"] | {"kind": "applied"} |
      | discovery methods | ["file", "@dir/clock"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Asia/Tokyo"} |
    Then every zone-name request has its listed outcome

  Scenario: Assignment line with trailing words
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | write file | ["clock", "first", "TIMEZONE = Asia/Tokyo extra words"] | {"kind": "applied"} |
      | discovery methods | ["file", "@dir/clock"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Asia/Tokyo"} |
    Then every zone-name request has its listed outcome

  Scenario: Empty assignment gives no zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | write file | ["clock", "first", "TZ="] | {"kind": "applied"} |
      | discovery methods | ["file", "@dir/clock"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Etc/GMT"} |
    Then every zone-name request has its listed outcome

  Scenario: Empty quoted assignment gives no zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | write file | ["clock", "first", "TZ=''"] | {"kind": "applied"} |
      | discovery methods | ["file", "@dir/clock"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Etc/GMT"} |
    Then every zone-name request has its listed outcome

  Scenario: A missing file is skipped
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["file", "@dir/absent", "env", "zone", "BDDZONE"] | {"kind": "applied"} |
      | set environment | ["BDDZONE", "Europe/Paris"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
    Then every zone-name request has its listed outcome

  Scenario: A file holding only comments is skipped
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | write file | ["timezone", "# nothing"] | {"kind": "applied"} |
      | discovery methods | ["file", "@dir/timezone"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Etc/GMT"} |
    Then every zone-name request has its listed outcome

  Scenario: Command output names the zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["command", "echo Europe/Paris"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
    Then every zone-name request has its listed outcome

  Scenario: A command without output is skipped
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["command", "true", "command", "echo Asia/Tokyo"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Asia/Tokyo"} |
    Then every zone-name request has its listed outcome

  Scenario: A field of command output names the zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["cmdfield", "echo '  one two Asia/Tokyo  '", "2"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Asia/Tokyo"} |
    Then every zone-name request has its listed outcome

  @observed-compatibility @disputed
  Scenario: A missing command field is skipped
    # Suspected defect: a missing field ends discovery with the configured zone.
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["cmdfield", "echo one", "5", "cmdfield", "true", "0", "command", "echo Asia/Tokyo"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Etc/UTC"} |
    Then every zone-name request has its listed outcome

  @observed-compatibility @disputed
  Scenario: Offset of the process clock
    # Suspected defect: an offset result never selects a zone.
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set environment | ["TZ", "XXX-5:45"] | {"kind": "applied"} |
      | discovery methods | ["gmtoff"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Etc/GMT"} |
    Then every zone-name request has its listed outcome

  @observed-compatibility @disputed
  Scenario: Negative offset of the process clock
    # Suspected defect: an offset result never selects a zone.
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | set environment | ["TZ", "XXX+3:30"] | {"kind": "applied"} |
      | discovery methods | ["gmtoff"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Etc/GMT"} |
    Then every zone-name request has its listed outcome

  Scenario: Local zone file linked into a zone directory
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | write file | ["zoneinfo/Asia/Tokyo", "tokyo data"] | {"kind": "applied"} |
      | link file | ["localtime", "zoneinfo/Asia/Tokyo"] | {"kind": "applied"} |
      | discovery methods | ["tzdata", "@dir/localtime", "@dir/zoneinfo"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Asia/Tokyo"} |
    Then every zone-name request has its listed outcome

  Scenario: Local zone file copied from a zone directory
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | write file | ["zoneinfo/Europe/Paris", "paris data"] | {"kind": "applied"} |
      | write file | ["zoneinfo/Asia/Tokyo", "tokyo data!"] | {"kind": "applied"} |
      | write file | ["localtime", "paris data"] | {"kind": "applied"} |
      | discovery methods | ["tzdata", "@dir/localtime", "@dir/zoneinfo"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
    Then every zone-name request has its listed outcome

  Scenario: A link to a file that is not a zone name is skipped
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | write file | ["zoneinfo/Nowhere/Place", "data"] | {"kind": "applied"} |
      | link file | ["localtime", "zoneinfo/Nowhere/Place"] | {"kind": "applied"} |
      | discovery methods | ["tzdata", "@dir/localtime", "@dir/zoneinfo", "env", "zone", "BDDZONE"] | {"kind": "applied"} |
      | set environment | ["BDDZONE", "Europe/Paris"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
    Then every zone-name request has its listed outcome

  Scenario: A copy matching no zone file is skipped
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | write file | ["zoneinfo/Asia/Tokyo", "tokyo data"] | {"kind": "applied"} |
      | write file | ["localtime", "other"] | {"kind": "applied"} |
      | discovery methods | ["tzdata", "@dir/localtime", "@dir/zoneinfo", "env", "zone", "BDDZONE"] | {"kind": "applied"} |
      | set environment | ["BDDZONE", "Europe/Paris"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
    Then every zone-name request has its listed outcome

  Scenario: A missing local zone file is skipped
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["tzdata", "@dir/absent", "@dir", "env", "zone", "BDDZONE"] | {"kind": "applied"} |
      | set environment | ["BDDZONE", "Europe/Paris"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
    Then every zone-name request has its listed outcome

  Scenario: An incomplete or unknown method list is refused: bogus
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["bogus"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: An incomplete or unknown method list is refused: env
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["env"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: An incomplete or unknown method list is refused: env zone
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["env", "zone"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: An incomplete or unknown method list is refused: env kind X
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["env", "kind", "X"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: An incomplete or unknown method list is refused: file
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["file"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: An incomplete or unknown method list is refused: tzdata a
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["tzdata", "a"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: An incomplete or unknown method list is refused: command
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["command"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: An incomplete or unknown method list is refused: cmdfield true
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | discovery methods | ["cmdfield", "true"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": null} |
    Then every zone-name request has its listed outcome

  Scenario: An unreadable zone file is skipped
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | write file | ["timezone", "Asia/Tokyo"] | {"kind": "applied"} |
      | restrict file | ["timezone"] | {"kind": "applied"} |
      | discovery methods | ["file", "@dir/timezone", "env", "zone", "BDDZONE"] | {"kind": "applied"} |
      | set environment | ["BDDZONE", "Europe/Paris"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
    Then every zone-name request has its listed outcome

  @observed-compatibility
  Scenario: An unreadable local zone file is skipped
    When I execute these zone-name requests:
      | operation | typed arguments | outcome |
      | write file | ["zoneinfo/Asia/Tokyo", "tokyo data"] | {"kind": "applied"} |
      | write file | ["localtime", "tokyo data"] | {"kind": "applied"} |
      | restrict file | ["localtime"] | {"kind": "applied"} |
      | discovery methods | ["tzdata", "@dir/localtime", "@dir/zoneinfo", "env", "zone", "BDDZONE"] | {"kind": "applied"} |
      | set environment | ["BDDZONE", "Europe/Paris"] | {"kind": "applied"} |
      | current zone | [1] | {"kind": "current zone", "value": "Europe/Paris"} |
    Then every zone-name request has its listed outcome
