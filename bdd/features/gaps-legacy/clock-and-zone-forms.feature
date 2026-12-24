@gaps-legacy @legacy @portable
Feature: Clock times, zone suffixes and ISO forms read by the legacy engine

  English profile, US numeric order, local zone GMT, fixed clock 2040-02-28 10:20:30
  (a Tuesday), work week Monday to Friday 09:00-17:00. Each row is its own session;
  the settings or surroundings column changes the profile for that row.

  Scenario Outline: A clock time alone: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | 12:30 | [] | parse | ["12:30"] | "2040022812:30:00" |
      | 12:30:15 | [] | parse | ["12:30:15"] | "2040022812:30:15" |
      | 5pm | [] | parse | ["5pm"] | "2040022817:00:00" |
      | 5 am | [] | parse | ["5 am"] | "2040022805:00:00" |
      | at 7:05 | [] | parse | ["at 7:05"] | "2040022807:05:00" |
      | 12:30:15.25 | [] | parse | ["12:30:15.25"] | "2040022812:30:15" |
      | 23:59 GMT | [] | parse | ["23:59 GMT"] | "2040022823:59:00" |
      | 00:00:00 | [] | parse | ["00:00:00"] | "2040022800:00:00" |

  Scenario Outline: A numeric offset after the time: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | March 5 2040 12:30:00 +07:00 | [] | parse | ["March 5 2040 12:30:00 +07:00"] | "2040030505:30:00" |
      | March 5 2040 12:30 +07 | [] | parse | ["March 5 2040 12:30 +07"] | "2040030505:30:00" |
      | March 5 2040 12:30 -0530 | [] | parse | ["March 5 2040 12:30 -0530"] | "2040030518:00:00" |
      | 2040-03-05 12:30:00 +07:00 | [] | parse | ["2040-03-05 12:30:00 +07:00"] | "2040030505:30:00" |
      | 2040-03-05T12:30:00+0700 | [] | parse | ["2040-03-05T12:30:00+0700"] | "2040030505:30:00" |
      | March 5 2040 12:30 +0100 (BST) | [] | parse | ["March 5 2040 12:30 +0100 (BST)"] | "2040030511:30:00" |
      | March 5 2040 12pm +02 | [] | parse | ["March 5 2040 12pm +02"] | "2040030510:00:00" |

  Scenario Outline: A zone name next to digits: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | March 5 2040 12:30EST | [] | parse | ["March 5 2040 12:30EST"] | "2040030517:30:00" |
      | 12:30EST March 5 2040 | [] | parse | ["12:30EST March 5 2040"] | "2040030517:30:00" |
      | March 5 2040 12:30 EST | [] | parse | ["March 5 2040 12:30 EST"] | "2040030517:30:00" |
      | March 5 2040 7EST | [] | parse | ["March 5 2040 7EST"] | "" |
      | 2040030512EST | [] | parse | ["2040030512EST"] | "2040030517:00:00" |
      | March 5 2040 7a | [] | parse | ["March 5 2040 7a"] | "" |
      | 20400305 1230Z | [] | parse | ["20400305 1230Z"] | "" |
      | March 5 2040 12:30 CET | [] | parse | ["March 5 2040 12:30 CET"] | "2040030511:30:00" |
      | 12:30 EST 2040-03-05 | [] | parse | ["12:30 EST 2040-03-05"] | "2040030517:30:00" |

  Scenario Outline: Compact date and time: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | 2040030512 | [] | parse | ["2040030512"] | "2040030512:00:00" |
      | 203903051230 | [] | parse | ["203903051230"] | "2039030512:30:00" |
      | 20400305T12 | [] | parse | ["20400305T12"] | "2040030512:00:00" |
      | 20400305T1230 | [] | parse | ["20400305T1230"] | "2040030512:30:00" |
      | 20400305T123045 | [] | parse | ["20400305T123045"] | "2040030512:30:45" |
      | 20400305T12304599 | [] | parse | ["20400305T12304599"] | "2040030512:30:45" |
      | 2040030524 | [] | parse | ["2040030524"] | "2040030600:00:00" |
      | 20400305T2400 | [] | parse | ["20400305T2400"] | "2040030600:00:00" |
      | 400305T1230 | [] | parse | ["400305T1230"] | "" |
      | 40 030512 | [] | parse | ["40 030512"] | "" |
      | 20400305 EST | [] | parse | ["20400305 EST"] | "2040030505:00:00" |
      | 20400305T1230 EST | [] | parse | ["20400305T1230 EST"] | "2040030517:30:00" |
      | 2040-03-05T1230+0200 | [] | parse | ["2040-03-05T1230+0200"] | "2040030510:30:00" |
      | 2040030512 5pm | [] | parse | ["2040030512 5pm"] | "" |
      | 20400305T12 12:00 | [] | parse | ["20400305T12 12:00"] | "" |
      | 2040-03-05T | [] | parse | ["2040-03-05T"] | "2040030417:00:00" |

  Scenario Outline: Compact date without time: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | 20400305 | [] | parse | ["20400305"] | "2040030500:00:00" |
      | 204003 | [] | parse | ["204003"] | "2040030100:00:00" |
      | 2040 | [] | parse | ["2040"] | "2040010100:00:00" |
      | 40 0305 | [] | parse | ["40 0305"] | "" |
      | 40-3-5 | [] | parse | ["40-3-5"] | "2040030500:00:00" |
      | 2040-W10-2 | [] | parse | ["2040-W10-2"] | "2040030600:00:00" |
      | 40W102 | [] | parse | ["40W102"] | "2040030600:00:00" |
      | 2040W10 | [] | parse | ["2040W10"] | "2040030500:00:00" |
      | 2040-065 | [] | parse | ["2040-065"] | "2040030500:00:00" |
      | 40 065 | [] | parse | ["40 065"] | "" |
      | 2040-3-5 | [] | parse | ["2040-3-5"] | "2040030500:00:00" |
      | 40-0305 | [] | parse | ["40-0305"] | "2040030500:00:00" |
      | 40-030512 | [] | parse | ["40-030512"] | "2040030512:00:00" |
      | 40-065 | [] | parse | ["40-065"] | "2040030500:00:00" |
      | 40-03 | [] | parse | ["40-03"] | "2040030100:00:00" |
      | 20400305- | [] | parse | ["20400305-"] | "2040030500:00:00" |
      | 99999999999 | [] | parse | ["99999999999"] | "" |

  Scenario Outline: Twenty-four hundred as the end of a day: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | March 5 2040 24:00 | [] | parse | ["March 5 2040 24:00"] | "2040030600:00:00" |
      | March 5 2040 24:00:00 | [] | parse | ["March 5 2040 24:00:00"] | "2040030600:00:00" |
      | 24:00 March 5 2040 | [] | parse | ["24:00 March 5 2040"] | "2040030600:00:00" |
      | March 5 2040 11:24:00 | [] | parse | ["March 5 2040 11:24:00"] | "2040030511:24:00" |

  Scenario Outline: Date and clock time together: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | 03/05/2040 14:00 | [] | parse | ["03/05/2040 14:00"] | "2040030514:00:00" |
      | 3/5 2pm | [] | parse | ["3/5 2pm"] | "2040030514:00:00" |
      | March 2040 | [] | parse | ["March 2040"] | "2040030100:00:00" |
      | 2040 March 5 | [] | parse | ["2040 March 5"] | "2040030500:00:00" |
      | March 5 | [] | parse | ["March 5"] | "2040030500:00:00" |
      | 5 March 40 | [] | parse | ["5 March 40"] | "2040030500:00:00" |
      | Monday, March 5 2040 | [] | parse | ["Monday, March 5 2040"] | "2040030500:00:00" |
      | Tuesday March 5 2040 | [] | parse | ["Tuesday March 5 2040"] | "" |
      | March 5 2040 at 5:06:07 pm | [] | parse | ["March 5 2040 at 5:06:07 pm"] | "2040030517:06:07" |
      | May 2040 2040 | [] | parse | ["May 2040 2040"] | "" |
      | March 5 6 7 2040 | [] | parse | ["March 5 6 7 2040"] | "" |
      | 02/30/2040 | [] | parse | ["02/30/2040"] | "" |
      | 13/01/2040 | [] | parse | ["13/01/2040"] | "" |
      | 25:00 | [] | parse | ["25:00"] | "" |
      | March 5 2040 13pm | [] | parse | ["March 5 2040 13pm"] | "2040030513:00:00" |

  Scenario Outline: Apache log stamp: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | 05/Mar/2040:12:30:45 | [] | parse | ["05/Mar/2040:12:30:45"] | "2040030512:30:45" |
      | 05/Mar/2040:12:30:45 +0100 | [] | parse | ["05/Mar/2040:12:30:45 +0100"] | "2040030512:30:45" |
      | 05/Mar/2040:12:30:45 EST | [] | parse | ["05/Mar/2040:12:30:45 EST"] | "2040030512:30:45" |

  Scenario Outline: Calculation mode words inside a date: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | exactly March 5 2040 | [] | parse | ["exactly March 5 2040"] | "2040030500:00:00" |
      | approximately March 5 2040 | [] | parse | ["approximately March 5 2040"] | "2040030500:00:00" |
      | business March 5 2040 | [] | parse | ["business March 5 2040"] | "2040030500:00:00" |

  Scenario Outline: Calculation mode words inside a duration: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | exactly 2 days 3 hours | [] | duration | ["exactly 2 days 3 hours"] | "+0:0:0:2:3:0:0" |
      | approximately 2 months | [] | duration | ["approximately 2 months"] | "+0:2:0:0:0:0:0" |
      | business 3 days | [] | duration | ["business 3 days"] | "+0:0:0:3:0:0:0" |
      | exactly 30 hours | [] | duration | ["exactly 30 hours"] | "+0:0:0:1:6:0:0" |
      | approximately 400 days ago | [] | duration | ["approximately 400 days ago"] | "-0:0:57:1:0:0:0" |
      | business 20 hours | [] | duration | ["business 20 hours"] | "+0:0:0:2:4:0:0" |
      | in 3 days | [] | duration | ["in 3 days"] | "+0:0:0:3:0:0:0" |
      | 3 days later | [] | duration | ["3 days later"] | "+0:0:0:3:0:0:0" |
      | 2 weeks ago | [] | duration | ["2 weeks ago"] | "-0:0:2:0:0:0:0" |
      | -1:-13:0:0:0:0:0 | [] | duration | ["-1:-13:0:0:0:0:0"] | "-2:1:0:0:0:0:0" |
      | 1y 13m | [] | duration | ["1y 13m"] | "+2:1:0:0:0:0:0" |
      | + -2 days | [] | duration | ["+ -2 days"] | "-0:0:0:2:0:0:0" |
      | - - 2 days | [] | duration | ["- - 2 days"] | "+0:0:0:2:0:0:0" |
      | 0:0:0:0:0:0:0 | [] | duration | ["0:0:0:0:0:0:0"] | "+0:0:0:0:0:0:0" |
      | -0 days | [] | duration | ["-0 days"] | "+0:0:0:0:0:0:0" |
      | nonsense | [] | duration | ["nonsense"] | "" |
      | 5 sec ago | [] | duration | ["5 sec ago"] | "-0:0:0:0:0:0:5" |
      | 1:2:3:4:5:6:7:8 | [] | duration | ["1:2:3:4:5:6:7:8"] | "" |
