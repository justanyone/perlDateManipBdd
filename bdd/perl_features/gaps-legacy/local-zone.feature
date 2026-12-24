@gaps-legacy @legacy @perl
Feature: Where the legacy engine takes its local zone from

  English profile, US numeric order, local zone GMT, fixed clock 2040-02-28 10:20:30
  (a Tuesday), work week Monday to Friday 09:00-17:00. Each row is its own session;
  the settings or surroundings column changes the profile for that row.

  Scenario Outline: Zone given by a setting: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | short offset with colon | {"set": ["TZ=+05:30"]} | [["local-zone"], ["format", "2040-03-05 12:00", "%Z %z"]] | ["+0530", "+0530 +0530"] |
      | short offset | {"set": ["TZ=-07"]} | [["local-zone"], ["format", "2040-03-05 12:00", "%Z %z"]] | ["-0700", "-0700 -0700"] |
      | colon prefix | {"set": ["TZ=:EST"]} | [["local-zone"], ["format", "2040-03-05 12:00", "%Z %z"]] | ["EST", "EST -0500"] |
      | region name | {"set": ["TZ=US/Eastern"]} | [["local-zone"], ["format", "2040-03-05 12:00", "%Z %z"]] | ["EST", "EST -0500"] |
      | standard and daylight pair | {"set": ["TZ=EST5EDT"]} | [["local-zone"], ["format", "2040-03-05 12:00", "%Z %z"]] | ["EST", "EST -0500"] |
      | pair with signs | {"set": ["TZ=CET-1CEST-2"]} | [["local-zone"], ["format", "2040-03-05 12:00", "%Z %z"]] | ["CET", "CET +0100"] |
      | lower case name | {"set": ["TZ=cet"]} | [["local-zone"], ["format", "2040-03-05 12:00", "%Z %z"]] | ["CET", "CET +0100"] |

  Scenario Outline: Zone found when no setting is given: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | environment variable | {"env": {"TZ": "PST"}, "bare": true, "set": ["IgnoreGlobalCnf=1", "PersonalCnf=", "PersonalCnfPath=", "ForceDate=2040-02-28-10:20:30"]} | local-zone | [] | "PST" |
      | program variable | {"env": {"TZ": null}, "date_command": "exit 1", "main_tz": "JST", "bare": true, "set": ["IgnoreGlobalCnf=1", "PersonalCnf=", "PersonalCnfPath=", "ForceDate=2040-02-28-10:20:30"]} | local-zone | [] | "JST" |
      | date command name | {"env": {"TZ": null}, "date_command": "case \\"$1\\" in +%Z) echo MST;; +%z) echo -0700;; esac", "bare": true, "set": ["IgnoreGlobalCnf=1", "PersonalCnf=", "PersonalCnfPath=", "ForceDate=2040-02-28-10:20:30"]} | local-zone | [] | "MST" |
      | date command offset only | {"env": {"TZ": null}, "date_command": "case \\"$1\\" in +%Z) echo nowhere;; +%z) echo +0245;; esac", "bare": true, "set": ["IgnoreGlobalCnf=1", "PersonalCnf=", "PersonalCnfPath=", "ForceDate=2040-02-28-10:20:30"]} | local-zone | [] | "+0245" |
      | unknown pair is passed over | {"env": {"TZ": "QQQ5RRR"}, "date_command": "echo EET", "bare": true, "set": ["IgnoreGlobalCnf=1", "PersonalCnf=", "PersonalCnfPath=", "ForceDate=2040-02-28-10:20:30"]} | local-zone | [] | "EET" |
      | VMS rule name | {"env": {"TZ": null, "SYS$TIMEZONE_RULE": "AST"}, "date_command": "exit 1", "bare": true, "set": ["IgnoreGlobalCnf=1", "PersonalCnf=", "PersonalCnfPath=", "ForceDate=2040-02-28-10:20:30"]} | local-zone | [] | "AST" |
      | VMS zone name | {"env": {"TZ": null, "SYS$TIMEZONE_NAME": "HST"}, "date_command": "exit 1", "bare": true, "set": ["IgnoreGlobalCnf=1", "PersonalCnf=", "PersonalCnfPath=", "ForceDate=2040-02-28-10:20:30"]} | local-zone | [] | "HST" |
      | VMS vendor variable | {"env": {"TZ": null, "UCX$TZ": "NST"}, "date_command": "exit 1", "bare": true, "set": ["IgnoreGlobalCnf=1", "PersonalCnf=", "PersonalCnfPath=", "ForceDate=2040-02-28-10:20:30"]} | local-zone | [] | "NST" |
      | VMS network variable | {"env": {"TZ": null, "TCPIP$TZ": "BST"}, "date_command": "exit 1", "bare": true, "set": ["IgnoreGlobalCnf=1", "PersonalCnf=", "PersonalCnfPath=", "ForceDate=2040-02-28-10:20:30"]} | local-zone | [] | "BST" |

  Scenario Outline: Zone taken from a pair while summer time is in force, one call: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | permanent summer rule | {"env": {"TZ": "EST5EDT"}, "date_command": "exit 1", "bare": true, "set": ["IgnoreGlobalCnf=1", "PersonalCnf=", "PersonalCnfPath=", "ForceDate=2040-02-28-10:20:30"]} | local-zone | [] | "EST" |

  Scenario Outline: Zone taken from a pair while summer time is in force, several calls: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | pair given by setting under a summer rule | {"set": ["TZ=EST5EDT"], "env": {"TZ": "XST-10XDT,0/0,J365/25"}} | [["local-zone"]] | ["EDT"] |
      | VMS platform zone name | {"system": "VMS", "env": {"TZ": null, "SYS$TIMEZONE_NAME": "HST"}, "bare": true, "set": ["IgnoreGlobalCnf=1", "PersonalCnf=", "PersonalCnfPath=", "PathSep=:"]} | [["local-zone"]] | ["HST"] |
