@gaps-legacy @legacy @perl
Feature: Trace lines, printed complaints and argument shapes

  English profile, US numeric order, local zone GMT, fixed clock 2040-02-28 10:20:30
  (a Tuesday), work week Monday to Friday 09:00-17:00. Each row is its own session;
  the settings or surroundings column changes the profile for that row.

  Scenario Outline: Argument shapes of the parsing calls: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | word list consumes a prefix | [] | parse-words | [["March", "5", "2040", "leftover"]] | ["2040030500:00:00", ["leftover"]] |
      | word list with nothing readable | [] | parse-words | [["junk", "words"]] | ["", ["junk", "words"]] |
      | reference to text | [] | parse-text-ref | ["March 5 2040"] | "2040030500:00:00" |
      | reference to stored text | [] | parse-text-ref | ["2040030500:00:00"] | "2040030500:00:00" |
      | duration words consume a prefix | [] | duration-words | [["2", "days", "leftover"]] | ["+0:0:0:2:0:0:0", ["leftover"]] |
      | duration reference to text | [] | duration-text-ref | ["2 days"] | "+0:0:0:2:0:0:0" |

  Scenario Outline: Printed complaint about arguments: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made with printed lines collected
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | two dates | [] | [["parse", "today", "tomorrow"]] | {"answers": [""], "printed": ["ERROR:  Invalid number of arguments to ParseDate."]} |
      | wrong reference for a date | [] | [["parse-bad-ref"]] | {"answers": [""], "printed": ["ERROR:  Invalid arguments to ParseDate."]} |
      | two durations | [] | [["duration", "1 day", "2 days"]] | {"answers": [""], "printed": ["ERROR:  Invalid number of arguments to ParseDateDelta."]} |
      | wrong reference for a duration | [] | [["parse-code-ref"]] | {"answers": [""], "printed": ["ERROR:  Invalid arguments to ParseDateDelta."]} |

  Scenario Outline: Trace lines written while a call runs: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made with printed lines collected
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | version | [] | [["configure", "Debug=trace"], ["version"]] | {"answers": ["configured", "5.66"], "printed": ["DEBUG: DateManipVersion"]} |
      | parse | [] | [["configure", "Debug=trace"], ["parse", "today"]] | {"answers": ["configured", "2040022810:20:30"], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_Init", "DEBUG: Date_LeapYear", "DEBUG: ParseDate", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _Date_Split", "DEBUG: _Delta_Normalize"]} |
      | duration | [] | [["configure", "Debug=trace"], ["duration", "2 days"]] | {"answers": ["configured", "+0:0:0:2:0:0:0"], "printed": ["DEBUG: ParseDateDelta", "DEBUG: _Delta_Normalize", "DEBUG: _Delta_Split"]} |
      | compare | [] | [["configure", "Debug=trace"], ["compare", "2040-01-01", "2040-01-02"]] | {"answers": ["configured", -1], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_LeapYear", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _Date_DateCheck", "DEBUG: _Date_Join", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Delta_Normalize"]} |
      | calculate | [] | [["configure", "Debug=trace"], ["calculate", "2040-01-01", "+1 day"]] | {"answers": ["configured", "2040010200:00:00"], "printed": ["DEBUG: DateCalc", "DEBUG: Date_ConvTZ", "DEBUG: Date_LeapYear", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _DateCalc_DateDelta", "DEBUG: _Date_DateCheck", "DEBUG: _Date_Join", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Delta_Normalize", "DEBUG: _Delta_Split"]} |
      | format | [] | [["configure", "Debug=trace"], ["format", "2040-01-01", "%s %E %U %j"]] | {"answers": ["configured", "2208988800 1st 01 001"], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_DayOfWeek", "DEBUG: Date_DayOfYear", "DEBUG: Date_DaySuffix", "DEBUG: Date_DaysSince1BC", "DEBUG: Date_LeapYear", "DEBUG: Date_SecsSince1970", "DEBUG: Date_SecsSince1970GMT", "DEBUG: Date_WeekOfYear", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: UnixDate", "DEBUG: _Date_DateCheck", "DEBUG: _Date_Join", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Delta_Normalize"]} |
      | duration format | [] | [["configure", "Debug=trace"], ["duration-format", "2 days", 0, "%dv"]] | {"answers": ["configured", "2"], "printed": ["DEBUG: Delta_Format", "DEBUG: ParseDateDelta", "DEBUG: _Delta_Normalize", "DEBUG: _Delta_Split"]} |
      | recurrence | [] | [["configure", "Debug=trace"], ["recurrence", "0:0:1*3:0:0:0", "2041-01-01", "2041-01-01", "2041-01-15"]] | {"answers": ["configured", ["2041010200:00:00", "2041010900:00:00"]], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_DayOfWeek", "DEBUG: Date_DayOfYear", "DEBUG: Date_DaysSince1BC", "DEBUG: Date_GetNext", "DEBUG: Date_LeapYear", "DEBUG: Date_SetDateField", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: ParseRecur", "DEBUG: _DateCalc_DateDelta", "DEBUG: _Date_DateCheck", "DEBUG: _Date_Join", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Delta_Normalize", "DEBUG: _Delta_Split", "DEBUG: _Recur_Split"]} |
      | previous | [] | [["configure", "Debug=trace"], ["previous", "2040-03-07", "friday"]] | {"answers": ["configured", "2040030200:00:00"], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_DayOfWeek", "DEBUG: Date_DayOfYear", "DEBUG: Date_DaysSince1BC", "DEBUG: Date_GetPrev", "DEBUG: Date_LeapYear", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _DateCalc_DateDelta", "DEBUG: _Date_DateCheck", "DEBUG: _Date_Join", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Delta_Normalize", "DEBUG: _Delta_Split"]} |
      | next | [] | [["configure", "Debug=trace"], ["next", "2040-03-07", "friday"]] | {"answers": ["configured", "2040030900:00:00"], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_DayOfWeek", "DEBUG: Date_DayOfYear", "DEBUG: Date_DaysSince1BC", "DEBUG: Date_GetNext", "DEBUG: Date_LeapYear", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _DateCalc_DateDelta", "DEBUG: _Date_DateCheck", "DEBUG: _Date_Join", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Delta_Normalize", "DEBUG: _Delta_Split"]} |
      | holiday | [] | [["configure", "Debug=trace"], ["holiday", "2040-03-07"]] | {"answers": ["configured", null], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_IsHoliday", "DEBUG: Date_LeapYear", "DEBUG: Date_SetTime", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _CheckTime", "DEBUG: _Date_DateCheck", "DEBUG: _Date_Join", "DEBUG: _Date_ParseTime", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Date_UpdateHolidays", "DEBUG: _Delta_Normalize"]} |
      | events | [] | [["configure", "Debug=trace"], ["events", "2040-03-07"]] | {"answers": ["configured", []], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_LeapYear", "DEBUG: Events_List", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _DateCalc_DateDelta", "DEBUG: _Date_DateCheck", "DEBUG: _Date_Join", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Delta_Normalize", "DEBUG: _Delta_Split", "DEBUG: _Events_Calc", "DEBUG: _Events_ParseRaw"]} |
      | set time | [] | [["configure", "Debug=trace"], ["set-time", "2040-03-07", 1]] | {"answers": ["configured", "2040030701:00:00"], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_LeapYear", "DEBUG: Date_SetTime", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _CheckTime", "DEBUG: _Date_DateCheck", "DEBUG: _Date_Join", "DEBUG: _Date_ParseTime", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Delta_Normalize"]} |
      | set field | [] | [["configure", "Debug=trace"], ["set-field", "2040-03-07", "d", 1]] | {"answers": ["configured", "2040030100:00:00"], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_LeapYear", "DEBUG: Date_SetDateField", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _Date_DateCheck", "DEBUG: _Date_Join", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Delta_Normalize"]} |
      | days in month | [] | [["configure", "Debug=trace"], ["days-in-month", 2, 2040]] | {"answers": ["configured", 29], "printed": ["DEBUG: Date_DaysInMonth", "DEBUG: Date_LeapYear"]} |
      | weekday | [] | [["configure", "Debug=trace"], ["weekday", 3, 5, 2040]] | {"answers": ["configured", 1], "printed": ["DEBUG: Date_DayOfWeek", "DEBUG: Date_DayOfYear", "DEBUG: Date_DaysSince1BC", "DEBUG: Date_LeapYear"]} |
      | seconds | [] | [["configure", "Debug=trace"], ["epoch-local", 3, 5, 2040, 0, 0, 0]] | {"answers": ["configured", 2214518400], "printed": ["DEBUG: Date_DayOfYear", "DEBUG: Date_DaysSince1BC", "DEBUG: Date_LeapYear", "DEBUG: Date_SecsSince1970"]} |
      | universal seconds | [] | [["configure", "Debug=trace"], ["epoch-utc", 3, 5, 2040, 0, 0, 0]] | {"answers": ["configured", 2214518400], "printed": ["DEBUG: Date_DayOfYear", "DEBUG: Date_DaysSince1BC", "DEBUG: Date_LeapYear", "DEBUG: Date_SecsSince1970", "DEBUG: Date_SecsSince1970GMT"]} |
      | day count | [] | [["configure", "Debug=trace"], ["day-count", 3, 5, 2040]] | {"answers": ["configured", 745160], "printed": ["DEBUG: Date_DayOfYear", "DEBUG: Date_DaysSince1BC", "DEBUG: Date_LeapYear"]} |
      | day of year | [] | [["configure", "Debug=trace"], ["day-of-year", 3, 5, 2040]] | {"answers": ["configured", 65], "printed": ["DEBUG: Date_DayOfYear", "DEBUG: Date_LeapYear"]} |
      | year length | [] | [["configure", "Debug=trace"], ["days-in-year", 2040]] | {"answers": ["configured", 366], "printed": ["DEBUG: Date_DaysInYear", "DEBUG: Date_LeapYear"]} |
      | week | [] | [["configure", "Debug=trace"], ["week", 3, 5, 2040, 1]] | {"answers": ["configured", 10], "printed": ["DEBUG: Date_DayOfWeek", "DEBUG: Date_DayOfYear", "DEBUG: Date_DaysSince1BC", "DEBUG: Date_LeapYear", "DEBUG: Date_WeekOfYear"]} |
      | leap year | [] | [["configure", "Debug=trace"], ["leap-year", 2040]] | {"answers": ["configured", 1], "printed": ["DEBUG: Date_LeapYear"]} |
      | suffix | [] | [["configure", "Debug=trace"], ["suffix", 2]] | {"answers": ["configured", "2nd"], "printed": ["DEBUG: Date_DaySuffix"]} |
      | convert | [] | [["configure", "Debug=trace"], ["convert-zone", "2040030500:00:00", "GMT", "EST"]] | {"answers": ["configured", "2040030419:00:00"], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_LeapYear", "DEBUG: _Date_Join", "DEBUG: _Date_Split"]} |
      | zone | [] | [["configure", "Debug=trace"], ["local-zone"]] | {"answers": ["configured", "GMT"], "printed": ["DEBUG: Date_TimeZone"]} |
      | work day | [] | [["configure", "Debug=trace"], ["workday", "2040-03-05"]] | {"answers": ["configured", 1], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_DayOfWeek", "DEBUG: Date_DayOfYear", "DEBUG: Date_DaysSince1BC", "DEBUG: Date_IsWorkDay", "DEBUG: Date_LeapYear", "DEBUG: Date_SetTime", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _CheckTime", "DEBUG: _Date_DateCheck", "DEBUG: _Date_Join", "DEBUG: _Date_ParseTime", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Date_UpdateHolidays", "DEBUG: _Delta_Normalize"]} |
      | next work day | [] | [["configure", "Debug=trace"], ["next-workday", "2040-03-05", 1]] | {"answers": ["configured", "2040030600:00:00"], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_DayOfWeek", "DEBUG: Date_DayOfYear", "DEBUG: Date_DaysSince1BC", "DEBUG: Date_IsWorkDay", "DEBUG: Date_LeapYear", "DEBUG: Date_NextWorkDay", "DEBUG: Date_SetTime", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _CheckTime", "DEBUG: _DateCalc_DateDelta", "DEBUG: _Date_DateCheck", "DEBUG: _Date_Join", "DEBUG: _Date_ParseTime", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Date_UpdateHolidays", "DEBUG: _Delta_Normalize", "DEBUG: _Delta_Split"]} |
      | previous work day | [] | [["configure", "Debug=trace"], ["previous-workday", "2040-03-05", 1]] | {"answers": ["configured", "2040030200:00:00"], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_DayOfWeek", "DEBUG: Date_DayOfYear", "DEBUG: Date_DaysSince1BC", "DEBUG: Date_IsWorkDay", "DEBUG: Date_LeapYear", "DEBUG: Date_PrevWorkDay", "DEBUG: Date_SetTime", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _CheckTime", "DEBUG: _DateCalc_DateDelta", "DEBUG: _Date_DateCheck", "DEBUG: _Date_Join", "DEBUG: _Date_ParseTime", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Date_UpdateHolidays", "DEBUG: _Delta_Normalize", "DEBUG: _Delta_Split"]} |
      | nearest work day | [] | [["configure", "Debug=trace"], ["nearest-workday", "2040-03-03"]] | {"answers": ["configured", "2040030200:00:00"], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_DayOfWeek", "DEBUG: Date_DayOfYear", "DEBUG: Date_DaysSince1BC", "DEBUG: Date_IsWorkDay", "DEBUG: Date_LeapYear", "DEBUG: Date_NearestWorkDay", "DEBUG: Date_SetTime", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _CheckTime", "DEBUG: _DateCalc_DateDelta", "DEBUG: _Date_DateCheck", "DEBUG: _Date_Join", "DEBUG: _Date_ParseTime", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Date_UpdateHolidays", "DEBUG: _Delta_Normalize", "DEBUG: _Delta_Split"]} |
      | nth day | [] | [["configure", "Debug=trace"], ["nth-day", 2040, 5]] | {"answers": ["configured", [2040, 1, 5, 0, 0, 0]], "printed": ["DEBUG: Date_LeapYear", "DEBUG: Date_NthDayOfYear"]} |
      | language loading | [] | [["configure", "Debug=trace"], ["configure", "Language=English"]] | {"answers": ["configured", "configured"], "printed": ["DEBUG: Date_Init"]} |

  Scenario Outline: A function called before any configuration: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | parse-string | {"no_init": true, "env": {"TZ": "GMT"}} | [["parse-string", "2040-03-05"]] | ["2040030500:00:00"] |
      | parse | {"no_init": true, "env": {"TZ": "GMT"}} | [["parse", "2040-03-05"]] | ["2040030500:00:00"] |
      | duration | {"no_init": true, "env": {"TZ": "GMT"}} | [["duration", "2 days"]] | ["+0:0:0:2:0:0:0"] |
      | format | {"no_init": true, "env": {"TZ": "GMT"}} | [["format", "2040-03-05", "%Y"]] | ["2040"] |
      | duration-format | {"no_init": true, "env": {"TZ": "GMT"}} | [["duration-format", "0:0:0:1:0:0:0", 0, "%dv"]] | ["1"] |
      | recurrence | {"no_init": true, "env": {"TZ": "GMT"}} | [["recurrence", "*2040:1:0:1:0:0:0"]] | [["2040010100:00:00"]] |
      | compare | {"no_init": true, "env": {"TZ": "GMT"}} | [["compare", "2040-01-01", "2040-01-02"]] | [-1] |
      | calculate | {"no_init": true, "env": {"TZ": "GMT"}} | [["calculate", "2040-01-01", "+1 day"]] | ["2040010200:00:00"] |
      | previous | {"no_init": true, "env": {"TZ": "GMT"}} | [["previous", "2040-03-05", 1, 0]] | ["2040022700:00:00"] |
      | next | {"no_init": true, "env": {"TZ": "GMT"}} | [["next", "2040-03-05", 1, 0]] | ["2040031200:00:00"] |
      | holiday | {"no_init": true, "env": {"TZ": "GMT"}} | [["holiday", "2040-03-05"]] | [null] |
      | events | {"no_init": true, "env": {"TZ": "GMT"}} | [["events", "2040-03-05"]] | [[]] |
      | set-time | {"no_init": true, "env": {"TZ": "GMT"}} | [["set-time", "2040-03-05", 1, 2, 3]] | ["2040030501:02:03"] |
      | set-field | {"no_init": true, "env": {"TZ": "GMT"}} | [["set-field", "2040-03-05", "d", 9]] | ["2040030900:00:00"] |
      | days-in-month | {"no_init": true, "env": {"TZ": "GMT"}} | [["days-in-month", 2, 2040]] | [29] |
      | weekday | {"no_init": true, "env": {"TZ": "GMT"}} | [["weekday", 3, 5, 2040]] | [1] |
      | epoch-local | {"no_init": true, "env": {"TZ": "GMT"}} | [["epoch-local", 3, 5, 2040, 0, 0, 0]] | [2214518400] |
      | epoch-utc | {"no_init": true, "env": {"TZ": "GMT"}} | [["epoch-utc", 3, 5, 2040, 0, 0, 0]] | [2214518400] |
      | day-count | {"no_init": true, "env": {"TZ": "GMT"}} | [["day-count", 3, 5, 2040]] | [745160] |
      | day-of-year | {"no_init": true, "env": {"TZ": "GMT"}} | [["day-of-year", 3, 5, 2040]] | [65] |
      | days-in-year | {"no_init": true, "env": {"TZ": "GMT"}} | [["days-in-year", 2040]] | [366] |
      | week | {"no_init": true, "env": {"TZ": "GMT"}} | [["week", 3, 5, 2040]] | [10] |
      | leap-year | {"no_init": true, "env": {"TZ": "GMT"}} | [["leap-year", 2040]] | [1] |
      | suffix | {"no_init": true, "env": {"TZ": "GMT"}} | [["suffix", 3]] | ["3rd"] |
      | convert-zone | {"no_init": true, "env": {"TZ": "GMT"}} | [["convert-zone", "2040-03-05 12:00", "GMT", "EST"]] | [{"refused": true}] |
      | workday | {"no_init": true, "env": {"TZ": "GMT"}} | [["workday", "2040-03-05"]] | [1] |
      | next-workday | {"no_init": true, "env": {"TZ": "GMT"}} | [["next-workday", "2040-03-05", 1]] | ["2040030600:00:00"] |
      | previous-workday | {"no_init": true, "env": {"TZ": "GMT"}} | [["previous-workday", "2040-03-05", 1]] | ["2040030200:00:00"] |
      | local-zone | {"no_init": true, "env": {"TZ": "GMT"}} | [["local-zone"]] | ["GMT"] |
      | nearest-workday | {"no_init": true, "env": {"TZ": "GMT"}} | [["nearest-workday", "2040-03-05"]] | ["2040030500:00:00"] |
      | nth-day | {"no_init": true, "env": {"TZ": "GMT"}} | [["nth-day", 2040, 100]] | [[2040, 4, 9, 0, 0, 0]] |
      | version | {"no_init": true, "env": {"TZ": "GMT"}} | [["version"]] | ["5.66"] |
      | erase-holidays | {"no_init": true, "env": {"TZ": "GMT"}} | [["erase-holidays"]] | ["erased"] |

  Scenario Outline: Trace lines of the date arithmetic: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made with printed lines collected
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | two dates | [] | [["configure", "Debug=trace"], ["calculate", "2040-01-01", "2040-02-01"]] | {"answers": ["configured", "+0:0:4:3:0:0:0"], "printed": ["DEBUG: DateCalc", "DEBUG: Date_ConvTZ", "DEBUG: Date_DayOfYear", "DEBUG: Date_LeapYear", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _DateCalc_DateDate", "DEBUG: _Date_DateCheck", "DEBUG: _Date_Join", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Delta_Normalize", "DEBUG: _Delta_Split"]} |
      | two durations | [] | [["configure", "Debug=trace"], ["calculate", "1 day", "2 days"]] | {"answers": ["configured", "+0:0:0:3:0:0:0"], "printed": ["DEBUG: DateCalc", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _DateCalc_DeltaDelta", "DEBUG: _Date_Split", "DEBUG: _Delta_Normalize", "DEBUG: _Delta_Split"]} |
      | two digit year | [] | [["configure", "Debug=trace"], ["parse", "3/5/40"]] | {"answers": ["configured", "2040030500:00:00"], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_LeapYear", "DEBUG: ParseDate", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _Date_DateCheck", "DEBUG: _Date_FixYear", "DEBUG: _Date_Join", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Delta_Normalize"]} |
      | week numbered date | [] | [["configure", "Debug=trace"], ["parse", "2040-W10-3"]] | {"answers": ["configured", "2040030700:00:00"], "printed": ["DEBUG: Date_ConvTZ", "DEBUG: Date_DayOfWeek", "DEBUG: Date_DayOfYear", "DEBUG: Date_DaysSince1BC", "DEBUG: Date_GetNext", "DEBUG: Date_GetPrev", "DEBUG: Date_LeapYear", "DEBUG: ParseDate", "DEBUG: ParseDateDelta", "DEBUG: ParseDateString", "DEBUG: _DateCalc_DateDelta", "DEBUG: _Date_DateCheck", "DEBUG: _Date_Join", "DEBUG: _Date_NthWeekOfYear", "DEBUG: _Date_Split", "DEBUG: _Date_TimeCheck", "DEBUG: _Delta_Normalize", "DEBUG: _Delta_Split"]} |

  Scenario Outline: Zone conversion before any configuration: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | internal form | {"no_init": true, "env": {"TZ": "GMT"}} | [["convert-zone", "2040030512:00:00", "GMT", "EST"]] | ["2040030507:00:00"] |
