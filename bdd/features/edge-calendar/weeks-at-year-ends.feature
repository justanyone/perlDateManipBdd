@edge-calendar
Feature: Weeks that cross a year boundary
  The other week families cover years 2001 to 2014 under every rule. These cases
  add centuries, the first and last supported year and 53-week years.

  Scenario Outline: The ISO week of the first and last days of a year [<case>]
    Then the week of <date> is "<week>"

    Examples:
      | case         | date       | week         |
      | CAL-WEEK-001 | 1600-01-01 | 1599 week 52 |
      | CAL-WEEK-002 | 1600-12-31 | 1600 week 52 |
      | CAL-WEEK-003 | 1700-01-01 | 1699 week 53 |
      | CAL-WEEK-004 | 1700-12-31 | 1700 week 52 |
      | CAL-WEEK-005 | 1800-01-01 | 1800 week 1  |
      | CAL-WEEK-006 | 1800-12-31 | 1801 week 1  |
      | CAL-WEEK-007 | 1900-01-01 | 1900 week 1  |
      | CAL-WEEK-008 | 1900-12-31 | 1901 week 1  |
      | CAL-WEEK-009 | 1903-01-01 | 1903 week 1  |
      | CAL-WEEK-010 | 1903-12-31 | 1903 week 53 |
      | CAL-WEEK-011 | 1908-01-01 | 1908 week 1  |
      | CAL-WEEK-012 | 1908-12-31 | 1908 week 53 |
      | CAL-WEEK-013 | 1970-01-01 | 1970 week 1  |
      | CAL-WEEK-014 | 1970-12-31 | 1970 week 53 |
      | CAL-WEEK-015 | 1976-01-01 | 1976 week 1  |
      | CAL-WEEK-016 | 1976-12-31 | 1976 week 53 |
      | CAL-WEEK-017 | 1999-01-01 | 1998 week 53 |
      | CAL-WEEK-018 | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-019 | 2000-01-01 | 1999 week 52 |
      | CAL-WEEK-020 | 2000-12-31 | 2000 week 52 |
      | CAL-WEEK-021 | 2004-01-01 | 2004 week 1  |
      | CAL-WEEK-022 | 2004-12-31 | 2004 week 53 |
      | CAL-WEEK-023 | 2020-01-01 | 2020 week 1  |
      | CAL-WEEK-024 | 2020-12-31 | 2020 week 53 |
      | CAL-WEEK-025 | 2026-01-01 | 2026 week 1  |
      | CAL-WEEK-026 | 2026-12-31 | 2026 week 53 |
      | CAL-WEEK-027 | 2032-01-01 | 2032 week 1  |
      | CAL-WEEK-028 | 2032-12-31 | 2032 week 53 |
      | CAL-WEEK-029 | 2037-01-01 | 2037 week 1  |
      | CAL-WEEK-030 | 2037-12-31 | 2037 week 53 |
      | CAL-WEEK-031 | 2040-01-01 | 2039 week 52 |
      | CAL-WEEK-032 | 2040-12-31 | 2041 week 1  |
      | CAL-WEEK-033 | 2099-01-01 | 2099 week 1  |
      | CAL-WEEK-034 | 2099-12-31 | 2099 week 53 |
      | CAL-WEEK-035 | 2100-01-01 | 2099 week 53 |
      | CAL-WEEK-036 | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-037 | 2400-01-01 | 2399 week 52 |
      | CAL-WEEK-038 | 2400-12-31 | 2400 week 52 |
      | CAL-WEEK-039 | 0001-01-01 | 1 week 1     |
      | CAL-WEEK-040 | 0001-12-31 | 2 week 1     |
      | CAL-WEEK-041 | 0002-01-01 | 2 week 1     |
      | CAL-WEEK-042 | 0004-12-31 | 4 week 53    |
      | CAL-WEEK-043 | 0400-12-31 | 400 week 52  |
      | CAL-WEEK-044 | 9998-12-31 | 9998 week 53 |
      | CAL-WEEK-045 | 9999-01-01 | 9998 week 53 |
      | CAL-WEEK-046 | 9999-12-31 | 9999 week 52 |
      | CAL-WEEK-047 | 2040-01-02 | 2040 week 1  |
      | CAL-WEEK-048 | 2039-12-25 | 2039 week 51 |
      | CAL-WEEK-049 | 2020-12-28 | 2020 week 53 |
      | CAL-WEEK-050 | 2021-01-03 | 2020 week 53 |
      | CAL-WEEK-051 | 2021-01-04 | 2021 week 1  |

  Scenario Outline: The first day of an ISO week [<case>]
    Then the start of week <week> of <year> is "<start>"

    Examples:
      | case         | year | week | start      |
      | CAL-WEEK-052 | 1903 | 1    | 1902-12-29 |
      | CAL-WEEK-053 | 1903 | 52   | 1903-12-21 |
      | CAL-WEEK-054 | 1976 | 1    | 1975-12-29 |
      | CAL-WEEK-055 | 1976 | 52   | 1976-12-20 |
      | CAL-WEEK-056 | 2004 | 1    | 2003-12-29 |
      | CAL-WEEK-057 | 2004 | 52   | 2004-12-20 |
      | CAL-WEEK-058 | 2020 | 1    | 2019-12-30 |
      | CAL-WEEK-059 | 2020 | 52   | 2020-12-21 |
      | CAL-WEEK-060 | 2026 | 1    | 2025-12-29 |
      | CAL-WEEK-061 | 2026 | 52   | 2026-12-21 |
      | CAL-WEEK-062 | 2032 | 1    | 2031-12-29 |
      | CAL-WEEK-063 | 2032 | 52   | 2032-12-20 |
      | CAL-WEEK-064 | 2037 | 1    | 2036-12-29 |
      | CAL-WEEK-065 | 2037 | 52   | 2037-12-21 |
      | CAL-WEEK-066 | 2040 | 1    | 2040-01-02 |
      | CAL-WEEK-067 | 2040 | 52   | 2040-12-24 |
      | CAL-WEEK-068 | 9999 | 1    | 9999-01-04 |
      | CAL-WEEK-069 | 9999 | 52   | 9999-12-27 |
      | CAL-WEEK-070 | 1    | 1    | 0001-01-01 |
      | CAL-WEEK-071 | 1    | 52   | 0001-12-24 |
      | CAL-WEEK-072 | 2004 | 53   | 2004-12-27 |
      | CAL-WEEK-073 | 2020 | 53   | 2020-12-28 |
      | CAL-WEEK-074 | 2026 | 53   | 2026-12-28 |
      | CAL-WEEK-075 | 2032 | 53   | 2032-12-27 |
      | CAL-WEEK-076 | 2037 | 53   | 2037-12-28 |
      | CAL-WEEK-077 | 1976 | 53   | 1976-12-27 |

  @suspected-bug
  Scenario Outline: The first day of an ISO week: differs from the independent answer [<case>]
    The ISO year has no such week; the answer runs on into the next week-year.
    Then the start of week <week> of <year> is "<start>"

    Examples:
      | case         | year | week | start      | independent start |
      | CAL-WEEK-078 | 2040 | 53   | 2040-12-31 | absent            |

  Scenario Outline: The week of a day at the turn of a century under each kind of week-one rule [<case>]
    Given the first weekday is "<first weekday>"
    And the week-one rule is "<rule>"
    Then the week of <date> is "<week>"

    Examples:
      | case         | first weekday | rule     | date       | week         |
      | CAL-WEEK-079 | Monday        | jan1     | 1900-01-01 | 1900 week 1  |
      | CAL-WEEK-080 | Monday        | jan1     | 1999-12-31 | 2000 week 1  |
      | CAL-WEEK-081 | Monday        | jan1     | 2000-01-01 | 2000 week 1  |
      | CAL-WEEK-082 | Monday        | jan1     | 2100-12-31 | 2101 week 1  |
      | CAL-WEEK-083 | Monday        | jan4     | 1900-01-01 | 1900 week 1  |
      | CAL-WEEK-084 | Monday        | jan4     | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-085 | Monday        | jan4     | 2000-01-01 | 1999 week 52 |
      | CAL-WEEK-086 | Monday        | jan4     | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-087 | Monday        | jan7     | 1900-01-01 | 1900 week 1  |
      | CAL-WEEK-088 | Monday        | jan7     | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-089 | Monday        | jan7     | 2000-01-01 | 1999 week 52 |
      | CAL-WEEK-090 | Monday        | jan7     | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-091 | Monday        | firstday | 1900-01-01 | 1900 week 1  |
      | CAL-WEEK-092 | Monday        | firstday | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-093 | Monday        | firstday | 2000-01-01 | 1999 week 52 |
      | CAL-WEEK-094 | Monday        | firstday | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-095 | Monday        | dow1     | 1900-01-01 | 1900 week 1  |
      | CAL-WEEK-096 | Monday        | dow1     | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-097 | Monday        | dow1     | 2000-01-01 | 1999 week 52 |
      | CAL-WEEK-098 | Monday        | dow1     | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-099 | Monday        | dow4     | 1900-01-01 | 1900 week 1  |
      | CAL-WEEK-100 | Monday        | dow4     | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-101 | Monday        | dow4     | 2000-01-01 | 1999 week 52 |
      | CAL-WEEK-102 | Monday        | dow4     | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-103 | Monday        | dow7     | 1900-01-01 | 1900 week 1  |
      | CAL-WEEK-104 | Monday        | dow7     | 1999-12-31 | 2000 week 1  |
      | CAL-WEEK-105 | Monday        | dow7     | 2000-01-01 | 2000 week 1  |
      | CAL-WEEK-106 | Monday        | dow7     | 2100-12-31 | 2101 week 1  |
      | CAL-WEEK-107 | Saturday      | jan1     | 1900-01-01 | 1900 week 1  |
      | CAL-WEEK-108 | Saturday      | jan1     | 1999-12-31 | 1999 week 53 |
      | CAL-WEEK-109 | Saturday      | jan1     | 2000-01-01 | 2000 week 1  |
      | CAL-WEEK-110 | Saturday      | jan1     | 2100-12-31 | 2100 week 53 |
      | CAL-WEEK-111 | Saturday      | jan4     | 1900-01-01 | 1900 week 1  |
      | CAL-WEEK-112 | Saturday      | jan4     | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-113 | Saturday      | jan4     | 2000-01-01 | 2000 week 1  |
      | CAL-WEEK-114 | Saturday      | jan4     | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-115 | Saturday      | jan7     | 1900-01-01 | 1899 week 52 |
      | CAL-WEEK-116 | Saturday      | jan7     | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-117 | Saturday      | jan7     | 2000-01-01 | 2000 week 1  |
      | CAL-WEEK-118 | Saturday      | jan7     | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-119 | Saturday      | firstday | 1900-01-01 | 1899 week 52 |
      | CAL-WEEK-120 | Saturday      | firstday | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-121 | Saturday      | firstday | 2000-01-01 | 2000 week 1  |
      | CAL-WEEK-122 | Saturday      | firstday | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-123 | Saturday      | dow1     | 1900-01-01 | 1900 week 1  |
      | CAL-WEEK-124 | Saturday      | dow1     | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-125 | Saturday      | dow1     | 2000-01-01 | 2000 week 1  |
      | CAL-WEEK-126 | Saturday      | dow1     | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-127 | Saturday      | dow4     | 1900-01-01 | 1900 week 1  |
      | CAL-WEEK-128 | Saturday      | dow4     | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-129 | Saturday      | dow4     | 2000-01-01 | 2000 week 1  |
      | CAL-WEEK-130 | Saturday      | dow4     | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-131 | Saturday      | dow7     | 1900-01-01 | 1899 week 53 |
      | CAL-WEEK-132 | Saturday      | dow7     | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-133 | Saturday      | dow7     | 2000-01-01 | 2000 week 1  |
      | CAL-WEEK-134 | Saturday      | dow7     | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-135 | Sunday        | jan1     | 1900-01-01 | 1900 week 1  |
      | CAL-WEEK-136 | Sunday        | jan1     | 1999-12-31 | 2000 week 1  |
      | CAL-WEEK-137 | Sunday        | jan1     | 2000-01-01 | 2000 week 1  |
      | CAL-WEEK-138 | Sunday        | jan1     | 2100-12-31 | 2101 week 1  |
      | CAL-WEEK-139 | Sunday        | jan4     | 1900-01-01 | 1900 week 1  |
      | CAL-WEEK-140 | Sunday        | jan4     | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-141 | Sunday        | jan4     | 2000-01-01 | 1999 week 52 |
      | CAL-WEEK-142 | Sunday        | jan4     | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-143 | Sunday        | jan7     | 1900-01-01 | 1899 week 53 |
      | CAL-WEEK-144 | Sunday        | jan7     | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-145 | Sunday        | jan7     | 2000-01-01 | 1999 week 52 |
      | CAL-WEEK-146 | Sunday        | jan7     | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-147 | Sunday        | firstday | 1900-01-01 | 1899 week 53 |
      | CAL-WEEK-148 | Sunday        | firstday | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-149 | Sunday        | firstday | 2000-01-01 | 1999 week 52 |
      | CAL-WEEK-150 | Sunday        | firstday | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-151 | Sunday        | dow1     | 1900-01-01 | 1900 week 1  |
      | CAL-WEEK-152 | Sunday        | dow1     | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-153 | Sunday        | dow1     | 2000-01-01 | 1999 week 52 |
      | CAL-WEEK-154 | Sunday        | dow1     | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-155 | Sunday        | dow4     | 1900-01-01 | 1900 week 1  |
      | CAL-WEEK-156 | Sunday        | dow4     | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-157 | Sunday        | dow4     | 2000-01-01 | 1999 week 52 |
      | CAL-WEEK-158 | Sunday        | dow4     | 2100-12-31 | 2100 week 52 |
      | CAL-WEEK-159 | Sunday        | dow7     | 1900-01-01 | 1899 week 53 |
      | CAL-WEEK-160 | Sunday        | dow7     | 1999-12-31 | 1999 week 52 |
      | CAL-WEEK-161 | Sunday        | dow7     | 2000-01-01 | 1999 week 52 |
      | CAL-WEEK-162 | Sunday        | dow7     | 2100-12-31 | 2100 week 52 |

  Scenario Outline: Length and start of a week-year at a century [<case>]
    Given the first weekday is "<first weekday>"
    And the week-one rule is "<rule>"
    Then the number of weeks in <year> is "<weeks>"
    And the start of week 1 of <year> is "<start>"

    Examples:
      | case         | first weekday | rule     | year | weeks | start      |
      | CAL-WEEK-163 | Monday        | jan1     | 1900 | 52    | 1900-01-01 |
      | CAL-WEEK-164 | Monday        | jan1     | 2000 | 53    | 1999-12-27 |
      | CAL-WEEK-165 | Monday        | jan1     | 2096 | 53    | 2095-12-26 |
      | CAL-WEEK-166 | Monday        | jan1     | 2100 | 52    | 2099-12-28 |
      | CAL-WEEK-167 | Monday        | jan4     | 1900 | 52    | 1900-01-01 |
      | CAL-WEEK-168 | Monday        | jan4     | 2000 | 52    | 2000-01-03 |
      | CAL-WEEK-169 | Monday        | jan4     | 2096 | 52    | 2096-01-02 |
      | CAL-WEEK-170 | Monday        | jan4     | 2100 | 52    | 2100-01-04 |
      | CAL-WEEK-171 | Monday        | jan7     | 1900 | 53    | 1900-01-01 |
      | CAL-WEEK-172 | Monday        | jan7     | 2000 | 52    | 2000-01-03 |
      | CAL-WEEK-173 | Monday        | jan7     | 2096 | 53    | 2096-01-02 |
      | CAL-WEEK-174 | Monday        | jan7     | 2100 | 52    | 2100-01-04 |
      | CAL-WEEK-175 | Monday        | firstday | 1900 | 53    | 1900-01-01 |
      | CAL-WEEK-176 | Monday        | firstday | 2000 | 52    | 2000-01-03 |
      | CAL-WEEK-177 | Monday        | firstday | 2096 | 53    | 2096-01-02 |
      | CAL-WEEK-178 | Monday        | firstday | 2100 | 52    | 2100-01-04 |
      | CAL-WEEK-179 | Wednesday     | jan1     | 1900 | 52    | 1899-12-27 |
      | CAL-WEEK-180 | Wednesday     | jan1     | 2000 | 52    | 1999-12-29 |
      | CAL-WEEK-181 | Wednesday     | jan1     | 2096 | 52    | 2095-12-28 |
      | CAL-WEEK-182 | Wednesday     | jan1     | 2100 | 52    | 2099-12-30 |
      | CAL-WEEK-183 | Wednesday     | jan4     | 1900 | 52    | 1900-01-03 |
      | CAL-WEEK-184 | Wednesday     | jan4     | 2000 | 53    | 1999-12-29 |
      | CAL-WEEK-185 | Wednesday     | jan4     | 2096 | 52    | 2096-01-04 |
      | CAL-WEEK-186 | Wednesday     | jan4     | 2100 | 52    | 2099-12-30 |
      | CAL-WEEK-187 | Wednesday     | jan7     | 1900 | 52    | 1900-01-03 |
      | CAL-WEEK-188 | Wednesday     | jan7     | 2000 | 52    | 2000-01-05 |
      | CAL-WEEK-189 | Wednesday     | jan7     | 2096 | 52    | 2096-01-04 |
      | CAL-WEEK-190 | Wednesday     | jan7     | 2100 | 52    | 2100-01-06 |
      | CAL-WEEK-191 | Wednesday     | firstday | 1900 | 52    | 1900-01-03 |
      | CAL-WEEK-192 | Wednesday     | firstday | 2000 | 52    | 2000-01-05 |
      | CAL-WEEK-193 | Wednesday     | firstday | 2096 | 52    | 2096-01-04 |
      | CAL-WEEK-194 | Wednesday     | firstday | 2100 | 52    | 2100-01-06 |
      | CAL-WEEK-195 | Sunday        | jan1     | 1900 | 52    | 1899-12-31 |
      | CAL-WEEK-196 | Sunday        | jan1     | 2000 | 53    | 1999-12-26 |
      | CAL-WEEK-197 | Sunday        | jan1     | 2096 | 52    | 2096-01-01 |
      | CAL-WEEK-198 | Sunday        | jan1     | 2100 | 52    | 2099-12-27 |
      | CAL-WEEK-199 | Sunday        | jan4     | 1900 | 52    | 1899-12-31 |
      | CAL-WEEK-200 | Sunday        | jan4     | 2000 | 52    | 2000-01-02 |
      | CAL-WEEK-201 | Sunday        | jan4     | 2096 | 52    | 2096-01-01 |
      | CAL-WEEK-202 | Sunday        | jan4     | 2100 | 52    | 2100-01-03 |
      | CAL-WEEK-203 | Sunday        | jan7     | 1900 | 52    | 1900-01-07 |
      | CAL-WEEK-204 | Sunday        | jan7     | 2000 | 53    | 2000-01-02 |
      | CAL-WEEK-205 | Sunday        | jan7     | 2096 | 53    | 2096-01-01 |
      | CAL-WEEK-206 | Sunday        | jan7     | 2100 | 52    | 2100-01-03 |
      | CAL-WEEK-207 | Sunday        | firstday | 1900 | 52    | 1900-01-07 |
      | CAL-WEEK-208 | Sunday        | firstday | 2000 | 53    | 2000-01-02 |
      | CAL-WEEK-209 | Sunday        | firstday | 2096 | 53    | 2096-01-01 |
      | CAL-WEEK-210 | Sunday        | firstday | 2100 | 52    | 2100-01-03 |
