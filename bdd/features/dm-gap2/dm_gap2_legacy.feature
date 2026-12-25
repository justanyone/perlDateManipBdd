@dm-gap2 @legacy @portable
Feature: Legacy engine edge behaviour (second gap round)

  English profile, US numeric order, local zone GMT, fixed clock 2040-02-28 10:20:30
  (a Tuesday), work week Monday to Friday 09:00-17:00. Each row is its own session.

  Scenario Outline: DM gap2 times of day and date forms: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | compact and midnight-ending standard forms | {"set": []} | [["parse", "2040030712"], ["parse", "20400307T12"], ["parse", "2040-03-07T24"], ["parse", "2040-03-07T24:00:00"]] | ["2040030712:00:00", "2040030712:00:00", "2040030800:00:00", "2040030800:00:00"] |
      | relative phrases with an impossible hour are rejected | {"set": []} | [["parse", "today at 25:00"], ["parse", "now 25:00"], ["parse", "tomorrow at 25:00"], ["parse", "tomorrow week at 25:00"], ["parse", "last friday in october 2040 at 25:00"], ["parse", "next week at 25:00"]] | ["", "", "", "", "", ""] |
      | durations combining later and ago | {"set": []} | [["duration", "2 days later ago"], ["duration", "in 2 days later"], ["parse", "2 days later ago"]] | ["", "", ""] |
      | Turkish words for ahead and afterwards | {"set": ["Language=Turkish"]} | [["duration", "2 gun gelecek sonra"], ["duration", "gelecek 2 gun sonra"]] | ["", ""] |
      | Russian words for ahead and afterwards | {"set": ["Language=Russian"]} | [["duration", "\\u00d7\\u00d0\\u00c5\\u00d2\\u00c5\\u00c4 \\u00ce\\u00c1 2 \\u00c4\\u00ce\\u00d1 \\u00d0\\u00cf\\u00da\\u00d6\\u00c5"], ["duration", "2 \\u00c4\\u00ce\\u00d1 \\u00d0\\u00cf\\u00da\\u00d6\\u00c5"]] | ["", "+0:0:0:2:0:0:0"] |

  @observed-compatibility @suspected-bug
  Scenario Outline: DM gap2 times of day and date forms (suspect): <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | counted weekday in year zero | {"set": []} | [["parse", "1 monday in 0000"], ["parse", "22nd sunday in 0000"]] | [{"refused": true}, {"refused": true}] |

  Scenario Outline: DM gap2 calculations at the edges: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | placeholder status with a mode, and sums of negative durations | {"set": []} | [["calculate", "2040-03-05", "2040-03-07", "", 0], ["calculate", "-1 day", "-2 days"], ["calculate", "-1 year", "-2 hours"]] | ["+0:0:0:2:0:0:0", "-0:0:0:3:0:0:0", "-1:0:0:0:2:0:0"] |
      | month steps from a long month in working-time mode | {"set": []} | [["calculate", "2040-01-31 10:00", "+0:1:0:0:0:0:0", 2], ["calculate", "2040-01-31 10:00", "+0:1:1:0:0:0:0", 2], ["calculate", "2040-03-31 10:00", "-0:1:0:0:0:0:0", 3]] | ["2040022910:00:00", "2040030710:00:00", "2040022910:00:00"] |
      | stepping back over a century end into a three-digit year | {"set": []} | [["calculate", "1000-01-01", "-1 day"], ["calculate", "1000-01-05", "-0:0:0:10:0:0:0"], ["calculate", "1000-01-01 00:00:00", "-0:0:0:0:1:0:0"]] | ["0999123100:00:00", "0999122600:00:00", "0999123123:00:00"] |
      | stepping forward between three-digit years | {"set": []} | [["calculate", "0998-12-31", "+1 day"], ["calculate", "0998-12-31 23:00:00", "+0:0:0:0:2:0:0"]] | ["0999010100:00:00", "0999010101:00:00"] |
      | formatting a duration that cannot be read | {"set": []} | [["duration-format", "1:a:0:0:0:0:0", 0, "%dv"], ["duration-format", "junk", 0, "%dv"]] | ["", ""] |
      | working day limits given with seconds | {"set": ["WorkDayBeg=08:00:30", "WorkDayEnd=17:30:00"]} | [["settings", "WorkDayBeg", "WorkDayEnd"], ["workday", "2040-03-05 08:00:10", 1]] | [["WorkDayBeg=08:00", "WorkDayEnd=17:30"], 1] |
      | two-digit years with an oversized century window | {"set": ["YYtoYYYY=5000"]} | [["parse", "3/4/50"], ["parse", "3/4/2040"], ["weekday", 3, 4, 50]] | ["", "2040030400:00:00", {"refused": true}] |

  @observed-compatibility @suspected-bug
  Scenario Outline: DM gap2 calculations at the edges (suspect): <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | weeks in working-time mode into a leap year | {"set": []} | [["calculate", "2039-02-23 10:00", "+0:0:53:0:0:0:0", 2]] | ["2040022810:00:00"] |
      | month steps in three-digit years | {"set": []} | [["calculate", "0500-12-15", "+1 month"], ["calculate", "0500-12-15", "+1 month 20 days"], ["calculate", "0500-11-30", "+0:13:10:0:0:0:0"]] | [{"refused": true}, {"refused": true}, "0502031000:00:00"] |
      | results outside the supported years | {"set": []} | [["calculate-status", "2040-01-01", "+8000 years"], ["calculate-status", "0001-01-01", "-2 years"], ["calculate-status", "1000-01-01", "-1 day"], ["calculate-status", "1000-01-01", "-40 days"], ["calculate", "2040-01-01", "+8000 years"]] | [{"refused": true}, ["00-1010100:00:00", null], ["0999123100:00:00", null], ["0999112200:00:00", null], {"refused": true}] |
      | working-time results past the last supported year | {"set": []} | [["calculate", "9999-12-31 10:00", "+5 business days"], ["calculate", "9999-12-31 10:00", "+0:0:2:0:0:0:0", 2], ["next-workday", "9999-12-31", 3]] | [{"refused": true}, {"refused": true}, {"refused": true}] |
      | weeks before year one in working-time mode | {"set": []} | [["calculate", "0001-01-01 10:00", "-0:0:60:0:0:0:0", 2]] | [{"refused": true}] |

  Scenario Outline: DM gap2 repetitions, holidays and events: <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | weekday counted from the end inside a numbered week | {"set": []} | [["recurrence", "0:1*2:-1:0:0:0", "", "2040-01-01", "2040-04-01"], ["recurrence", "0*1:2:-1:0:0:0", "", "2040-01-01", "2040-04-01"], ["recurrence", "1*3:2:-1:0:0:0", "", "2040-01-01", "2042-01-01"]] | [["2040010800:00:00", "2040021200:00:00", "2040031100:00:00"], [], ["2040031100:00:00", "2041031000:00:00"]] |
      | numbered weeks of listed years | {"set": []} | [["recurrence", "*2041-2043:0:53:4:0:0:0"], ["recurrence", "*2041-2043:0:-53:1:0:0:0"]] | [["2043123100:00:00"], []] |
      | holiday rule with no date in a year | {"files": {"h.cnf": "*Holiday\\n1*2:0:29:0:0:0 = Leap day\\n"}, "set": ["PersonalCnf=h.cnf", "PersonalCnfPath={dir}"]} | [["holiday", "2041-03-01"], ["holiday", "2040-02-29"]] | [null, "Leap day"] |
      | event lasting a counted duration | {"files": {"e.cnf": "*Events\\n2040-03-01 ; 0:0:0:5:0:0:0 = Span\\n"}, "set": ["PersonalCnf=e.cnf", "PersonalCnfPath={dir}"]} | [["events", "2040-03-03"], ["events", "2040-03-09"]] | [["2040030300:00:00", ["Span"]], []] |
      | event lasting past the supported years | {"files": {"e.cnf": "*Events\\n2040-03-01 ; +9999 years = Long one\\n2040-04-01 = Other\\n"}, "set": ["PersonalCnf=e.cnf", "PersonalCnfPath={dir}"]} | [["events", "2040-03-01"], ["events", "2040-04-01"]] | [{"refused": true}, []] |

  @observed-compatibility @suspected-bug
  Scenario Outline: DM gap2 languages (suspect): <case>
    Given the legacy world <world>
    When the legacy calls <calls> are made
    Then the legacy answer is <answer>

    Examples:
      | case | world | calls | answer |
      | choosing the Catalan language | {"set": ["Language=Catalan"]} | [["duration", "d'aqu\\u00ed a 2 dies m\\u00e9s tard"], ["duration", "2 dies m\\u00e9s tard"]] | [{"refused": true}] |
