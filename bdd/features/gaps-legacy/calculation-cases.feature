@gaps-legacy @legacy @portable
Feature: Differences and sums the legacy engine calculates

  English profile, US numeric order, local zone GMT, fixed clock 2040-02-28 10:20:30
  (a Tuesday), work week Monday to Friday 09:00-17:00. Each row is its own session;
  the settings or surroundings column changes the profile for that row.

  Scenario Outline: Exact difference across years: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | forward across years | [] | calculate | ["2040-03-05", "2043-02-01 12:00"] | "+0:0:151:6:12:0:0" |
      | backward across years | [] | calculate | ["2043-02-01", "2040-03-05 12:00"] | "-0:0:151:5:12:0:0" |
      | values already in stored form | [] | calculate | ["2040030500:00:00", "2040030612:00:00"] | "+0:0:0:1:12:0:0" |
      | two durations | [] | calculate | ["1 day 30 hours", "-2 days"] | "+0:0:0:0:6:0:0" |
      | date plus negative months | [] | calculate | ["2040-03-31", "-13 months"] | "2039022800:00:00" |
      | date plus years past the range | [] | calculate | ["9999-12-31", "+2 days"] | {"refused": true} |
      | date minus years before the range | [] | calculate | ["0000-01-01", "-2 days"] | "00-1123000:00:00" |

  Scenario Outline: Status reported for an unreadable argument: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | first unreadable | [] | calculate-status | ["junk", "2040-01-01"] | [null, 1] |
      | second unreadable | [] | calculate-status | ["2040-01-01", "junk"] | [null, 2] |
      | past the range | [] | calculate-status | ["9999-12-31", "+2 days"] | {"refused": true} |
      | in range | [] | calculate-status | ["2040-01-01", "+2 days"] | ["2040010300:00:00", null] |

  Scenario Outline: Approximate difference: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | 2040-03-05 to 2040-03-05 | [] | calculate | ["2040-03-05", "2040-03-05", 1] | "+0:0:0:0:0:0:0" |
      | 2040-03-05 10:00 to 2043-02-01 09:00 | [] | calculate | ["2040-03-05 10:00", "2043-02-01 09:00", 1] | "+2:10:3:5:23:0:0" |
      | 2043-02-01 to 2040-03-05 | [] | calculate | ["2043-02-01", "2040-03-05", 1] | "-2:10:3:6:0:0:0" |
      | 2040-01-31 to 2041-01-30 | [] | calculate | ["2040-01-31", "2041-01-30", 1] | "+0:11:4:2:0:0:0" |
      | 2040-02-29 to 2041-02-28 | [] | calculate | ["2040-02-29", "2041-02-28", 1] | "+1:0:0:0:0:0:0" |
      | 2040-01-31 to 2040-03-01 | [] | calculate | ["2040-01-31", "2040-03-01", 1] | "+0:1:0:1:0:0:0" |
      | 2040-01-31 to 2040-02-29 | [] | calculate | ["2040-01-31", "2040-02-29", 1] | "+0:1:0:0:0:0:0" |
      | 2040-03-15 12:00 to 2040-04-15 11:00 | [] | calculate | ["2040-03-15 12:00", "2040-04-15 11:00", 1] | "+0:0:4:2:23:0:0" |
      | 2040-03-15 12:00 to 2040-03-20 11:00 | [] | calculate | ["2040-03-15 12:00", "2040-03-20 11:00", 1] | "+0:0:0:4:23:0:0" |
      | 2040-12-31 to 2041-01-01 | [] | calculate | ["2040-12-31", "2041-01-01", 1] | "+0:0:0:1:0:0:0" |
      | 2040-05-05 23:00 to 2040-06-05 01:00 | [] | calculate | ["2040-05-05 23:00", "2040-06-05 01:00", 1] | "+0:0:4:2:2:0:0" |
      | 2040-01-30 to 2040-03-02 | [] | calculate | ["2040-01-30", "2040-03-02", 1] | "+0:1:0:2:0:0:0" |

  Scenario Outline: Approximate difference with every part signed: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | equal dates | ["DeltaSigns=1"] | calculate | ["2040-03-05", "2040-03-05", 1] | "+0:+0:+0:+0:+0:+0:+0" |
      | later first | ["DeltaSigns=1"] | calculate | ["2041-05-05", "2040-03-05", 1] | "-1:-2:-0:-0:-0:-0:-0" |

  Scenario Outline: Business difference: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | 2040-03-05 10:00 to 2040-03-05 16:30 mode 2 | [] | calculate | ["2040-03-05 10:00", "2040-03-05 16:30", 2] | "+0:0:0:0:6:30:0" |
      | 2040-03-05 16:00 to 2040-03-06 10:00 mode 2 | [] | calculate | ["2040-03-05 16:00", "2040-03-06 10:00", 2] | "+0:0:0:0:2:0:0" |
      | 2040-03-05 16:00 to 2040-03-09 10:00 mode 3 | [] | calculate | ["2040-03-05 16:00", "2040-03-09 10:00", 3] | "+0:0:0:3:2:0:0" |
      | 2040-03-09 16:00 to 2040-03-12 10:00 mode 2 | [] | calculate | ["2040-03-09 16:00", "2040-03-12 10:00", 2] | "+0:0:0:0:2:0:0" |
      | 2040-03-03 10:00 to 2040-03-12 10:00 mode 2 | [] | calculate | ["2040-03-03 10:00", "2040-03-12 10:00", 2] | "+0:0:0:5:1:0:0" |
      | 2040-03-12 10:00 to 2040-03-03 10:00 mode 2 | [] | calculate | ["2040-03-12 10:00", "2040-03-03 10:00", 2] | "-0:0:0:5:1:0:0" |
      | 2040-01-10 10:00 to 2041-03-12 09:00 mode 2 | [] | calculate | ["2040-01-10 10:00", "2041-03-12 09:00", 2] | "+1:2:0:1:0:0:0" |
      | 2040-01-10 10:00 to 2041-03-12 09:00 mode 3 | [] | calculate | ["2040-01-10 10:00", "2041-03-12 09:00", 3] | "+0:0:0:304:7:0:0" |
      | 2040-01-31 12:00 to 2040-03-01 12:00 mode 2 | [] | calculate | ["2040-01-31 12:00", "2040-03-01 12:00", 2] | "+0:1:0:1:0:0:0" |
      | 2040-03-05 to 2040-03-05 mode 3 | [] | calculate | ["2040-03-05", "2040-03-05", 3] | "+0:0:0:0:0:0:0" |

  Scenario Outline: Business difference when the work day is the whole day: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | over a weekend | ["WorkDay24Hr=1"] | calculate | ["2040-03-09 16:00", "2040-03-12 10:00", 2] | "+0:0:0:0:18:0:0" |
      | next day | ["WorkDay24Hr=1"] | calculate | ["2040-03-05 16:00", "2040-03-06 10:00", 3] | "+0:0:0:0:18:0:0" |

  Scenario Outline: Business sum: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | 2040-03-05 16:00 +3 hours | [] | calculate | ["2040-03-05 16:00", "+3 hours", 2] | "2040030611:00:00" |
      | 2040-03-06 10:00 -3 hours | [] | calculate | ["2040-03-06 10:00", "-3 hours", 2] | "2040030515:00:00" |
      | 2040-03-05 09:00 +8 hours | [] | calculate | ["2040-03-05 09:00", "+8 hours", 2] | "2040030609:00:00" |
      | 2040-03-05 17:00 -8 hours | [] | calculate | ["2040-03-05 17:00", "-8 hours", 2] | "2040030509:00:00" |
      | 2040-03-05 12:00 +2 weeks | [] | calculate | ["2040-03-05 12:00", "+2 weeks", 2] | "2040031912:00:00" |
      | 2040-01-31 12:00 +1 month | [] | calculate | ["2040-01-31 12:00", "+1 month", 2] | "2040022912:00:00" |
      | 2040-03-09 16:00 +2 days 3 hours | [] | calculate | ["2040-03-09 16:00", "+2 days 3 hours", 2] | "2040031411:00:00" |
      | 2040-03-12 09:30 -90 minutes | [] | calculate | ["2040-03-12 09:30", "-90 minutes", 2] | "2040030916:00:00" |
      | 2040-03-05 12:00 +1:0:0:0:30:90:90 | [] | calculate | ["2040-03-05 12:00", "+1:0:0:0:30:90:90", 2] | "2041031111:31:30" |
      | 2040-03-05 16:59:59 +1 second | [] | calculate | ["2040-03-05 16:59:59", "+1 second", 2] | "2040030609:00:00" |
      | 2040-03-05 09:00 -1 second | [] | calculate | ["2040-03-05 09:00", "-1 second", 2] | "2040030216:59:59" |
      | 2040-03-03 12:00 +1 day | [] | calculate | ["2040-03-03 12:00", "+1 day", 2] | "2040030609:00:00" |
      | 2040-12-31 16:00 +1 day | [] | calculate | ["2040-12-31 16:00", "+1 day", 2] | "2041010116:00:00" |

  Scenario Outline: Business sum with a part-hour work day: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | forward | ["WorkDayBeg=08:45", "WorkDayEnd=17:15"] | calculate | ["2040-03-05 16:00", "+9 hours", 2] | "2040030616:30:00" |
      | backward | ["WorkDayBeg=08:45", "WorkDayEnd=17:15"] | calculate | ["2040-03-05 09:00", "-9 hours", 2] | "2040030209:00:00" |

  Scenario Outline: Comparison of two dates: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | earlier first | [] | compare | ["2040-01-01", "2040-01-02"] | -1 |
      | same | [] | compare | ["2040-01-01", "20400101"] | 0 |
      | later first | [] | compare | ["2040-01-02", "2040-01-01"] | 1 |

  Scenario Outline: Arguments that cannot be read, with a mode in third place: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | first duration unreadable | [] | duration | ["junk", 1] | "" |
      | unreadable first operand | [] | calculate | ["junk", "+1 day", 0] | null |
      | unreadable second operand | [] | calculate | ["2040-01-01", "junk", 0] | null |
      | sign with no number | [] | duration | ["+ - days"] | "" |
      | colon list of signs | [] | duration | ["+1:-:+:0:0:0:0"] | "" |

  Scenario Outline: Carries past the end of a month or into a padded year: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | hours carried past month end | [] | calculate | ["2040-01-31 23:00:00", "+2 hours"] | "2040020101:00:00" |
      | year below one thousand | [] | calculate | ["0500-12-31", "+1 day"] | "0501010100:00:00" |
      | unsigned colon duration | [] | duration | ["1:2:3"] | "+0:0:0:0:1:2:3" |
