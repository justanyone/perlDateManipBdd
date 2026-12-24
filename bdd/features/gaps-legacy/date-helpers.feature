@gaps-legacy @legacy @portable
Feature: Legacy helpers for moving, setting and counting dates

  English profile, US numeric order, local zone GMT, fixed clock 2040-02-28 10:20:30
  (a Tuesday), work week Monday to Friday 09:00-17:00. Each row is its own session;
  the settings or surroundings column changes the profile for that row.

  Scenario Outline: Previous or next weekday: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | previous ['friday', 0] | [] | previous | ["2040-03-07 10:20:30", "friday", 0] | "2040030210:20:30" |
      | previous ['wednesday', 0] | [] | previous | ["2040-03-07 10:20:30", "wednesday", 0] | "2040022910:20:30" |
      | previous ['wednesday', 1] | [] | previous | ["2040-03-07 10:20:30", "wednesday", 1] | "2040030710:20:30" |
      | previous ['wednesday', 2] | [] | previous | ["2040-03-07 10:20:30", "wednesday", 2] | "2040030710:20:30" |
      | previous ['wednesday', 2, 11, 0, 0] | [] | previous | ["2040-03-07 10:20:30", "wednesday", 2, 11, 0, 0] | "2040022911:00:00" |
      | previous ['wednesday', 2, 9, 0, 0] | [] | previous | ["2040-03-07 10:20:30", "wednesday", 2, 9, 0, 0] | "2040030709:00:00" |
      | previous ['friday', 0, 0, 0, 0] | [] | previous | ["2040-03-07 10:20:30", "friday", 0, 0, 0, 0] | "2040030200:00:00" |
      | previous [8, 0] | [] | previous | ["2040-03-07 10:20:30", 8, 0] | "" |
      | previous ['blursday', 0] | [] | previous | ["2040-03-07 10:20:30", "blursday", 0] | "" |
      | previous [3, 0] | [] | previous | ["2040-03-07 10:20:30", 3, 0] | "2040022910:20:30" |
      | previous [None, 0, 12] | [] | previous | ["2040-03-07 10:20:30", null, 0, 12] | "2040030612:00:00" |
      | previous [None, 1, 12] | [] | previous | ["2040-03-07 10:20:30", null, 1, 12] | "2040030612:00:00" |
      | previous [None, 0, None, 20] | [] | previous | ["2040-03-07 10:20:30", null, 0, null, 20] | "2040030710:20:00" |
      | previous [None, 0, None, None, 30] | [] | previous | ["2040-03-07 10:20:30", null, 0, null, null, 30] | "2040030710:19:30" |
      | previous [None, 1, 10, 20, 30] | [] | previous | ["2040-03-07 10:20:30", null, 1, 10, 20, 30] | "2040030710:20:30" |
      | previous [None, 0, '10:20:30'] | [] | previous | ["2040-03-07 10:20:30", null, 0, "10:20:30"] | "2040030610:20:30" |
      | previous [None, 0, '00', '00'] | [] | previous | ["2040-03-07 10:20:30", null, 0, "00", "00"] | "2040030700:00:00" |
      | next ['friday', 0] | [] | next | ["2040-03-07 10:20:30", "friday", 0] | "2040030910:20:30" |
      | next ['wednesday', 0] | [] | next | ["2040-03-07 10:20:30", "wednesday", 0] | "2040031410:20:30" |
      | next ['wednesday', 1] | [] | next | ["2040-03-07 10:20:30", "wednesday", 1] | "2040030710:20:30" |
      | next ['wednesday', 2] | [] | next | ["2040-03-07 10:20:30", "wednesday", 2] | "2040030710:20:30" |
      | next ['wednesday', 2, 11, 0, 0] | [] | next | ["2040-03-07 10:20:30", "wednesday", 2, 11, 0, 0] | "2040030711:00:00" |
      | next ['wednesday', 2, 9, 0, 0] | [] | next | ["2040-03-07 10:20:30", "wednesday", 2, 9, 0, 0] | "2040031409:00:00" |
      | next ['friday', 0, 0, 0, 0] | [] | next | ["2040-03-07 10:20:30", "friday", 0, 0, 0, 0] | "2040030900:00:00" |
      | next [8, 0] | [] | next | ["2040-03-07 10:20:30", 8, 0] | "" |
      | next ['blursday', 0] | [] | next | ["2040-03-07 10:20:30", "blursday", 0] | "" |
      | next [3, 0] | [] | next | ["2040-03-07 10:20:30", 3, 0] | "2040031410:20:30" |
      | next [None, 0, 12] | [] | next | ["2040-03-07 10:20:30", null, 0, 12] | "2040030712:00:00" |
      | next [None, 1, 12] | [] | next | ["2040-03-07 10:20:30", null, 1, 12] | "2040030712:00:00" |
      | next [None, 0, None, 20] | [] | next | ["2040-03-07 10:20:30", null, 0, null, 20] | "2040030711:20:00" |
      | next [None, 0, None, None, 30] | [] | next | ["2040-03-07 10:20:30", null, 0, null, null, 30] | "2040030710:21:30" |
      | next [None, 1, 10, 20, 30] | [] | next | ["2040-03-07 10:20:30", null, 1, 10, 20, 30] | "2040030710:20:30" |
      | next [None, 0, '10:20:30'] | [] | next | ["2040-03-07 10:20:30", null, 0, "10:20:30"] | "2040030810:20:30" |
      | next [None, 0, '00', '00'] | [] | next | ["2040-03-07 10:20:30", null, 0, "00", "00"] | "2040030800:00:00" |

  Scenario Outline: Previous or next with unusable input: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | unreadable date for previous | [] | previous | ["junk", "friday"] | "" |
      | unreadable date for next | [] | next | ["junk", "friday"] | "" |
      | readable words for previous | [] | previous | ["March 7 2040", "friday"] | "2040030200:00:00" |
      | previous without a day or time | [] | previous | ["2040-03-07", null] | {"refused": true} |
      | next without a day or time | [] | next | ["2040-03-07", null] | {"refused": true} |

  Scenario Outline: Replacing the clock time: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | separate numbers | [] | set-time | ["2040-03-07", 5, 6, 7] | "2040030705:06:07" |
      | clock text | [] | set-time | ["March 7 2040", "05:06"] | "2040030705:06:00" |
      | unreadable date | [] | set-time | ["junk", 1] | "" |
      | hour out of range | [] | set-time | ["2040-03-07", 25] | "" |

  Scenario Outline: Replacing one field: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | day from words | [] | set-field | ["March 7 2040", "d", 9] | "2040030900:00:00" |
      | unreadable date | [] | set-field | ["junk", "d", 9] | "" |
      | impossible day | [] | set-field | ["2040030700:00:00", "d", 45] | "" |
      | impossible day unchecked | [] | set-field | ["2040030700:00:00", "d", 45, 1] | "2040034500:00:00" |
      | unknown field | [] | set-field | ["2040030700:00:00", "w", 1] | {"refused": true} |

  Scenario Outline: Calendar arithmetic with short years: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | month length | [] | days-in-month | [2, 40] | 29 |
      | weekday | [] | weekday | [3, 5, 40] | 1 |
      | seconds | [] | epoch-local | [3, 5, 40, 1, 2, 3] | 2214522123 |
      | seconds in universal time | [] | epoch-utc | [3, 5, 40, 1, 2, 3] | 2214522123 |
      | day count | [] | day-count | [3, 5, 40] | 745160 |
      | day of year | [] | day-of-year | [3, 5, 40] | 65 |
      | year length | [] | days-in-year | [40] | 366 |
      | week | [] | week | [3, 5, 40, 1] | 10 |
      | leap year | [] | leap-year | [40] | 1 |
      | suffix | [] | suffix | [23] | "23rd" |
      | three digit year | [] | days-in-year | [123] | {"refused": true} |
      | day count of the first year | [] | day-count | [3, 5, "0000"] | 65 |
      | century without leap day | [] | leap-year | [2100] | 0 |
      | fourth century | [] | leap-year | [2000] | 1 |
      | day of year to date | [] | nth-day | [40, 60] | [2040, 2, 29, 0, 0, 0] |
      | fraction of a day | [] | nth-day | [2040, 60.5] | [2040, 2, 29, 12, 0, 0] |
      | current year assumed | [] | nth-day | [null, null] | ["2040", 1, 1, 0, 0, 0] |
      | day zero | [] | nth-day | [2040, 0] | [] |
      | day too large | [] | nth-day | [2041, 366] | [] |

  Scenario Outline: Universal time seconds under each zone setting: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | conversion ignored | ["ConvTZ=IGNORE"] | epoch-utc | [3, 5, 2040, 12, 0, 0] | 2214561600 |
      | named conversion zone | ["ConvTZ=EST"] | epoch-utc | [3, 5, 2040, 12, 0, 0] | 2214579600 |
      | positive offset zone | ["TZ=+0530"] | epoch-utc | [3, 5, 2040, 12, 0, 0] | 2214541800 |

  Scenario Outline: Conversion between zones: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | 2040030512:00:00 from GMT to EST | [] | convert-zone | ["2040030512:00:00", "GMT", "EST"] | "2040030507:00:00" |
      | 2040030512:00:00 from EST to IST | [] | convert-zone | ["2040030512:00:00", "EST", "IST"] | "2040030522:30:00" |
      | 2040030500:30:00 from +0100 to -0100 | [] | convert-zone | ["2040030500:30:00", "+0100", "-0100"] | "2040030422:30:00" |
      | 2040030523:30:00 from -0100 to +0100 | [] | convert-zone | ["2040030523:30:00", "-0100", "+0100"] | "2040030601:30:00" |
      | 2040030112:00:00 from +1200 to -1200 | [] | convert-zone | ["2040030112:00:00", "+1200", "-1200"] | "2040022912:00:00" |
      | 2040033100:00:00 from -1200 to +1200 | [] | convert-zone | ["2040033100:00:00", "-1200", "+1200"] | "2040040100:00:00" |
      | 2040030100:00:00 from +0100 to GMT | [] | convert-zone | ["2040030100:00:00", "+0100", "GMT"] | "2040022923:00:00" |
      | 2040123123:00:00 from GMT to +0300 | [] | convert-zone | ["2040123123:00:00", "GMT", "+0300"] | "2041010102:00:00" |
      | 2040030512:45:00 from +0545 to +0530 | [] | convert-zone | ["2040030512:45:00", "+0545", "+0530"] | "2040030512:30:00" |
      | 2040030512:15:00 from +0530 to +0545 | [] | convert-zone | ["2040030512:15:00", "+0530", "+0545"] | "2040030512:30:00" |
      | 2040030512:15:00 from -0345 to +0200 | [] | convert-zone | ["2040030512:15:00", "-0345", "+0200"] | "2040030518:00:00" |
      | 2040030512:00:00 from XYZ to EST | [] | convert-zone | ["2040030512:00:00", "XYZ", "EST"] | "2040030512:00:00" |
      | 2040030512:00:00 from EST to EST | [] | convert-zone | ["2040030512:00:00", "EST", "EST"] | "2040030512:00:00" |
      | 2040030512:00:00 from  to EST | [] | convert-zone | ["2040030512:00:00", "", "EST"] | "2040030507:00:00" |
      | 2040030512:00:00 from EST to  | [] | convert-zone | ["2040030512:00:00", "EST", ""] | "2040030517:00:00" |
      | 2040030512:00:00 from  to  | [] | convert-zone | ["2040030512:00:00", "", ""] | "2040030512:00:00" |
      | to the conversion zone | ["ConvTZ=EST"] | convert-zone | ["2040030512:00:00"] | "2040030507:00:00" |
      | from the conversion zone | ["ConvTZ=EST"] | convert-zone | ["2040030512:00:00", "", "GMT"] | "2040030517:00:00" |
      | into the conversion zone | ["ConvTZ=EST"] | convert-zone | ["2040030512:00:00", "GMT"] | "2040030507:00:00" |
      | ignored conversion | ["ConvTZ=IGNORE"] | convert-zone | ["2040030512:00:00", "GMT"] | "2040030512:00:00" |
      | not a stored date raises | [] | convert-zone | ["tomorrow", "GMT", "EST"] | {"refused": true} |
      | not a stored date warns | [] | convert-zone | ["tomorrow", "GMT", "EST", 1] | "" |
      | not a stored date quietly | [] | convert-zone | ["tomorrow", "GMT", "EST", 2] | "" |

  Scenario Outline: Work day questions: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | unreadable date | [] | workday | ["junk"] | "" |
      | weekend | [] | workday | ["2040-03-03"] | 0 |
      | within hours | [] | workday | ["2040-03-05 12:00", 1] | 1 |
      | after hours | [] | workday | ["2040-03-05 18:00", 1] | 0 |
      | next with a time | [] | next-workday | ["2040-03-03 12:00", 0, 1] | "2040030509:00:00" |
      | next from the evening | [] | next-workday | ["2040-03-02 18:00", 2, 1] | "2040030709:00:00" |
      | previous with a time | [] | previous-workday | ["2040-03-03 12:00", 0, 1] | "2040030509:00:00" |
      | previous from the weekend | [] | previous-workday | ["2040-03-04", 2] | "2040022900:00:00" |
      | nearest on a work day | [] | nearest-workday | ["2040-03-05"] | "2040030500:00:00" |
      | nearest after a Saturday | [] | nearest-workday | ["2040-03-03"] | "2040030200:00:00" |
      | nearest after a Saturday looking back | [] | nearest-workday | ["2040-03-03", 0] | "2040030200:00:00" |
      | nearest after a Sunday | [] | nearest-workday | ["2040-03-04"] | "2040030500:00:00" |

  Scenario Outline: Week-numbered dates when January first is in week one: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | 2040-W10-3 | ["Jan1Week1=1"] | parse | ["2040-W10-3"] | "2040022900:00:00" |
      | 2040-W01-1 | ["Jan1Week1=1"] | parse | ["2040-W01-1"] | "2039122600:00:00" |
      | 2040W521 | ["Jan1Week1=1"] | parse | ["2040W521"] | "2040121700:00:00" |
      | 22nd sunday in 2040 | ["Jan1Week1=1"] | parse | ["22nd sunday in 2040"] | "2040052700:00:00" |
      | 1st tuesday in 2040 | ["Jan1Week1=1"] | parse | ["1st tuesday in 2040"] | "2040010300:00:00" |

  Scenario Outline: Two-digit years with a window far in the past: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | 3/5/40 | ["YYtoYYYY=300"] | parse | ["3/5/40"] | "1740030500:00:00" |
      | 3/5/99 | ["YYtoYYYY=300"] | parse | ["3/5/99"] | "1799030500:00:00" |
