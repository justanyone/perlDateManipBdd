@edge-arithmetic
Feature: Months and years at the ends of months
  Years and months move together first and the day is cut to the month's length. Weeks and
  days follow, then the clock. Steps that were cut do not come back when reversed.

  Scenario Outline: Whole months from days 28 to 31 [<case>]
    Given the date "<date> 12:00:00"
    When I add "<interval>"
    Then the date is "<result>"

    Examples:
      | case        | date       | interval   | result              |
      | ARI-MON-001 | 2039-01-29 | 1 month    | 2039-02-28 12:00:00 |
      | ARI-MON-002 | 2039-01-29 | -1 month   | 2038-12-29 12:00:00 |
      | ARI-MON-003 | 2039-01-29 | 2 months   | 2039-03-29 12:00:00 |
      | ARI-MON-004 | 2039-01-29 | -2 months  | 2038-11-29 12:00:00 |
      | ARI-MON-005 | 2039-01-29 | 3 months   | 2039-04-29 12:00:00 |
      | ARI-MON-006 | 2039-01-29 | 11 months  | 2039-12-29 12:00:00 |
      | ARI-MON-007 | 2039-01-29 | 13 months  | 2040-02-29 12:00:00 |
      | ARI-MON-008 | 2039-01-29 | -11 months | 2038-02-28 12:00:00 |
      | ARI-MON-009 | 2039-01-30 | 1 month    | 2039-02-28 12:00:00 |
      | ARI-MON-010 | 2039-01-30 | -1 month   | 2038-12-30 12:00:00 |
      | ARI-MON-011 | 2039-01-30 | 2 months   | 2039-03-30 12:00:00 |
      | ARI-MON-012 | 2039-01-30 | -2 months  | 2038-11-30 12:00:00 |
      | ARI-MON-013 | 2039-01-30 | 3 months   | 2039-04-30 12:00:00 |
      | ARI-MON-014 | 2039-01-30 | 11 months  | 2039-12-30 12:00:00 |
      | ARI-MON-015 | 2039-01-30 | 13 months  | 2040-02-29 12:00:00 |
      | ARI-MON-016 | 2039-01-30 | -11 months | 2038-02-28 12:00:00 |
      | ARI-MON-017 | 2040-01-30 | 1 month    | 2040-02-29 12:00:00 |
      | ARI-MON-018 | 2040-01-30 | -1 month   | 2039-12-30 12:00:00 |
      | ARI-MON-019 | 2040-01-30 | 2 months   | 2040-03-30 12:00:00 |
      | ARI-MON-020 | 2040-01-30 | -2 months  | 2039-11-30 12:00:00 |
      | ARI-MON-021 | 2040-01-30 | 3 months   | 2040-04-30 12:00:00 |
      | ARI-MON-022 | 2040-01-30 | 11 months  | 2040-12-30 12:00:00 |
      | ARI-MON-023 | 2040-01-30 | 13 months  | 2041-02-28 12:00:00 |
      | ARI-MON-024 | 2040-01-30 | -11 months | 2039-02-28 12:00:00 |
      | ARI-MON-025 | 2040-01-31 | 1 month    | 2040-02-29 12:00:00 |
      | ARI-MON-026 | 2040-01-31 | -1 month   | 2039-12-31 12:00:00 |
      | ARI-MON-027 | 2040-01-31 | 2 months   | 2040-03-31 12:00:00 |
      | ARI-MON-028 | 2040-01-31 | -2 months  | 2039-11-30 12:00:00 |
      | ARI-MON-029 | 2040-01-31 | 3 months   | 2040-04-30 12:00:00 |
      | ARI-MON-030 | 2040-01-31 | 11 months  | 2040-12-31 12:00:00 |
      | ARI-MON-031 | 2040-01-31 | 13 months  | 2041-02-28 12:00:00 |
      | ARI-MON-032 | 2040-01-31 | -11 months | 2039-02-28 12:00:00 |
      | ARI-MON-033 | 2040-03-31 | 1 month    | 2040-04-30 12:00:00 |
      | ARI-MON-034 | 2040-03-31 | -1 month   | 2040-02-29 12:00:00 |
      | ARI-MON-035 | 2040-03-31 | 2 months   | 2040-05-31 12:00:00 |
      | ARI-MON-036 | 2040-03-31 | -2 months  | 2040-01-31 12:00:00 |
      | ARI-MON-037 | 2040-03-31 | 3 months   | 2040-06-30 12:00:00 |
      | ARI-MON-038 | 2040-03-31 | 11 months  | 2041-02-28 12:00:00 |
      | ARI-MON-039 | 2040-03-31 | 13 months  | 2041-04-30 12:00:00 |
      | ARI-MON-040 | 2040-03-31 | -11 months | 2039-04-30 12:00:00 |
      | ARI-MON-041 | 2040-05-31 | 1 month    | 2040-06-30 12:00:00 |
      | ARI-MON-042 | 2040-05-31 | -1 month   | 2040-04-30 12:00:00 |
      | ARI-MON-043 | 2040-05-31 | 2 months   | 2040-07-31 12:00:00 |
      | ARI-MON-044 | 2040-05-31 | -2 months  | 2040-03-31 12:00:00 |
      | ARI-MON-045 | 2040-05-31 | 3 months   | 2040-08-31 12:00:00 |
      | ARI-MON-046 | 2040-05-31 | 11 months  | 2041-04-30 12:00:00 |
      | ARI-MON-047 | 2040-05-31 | 13 months  | 2041-06-30 12:00:00 |
      | ARI-MON-048 | 2040-05-31 | -11 months | 2039-06-30 12:00:00 |
      | ARI-MON-049 | 2039-12-31 | 1 month    | 2040-01-31 12:00:00 |
      | ARI-MON-050 | 2039-12-31 | -1 month   | 2039-11-30 12:00:00 |
      | ARI-MON-051 | 2039-12-31 | 2 months   | 2040-02-29 12:00:00 |
      | ARI-MON-052 | 2039-12-31 | -2 months  | 2039-10-31 12:00:00 |
      | ARI-MON-053 | 2039-12-31 | 3 months   | 2040-03-31 12:00:00 |
      | ARI-MON-054 | 2039-12-31 | 11 months  | 2040-11-30 12:00:00 |
      | ARI-MON-055 | 2039-12-31 | 13 months  | 2041-01-31 12:00:00 |
      | ARI-MON-056 | 2039-12-31 | -11 months | 2039-01-31 12:00:00 |
      | ARI-MON-057 | 2040-02-29 | 1 month    | 2040-03-29 12:00:00 |
      | ARI-MON-058 | 2040-02-29 | -1 month   | 2040-01-29 12:00:00 |
      | ARI-MON-059 | 2040-02-29 | 2 months   | 2040-04-29 12:00:00 |
      | ARI-MON-060 | 2040-02-29 | -2 months  | 2039-12-29 12:00:00 |
      | ARI-MON-061 | 2040-02-29 | 3 months   | 2040-05-29 12:00:00 |
      | ARI-MON-062 | 2040-02-29 | 11 months  | 2041-01-29 12:00:00 |
      | ARI-MON-063 | 2040-02-29 | 13 months  | 2041-03-29 12:00:00 |
      | ARI-MON-064 | 2040-02-29 | -11 months | 2039-03-29 12:00:00 |
      | ARI-MON-065 | 2039-02-28 | 1 month    | 2039-03-28 12:00:00 |
      | ARI-MON-066 | 2039-02-28 | -1 month   | 2039-01-28 12:00:00 |
      | ARI-MON-067 | 2039-02-28 | 2 months   | 2039-04-28 12:00:00 |
      | ARI-MON-068 | 2039-02-28 | -2 months  | 2038-12-28 12:00:00 |
      | ARI-MON-069 | 2039-02-28 | 3 months   | 2039-05-28 12:00:00 |
      | ARI-MON-070 | 2039-02-28 | 11 months  | 2040-01-28 12:00:00 |
      | ARI-MON-071 | 2039-02-28 | 13 months  | 2040-03-28 12:00:00 |
      | ARI-MON-072 | 2039-02-28 | -11 months | 2038-03-28 12:00:00 |
      | ARI-MON-073 | 2100-01-31 | 1 month    | 2100-02-28 12:00:00 |
      | ARI-MON-074 | 2100-01-31 | -1 month   | 2099-12-31 12:00:00 |
      | ARI-MON-075 | 2100-01-31 | 2 months   | 2100-03-31 12:00:00 |
      | ARI-MON-076 | 2100-01-31 | -2 months  | 2099-11-30 12:00:00 |
      | ARI-MON-077 | 2100-01-31 | 3 months   | 2100-04-30 12:00:00 |
      | ARI-MON-078 | 2100-01-31 | 11 months  | 2100-12-31 12:00:00 |
      | ARI-MON-079 | 2100-01-31 | 13 months  | 2101-02-28 12:00:00 |
      | ARI-MON-080 | 2100-01-31 | -11 months | 2099-02-28 12:00:00 |

  Scenario Outline: Whole years from the end of February [<case>]
    Given the date "<date> 12:00:00"
    When I add "<interval>"
    Then the date is "<result>"

    Examples:
      | case        | date       | interval  | result              |
      | ARI-MON-081 | 2040-02-29 | 1 year    | 2041-02-28 12:00:00 |
      | ARI-MON-082 | 2040-02-29 | -1 year   | 2039-02-28 12:00:00 |
      | ARI-MON-083 | 2040-02-29 | 4 years   | 2044-02-29 12:00:00 |
      | ARI-MON-084 | 2040-02-29 | 8 years   | 2048-02-29 12:00:00 |
      | ARI-MON-085 | 2040-02-29 | 100 years | 2140-02-29 12:00:00 |
      | ARI-MON-086 | 2040-02-29 | 400 years | 2440-02-29 12:00:00 |
      | ARI-MON-087 | 2040-02-29 | 12 months | 2041-02-28 12:00:00 |
      | ARI-MON-088 | 2040-02-29 | 48 months | 2044-02-29 12:00:00 |
      | ARI-MON-089 | 2040-02-29 | -4 years  | 2036-02-29 12:00:00 |
      | ARI-MON-090 | 2000-02-29 | 1 year    | 2001-02-28 12:00:00 |
      | ARI-MON-091 | 2000-02-29 | -1 year   | 1999-02-28 12:00:00 |
      | ARI-MON-092 | 2000-02-29 | 4 years   | 2004-02-29 12:00:00 |
      | ARI-MON-093 | 2000-02-29 | 8 years   | 2008-02-29 12:00:00 |
      | ARI-MON-094 | 2000-02-29 | 100 years | 2100-02-28 12:00:00 |
      | ARI-MON-095 | 2000-02-29 | 400 years | 2400-02-29 12:00:00 |
      | ARI-MON-096 | 2000-02-29 | 12 months | 2001-02-28 12:00:00 |
      | ARI-MON-097 | 2000-02-29 | 48 months | 2004-02-29 12:00:00 |
      | ARI-MON-098 | 2000-02-29 | -4 years  | 1996-02-29 12:00:00 |
      | ARI-MON-099 | 2096-02-29 | 1 year    | 2097-02-28 12:00:00 |
      | ARI-MON-100 | 2096-02-29 | -1 year   | 2095-02-28 12:00:00 |
      | ARI-MON-101 | 2096-02-29 | 4 years   | 2100-02-28 12:00:00 |
      | ARI-MON-102 | 2096-02-29 | 8 years   | 2104-02-29 12:00:00 |
      | ARI-MON-103 | 2096-02-29 | 100 years | 2196-02-29 12:00:00 |
      | ARI-MON-104 | 2096-02-29 | 400 years | 2496-02-29 12:00:00 |
      | ARI-MON-105 | 2096-02-29 | 12 months | 2097-02-28 12:00:00 |
      | ARI-MON-106 | 2096-02-29 | 48 months | 2100-02-28 12:00:00 |
      | ARI-MON-107 | 2096-02-29 | -4 years  | 2092-02-29 12:00:00 |
      | ARI-MON-108 | 0004-02-29 | 1 year    | 0005-02-28 12:00:00 |
      | ARI-MON-109 | 0004-02-29 | -1 year   | 0003-02-28 12:00:00 |
      | ARI-MON-110 | 0004-02-29 | 4 years   | 0008-02-29 12:00:00 |
      | ARI-MON-111 | 0004-02-29 | 8 years   | 0012-02-29 12:00:00 |
      | ARI-MON-112 | 0004-02-29 | 100 years | 0104-02-29 12:00:00 |
      | ARI-MON-113 | 0004-02-29 | 400 years | 0404-02-29 12:00:00 |
      | ARI-MON-114 | 0004-02-29 | 12 months | 0005-02-28 12:00:00 |
      | ARI-MON-115 | 0004-02-29 | 48 months | 0008-02-29 12:00:00 |
      | ARI-MON-116 | 2039-02-28 | 1 year    | 2040-02-28 12:00:00 |
      | ARI-MON-117 | 2039-02-28 | -1 year   | 2038-02-28 12:00:00 |
      | ARI-MON-118 | 2039-02-28 | 4 years   | 2043-02-28 12:00:00 |
      | ARI-MON-119 | 2039-02-28 | 8 years   | 2047-02-28 12:00:00 |
      | ARI-MON-120 | 2039-02-28 | 100 years | 2139-02-28 12:00:00 |
      | ARI-MON-121 | 2039-02-28 | 400 years | 2439-02-28 12:00:00 |
      | ARI-MON-122 | 2039-02-28 | 12 months | 2040-02-28 12:00:00 |
      | ARI-MON-123 | 2039-02-28 | 48 months | 2043-02-28 12:00:00 |
      | ARI-MON-124 | 2039-02-28 | -4 years  | 2035-02-28 12:00:00 |
      | ARI-MON-125 | 2041-03-01 | 1 year    | 2042-03-01 12:00:00 |
      | ARI-MON-126 | 2041-03-01 | -1 year   | 2040-03-01 12:00:00 |
      | ARI-MON-127 | 2041-03-01 | 4 years   | 2045-03-01 12:00:00 |
      | ARI-MON-128 | 2041-03-01 | 8 years   | 2049-03-01 12:00:00 |
      | ARI-MON-129 | 2041-03-01 | 100 years | 2141-03-01 12:00:00 |
      | ARI-MON-130 | 2041-03-01 | 400 years | 2441-03-01 12:00:00 |
      | ARI-MON-131 | 2041-03-01 | 12 months | 2042-03-01 12:00:00 |
      | ARI-MON-132 | 2041-03-01 | 48 months | 2045-03-01 12:00:00 |
      | ARI-MON-133 | 2041-03-01 | -4 years  | 2037-03-01 12:00:00 |

  Scenario Outline: Mixed steps are taken from the largest unit down [<case>]
    Given the date "<date> 12:00:00"
    When I add "<interval>"
    Then the date is "<result>"

    Examples:
      | case        | date       | interval                                             | result              |
      | ARI-MON-134 | 2040-01-31 | 1 month 1 day                                        | 2040-03-01 12:00:00 |
      | ARI-MON-135 | 2040-01-31 | 1 month -1 day                                       | 2040-02-28 12:00:00 |
      | ARI-MON-136 | 2040-01-31 | -1 month 1 day                                       | 2039-12-30 12:00:00 |
      | ARI-MON-137 | 2040-01-31 | -1 month -1 day                                      | 2039-12-30 12:00:00 |
      | ARI-MON-138 | 2040-01-31 | 1 month 1 week                                       | 2040-03-07 12:00:00 |
      | ARI-MON-139 | 2040-01-31 | 1 year 1 month                                       | 2041-02-28 12:00:00 |
      | ARI-MON-140 | 2040-01-31 | 1 year -1 month                                      | 2040-12-31 12:00:00 |
      | ARI-MON-141 | 2040-01-31 | -1 year 1 month                                      | 2038-12-31 12:00:00 |
      | ARI-MON-142 | 2040-01-31 | 1 month 24 hours                                     | 2040-03-01 12:00:00 |
      | ARI-MON-143 | 2040-01-31 | 1 month -24 hours                                    | 2040-02-28 12:00:00 |
      | ARI-MON-144 | 2040-01-31 | 1 year 1 month 1 week 1 day 1 hour 1 minute 1 second | 2041-03-08 13:01:01 |
      | ARI-MON-145 | 2040-01-31 | 0:1:-1:7:0:0:0                                       | 2040-02-15 12:00:00 |
      | ARI-MON-146 | 2040-01-31 | 0:0:4:3:0:0:0                                        | 2040-03-02 12:00:00 |
      | ARI-MON-147 | 2040-01-31 | 0:1:0:0:-12:0:1                                      | 2040-02-28 23:59:59 |
      | ARI-MON-148 | 2039-01-31 | 1 month 1 day                                        | 2039-03-01 12:00:00 |
      | ARI-MON-149 | 2039-01-31 | 1 month -1 day                                       | 2039-02-27 12:00:00 |
      | ARI-MON-150 | 2039-01-31 | -1 month 1 day                                       | 2038-12-30 12:00:00 |
      | ARI-MON-151 | 2039-01-31 | -1 month -1 day                                      | 2038-12-30 12:00:00 |
      | ARI-MON-152 | 2039-01-31 | 1 month 1 week                                       | 2039-03-07 12:00:00 |
      | ARI-MON-153 | 2039-01-31 | 1 year 1 month                                       | 2040-02-29 12:00:00 |
      | ARI-MON-154 | 2039-01-31 | 1 year -1 month                                      | 2039-12-31 12:00:00 |
      | ARI-MON-155 | 2039-01-31 | -1 year 1 month                                      | 2037-12-31 12:00:00 |
      | ARI-MON-156 | 2039-01-31 | 1 month 24 hours                                     | 2039-03-01 12:00:00 |
      | ARI-MON-157 | 2039-01-31 | 1 month -24 hours                                    | 2039-02-27 12:00:00 |
      | ARI-MON-158 | 2039-01-31 | 1 year 1 month 1 week 1 day 1 hour 1 minute 1 second | 2040-03-08 13:01:01 |
      | ARI-MON-159 | 2039-01-31 | 0:1:-1:7:0:0:0                                       | 2039-02-14 12:00:00 |
      | ARI-MON-160 | 2039-01-31 | 0:0:4:3:0:0:0                                        | 2039-03-03 12:00:00 |
      | ARI-MON-161 | 2039-01-31 | 0:1:0:0:-12:0:1                                      | 2039-02-27 23:59:59 |
      | ARI-MON-162 | 2040-03-31 | 1 month 1 day                                        | 2040-05-01 12:00:00 |
      | ARI-MON-163 | 2040-03-31 | 1 month -1 day                                       | 2040-04-29 12:00:00 |
      | ARI-MON-164 | 2040-03-31 | -1 month 1 day                                       | 2040-02-28 12:00:00 |
      | ARI-MON-165 | 2040-03-31 | -1 month -1 day                                      | 2040-02-28 12:00:00 |
      | ARI-MON-166 | 2040-03-31 | 1 month 1 week                                       | 2040-05-07 12:00:00 |
      | ARI-MON-167 | 2040-03-31 | 1 year 1 month                                       | 2041-04-30 12:00:00 |
      | ARI-MON-168 | 2040-03-31 | 1 year -1 month                                      | 2041-02-28 12:00:00 |
      | ARI-MON-169 | 2040-03-31 | -1 year 1 month                                      | 2039-02-28 12:00:00 |
      | ARI-MON-170 | 2040-03-31 | 1 month 24 hours                                     | 2040-05-01 12:00:00 |
      | ARI-MON-171 | 2040-03-31 | 1 month -24 hours                                    | 2040-04-29 12:00:00 |
      | ARI-MON-172 | 2040-03-31 | 1 year 1 month 1 week 1 day 1 hour 1 minute 1 second | 2041-05-08 13:01:01 |
      | ARI-MON-173 | 2040-03-31 | 0:1:-1:7:0:0:0                                       | 2040-04-16 12:00:00 |
      | ARI-MON-174 | 2040-03-31 | 0:0:4:3:0:0:0                                        | 2040-05-01 12:00:00 |
      | ARI-MON-175 | 2040-03-31 | 0:1:0:0:-12:0:1                                      | 2040-04-29 23:59:59 |
      | ARI-MON-176 | 2039-12-31 | 1 month 1 day                                        | 2040-02-01 12:00:00 |
      | ARI-MON-177 | 2039-12-31 | 1 month -1 day                                       | 2040-01-30 12:00:00 |
      | ARI-MON-178 | 2039-12-31 | -1 month 1 day                                       | 2039-11-29 12:00:00 |
      | ARI-MON-179 | 2039-12-31 | -1 month -1 day                                      | 2039-11-29 12:00:00 |
      | ARI-MON-180 | 2039-12-31 | 1 month 1 week                                       | 2040-02-07 12:00:00 |
      | ARI-MON-181 | 2039-12-31 | 1 year 1 month                                       | 2041-01-31 12:00:00 |
      | ARI-MON-182 | 2039-12-31 | 1 year -1 month                                      | 2040-11-30 12:00:00 |
      | ARI-MON-183 | 2039-12-31 | -1 year 1 month                                      | 2038-11-30 12:00:00 |
      | ARI-MON-184 | 2039-12-31 | 1 month 24 hours                                     | 2040-02-01 12:00:00 |
      | ARI-MON-185 | 2039-12-31 | 1 month -24 hours                                    | 2040-01-30 12:00:00 |
      | ARI-MON-186 | 2039-12-31 | 1 year 1 month 1 week 1 day 1 hour 1 minute 1 second | 2041-02-08 13:01:01 |
      | ARI-MON-187 | 2039-12-31 | 0:1:-1:7:0:0:0                                       | 2040-01-17 12:00:00 |
      | ARI-MON-188 | 2039-12-31 | 0:0:4:3:0:0:0                                        | 2040-01-31 12:00:00 |
      | ARI-MON-189 | 2039-12-31 | 0:1:0:0:-12:0:1                                      | 2040-01-30 23:59:59 |

  Scenario Outline: Subtract mixed steps [<case>]
    Given the date "<date> 12:00:00"
    When I subtract "<interval>"
    Then the date is "<result>"

    Examples:
      | case        | date       | interval        | result              |
      | ARI-MON-190 | 2040-03-31 | 1 month         | 2040-02-29 12:00:00 |
      | ARI-MON-191 | 2040-03-31 | 1 year          | 2039-03-31 12:00:00 |
      | ARI-MON-192 | 2040-03-31 | 1 day           | 2040-03-30 12:00:00 |
      | ARI-MON-193 | 2040-03-31 | 1 month 1 day   | 2040-02-28 12:00:00 |
      | ARI-MON-194 | 2040-03-31 | 1 year 1 day    | 2039-03-30 12:00:00 |
      | ARI-MON-195 | 2040-03-31 | -1 month        | 2040-04-30 12:00:00 |
      | ARI-MON-196 | 2040-03-31 | 1 week 1 second | 2040-03-24 11:59:59 |
      | ARI-MON-197 | 2040-03-31 | 4 years         | 2036-03-31 12:00:00 |
      | ARI-MON-198 | 2040-03-31 | 1 month -1 day  | 2040-03-01 12:00:00 |
      | ARI-MON-199 | 2040-02-29 | 1 month         | 2040-01-29 12:00:00 |
      | ARI-MON-200 | 2040-02-29 | 1 year          | 2039-02-28 12:00:00 |
      | ARI-MON-201 | 2040-02-29 | 1 day           | 2040-02-28 12:00:00 |
      | ARI-MON-202 | 2040-02-29 | 1 month 1 day   | 2040-01-28 12:00:00 |
      | ARI-MON-203 | 2040-02-29 | 1 year 1 day    | 2039-02-27 12:00:00 |
      | ARI-MON-204 | 2040-02-29 | -1 month        | 2040-03-29 12:00:00 |
      | ARI-MON-205 | 2040-02-29 | 1 week 1 second | 2040-02-22 11:59:59 |
      | ARI-MON-206 | 2040-02-29 | 4 years         | 2036-02-29 12:00:00 |
      | ARI-MON-207 | 2040-02-29 | 1 month -1 day  | 2040-01-30 12:00:00 |
      | ARI-MON-208 | 2040-03-01 | 1 month         | 2040-02-01 12:00:00 |
      | ARI-MON-209 | 2040-03-01 | 1 year          | 2039-03-01 12:00:00 |
      | ARI-MON-210 | 2040-03-01 | 1 day           | 2040-02-29 12:00:00 |
      | ARI-MON-211 | 2040-03-01 | 1 month 1 day   | 2040-01-31 12:00:00 |
      | ARI-MON-212 | 2040-03-01 | 1 year 1 day    | 2039-02-28 12:00:00 |
      | ARI-MON-213 | 2040-03-01 | -1 month        | 2040-04-01 12:00:00 |
      | ARI-MON-214 | 2040-03-01 | 1 week 1 second | 2040-02-23 11:59:59 |
      | ARI-MON-215 | 2040-03-01 | 4 years         | 2036-03-01 12:00:00 |
      | ARI-MON-216 | 2040-03-01 | 1 month -1 day  | 2040-02-02 12:00:00 |
      | ARI-MON-217 | 2039-03-01 | 1 month         | 2039-02-01 12:00:00 |
      | ARI-MON-218 | 2039-03-01 | 1 year          | 2038-03-01 12:00:00 |
      | ARI-MON-219 | 2039-03-01 | 1 day           | 2039-02-28 12:00:00 |
      | ARI-MON-220 | 2039-03-01 | 1 month 1 day   | 2039-01-31 12:00:00 |
      | ARI-MON-221 | 2039-03-01 | 1 year 1 day    | 2038-02-28 12:00:00 |
      | ARI-MON-222 | 2039-03-01 | -1 month        | 2039-04-01 12:00:00 |
      | ARI-MON-223 | 2039-03-01 | 1 week 1 second | 2039-02-22 11:59:59 |
      | ARI-MON-224 | 2039-03-01 | 4 years         | 2035-03-01 12:00:00 |
      | ARI-MON-225 | 2039-03-01 | 1 month -1 day  | 2039-02-02 12:00:00 |
      | ARI-MON-226 | 2040-01-01 | 1 month         | 2039-12-01 12:00:00 |
      | ARI-MON-227 | 2040-01-01 | 1 year          | 2039-01-01 12:00:00 |
      | ARI-MON-228 | 2040-01-01 | 1 day           | 2039-12-31 12:00:00 |
      | ARI-MON-229 | 2040-01-01 | 1 month 1 day   | 2039-11-30 12:00:00 |
      | ARI-MON-230 | 2040-01-01 | 1 year 1 day    | 2038-12-31 12:00:00 |
      | ARI-MON-231 | 2040-01-01 | -1 month        | 2040-02-01 12:00:00 |
      | ARI-MON-232 | 2040-01-01 | 1 week 1 second | 2039-12-25 11:59:59 |
      | ARI-MON-233 | 2040-01-01 | 4 years         | 2036-01-01 12:00:00 |
      | ARI-MON-234 | 2040-01-01 | 1 month -1 day  | 2039-12-02 12:00:00 |

  Scenario Outline: Add an interval and take the same interval away [<case>]
    Given the date "<date> 12:00:00"
    When I add "<there>"
    And I subtract "<there>"
    Then the date is "<after>"

    Examples:
      | case        | date       | there         | after               |
      | ARI-MON-235 | 2040-01-31 | 1 month       | 2040-01-29 12:00:00 |
      | ARI-MON-236 | 2040-01-31 | 2 months      | 2040-01-31 12:00:00 |
      | ARI-MON-237 | 2040-01-31 | 1 year        | 2040-01-31 12:00:00 |
      | ARI-MON-238 | 2040-01-31 | 1 month 1 day | 2040-01-31 12:00:00 |
      | ARI-MON-239 | 2040-01-31 | 31 days       | 2040-01-31 12:00:00 |
      | ARI-MON-240 | 2040-01-31 | 744 hours     | 2040-01-31 12:00:00 |
      | ARI-MON-241 | 2040-01-29 | 1 month       | 2040-01-29 12:00:00 |
      | ARI-MON-242 | 2040-01-29 | 2 months      | 2040-01-29 12:00:00 |
      | ARI-MON-243 | 2040-01-29 | 1 year        | 2040-01-29 12:00:00 |
      | ARI-MON-244 | 2040-01-29 | 1 month 1 day | 2040-01-31 12:00:00 |
      | ARI-MON-245 | 2040-01-29 | 31 days       | 2040-01-29 12:00:00 |
      | ARI-MON-246 | 2040-01-29 | 744 hours     | 2040-01-29 12:00:00 |
      | ARI-MON-247 | 2040-03-31 | 1 month       | 2040-03-30 12:00:00 |
      | ARI-MON-248 | 2040-03-31 | 2 months      | 2040-03-31 12:00:00 |
      | ARI-MON-249 | 2040-03-31 | 1 year        | 2040-03-31 12:00:00 |
      | ARI-MON-250 | 2040-03-31 | 1 month 1 day | 2040-03-31 12:00:00 |
      | ARI-MON-251 | 2040-03-31 | 31 days       | 2040-03-31 12:00:00 |
      | ARI-MON-252 | 2040-03-31 | 744 hours     | 2040-03-31 12:00:00 |
      | ARI-MON-253 | 2040-02-29 | 1 month       | 2040-02-29 12:00:00 |
      | ARI-MON-254 | 2040-02-29 | 2 months      | 2040-02-29 12:00:00 |
      | ARI-MON-255 | 2040-02-29 | 1 year        | 2040-02-28 12:00:00 |
      | ARI-MON-256 | 2040-02-29 | 1 month 1 day | 2040-02-28 12:00:00 |
      | ARI-MON-257 | 2040-02-29 | 31 days       | 2040-02-29 12:00:00 |
      | ARI-MON-258 | 2040-02-29 | 744 hours     | 2040-02-29 12:00:00 |
      | ARI-MON-259 | 2040-12-31 | 1 month       | 2040-12-31 12:00:00 |
      | ARI-MON-260 | 2040-12-31 | 2 months      | 2040-12-28 12:00:00 |
      | ARI-MON-261 | 2040-12-31 | 1 year        | 2040-12-31 12:00:00 |
      | ARI-MON-262 | 2040-12-31 | 1 month 1 day | 2040-12-31 12:00:00 |
      | ARI-MON-263 | 2040-12-31 | 31 days       | 2040-12-31 12:00:00 |
      | ARI-MON-264 | 2040-12-31 | 744 hours     | 2040-12-31 12:00:00 |
      | ARI-MON-265 | 2039-12-01 | 1 month       | 2039-12-01 12:00:00 |
      | ARI-MON-266 | 2039-12-01 | 2 months      | 2039-12-01 12:00:00 |
      | ARI-MON-267 | 2039-12-01 | 1 year        | 2039-12-01 12:00:00 |
      | ARI-MON-268 | 2039-12-01 | 1 month 1 day | 2039-12-01 12:00:00 |
      | ARI-MON-269 | 2039-12-01 | 31 days       | 2039-12-01 12:00:00 |
      | ARI-MON-270 | 2039-12-01 | 744 hours     | 2039-12-01 12:00:00 |

  Scenario Outline: Three single months and one step of three months [<case>]
    Given the date "<date> 12:00:00"
    When I add "1 month"
    And I add "1 month"
    And I add "1 month"
    Then the date is "<steps>"

    Examples:
      | case        | date       | steps               |
      | ARI-MON-271 | 2039-12-31 | 2040-03-29 12:00:00 |
      | ARI-MON-272 | 2039-11-30 | 2040-02-29 12:00:00 |
      | ARI-MON-273 | 2040-01-31 | 2040-04-29 12:00:00 |
      | ARI-MON-274 | 2040-01-30 | 2040-04-29 12:00:00 |
      | ARI-MON-275 | 2040-05-31 | 2040-08-30 12:00:00 |
      | ARI-MON-276 | 2040-08-31 | 2040-11-30 12:00:00 |
      | ARI-MON-277 | 2039-01-29 | 2039-04-28 12:00:00 |

  Scenario Outline: Find a date from which an interval leads to the given one [<case>]
    Refused means that no start exists.
    Given the date "<date> 12:00:00"
    When I find the date that reaches it by adding "<interval>"
    Then the request is "<start>"

    Examples:
      | case        | date       | interval       | start               |
      | ARI-MON-278 | 2040-02-29 | 1 month        | 2040-01-29 12:00:00 |
      | ARI-MON-279 | 2040-02-29 | -1 month       | 2040-03-29 12:00:00 |
      | ARI-MON-280 | 2040-02-29 | 1 month 1 day  | 2040-01-28 12:00:00 |
      | ARI-MON-281 | 2040-02-29 | 1 month -1 day | 2040-02-01 12:00:00 |
      | ARI-MON-282 | 2040-02-29 | 1 month 1 week | 2040-01-22 12:00:00 |
      | ARI-MON-283 | 2039-02-28 | 1 month        | 2039-01-28 12:00:00 |
      | ARI-MON-284 | 2039-02-28 | -1 month       | 2039-03-28 12:00:00 |
      | ARI-MON-285 | 2039-02-28 | 1 year         | 2038-02-28 12:00:00 |
      | ARI-MON-286 | 2039-02-28 | -1 year        | 2040-02-28 12:00:00 |
      | ARI-MON-287 | 2039-02-28 | 1 month 1 day  | 2039-01-27 12:00:00 |
      | ARI-MON-288 | 2039-02-28 | 1 month -1 day | 2039-02-01 12:00:00 |
      | ARI-MON-289 | 2039-02-28 | 1 month 1 week | 2039-01-21 12:00:00 |
      | ARI-MON-290 | 2040-03-31 | 1 year         | 2039-03-31 12:00:00 |
      | ARI-MON-291 | 2040-03-31 | -1 year        | 2041-03-31 12:00:00 |
      | ARI-MON-292 | 2040-03-31 | 1 month -1 day | 2040-03-01 12:00:00 |
      | ARI-MON-293 | 2040-03-31 | 1 month 1 week | 2040-02-24 12:00:00 |
      | ARI-MON-294 | 2040-04-30 | 1 month        | 2040-03-30 12:00:00 |
      | ARI-MON-295 | 2040-04-30 | -1 month       | 2040-05-30 12:00:00 |
      | ARI-MON-296 | 2040-04-30 | 1 year         | 2039-04-30 12:00:00 |
      | ARI-MON-297 | 2040-04-30 | -1 year        | 2041-04-30 12:00:00 |
      | ARI-MON-298 | 2040-04-30 | 1 month 1 day  | 2040-03-29 12:00:00 |
      | ARI-MON-299 | 2040-04-30 | 1 month -1 day | 2040-04-01 12:00:00 |
      | ARI-MON-300 | 2040-04-30 | 1 month 1 week | 2040-03-23 12:00:00 |
      | ARI-MON-301 | 2040-03-01 | 1 month        | 2040-02-01 12:00:00 |
      | ARI-MON-302 | 2040-03-01 | -1 month       | 2040-04-01 12:00:00 |
      | ARI-MON-303 | 2040-03-01 | 1 year         | 2039-03-01 12:00:00 |
      | ARI-MON-304 | 2040-03-01 | -1 year        | 2041-03-01 12:00:00 |
      | ARI-MON-305 | 2040-03-01 | 1 month 1 day  | 2040-01-31 12:00:00 |
      | ARI-MON-306 | 2040-03-01 | 1 month -1 day | 2040-02-02 12:00:00 |
      | ARI-MON-307 | 2040-03-01 | 1 month 1 week | 2040-01-23 12:00:00 |
      | ARI-MON-308 | 2041-02-28 | 1 month        | 2041-01-28 12:00:00 |
      | ARI-MON-309 | 2041-02-28 | -1 month       | 2041-03-28 12:00:00 |
      | ARI-MON-310 | 2041-02-28 | 1 year         | 2040-02-28 12:00:00 |
      | ARI-MON-311 | 2041-02-28 | -1 year        | 2042-02-28 12:00:00 |
      | ARI-MON-312 | 2041-02-28 | 1 month 1 day  | 2041-01-27 12:00:00 |
      | ARI-MON-313 | 2041-02-28 | 1 month -1 day | 2041-02-01 12:00:00 |
      | ARI-MON-314 | 2041-02-28 | 1 month 1 week | 2041-01-21 12:00:00 |

  Scenario Outline: Find a date from which an interval leads to the given one: refused [<case>]
    Refused means that no start exists.
    Given the date "<date> 12:00:00"
    When I find the date that reaches it by adding "<interval>"
    Then the request is refused

    Examples:
      | case        | date       | interval      |
      | ARI-MON-315 | 2040-02-29 | 1 year        |
      | ARI-MON-316 | 2040-02-29 | -1 year       |
      | ARI-MON-317 | 2040-03-31 | 1 month       |
      | ARI-MON-318 | 2040-03-31 | -1 month      |
      | ARI-MON-319 | 2040-03-31 | 1 month 1 day |

  Scenario Outline: The three differences between days at month ends [<case>]
    Given the date "<from> 12:00:00"
    And the second date "<to> 12:00:00"
    Then the exact difference from the date to the second date is "<exact>"
    And the semi difference from the date to the second date is "<semi>"
    And the approx difference from the date to the second date is "<approx>"

    Examples:
      | case        | from       | to         | exact                | semi               | approx            |
      | ARI-MON-320 | 2039-01-31 | 2039-02-28 | 0:0:0:0:672:0:0      | 0:0:4:0:0:0:0      | 0:1:0:0:0:0:0     |
      | ARI-MON-321 | 2039-02-28 | 2039-01-31 | 0:0:0:0:-672:0:0     | 0:0:-4:0:0:0:0     | 0:-1:0:+3:0:0:0   |
      | ARI-MON-322 | 2040-01-31 | 2040-03-01 | 0:0:0:0:720:0:0      | 0:0:4:2:0:0:0      | 0:2:-4:2:0:0:0    |
      | ARI-MON-323 | 2040-02-29 | 2041-02-28 | 0:0:0:0:8760:0:0     | 0:0:52:1:0:0:0     | 1:0:0:0:0:0:0     |
      | ARI-MON-324 | 2041-02-28 | 2040-02-29 | 0:0:0:0:-8760:0:0    | 0:0:-52:1:0:0:0    | -1:0:0:+1:0:0:0   |
      | ARI-MON-325 | 2040-02-29 | 2044-02-29 | 0:0:0:0:35064:0:0    | 0:0:208:5:0:0:0    | 4:0:0:0:0:0:0     |
      | ARI-MON-326 | 2040-03-31 | 2040-04-30 | 0:0:0:0:720:0:0      | 0:0:4:2:0:0:0      | 0:1:0:0:0:0:0     |
      | ARI-MON-327 | 2040-04-30 | 2040-03-31 | 0:0:0:0:-720:0:0     | 0:0:-4:2:0:0:0     | 0:-1:0:+1:0:0:0   |
      | ARI-MON-328 | 2039-12-31 | 2040-01-01 | 0:0:0:0:24:0:0       | 0:0:0:1:0:0:0      | 0:1:-4:2:0:0:0    |
      | ARI-MON-329 | 2040-01-01 | 2039-12-31 | 0:0:0:0:-24:0:0      | 0:0:0:-1:0:0:0     | 0:-1:+4:2:0:0:0   |
      | ARI-MON-330 | 2040-01-15 | 2040-02-14 | 0:0:0:0:720:0:0      | 0:0:4:2:0:0:0      | 0:1:0:-1:0:0:0    |
      | ARI-MON-331 | 2040-01-15 | 2040-02-16 | 0:0:0:0:768:0:0      | 0:0:4:4:0:0:0      | 0:1:0:1:0:0:0     |
      | ARI-MON-332 | 2100-02-28 | 2100-03-01 | 0:0:0:0:24:0:0       | 0:0:0:1:0:0:0      | 0:1:-3:6:0:0:0    |
      | ARI-MON-333 | 2000-02-28 | 2000-03-01 | 0:0:0:0:48:0:0       | 0:0:0:2:0:0:0      | 0:1:-3:6:0:0:0    |
      | ARI-MON-334 | 0001-01-03 | 9999-12-29 | 0:0:0:0:87649296:0:0 | 0:0:521722:0:0:0:0 | 9998:11:3:5:0:0:0 |
      | ARI-MON-335 | 2040-12-01 | 2041-01-31 | 0:0:0:0:1464:0:0     | 0:0:8:5:0:0:0      | 0:1:4:2:0:0:0     |
      | ARI-MON-336 | 2040-02-29 | 2040-02-29 | 0:0:0:0:0:0:0        | 0:0:0:0:0:0:0      | 0:0:0:0:0:0:0     |
      | ARI-MON-337 | 2039-12-31 | 2040-12-31 | 0:0:0:0:8784:0:0     | 0:0:52:2:0:0:0     | 1:0:0:0:0:0:0     |
      | ARI-MON-338 | 2040-03-29 | 2040-02-29 | 0:0:0:0:-696:0:0     | 0:0:-4:1:0:0:0     | 0:-1:0:0:0:0:0    |
      | ARI-MON-339 | 2040-03-30 | 2040-02-29 | 0:0:0:0:-720:0:0     | 0:0:-4:2:0:0:0     | 0:-1:0:0:0:0:0    |

  Scenario Outline: A difference leads from the first date to the second [<case>]
    Given the date "<from> <zone>"
    And the second date "<to> <zone>"
    When I keep the <mode> difference to the second date as the interval
    And I add the interval to the date
    Then the date is "<end>"

    Examples:
      | case        | zone             | from                | to                  | mode   | end                 |
      | ARI-MON-340 | Etc/UTC          | 2039-01-31 23:59:59 | 2040-02-29 00:00:00 | exact  | 2040-02-29 00:00:00 |
      | ARI-MON-341 | Etc/UTC          | 2040-02-29 00:00:00 | 2039-01-31 23:59:59 | exact  | 2039-01-31 23:59:59 |
      | ARI-MON-342 | Etc/UTC          | 2040-12-31 12:00:00 | 2041-02-28 11:59:59 | exact  | 2041-02-28 11:59:59 |
      | ARI-MON-343 | America/New_York | 2040-02-12 02:30:00 | 2040-03-12 02:30:00 | exact  | 2040-03-12 02:30:00 |
      | ARI-MON-344 | America/New_York | 2040-03-10 02:30:00 | 2040-03-11 03:30:00 | exact  | 2040-03-11 03:30:00 |
      | ARI-MON-345 | America/New_York | 2040-02-11 02:30:00 | 2040-03-11 03:30:00 | exact  | 2040-03-11 03:30:00 |
      | ARI-MON-346 | America/New_York | 2040-10-04 12:00:00 | 2040-11-04 01:30:00 | exact  | 2040-11-04 01:30:00 |
      | ARI-MON-347 | America/New_York | 2040-11-05 01:30:00 | 2040-11-03 01:30:00 | exact  | 2040-11-03 01:30:00 |
      | ARI-MON-348 | Pacific/Apia     | 2011-12-25 12:00:00 | 2012-01-02 09:00:00 | exact  | 2012-01-02 09:00:00 |
      | ARI-MON-349 | Etc/UTC          | 2039-01-31 23:59:59 | 2040-02-29 00:00:00 | semi   | 2040-02-29 00:00:00 |
      | ARI-MON-350 | Etc/UTC          | 2040-02-29 00:00:00 | 2039-01-31 23:59:59 | semi   | 2039-01-31 23:59:59 |
      | ARI-MON-351 | Etc/UTC          | 2040-12-31 12:00:00 | 2041-02-28 11:59:59 | semi   | 2041-02-28 11:59:59 |
      | ARI-MON-352 | America/New_York | 2040-02-12 02:30:00 | 2040-03-12 02:30:00 | semi   | 2040-03-12 02:30:00 |
      | ARI-MON-353 | America/New_York | 2040-03-10 02:30:00 | 2040-03-11 03:30:00 | semi   | 2040-03-11 03:30:00 |
      | ARI-MON-354 | America/New_York | 2040-02-11 02:30:00 | 2040-03-11 03:30:00 | semi   | 2040-03-11 03:30:00 |
      | ARI-MON-355 | America/New_York | 2040-10-04 12:00:00 | 2040-11-04 01:30:00 | semi   | 2040-11-04 01:30:00 |
      | ARI-MON-356 | America/New_York | 2040-11-05 01:30:00 | 2040-11-03 01:30:00 | semi   | 2040-11-03 01:30:00 |
      | ARI-MON-357 | Pacific/Apia     | 2011-12-25 12:00:00 | 2012-01-02 09:00:00 | semi   | 2012-01-02 09:00:00 |
      | ARI-MON-358 | Etc/UTC          | 2039-01-31 23:59:59 | 2040-02-29 00:00:00 | approx | 2040-02-29 00:00:00 |
      | ARI-MON-359 | Etc/UTC          | 2040-02-29 00:00:00 | 2039-01-31 23:59:59 | approx | 2039-01-31 23:59:59 |
      | ARI-MON-360 | Etc/UTC          | 2040-12-31 12:00:00 | 2041-02-28 11:59:59 | approx | 2041-02-28 11:59:59 |
      | ARI-MON-361 | America/New_York | 2040-02-12 02:30:00 | 2040-03-12 02:30:00 | approx | 2040-03-12 02:30:00 |
      | ARI-MON-362 | America/New_York | 2040-03-10 02:30:00 | 2040-03-11 03:30:00 | approx | 2040-03-11 03:30:00 |
      | ARI-MON-363 | America/New_York | 2040-10-04 12:00:00 | 2040-11-04 01:30:00 | approx | 2040-11-04 01:30:00 |
      | ARI-MON-364 | America/New_York | 2040-11-05 01:30:00 | 2040-11-03 01:30:00 | approx | 2040-11-03 01:30:00 |
      | ARI-MON-365 | Pacific/Apia     | 2011-12-25 12:00:00 | 2012-01-02 09:00:00 | approx | 2012-01-02 09:00:00 |

  @suspected-bug
  Scenario Outline: A difference leads from the first date to the second: differs from the independent answer [<case>]
    The month step alone lands in the skipped hour, where the difference and the addition choose different sides.
    Given the date "<from> <zone>"
    And the second date "<to> <zone>"
    When I keep the <mode> difference to the second date as the interval
    And I add the interval to the date
    Then the date is "<end>"

    Examples:
      | case        | zone             | from                | to                  | mode   | end                 | independent end     |
      | ARI-MON-366 | America/New_York | 2040-02-11 02:30:00 | 2040-03-11 03:30:00 | approx | 2040-03-11 05:30:00 | 2040-03-11 03:30:00 |

  Scenario Outline: A reversed difference and one counted from the other side [<case>]
    Given the date "<from> 12:00:00"
    And the second date "<to> 12:00:00"
    Then the <mode> difference from the date to the second date <way> is "<difference>"

    Examples:
      | case        | from       | to         | mode   | way      | difference      |
      | ARI-MON-367 | 2040-01-31 | 2040-03-01 | semi   | reversed | 0:0:-4:2:0:0:0  |
      | ARI-MON-368 | 2040-03-31 | 2040-02-29 | semi   | reversed | 0:0:4:3:0:0:0   |
      | ARI-MON-369 | 2039-12-31 | 2041-01-30 | semi   | reversed | 0:0:-56:4:0:0:0 |
      | ARI-MON-370 | 2040-01-31 | 2040-03-01 | semi   | inverted | 0:0:-4:2:0:0:0  |
      | ARI-MON-371 | 2040-03-31 | 2040-02-29 | semi   | inverted | 0:0:4:3:0:0:0   |
      | ARI-MON-372 | 2039-12-31 | 2041-01-30 | semi   | inverted | 0:0:-56:4:0:0:0 |
      | ARI-MON-373 | 2040-01-31 | 2040-03-01 | approx | reversed | 0:-2:+4:2:0:0:0 |
      | ARI-MON-374 | 2040-03-31 | 2040-02-29 | approx | reversed | 0:1:0:0:0:0:0   |
      | ARI-MON-375 | 2039-12-31 | 2041-01-30 | approx | reversed | -1:1:0:+1:0:0:0 |
      | ARI-MON-376 | 2040-01-31 | 2040-03-01 | approx | inverted | 0:-2:+4:2:0:0:0 |
      | ARI-MON-377 | 2040-03-31 | 2040-02-29 | approx | inverted | 0:1:0:2:0:0:0   |
      | ARI-MON-378 | 2039-12-31 | 2041-01-30 | approx | inverted | -1:1:0:+1:0:0:0 |

  Scenario Outline: Steps that end at or past the first and last supported day [<case>]
    Given the date "<date>"
    When I add "<interval>"
    Then the request is "<result>"

    Examples:
      | case        | date                | interval     | result              |
      | ARI-MON-379 | 9999-12-29 12:00:00 | 1 day        | 9999-12-30 12:00:00 |
      | ARI-MON-380 | 9999-12-30 23:59:59 | 1 second     | 9999-12-31 00:00:00 |
      | ARI-MON-381 | 9999-11-30 12:00:00 | 1 month      | 9999-12-30 12:00:00 |
      | ARI-MON-382 | 9998-12-31 00:00:00 | 1 year       | 9999-12-31 00:00:00 |
      | ARI-MON-383 | 0001-01-03 12:00:00 | -1 day       | 0001-01-02 12:00:00 |
      | ARI-MON-384 | 0001-02-02 00:00:00 | -1 month     | 0001-01-02 00:00:00 |
      | ARI-MON-385 | 0002-01-02 00:00:00 | -1 year      | 0001-01-02 00:00:00 |
      | ARI-MON-386 | 0001-01-02 12:00:00 | 9997 years   | 9998-01-02 12:00:00 |
      | ARI-MON-387 | 9999-12-30 12:00:00 | -9998 years  | 0001-12-30 12:00:00 |
      | ARI-MON-388 | 5000-01-01 00:00:00 | 1826000 days | 9999-06-03 00:00:00 |

  @suspected-bug
  Scenario Outline: Steps that end at or past the first and last supported day: refused without a reported reason [<case>]
    Given the date "<date>"
    When I add "<interval>"
    Then the request is refused

    Examples:
      | case        | date                | interval      |
      | ARI-MON-389 | 9999-12-30 12:00:00 | 1 day         |
      | ARI-MON-390 | 9999-12-30 12:00:00 | 1 month       |
      | ARI-MON-391 | 9998-12-31 12:00:00 | 1 year        |
      | ARI-MON-392 | 0001-01-02 12:00:00 | -1 day        |
      | ARI-MON-393 | 0001-02-01 00:00:00 | -1 month      |
      | ARI-MON-394 | 0002-01-01 00:00:00 | -1 year       |
      | ARI-MON-395 | 5000-01-01 00:00:00 | -5000 years   |
      | ARI-MON-396 | 5000-01-01 00:00:00 | 5000 years    |
      | ARI-MON-397 | 5000-01-01 00:00:00 | -1826000 days |

  Scenario Outline: Steps that end at or past the first and last supported day: refused [<case>]
    Given the date "<date>"
    When I add "<interval>"
    Then the request is refused

    Examples:
      | case        | date                | interval   |
      | ARI-MON-398 | 0001-01-02 00:00:00 | -1 second  |
      | ARI-MON-399 | 9999-12-30 12:00:00 | 100 hours  |
      | ARI-MON-400 | 0001-01-02 12:00:00 | -100 hours |
