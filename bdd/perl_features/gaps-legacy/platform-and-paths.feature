@gaps-legacy @legacy @perl
Feature: Platform defaults and configuration file paths

  English profile, US numeric order, local zone GMT, fixed clock 2040-02-28 10:20:30
  (a Tuesday), work week Monday to Friday 09:00-17:00. Each row is its own session;
  the settings or surroundings column changes the profile for that row.

  Scenario Outline: Defaults chosen for the reported platform: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | Windows by system name | {"system": "MSWin32", "env": {"TZ": "GMT"}, "no_init": true} | [["settings", "PathSep", "PersonalCnf", "PersonalCnfPath"]] | [["PathSep=;", "PersonalCnf=Manip.cnf", "PersonalCnfPath=."]] |
      | Windows by environment | {"system": "linux", "env": {"TZ": "GMT", "OS": "Windows_NT"}, "no_init": true} | [["settings", "PathSep", "PersonalCnf", "PersonalCnfPath"]] | [["PathSep=;", "PersonalCnf=Manip.cnf", "PersonalCnfPath=."]] |
      | Cygwin | {"system": "cygwin", "env": {"TZ": "GMT"}, "no_init": true} | [["settings", "PathSep", "PersonalCnf", "PersonalCnfPath"]] | [["PathSep=:", "PersonalCnf=.DateManip.cnf", "PersonalCnfPath=.:~"]] |
      | Netware | {"system": "NetWare", "env": {"TZ": "GMT"}, "no_init": true} | [["settings", "PathSep", "PersonalCnf", "PersonalCnfPath"]] | [["PathSep=;", "PersonalCnf=Manip.cnf", "PersonalCnfPath=."]] |
      | classic Mac | {"system": "MacOS", "env": {"TZ": "GMT"}, "no_init": true} | [["settings", "PathSep", "PersonalCnf", "PersonalCnfPath"]] | [["PathSep=:", "PersonalCnf=Manip.cnf", "PersonalCnfPath=."]] |
      | MPE | {"system": "MPE/iX", "env": {"TZ": "GMT"}, "no_init": true} | [["settings", "PathSep", "PersonalCnf", "PersonalCnfPath"]] | [["PathSep=:", "PersonalCnf=Manip.cnf", "PersonalCnfPath=."]] |
      | OS2 | {"system": "os2", "env": {"TZ": "GMT"}, "no_init": true} | [["settings", "PathSep", "PersonalCnf", "PersonalCnfPath"]] | [["PathSep=:", "PersonalCnf=Manip.cnf", "PersonalCnfPath=."]] |
      | VMS | {"system": "VMS", "env": {"TZ": "GMT"}, "no_init": true} | [["settings", "PathSep", "PersonalCnf", "PersonalCnfPath"]] | [["PathSep=,", "PersonalCnf=Manip.cnf", "PersonalCnfPath=/sys$login"]] |
      | AIX | {"system": "aix", "env": {"TZ": "GMT"}, "no_init": true} | [["settings", "PathSep", "PersonalCnf", "PersonalCnfPath"]] | [["PathSep=:", "PersonalCnf=.DateManip.cnf", "PersonalCnfPath=.:~"]] |
      | Linux | {"system": "linux", "env": {"TZ": "GMT"}, "no_init": true} | [["settings", "PathSep", "PersonalCnf", "PersonalCnfPath"]] | [["PathSep=:", "PersonalCnf=.DateManip.cnf", "PersonalCnfPath=.:~"]] |

  Scenario Outline: A home-relative configuration file: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | the HOME variable does not move the home directory | {"files": {"user.cnf": "FirstDay = 4\\n"}, "env": {"HOME": "{dir}"}, "bare": true, "set": ["ForceDate=2040-02-28-10:20:30", "TZ=GMT", "PersonalCnf=user.cnf", "PersonalCnfPath=~"]} | [["settings", "FirstDay"]] | [["FirstDay=1"]] |
      | unknown user in the search path | {"files": {"user.cnf": "FirstDay = 4\\n"}, "env": {}, "bare": true, "set": ["ForceDate=2040-02-28-10:20:30", "TZ=GMT", "PersonalCnf=user.cnf", "PersonalCnfPath=~nosuchuser_zz:{dir}"]} | [["settings", "FirstDay"]] | [["FirstDay=4"]] |
      | home of the running user holds nothing | {"files": {}, "env": {}, "bare": true, "set": ["ForceDate=2040-02-28-10:20:30", "TZ=GMT", "PersonalCnf=nothing_here_zz.cnf", "PersonalCnfPath=~"]} | [["settings", "FirstDay"]] | [["FirstDay=1"]] |
      | home of a named user holds nothing | {"files": {}, "env": {}, "bare": true, "set": ["ForceDate=2040-02-28-10:20:30", "TZ=GMT", "PersonalCnf=nothing_here_zz.cnf", "PersonalCnfPath=~root"]} | [["settings", "FirstDay"]] | [["FirstDay=1"]] |
      | site file under an unknown user | {"files": {}, "env": {}, "bare": true, "set": ["ForceDate=2040-02-28-10:20:30", "TZ=GMT", "PersonalCnf=", "GlobalCnf=~nosuchuser_zz/site.cnf"]} | [["settings", "FirstDay"]] | [["FirstDay=1"]] |
      | site file under tilde ignores the HOME variable | {"files": {"site.cnf": "FirstDay = 2\\n"}, "env": {"HOME": "{dir}"}, "bare": true, "set": ["ForceDate=2040-02-28-10:20:30", "TZ=GMT", "PersonalCnf=", "GlobalCnf=~/site.cnf"]} | [["settings", "FirstDay"]] | [["FirstDay=1"]] |
      | path with doubled and trailing separators | {"files": {"sub/user.cnf": "FirstDay = 6\\n"}, "env": {}, "bare": true, "set": ["ForceDate=2040-02-28-10:20:30", "TZ=GMT", "PersonalCnf=user.cnf", "PersonalCnfPath={dir}//sub/.:{dir}/missing/"]} | [["settings", "FirstDay"]] | [["FirstDay=6"]] |
      | personal file named again is read again | {"files": {"one.cnf": "FirstDay = 2\\n", "two.cnf": "FirstDay = 5\\n"}, "env": {}, "bare": true, "set": ["ForceDate=2040-02-28-10:20:30", "TZ=GMT", "PersonalCnf=one.cnf", "PersonalCnfPath={dir}"]} | [["settings", "FirstDay"], ["configure", "PersonalCnf=two.cnf"], ["settings", "FirstDay"]] | [["FirstDay=2"], "configured", ["FirstDay=5"]] |

  Scenario Outline: Paths that are only a dot or a slash: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | root directory in the search path | {"files": {}, "env": {}, "bare": true, "set": ["ForceDate=2040-02-28-10:20:30", "TZ=GMT", "PersonalCnf=nothing_here_zz.cnf", "PersonalCnfPath=/"]} | [["settings", "FirstDay"]] | [["FirstDay=1"]] |
      | current directory in the search path | {"files": {}, "env": {}, "bare": true, "set": ["ForceDate=2040-02-28-10:20:30", "TZ=GMT", "PersonalCnf=nothing_here_zz.cnf", "PersonalCnfPath=./"]} | [["settings", "FirstDay"]] | [["FirstDay=1"]] |
      | home relative path on a platform without accounts | {"system": "MSWin32", "files": {}, "env": {"TZ": "GMT"}, "bare": true, "set": ["TZ=GMT", "PathSep=:", "PersonalCnf=user.cnf", "PersonalCnfPath=~"]} | [["settings", "FirstDay"]] | [["FirstDay=1"]] |
      | home of a named user on the VMS platform | {"system": "VMS", "files": {}, "env": {"TZ": "GMT"}, "bare": true, "set": ["TZ=GMT", "PathSep=:", "PersonalCnf=user.cnf", "PersonalCnfPath=~root"]} | [["settings", "FirstDay"]] | [{"refused": true}] |
