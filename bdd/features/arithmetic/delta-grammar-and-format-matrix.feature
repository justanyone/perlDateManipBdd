@delta @grammar @format
Feature: Parse and render bounded interval syntax families
  Interval field records are ordered year, month, week, day, hour, minute,
  second.

  Background:
    Given the configuration:
      | setting       | value               |
      | language      | English             |
      | zone          | Etc/UTC             |
      | now           | 2040-02-28 10:20:30 |
      | date order    | month-day           |
      | omitted time  | midnight            |
      | first weekday | Monday              |
      | work week     | Monday-Friday       |
      | work hours    | 09:00-17:00         |
      | all-day work  | no                  |

  @DELTA-GRAMMAR-PRODUCTIONS
  Scenario Outline: Parse one bounded grammar production for <case>
    When interval "a" is parsed from "<text>"
    Then the status of "a" is <status>
    And the text of "a" is "<fields>"

    Examples:
      | case                           | text                                                       | status | fields         |
      | DELTA-GRAMMAR-COMPACT-1        | 1                                                          | 0      | 0:0:0:0:0:0:1  |
      | DELTA-GRAMMAR-COMPACT-2        | 1:2                                                        | 0      | 0:0:0:0:0:1:2  |
      | DELTA-GRAMMAR-COMPACT-3        | 1:2:3                                                      | 0      | 0:0:0:0:1:2:3  |
      | DELTA-GRAMMAR-COMPACT-4        | 1:2:3:4                                                    | 0      | 0:0:0:1:2:3:4  |
      | DELTA-GRAMMAR-COMPACT-5        | 1:2:3:4:5                                                  | 0      | 0:0:1:2:3:4:5  |
      | DELTA-GRAMMAR-COMPACT-6        | 1:2:3:4:5:6                                                | 0      | 0:1:2:3:4:5:6  |
      | DELTA-GRAMMAR-COMPACT-7        | 1:2:3:4:5:6:7                                              | 0      | 1:2:3:4:5:6:7  |
      | DELTA-GRAMMAR-EMPTY-INTERIOR   | 1::3                                                       | 0      | 0:0:0:0:1:0:3  |
      | DELTA-GRAMMAR-SIGNED-FIELD     | 1:-2:3                                                     | 0      | 0:0:0:0:0:57:57 |
      | DELTA-GRAMMAR-NO-SPACE         | 1:2:3                                                      | 0      | 0:0:0:0:1:2:3  |
      | DELTA-GRAMMAR-EXPANDED-ORDERED | 1 year 2 months 3 weeks 4 days 5 hours 6 minutes 7 seconds | 0      | 1:2:3:4:5:6:7  |
      | DELTA-GRAMMAR-EXPANDED-NUMBER  | two days                                                   | 0      | 0:0:0:2:0:0:0  |
      | DELTA-GRAMMAR-SIGN-INHERITANCE | -1 year 2 days                                             | 0      | -1:0:0:2:0:0:0 |
      | DELTA-GRAMMAR-UNITLESS-SECOND  | 1 minute 30                                                | 0      | 0:0:0:0:0:1:30 |
      | DELTA-GRAMMAR-SEPARATOR        | 1 day, 2 hours                                             | 0      | 0:0:0:1:2:0:0  |
      | DELTA-GRAMMAR-MIXED            | 1 year 2:3                                                 | 1      |                |
      | DELTA-GRAMMAR-RELATIVE-AFTER   | 2 days from now                                            | 0      | 0:0:0:2:0:0:0  |
      | DELTA-GRAMMAR-RELATIVE-BEFORE  | 2 days ago                                                 | 0      | 0:0:0:-2:0:0:0 |
      | DELTA-GRAMMAR-MODE-WORD        | 2 business days                                            | 0      | 0:0:0:2:0:0:0  |
      | DELTA-GRAMMAR-LEGACY-ACCURACY  | 2 approximate days                                         | 1      |                |

  @DELTA-FORMAT-FIELDS-ROUNDING
  Scenario: Render every single field and basic range precision forms
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    Then "a" renders as:
      | pattern | text        |
      | %yv     | 1           |
      | %Mv     | 2           |
      | %wv     | 3           |
      | %dv     | 4           |
      | %hv     | 5           |
      | %mv     | 6           |
      | %sv     | 7           |
      | %syy    | 31556952    |
      | %.0sym  | 38994804    |
      | %.2sym  | 38994804.00 |

  @DELTA-FORMAT-ALL-RANGES
  Scenario: Render the exact ordered bulk request for all inclusive source ranges
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    Then "a" renders as:
      | pattern | text     |
      | %syy    | 31556952 |
      | %syM    | 36816444 |
      | %syw    | 38630844 |
      | %syd    | 38976444 |
      | %syh    | 38994444 |
      | %sym    | 38994804 |
      | %sys    | 38994811 |
      | %sMM    | 5259492  |
      | %sMw    | 7073892  |
      | %sMd    | 7419492  |
      | %sMh    | 7437492  |
      | %sMm    | 7437852  |
      | %sMs    | 7437859  |
      | %sww    | 1814400  |
      | %swd    | 2160000  |
      | %swh    | 2178000  |
      | %swm    | 2178360  |
      | %sws    | 2178367  |
      | %sdd    | 345600   |
      | %sdh    | 363600   |
      | %sdm    | 363960   |
      | %sds    | 363967   |
      | %shh    | 18000    |
      | %shm    | 18360    |
      | %shs    | 18367    |
      | %smm    | 360      |
      | %sms    | 367      |
      | %sss    | 7        |

  @DELTA-FORMAT-SIGNS
  Scenario Outline: Signs, widths and padding for <case>
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    And interval "b" is parsed from "-1:2:3:4:5:6:7"
    Then "a" renders "<pattern>" as "<positive>"
    And "b" renders "<pattern>" as "<negative>"

    Examples:
      | case                       | pattern     | positive                  | negative                  |
      | DELTA-FMT-PLAIN            | %yv         | 1                         | -1                        |
      | DELTA-FMT-PLUS             | %+yv        | +1                        | -1                        |
      | DELTA-FMT-WIDTH            | %5yv        | "    1"                   | "   -1"                   |
      | DELTA-FMT-WIDTH-PLUS       | %+5yv       | "   +1"                   | "   -1"                   |
      | DELTA-FMT-PAD-LEFT         | %<5yv       | "    1"                   | "   -1"                   |
      | DELTA-FMT-PAD-RIGHT        | %>5yv       | "1    "                   | "-1   "                   |
      | DELTA-FMT-ZERO-FILL        | %05yv       | 00001                     | -0001                     |
      | DELTA-FMT-ZERO-FILL-PLUS   | %+05yv      | +0001                     | -0001                     |
      | DELTA-FMT-WIDTH-SHORT      | %3Mv        | "  2"                     | " -2"                     |
      | DELTA-FMT-RANGE-PLACES     | %.3dhs      | 0.213                     | -0.213                    |
      | DELTA-FMT-RANGE-WIDTH      | %10hhs      | 5.10194444                | -5.1019444                |
      | DELTA-FMT-RANGE-WIDTH-LEFT | %<10hhs     | 5.10194444                | -5.1019444                |
      | DELTA-FMT-RANGE-WIDTH-RIGHT | %>10hhs    | 5.10194444                | -5.1019444                |
      | DELTA-FMT-RANGE-WIDTH-ZERO | %010hhs     | 5.10194444                | -5.1019444                |
      | DELTA-FMT-RANGE-ZERO-PLUS  | %+010.2hhs  | +000005.10                | -000005.10                |
      | DELTA-FMT-RANGE-PLUS       | %+hhs       | +5.10194444444444         | -5.10194444444444         |
      | DELTA-FMT-RANGE-PAD-PLUS   | %+>12.3wws  | "+3.602      "            | "-3.602      "            |
      | DELTA-FMT-TINY             | %yss        | 2.2182116954768e-07       | -2.2182116954768e-07      |
      | DELTA-FMT-RANGE-WIDTH-SMALL | %2syy      | 31556952                  | -31556952                 |
      | DELTA-FMT-UNIT             | %hhh        | 5                         | -5                        |
      | DELTA-FMT-UNIT-WIDTH       | %1sss       | 7                         | -7                        |
      | DELTA-FMT-DAY-HOUR         | %hdh        | 101                       | -101                      |
      | DELTA-FMT-YEAR-HOURS       | %hyh        | 10831.79                  | -10831.79                 |
      | DELTA-FMT-LIST-ALL         | %Dt         | +1:2:+3:4:+5:6:7          | -1:2:-3:4:-5:6:7          |
      | DELTA-FMT-LIST-SIGNED      | %+Dt        | +1:+2:+3:+4:+5:+6:+7      | -1:-2:-3:-4:-5:-6:-7      |
      | DELTA-FMT-LIST-WIDTH       | %20Dt       | "    +1:2:+3:4:+5:6:7"    | "    -1:2:-3:4:-5:6:7"    |
      | DELTA-FMT-LIST-LEFT        | %<20Dt      | "    +1:2:+3:4:+5:6:7"    | "    -1:2:-3:4:-5:6:7"    |
      | DELTA-FMT-LIST-RIGHT       | %>20Dt      | "+1:2:+3:4:+5:6:7    "    | "-1:2:-3:4:-5:6:7    "    |
      | DELTA-FMT-LIST-SIGN-RIGHT  | %+>25Dt     | "+1:+2:+3:+4:+5:+6:+7     " | "-1:-2:-3:-4:-5:-6:-7     " |
      | DELTA-FMT-LIST-YM          | %Dym        | +1:2:+3:4:+5:6            | -1:2:-3:4:-5:6            |
      | DELTA-FMT-LIST-ONE         | %Dyy        | +1                        | -1                        |
      | DELTA-FMT-LIST-MONTH-DAY   | %DMd        | +2:+3:4                   | -2:-3:4                   |
      | DELTA-FMT-LIST-WEEK-DAY    | %Dwd        | +3:4                      | -3:4                      |
      | DELTA-FMT-LIST-WEEK-HOUR   | %Dwh        | +3:4:+5                   | -3:4:-5                   |
      | DELTA-FMT-LIST-WEEK-SEC    | %Dws        | +3:4:+5:6:7               | -3:4:-5:6:7               |
      | DELTA-FMT-LIST-HOUR-SEC    | %Dhs        | +5:6:7                    | -5:6:7                    |
      | DELTA-FMT-LIST-MIN-SEC     | %Dms        | +6:7                      | -6:7                      |
      | DELTA-FMT-LIST-SEC         | %Dss        | +7                        | -7                        |
      | DELTA-FMT-LIST-YEAR-DAY    | %Dyd        | +1:2:+3:4                 | -1:2:-3:4                 |
      | DELTA-FMT-LIST-YEAR-WEEK   | %Dyw        | +1:2:+3                   | -1:2:-3                   |
      | DELTA-FMT-LIST-DAY-SEC     | %Dds        | +4:+5:6:7                 | -4:-5:6:7                 |
      | DELTA-FMT-LIST-HS-SIGNED   | %+Dhs       | +5:+6:+7                  | -5:-6:-7                  |

  @DELTA-FORMAT-UNRECOGNIZED
  Scenario Outline: Unrecognized pattern text is kept for <case>
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    Then "a" renders "<pattern>" as "<text>"

    Examples:
      | case                    | pattern        | text             |
      | DELTA-FMT-LITERAL       | a              | a                |
      | DELTA-FMT-LONE-PERCENT  | %              | %                |
      | DELTA-FMT-UNKNOWN       | %q             | %q               |
      | DELTA-FMT-UNKNOWN-FIELD | %yq            | %yq              |
      | DELTA-FMT-WIDTH-ONLY    | %5             | %5               |
      | DELTA-FMT-PLUS-ONLY     | %+             | %+               |
      | DELTA-FMT-VALUE-PLACES  | %.2yv          | %.2yv            |
      | DELTA-FMT-TWO-LETTERS   | %yy            | %yy              |
      | DELTA-FMT-BAD-LIST      | %Dq            | %Dq              |
      | DELTA-FMT-LONE-D        | %D             | %D               |
      | DELTA-FMT-REVERSED      | %hsy           | %hsy             |
      | DELTA-FMT-REVERSED-LIST | %Dsy           | %Dsy             |
      | DELTA-FMT-REVERSED-PLACES | %.1ysy       | %.1ysy           |
      | DELTA-FMT-TEXT          | plain %% text % | plain % text %  |
      | DELTA-FMT-TWO-LISTS     | %Dt%Dt         | +1:2:+3:4:+5:6:7+1:2:+3:4:+5:6:7 |

  @DELTA-FORMAT-MIXED-SIGNS
  Scenario Outline: List patterns carry the sign through mixed fields for <case>
    Given interval "a" is parsed from "1 year -2 days 3 hours"
    Then "a" renders "<pattern>" as "<text>"

    Examples:
      | case                     | pattern | text                 |
      | DELTA-MIXED-LIST         | %Dt     | +1:0:+0:2:-3:0:0     |
      | DELTA-MIXED-LIST-SIGNED  | %+Dt    | +1:+0:+0:-2:-3:-0:-0 |
      | DELTA-MIXED-LIST-MINUTES | %Dms    | -0:0                 |

  @DELTA-FORMAT-ZERO
  Scenario: A zero interval renders with plus signs
    Given interval "a" is created empty
    Then "a" renders as:
      | pattern | text                 |
      | %Dt     | +0:0:+0:0:+0:0:0     |
      | %+Dt    | +0:+0:+0:+0:+0:+0:+0 |

  @DELTA-FORMAT-BUSINESS
  Scenario Outline: A business interval renders with business day and week lengths for <case>
    Given interval "a" is parsed from "2 business weeks 3 days 9 hours 5 minutes"
    Then "a" renders "<pattern>" as "<text>"

    Examples:
      | case                  | pattern | text             |
      | DELTA-BFMT-LIST       | %Dt     | +0:0:+2:+4:1:5:0 |
      | DELTA-BFMT-SIGNED     | %+Dt    | +0:+0:+2:+4:+1:+5:+0 |
      | DELTA-BFMT-YM         | %Dym    | +0:0:+2:+4:1:5   |
      | DELTA-BFMT-YW         | %Dyw    | +0:0:+2          |
      | DELTA-BFMT-WD         | %Dwd    | +2:+4            |
      | DELTA-BFMT-WW         | %Dww    | +2               |
      | DELTA-BFMT-DH         | %Ddh    | +4:1             |
      | DELTA-BFMT-DS         | %Dds    | +4:1:5:0         |
      | DELTA-BFMT-WS         | %Dws    | +2:+4:1:5:0      |
      | DELTA-BFMT-DAY-HOURS  | %dhh    | 0.125            |
      | DELTA-BFMT-WEEK-DAYS  | %wwd    | 2.8              |
      | DELTA-BFMT-DAYS-SEC   | %.4dds  | 4.1354           |
      | DELTA-BFMT-WEEKS      | %.4www  | 2.0000           |

  @DELTA-FORMAT-FRACTION
  Scenario: Render a fractional interval
    Given interval "a" is parsed from "1.5 days"
    Then "a" renders as:
      | pattern | text |
      | %.2dds  | 1.50 |
      | %dv     | 1    |
      | %hv     | 12   |

  @DELTA-FORMAT-INVALID
  Scenario: An invalid interval renders nothing
    Given interval "a" is parsed from "junk"
    Then "a" renders nothing for "%yv"
