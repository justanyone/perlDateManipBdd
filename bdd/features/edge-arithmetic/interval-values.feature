@edge-arithmetic
Feature: Carry, signs, kinds and limits of intervals
  An interval has two groups, years with months and weeks to seconds, each with one sign.
  Hours carry into days only when a day or a week is present.

  Scenario Outline: Read an interval and bring it to its normal form [<case>]
    Given the interval "<text>"
    Then the interval is "<value>"
    And the kind of the interval is "<kind>"

    Examples:
      | case        | text                                       | value             | kind            |
      | ARI-INT-001 | 60 seconds                                 | 0:0:0:0:0:1:0     | standard exact  |
      | ARI-INT-002 | 3600 seconds                               | 0:0:0:0:1:0:0     | standard exact  |
      | ARI-INT-003 | 3661 seconds                               | 0:0:0:0:1:1:1     | standard exact  |
      | ARI-INT-004 | 86400 seconds                              | 0:0:0:0:24:0:0    | standard exact  |
      | ARI-INT-005 | 24 hours                                   | 0:0:0:0:24:0:0    | standard exact  |
      | ARI-INT-006 | 25 hours                                   | 0:0:0:0:25:0:0    | standard exact  |
      | ARI-INT-007 | 1 day 24 hours                             | 0:0:0:2:0:0:0     | standard semi   |
      | ARI-INT-008 | 1 day 25 hours                             | 0:0:0:2:1:0:0     | standard semi   |
      | ARI-INT-009 | 7 days                                     | 0:0:1:0:0:0:0     | standard semi   |
      | ARI-INT-010 | 8 days                                     | 0:0:1:1:0:0:0     | standard semi   |
      | ARI-INT-011 | 1 week 7 days                              | 0:0:2:0:0:0:0     | standard semi   |
      | ARI-INT-012 | 6 days 24 hours                            | 0:0:1:0:0:0:0     | standard semi   |
      | ARI-INT-013 | 11 months                                  | 0:11:0:0:0:0:0    | standard approx |
      | ARI-INT-014 | 12 months                                  | 1:0:0:0:0:0:0     | standard approx |
      | ARI-INT-015 | 13 months                                  | 1:1:0:0:0:0:0     | standard approx |
      | ARI-INT-016 | 1 year 12 months                           | 2:0:0:0:0:0:0     | standard approx |
      | ARI-INT-017 | 1 year -1 month                            | 0:11:0:0:0:0:0    | standard approx |
      | ARI-INT-018 | 1 year -12 months                          | 0:0:0:0:0:0:0     | standard approx |
      | ARI-INT-019 | -1 year 1 month                            | -1:1:0:0:0:0:0    | standard approx |
      | ARI-INT-020 | 1 month -1 day                             | 0:1:0:-1:0:0:0    | standard approx |
      | ARI-INT-021 | 1 month -31 days                           | 0:1:-4:3:0:0:0    | standard approx |
      | ARI-INT-022 | 1 week -1 day                              | 0:0:0:6:0:0:0     | standard semi   |
      | ARI-INT-023 | 1 week -7 days                             | 0:0:0:0:0:0:0     | standard semi   |
      | ARI-INT-024 | 1 day -24 hours                            | 0:0:0:0:0:0:0     | standard semi   |
      | ARI-INT-025 | 1 day -23 hours                            | 0:0:0:0:1:0:0     | standard semi   |
      | ARI-INT-026 | 1 day -25 hours                            | 0:0:0:0:-1:0:0    | standard semi   |
      | ARI-INT-027 | -1 day 23 hours                            | 0:0:0:-1:23:0:0   | standard semi   |
      | ARI-INT-028 | -1 day 24 hours                            | 0:0:0:-2:0:0:0    | standard semi   |
      | ARI-INT-029 | -1 day 25 hours                            | 0:0:0:-2:1:0:0    | standard semi   |
      | ARI-INT-030 | 1 hour -60 minutes                         | 0:0:0:0:0:0:0     | standard exact  |
      | ARI-INT-031 | 1 hour -61 minutes                         | 0:0:0:0:0:-1:0    | standard exact  |
      | ARI-INT-032 | -1 hour 1 second                           | 0:0:0:0:-1:0:1    | standard exact  |
      | ARI-INT-033 | 1 minute -1 second                         | 0:0:0:0:0:0:59    | standard exact  |
      | ARI-INT-034 | 1 month 30 days                            | 0:1:4:2:0:0:0     | standard approx |
      | ARI-INT-035 | 0 years                                    | 0:0:0:0:0:0:0     | standard exact  |
      | ARI-INT-036 | 0 seconds                                  | 0:0:0:0:0:0:0     | standard exact  |
      | ARI-INT-037 | -0 days                                    | 0:0:0:0:0:0:0     | standard exact  |
      | ARI-INT-038 | -0:0:0:0:0:0:0                             | 0:0:0:0:0:0:0     | standard exact  |
      | ARI-INT-039 | 0:0:0:0:0:0:-1                             | 0:0:0:0:0:0:-1    | standard exact  |
      | ARI-INT-040 | -1:2:3                                     | 0:0:0:0:-1:2:3    | standard exact  |
      | ARI-INT-041 | -1:+2:3                                    | 0:0:0:0:0:-57:57  | standard exact  |
      | ARI-INT-042 | +1:-2:+3                                   | 0:0:0:0:0:58:3    | standard exact  |
      | ARI-INT-043 | 1:2:3:4:5:6:7                              | 1:2:3:4:5:6:7     | standard approx |
      | ARI-INT-044 | -1:2:3:4:5:6:7                             | -1:2:3:4:5:6:7    | standard approx |
      | ARI-INT-045 | 1:-2:3:-4:5:-6:7                           | 0:10:-3:4:5:6:7   | standard approx |
      | ARI-INT-046 | 5::3:30                                    | 0:0:0:5:0:3:30    | standard semi   |
      | ARI-INT-047 | 1::                                        | 0:0:0:0:1:0:0     | standard exact  |
      | ARI-INT-048 | 100 years 1200 months                      | 200:0:0:0:0:0:0   | standard approx |
      | ARI-INT-049 | 10000 weeks                                | 0:0:10000:0:0:0:0 | standard semi   |
      | ARI-INT-050 | 400 days 400 hours 400 minutes 400 seconds | 0:0:59:3:22:46:40 | standard semi   |

  Scenario Outline: Keep an interval as it is written [<case>]
    Given the interval "<text>" kept as written
    Then the interval is "<value>"

    Examples:
      | case        | text              | value             |
      | ARI-INT-051 | 90 seconds        | 0:0:0:0:0:0:90    |
      | ARI-INT-052 | 1 day 25 hours    | 0:0:0:1:25:0:0    |
      | ARI-INT-053 | 13 months         | 0:13:0:0:0:0:0    |
      | ARI-INT-054 | 1 year -1 month   | 1:-1:0:0:0:0:0    |
      | ARI-INT-055 | -1:2:3:4:5:6:7    | -1:2:3:4:5:6:7    |
      | ARI-INT-056 | 1 week -8 days    | 0:0:1:-8:0:0:0    |
      | ARI-INT-057 | 0:0:0:0:0:0:86401 | 0:0:0:0:0:0:86401 |

  Scenario Outline: Fractions spread over the smaller units [<case>]
    Given the interval "<text>"
    Then the interval is "<value>"
    And the kind of the interval is "<kind>"

    Examples:
      | case        | text               | value            | kind               |
      | ARI-INT-058 | 1.5 days           | 0:0:0:1:12:0:0   | standard estimated |
      | ARI-INT-059 | 0.5 weeks          | 0:0:0:3:12:0:0   | standard estimated |
      | ARI-INT-060 | 1.5 hours          | 0:0:0:0:1:30:0   | standard estimated |
      | ARI-INT-061 | 0.25 minutes       | 0:0:0:0:0:0:15   | standard estimated |
      | ARI-INT-062 | 0.5 seconds        | 0:0:0:0:0:0:0    | standard estimated |
      | ARI-INT-063 | 1.5 months         | 0:1:2:1:5:14:33  | standard estimated |
      | ARI-INT-064 | 0.5 years          | 0:6:0:0:0:0:0    | standard estimated |
      | ARI-INT-065 | 1.1 years          | 1:1:0:6:2:5:49   | standard estimated |
      | ARI-INT-066 | -1.5 days          | 0:0:0:-1:12:0:0  | standard estimated |
      | ARI-INT-067 | -0.5 months        | 0:0:-2:1:5:14:33 | standard estimated |
      | ARI-INT-068 | 1.999 seconds      | 0:0:0:0:0:0:1    | standard estimated |
      | ARI-INT-069 | 0.1 hours          | 0:0:0:0:0:6:0    | standard estimated |
      | ARI-INT-070 | 0.3 days           | 0:0:0:0:7:12:0   | standard estimated |
      | ARI-INT-071 | 1.5 weeks 1.5 days | 0:0:1:5:0:0:0    | standard estimated |
      | ARI-INT-072 | 0.0 days           | 0:0:0:0:0:0:0    | standard exact     |
      | ARI-INT-073 | 1.0 days           | 0:0:0:1:0:0:0    | standard semi      |

  Scenario Outline: Read an interval at its size limit [<case>]
    Given the interval "<text>"
    Then the request is "<value>"

    Examples:
      | case        | text           | value                |
      | ARI-INT-074 | 9999 years     | 9999:0:0:0:0:0:0     |
      | ARI-INT-075 | 10000 years    | 10000:0:0:0:0:0:0    |
      | ARI-INT-076 | 10001 years    | 10001:0:0:0:0:0:0    |
      | ARI-INT-077 | 119999 months  | 9999:11:0:0:0:0:0    |
      | ARI-INT-078 | 120000 months  | 10000:0:0:0:0:0:0    |
      | ARI-INT-079 | 120001 months  | 10000:1:0:0:0:0:0    |
      | ARI-INT-080 | 529999 weeks   | 0:0:529999:0:0:0:0   |
      | ARI-INT-081 | 530000 weeks   | 0:0:530000:0:0:0:0   |
      | ARI-INT-082 | 530001 weeks   | 0:0:530001:0:0:0:0   |
      | ARI-INT-083 | 3659999 days   | 0:0:522857:0:0:0:0   |
      | ARI-INT-084 | 3660000 days   | 0:0:522857:1:0:0:0   |
      | ARI-INT-085 | 3660001 days   | 0:0:522857:2:0:0:0   |
      | ARI-INT-086 | 87839999 hours | 0:0:0:0:87839999:0:0 |
      | ARI-INT-087 | 87840000 hours | 0:0:0:0:87840000:0:0 |
      | ARI-INT-088 | 87840001 hours | 0:0:0:0:87840001:0:0 |
      | ARI-INT-089 | -10000 years   | -10000:0:0:0:0:0:0   |
      | ARI-INT-090 | -10001 years   | -10001:0:0:0:0:0:0   |
      | ARI-INT-091 | -3660000 days  | 0:0:-522857:1:0:0:0  |
      | ARI-INT-092 | -3660001 days  | 0:0:-522857:2:0:0:0  |

  Scenario Outline: Texts that are no interval: refused [<case>]
    Given the interval "<text>"
    Then the request is refused

    Examples:
      | case        | text            |
      | ARI-INT-093 | ::::::1         |
      | ARI-INT-094 | 1 fortnight     |
      | ARI-INT-095 | 1:2:3:4:5:6:7:8 |
      | ARI-INT-096 | 1:x:3           |
      | ARI-INT-097 | --1 day         |
      | ARI-INT-098 | 1 day 1 day     |
      | ARI-INT-099 | 1 second 1 day  |
      | ARI-INT-100 | 1 2 days        |
      | ARI-INT-101 | 1,5 days        |
      | ARI-INT-102 | day             |
      | ARI-INT-103 | 1 day ago in    |
      | ARI-INT-104 | + day           |
      | ARI-INT-105 | :::::::         |
      | ARI-INT-106 | 9:9:9 days      |

  Scenario Outline: Texts that are no interval [<case>]
    Given the interval "<text>"
    Then the request is "<value>"

    Examples:
      | case        | text            | value          |
      | ARI-INT-107 | ::1             | 0:0:0:0:0:0:1  |
      | ARI-INT-108 | one             | 0:0:0:0:0:0:1  |
      | ARI-INT-109 | 1:2:3:4:5:6:7.5 | 1:2:3:4:5:6:7  |
      | ARI-INT-110 | 1.5:0:0         | 0:0:0:0:1:30:0 |

  Scenario Outline: Add two intervals [<case>]
    Given the interval "<first>"
    And the second interval "<second>"
    Then the sum of the interval and the second interval is "<sum>"

    Examples:
      | case        | first                                | second            | sum               |
      | ARI-INT-111 | 1 day                                | 24 hours          | 0:0:0:2:0:0:0     |
      | ARI-INT-112 | 1 day                                | -24 hours         | 0:0:0:0:0:0:0     |
      | ARI-INT-113 | 1 week                               | -8 days           | 0:0:0:-1:0:0:0    |
      | ARI-INT-114 | 1 month                              | -1 month          | 0:0:0:0:0:0:0     |
      | ARI-INT-115 | 1 month                              | -31 days          | 0:1:-4:3:0:0:0    |
      | ARI-INT-116 | 1 year                               | -13 months        | 0:-1:0:0:0:0:0    |
      | ARI-INT-117 | 23 hours                             | 1 hour            | 0:0:0:0:24:0:0    |
      | ARI-INT-118 | 23 hours 59 minutes 59 seconds       | 1 second          | 0:0:0:0:24:0:0    |
      | ARI-INT-119 | 1 day 23 hours 59 minutes 59 seconds | 1 second          | 0:0:0:2:0:0:0     |
      | ARI-INT-120 | 1 year 1 week                        | -1 year -1 week   | 0:0:0:0:0:0:0     |
      | ARI-INT-121 | 1 year -1 week                       | -1 year +1 week   | 0:0:0:0:0:0:0     |
      | ARI-INT-122 | 11 months 6 days 23 hours            | 1 month 1 hour    | 1:0:1:0:0:0:0     |
      | ARI-INT-123 | 0 seconds                            | 0 days            | 0:0:0:0:0:0:0     |
      | ARI-INT-124 | 1 hour                               | -1 day            | 0:0:0:0:-23:0:0   |
      | ARI-INT-125 | -1 hour                              | -1 day            | 0:0:0:-1:1:0:0    |
      | ARI-INT-126 | 1:2:3:4:5:6:7                        | 1:10:0:3:18:53:53 | 3:0:4:1:0:0:0     |
      | ARI-INT-127 | 0:0:0:0:0:0:1                        | 0:0:0:0:0:0:-2    | 0:0:0:0:0:0:-1    |
      | ARI-INT-128 | 9999 years                           | 1 year            | 10000:0:0:0:0:0:0 |
      | ARI-INT-129 | 6 days                               | 1 week            | 0:0:1:6:0:0:0     |

  Scenario Outline: Take one interval from another [<case>]
    Given the interval "<first>"
    And the second interval "<second>"
    Then the remainder of the interval and the second interval is "<remainder>"

    Examples:
      | case        | first                                | second            | remainder          |
      | ARI-INT-130 | 1 day                                | 24 hours          | 0:0:0:0:0:0:0      |
      | ARI-INT-131 | 1 day                                | -24 hours         | 0:0:0:2:0:0:0      |
      | ARI-INT-132 | 1 week                               | -8 days           | 0:0:2:1:0:0:0      |
      | ARI-INT-133 | 1 month                              | -1 month          | 0:2:0:0:0:0:0      |
      | ARI-INT-134 | 1 month                              | -31 days          | 0:1:4:3:0:0:0      |
      | ARI-INT-135 | 1 year                               | -13 months        | 2:1:0:0:0:0:0      |
      | ARI-INT-136 | 23 hours                             | 1 hour            | 0:0:0:0:22:0:0     |
      | ARI-INT-137 | 23 hours 59 minutes 59 seconds       | 1 second          | 0:0:0:0:23:59:58   |
      | ARI-INT-138 | 1 day 23 hours 59 minutes 59 seconds | 1 second          | 0:0:0:1:23:59:58   |
      | ARI-INT-139 | 1 year 1 week                        | -1 year -1 week   | 2:0:2:0:0:0:0      |
      | ARI-INT-140 | 1 year -1 week                       | -1 year +1 week   | 2:0:-2:0:0:0:0     |
      | ARI-INT-141 | 11 months 6 days 23 hours            | 1 month 1 hour    | 0:10:0:6:22:0:0    |
      | ARI-INT-142 | 0 seconds                            | 0 days            | 0:0:0:0:0:0:0      |
      | ARI-INT-143 | 1 hour                               | -1 day            | 0:0:0:1:1:0:0      |
      | ARI-INT-144 | -1 hour                              | -1 day            | 0:0:0:0:23:0:0     |
      | ARI-INT-145 | 1:2:3:4:5:6:7                        | 1:10:0:3:18:53:53 | 0:-8:+3:0:10:12:14 |
      | ARI-INT-146 | 0:0:0:0:0:0:1                        | 0:0:0:0:0:0:-2    | 0:0:0:0:0:0:3      |
      | ARI-INT-147 | 6 days                               | 1 week            | 0:0:0:-1:0:0:0     |

  Scenario Outline: Mixing working time with plain time gives no sum: refused [<case>]
    Given the interval "<first>"
    And the second interval "<second>"
    Then the sum of the interval and the second interval is refused

    Examples:
      | case        | first            | second          |
      | ARI-INT-148 | 1 business day   | 1 day           |
      | ARI-INT-149 | 1 hour           | 1 business hour |
      | ARI-INT-150 | 1 business month | 1 year          |

  Scenario Outline: Compare two intervals of different kinds [<case>]
    A year counts as 365.2425 days and a month as a twelfth of it.
    Given the interval "<first>"
    And the second interval "<second>"
    Then the interval compared with the second interval is "<order>"

    Examples:
      | case        | first          | second                         | order   |
      | ARI-INT-151 | 1 day          | 24 hours                       | equal   |
      | ARI-INT-152 | 1 day          | 23 hours 59 minutes 59 seconds | greater |
      | ARI-INT-153 | 1 day          | 24 hours 1 second              | less    |
      | ARI-INT-154 | 7 days         | 1 week                         | equal   |
      | ARI-INT-155 | 30 days        | 1 month                        | less    |
      | ARI-INT-156 | 31 days        | 1 month                        | greater |
      | ARI-INT-157 | 1 month        | 4 weeks                        | greater |
      | ARI-INT-158 | 12 months      | 1 year                         | equal   |
      | ARI-INT-159 | 365 days       | 1 year                         | less    |
      | ARI-INT-160 | 366 days       | 1 year                         | greater |
      | ARI-INT-161 | -1 day         | 1 day                          | less    |
      | ARI-INT-162 | -1 day         | -2 days                        | greater |
      | ARI-INT-163 | 0 seconds      | 0 years                        | equal   |
      | ARI-INT-164 | 0 seconds      | -1 second                      | greater |
      | ARI-INT-165 | 1 month -1 day | 1 month                        | less    |
      | ARI-INT-166 | 1 year         | 8765 hours                     | greater |
      | ARI-INT-167 | 1 year         | 8766 hours                     | less    |

  Scenario Outline: Turn an interval into another kind [<case>]
    Given the interval "<text>"
    When I convert the interval to "<kind>"
    Then the interval is "<value>"
    And the kind of the interval is "<now>"

    Examples:
      | case        | text            | kind   | value              | now             |
      | ARI-INT-168 | 36 hours        | exact  | 0:0:0:0:36:0:0     | standard exact  |
      | ARI-INT-169 | 36 hours        | semi   | 0:0:0:1:12:0:0     | standard semi   |
      | ARI-INT-170 | 36 hours        | approx | 0:0:0:1:12:0:0     | standard approx |
      | ARI-INT-171 | 1 day           | exact  | 0:0:0:0:24:0:0     | standard exact  |
      | ARI-INT-172 | 1 day           | semi   | 0:0:0:1:0:0:0      | standard semi   |
      | ARI-INT-173 | 1 day           | approx | 0:0:0:1:0:0:0      | standard approx |
      | ARI-INT-174 | 8 days 25 hours | exact  | 0:0:0:0:217:0:0    | standard exact  |
      | ARI-INT-175 | 8 days 25 hours | semi   | 0:0:1:2:1:0:0      | standard semi   |
      | ARI-INT-176 | 8 days 25 hours | approx | 0:0:1:2:1:0:0      | standard approx |
      | ARI-INT-177 | 1 month         | exact  | 0:0:0:0:730:29:6   | standard exact  |
      | ARI-INT-178 | 1 month         | semi   | 0:0:4:2:10:29:6    | standard semi   |
      | ARI-INT-179 | 1 month         | approx | 0:1:0:0:0:0:0      | standard approx |
      | ARI-INT-180 | 1 year          | exact  | 0:0:0:0:8765:49:12 | standard exact  |
      | ARI-INT-181 | 1 year          | semi   | 0:0:52:1:5:49:12   | standard semi   |
      | ARI-INT-182 | 1 year          | approx | 1:0:0:0:0:0:0      | standard approx |
      | ARI-INT-183 | -36 hours       | exact  | 0:0:0:0:-36:0:0    | standard exact  |
      | ARI-INT-184 | -36 hours       | semi   | 0:0:0:-1:12:0:0    | standard semi   |
      | ARI-INT-185 | -36 hours       | approx | 0:0:0:-1:12:0:0    | standard approx |
      | ARI-INT-186 | 1 month -1 day  | exact  | 0:0:0:0:706:29:6   | standard exact  |
      | ARI-INT-187 | 1 month -1 day  | semi   | 0:0:4:1:10:29:6    | standard semi   |
      | ARI-INT-188 | 1 month -1 day  | approx | 0:1:0:-1:0:0:0     | standard approx |
      | ARI-INT-189 | 0 seconds       | exact  | 0:0:0:0:0:0:0      | standard exact  |
      | ARI-INT-190 | 0 seconds       | semi   | 0:0:0:0:0:0:0      | standard semi   |
      | ARI-INT-191 | 0 seconds       | approx | 0:0:0:0:0:0:0      | standard approx |

  Scenario: A failed interval text and then a good one
    Given the interval "1 fortnight"
    Then the request is refused
    Given the interval "1 day"
    And the second interval "2 hours"
    Then the interval is "0:0:0:1:0:0:0"
    And the sum of the interval and the second interval is "0:0:0:1:2:0:0"

  Scenario: Adding an interval does not change the interval
    Given the date "2040-01-31 12:00:00"
    And the second date "2040-01-31 12:00:00"
    When I add "1 month 25 hours"
    Then the interval is "0:1:0:1:1:0:0"
    And the date is "2040-03-01 13:00:00"
    When I add the interval to the date
    Then the date is "2040-04-02 14:00:00"
    And the interval is "0:1:0:1:1:0:0"
    And the second date is "2040-01-31 12:00:00"

  @suspected-bug
  Scenario: A step past the last year leaves the date usable
    Given the date "9999-06-01 12:00:00"
    When I add "1 year"
    Then the request is refused
    And the date is "9999-06-01 12:00:00"
    When I add "1 month"
    Then the date is "9999-07-01 12:00:00"

  Scenario: A step into a skipped hour and the same step back
    Given the date "2040-03-10 02:30:00 America/New_York"
    When I add "1 day"
    Then the date with its zone is "2040-03-11 03:30:00 EDT -0400"
    When I subtract "1 day"
    Then the date with its zone is "2040-03-10 03:30:00 EST -0500"

  Scenario: Two single days and one step of two days over a skipped hour
    Given the date "2040-03-10 02:30:00 America/New_York"
    When I add "1 day"
    And I add "1 day"
    Then the date with its zone is "2040-03-12 03:30:00 EDT -0400"
    When I read the date "2040-03-10 02:30:00 America/New_York"
    And I add "2 days"
    Then the date with its zone is "2040-03-12 02:30:00 EDT -0400"
