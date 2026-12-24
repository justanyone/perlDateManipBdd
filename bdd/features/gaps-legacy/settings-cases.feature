@gaps-legacy @legacy @portable
Feature: Settings that change what the legacy engine reads and writes

  English profile, US numeric order, local zone GMT, fixed clock 2040-02-28 10:20:30
  (a Tuesday), work week Monday to Friday 09:00-17:00. Each row is its own session;
  the settings or surroundings column changes the profile for that row.

  Scenario Outline: Century chosen for a two-digit year: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | current century | ["YYtoYYYY=c"] | [["parse", "03/05/05"], ["parse", "03/05/99"]] | ["0505030500:00:00", "9999030500:00:00"] |
      | fixed century | ["YYtoYYYY=c18"] | [["parse", "03/05/05"], ["parse", "03/05/99"]] | ["1805030500:00:00", "1899030500:00:00"] |
      | window starting at a year | ["YYtoYYYY=c1950"] | [["parse", "03/05/49"], ["parse", "03/05/50"]] | ["2049030500:00:00", "1950030500:00:00"] |
      | window of years before now | ["YYtoYYYY=20"] | [["parse", "03/05/19"], ["parse", "03/05/21"]] | ["2119030500:00:00", "2021030500:00:00"] |
      | window entirely ahead | ["YYtoYYYY=0"] | [["parse", "03/05/39"], ["parse", "03/05/40"]] | ["2139030500:00:00", "2040030500:00:00"] |
      | window entirely behind | ["YYtoYYYY=99"] | [["parse", "03/05/40"], ["parse", "03/05/41"]] | ["2040030500:00:00", "1941030500:00:00"] |

  Scenario Outline: Stored date layout: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | layout 0 | ["Internal=0"] | [["parse", "March 5 2040 14:06:07"], ["calculate", "March 5 2040", "+1 day"], ["format", "March 5 2040", "%q"]] | ["2040030514:06:07", "2040030600:00:00", "20400305000000"] |
      | layout 1 | ["Internal=1"] | [["parse", "March 5 2040 14:06:07"], ["calculate", "March 5 2040", "+1 day"], ["format", "March 5 2040", "%q"]] | ["20400305140607", "20400306000000", "20400305000000"] |
      | layout 2 | ["Internal=2"] | [["parse", "March 5 2040 14:06:07"], ["calculate", "March 5 2040", "+1 day"], ["format", "March 5 2040", "%q"]] | ["2040-03-05 14:06:07", "2040-03-06 00:00:00", "20400305000000"] |
      | unknown layout | ["Internal=9"] | [["parse", "March 5 2040"]] | [{"refused": true}] |

  Scenario Outline: Signed delta layout: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | all parts signed | ["DeltaSigns=1"] | [["duration", "-2 days"], ["duration", "0:0:0:0:0:0:0"], ["duration", "1 year -2 days"]] | ["-0:-0:-0:-2:-0:-0:-0", "+0:+0:+0:+0:+0:+0:+0", "+1:+0:-0:-2:-0:-0:-0"] |

  Scenario Outline: Settings the engine refuses: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | FirstDay=8 | ["FirstDay=8"] | [["parse", "March 5 2040"]] | [{"refused": true}] |
      | WorkWeekBeg=0 | ["WorkWeekBeg=0"] | [["parse", "March 5 2040"]] | [{"refused": true}] |
      | WorkWeekEnd=9 | ["WorkWeekEnd=9"] | [["parse", "March 5 2040"]] | [{"refused": true}] |
      | WorkWeekEnd=1 | ["WorkWeekEnd=1"] | [["parse", "March 5 2040"]] | [{"refused": true}] |
      | WorkDayBeg=99:00 | ["WorkDayBeg=99:00"] | [["parse", "March 5 2040"]] | [{"refused": true}] |
      | WorkDayEnd=nine | ["WorkDayEnd=nine"] | [["parse", "March 5 2040"]] | [{"refused": true}] |
      | Language=Klingon | ["Language=Klingon"] | [["parse", "March 5 2040"]] | [{"refused": true}] |
      | NoSuchSetting=1 | ["NoSuchSetting=1"] | [["parse", "March 5 2040"]] | [{"refused": true}] |

  Scenario Outline: Settings read back after a change: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | work day and week | [] | [["configure", "WorkDayBeg=7:30", "WorkDayEnd=18:00"], ["settings", "WorkDayBeg", "WorkDayEnd", "Language"]] | ["configured", ["Language=English", "WorkDayBeg=07:30", "WorkDayEnd=18:00"]] |
      | path separator | [] | [["configure", "PathSep=;"], ["settings", "PathSep"]] | ["configured", ["PathSep=;"]] |
      | spaces around the setting | [] | [["configure", "  FirstDay = 7  "], ["settings", "FirstDay"]] | ["configured", ["FirstDay=7"]] |

  Scenario Outline: Version text: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | engine version | [] | version | [] | "5.66" |

  Scenario Outline: Settings that are empty, late or not of the name=value form, several calls: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | empty global file name | ["GlobalCnf="] | [["settings", "FirstDay"]] | [["FirstDay=1"]] |
      | personal file path given after the first read | [] | [["configure", "PersonalCnf=none.cnf", "PersonalCnfPath={dir}"], ["settings", "FirstDay"]] | ["configured", ["FirstDay=1"]] |
      | unsupported internal form | ["Internal=2"] | [["parse", "2040-03-05"]] | ["2040-03-05 00:00:00"] |
      | unsupported internal form in arithmetic | ["Internal=2"] | [["calculate", "2040030500:00:00", "+1 day"]] | ["2040-03-06 00:00:00"] |

  Scenario Outline: Settings that are empty, late or not of the name=value form, one call: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | word without an equals sign | [] | configure | ["nonsense"] | {"refused": true} |
