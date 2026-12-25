@dm-gap2 @legacy @perl
Feature: Legacy engine sessions and settings (second gap round)

  English profile, US numeric order, local zone GMT, fixed clock 2040-02-28 10:20:30
  (a Tuesday), work week Monday to Friday 09:00-17:00. Each row is its own session.

  Scenario Outline: DM gap2 sessions and settings: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | a personal file named after the first set-up | {"set": []} | [["configure", "PersonalCnf=nothing.cnf"], ["configure", "PersonalCnfPath={dir}"], ["parse", "2040-03-05"]] | ["configured", "configured", "2040030500:00:00"] |
      | a file name with an empty search path | {"bare": true, "set": ["IgnoreGlobalCnf=1", "PersonalCnf=x.cnf", "PersonalCnfPath=", "TZ=GMT"]} | [["parse", "2040-03-05"]] | ["2040030500:00:00"] |
      | formatting before any set-up | {"no_init": true, "env": {"TZ": "GMT"}} | [["format", "2040030510:20:30", "%Y-%m-%d"]] | ["2040-03-05"] |
      | an unknown stored date layout set later | {"set": []} | [["configure", "Internal=5"], ["parse", "2040-03-05"], ["format", "2040-03-05", "%Y"]] | [{"refused": true}, {"refused": true}, {"refused": true}] |
      | a search path with a missing directory | {"set": ["PersonalCnf=none.cnf", "PersonalCnfPath={dir}/absent:{dir}"]} | [["parse", "2040-03-05"]] | ["2040030500:00:00"] |
      | a home directory search path on a Windows name | {"system": "MSWin32", "set": ["PersonalCnf=x.cnf", "PersonalCnfPath=~"]} | [["parse", "2040-03-05"]] | ["2040030500:00:00"] |
      | no source gives a local zone (needs a host without /etc/timezone) | {"env": {"TZ": null}, "date_command": "exit 0", "bare": true, "set": ["IgnoreGlobalCnf=1", "PersonalCnf=", "PersonalCnfPath="]} | [["local-zone"]] | [{"refused": true}] |

  @observed-compatibility @suspected-bug
  Scenario Outline: DM gap2 sessions and settings (suspect): <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | an unknown stored date layout at set-up | {"set": ["Internal=5"]} | [["parse", "2040-03-05"]] | [{"refused": true}] |
