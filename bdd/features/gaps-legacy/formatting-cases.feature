@gaps-legacy @legacy @portable
Feature: Format directives at the edges of a year and of a duration

  English profile, US numeric order, local zone GMT, fixed clock 2040-02-28 10:20:30
  (a Tuesday), work week Monday to Friday 09:00-17:00. Each row is its own session;
  the settings or surroundings column changes the profile for that row.

  Scenario Outline: Week directives near the turn of a year: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | 2040-12-31 start 1 rule 0 | ["FirstDay=1", "Jan1Week1=0"] | format | ["2040-12-31", "%G %W %L %U %J"] | "2041 01 2041 01 2041-W01-1" |
      | 2040-12-31 start 7 rule 0 | ["FirstDay=7", "Jan1Week1=0"] | format | ["2040-12-31", "%G %W %L %U %J"] | "2041 01 2041 01 2041-W01-1" |
      | 2040-12-31 start 1 rule 1 | ["FirstDay=1", "Jan1Week1=1"] | format | ["2040-12-31", "%G %W %L %U %J"] | "2041 01 2041 01 2041-W01-1" |
      | 2041-01-01 start 1 rule 0 | ["FirstDay=1", "Jan1Week1=0"] | format | ["2041-01-01", "%G %W %L %U %J"] | "2041 01 2041 01 2041-W01-2" |
      | 2041-01-01 start 7 rule 0 | ["FirstDay=7", "Jan1Week1=0"] | format | ["2041-01-01", "%G %W %L %U %J"] | "2041 01 2041 01 2041-W01-2" |
      | 2041-01-01 start 1 rule 1 | ["FirstDay=1", "Jan1Week1=1"] | format | ["2041-01-01", "%G %W %L %U %J"] | "2041 01 2041 01 2041-W01-2" |
      | 2043-01-01 start 1 rule 0 | ["FirstDay=1", "Jan1Week1=0"] | format | ["2043-01-01", "%G %W %L %U %J"] | "2043 01 2042 53 2043-W01-4" |
      | 2043-01-01 start 7 rule 0 | ["FirstDay=7", "Jan1Week1=0"] | format | ["2043-01-01", "%G %W %L %U %J"] | "2043 01 2042 53 2043-W01-4" |
      | 2043-01-01 start 1 rule 1 | ["FirstDay=1", "Jan1Week1=1"] | format | ["2043-01-01", "%G %W %L %U %J"] | "2043 01 2043 01 2043-W01-4" |
      | 2044-12-30 start 1 rule 0 | ["FirstDay=1", "Jan1Week1=0"] | format | ["2044-12-30", "%G %W %L %U %J"] | "2044 52 2044 52 2044-W52-5" |
      | 2044-12-30 start 7 rule 0 | ["FirstDay=7", "Jan1Week1=0"] | format | ["2044-12-30", "%G %W %L %U %J"] | "2044 52 2044 52 2044-W52-5" |
      | 2044-12-30 start 1 rule 1 | ["FirstDay=1", "Jan1Week1=1"] | format | ["2044-12-30", "%G %W %L %U %J"] | "2045 01 2044 53 2045-W01-5" |
      | 2045-01-01 start 1 rule 0 | ["FirstDay=1", "Jan1Week1=0"] | format | ["2045-01-01", "%G %W %L %U %J"] | "2044 52 2045 01 2044-W52-7" |
      | 2045-01-01 start 7 rule 0 | ["FirstDay=7", "Jan1Week1=0"] | format | ["2045-01-01", "%G %W %L %U %J"] | "2044 52 2045 01 2044-W52-7" |
      | 2045-01-01 start 1 rule 1 | ["FirstDay=1", "Jan1Week1=1"] | format | ["2045-01-01", "%G %W %L %U %J"] | "2045 01 2045 01 2045-W01-7" |
      | 2038-01-01 start 1 rule 0 | ["FirstDay=1", "Jan1Week1=0"] | format | ["2038-01-01", "%G %W %L %U %J"] | "2037 53 2037 52 2037-W53-5" |
      | 2038-01-01 start 7 rule 0 | ["FirstDay=7", "Jan1Week1=0"] | format | ["2038-01-01", "%G %W %L %U %J"] | "2037 53 2037 52 2037-W53-5" |
      | 2038-01-01 start 1 rule 1 | ["FirstDay=1", "Jan1Week1=1"] | format | ["2038-01-01", "%G %W %L %U %J"] | "2038 01 2038 01 2038-W01-5" |
      | 2040-12-25 start 1 rule 0 | ["FirstDay=1", "Jan1Week1=0"] | format | ["2040-12-25", "%G %W %L %U %J"] | "2040 52 2040 52 2040-W52-2" |
      | 2040-12-25 start 7 rule 0 | ["FirstDay=7", "Jan1Week1=0"] | format | ["2040-12-25", "%G %W %L %U %J"] | "2040 52 2040 52 2040-W52-2" |
      | 2040-12-25 start 1 rule 1 | ["FirstDay=1", "Jan1Week1=1"] | format | ["2040-12-25", "%G %W %L %U %J"] | "2040 53 2040 52 2040-W53-2" |

  Scenario Outline: Recent and distant dates in the listing directive: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | near the current date | [] | format | ["2040-03-05 07:08", "%l"] | "Mar  5 07:08" |
      | far in the past | [] | format | ["2030-03-05 07:08", "%l"] | "Mar  5  2030" |
      | far ahead | [] | format | ["2050-03-05 07:08", "%l"] | "Mar  5  2050" |

  Scenario Outline: Hour, zone and unknown directives: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | midnight | [] | format | ["2040-03-05 00:00", "%i\|%I\|%p\|%r"] | "12\|12\|AM\|12:00:00 AM" |
      | afternoon | [] | format | ["2040-03-05 13:05", "%i\|%I\|%p\|%r\|%c\|%g"] | " 1\|01\|PM\|01:05:00 PM\|Mon Mar  5 13:05:00 2040\|Mon, 05 Mar 2040 13:05:00 +0000" |
      | unknown directive | [] | format | ["2040-03-05", "%~ %% %+ %n%t."] | "~ % + \\n\\t." |
      | day first order | ["DateFormat=non-US"] | format | ["2040-03-05", "%x %D"] | "05/03/40 03/05/40" |
      | conversion zone shown | ["ConvTZ=EST"] | format | ["2040-03-05 12:00", "%Z %z"] | "EST -0500" |
      | conversion ignored | ["ConvTZ=IGNORE"] | format | ["2040-03-05 12:00", "%Z %z %s"] | "GMT +0000 2214561600" |
      | offset zone | ["TZ=+0530"] | format | ["2040-03-05 12:00", "%Z %z %s"] | "+0530 +0530 2214541800" |
      | unreadable date | [] | format | ["junk", "%Y"] | null |

  Scenario Outline: Several formats at once: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | two formats | [] | format-list | ["2040-03-05", "%Y", "%m/%d"] | ["2040", "03/05"] |
      | joined in a single answer | [] | format | ["2040-03-05", "%Y", "%m"] | "2040 03" |

  Scenario Outline: Duration directives: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | exact values | [] | duration-format | ["1:2:3:4:5:6:7", 2, "%yv %Mv %wv %dv %hv %mv %sv"] | "1 2 3 4 5 6 7" |
      | exact totals | [] | duration-format | ["1:2:3:4:5:6:7", 3, "%yh %Mh %wh %dh %hh %mh %sh"] | "1 14 3 25 605 36306 2178367" |
      | approximate totals | [] | duration-format | ["1:2:3:4:5:6:7", "approx", 2, "%yt %Mt %wt %dt %ht %mt %st"] | "1.24 14.83 64.48 451.34 10832.10 649926.12 38995567.00" |
      | decimal parts | [] | duration-format | ["1:2:3:4:5:6:7", 1, "%yd %Md %wd %dd %hd %md %sd"] | "1.2 2.0 3.6 4.2 5.1 6.1 7.0" |
      | no precision | [] | duration-format | ["3 hours 20 minutes", null, "%hd %ht"] | "3.333333 3.333333" |
      | zero precision | [] | duration-format | ["3 hours 20 minutes", 0, "%hd"] | "3.333333" |
      | unknown directive | [] | duration-format | ["3 hours", 0, "%q %% %z9 end"] | "q % z9 end" |
      | trailing percent | [] | duration-format | ["3 hours", 0, "100%"] | "100" |
      | unreadable duration | [] | duration-format | ["junk", 0, "%hv"] | "" |

  Scenario Outline: Several duration formats at once: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | two formats | [] | duration-format-list | ["2 days", 0, "%dv", "%ht"] | ["2", "48.000000"] |
