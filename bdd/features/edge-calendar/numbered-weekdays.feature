@edge-calendar
Feature: Numbered weekdays of months and years
  Occurrences count from the start, or from the end when negative.

  Scenario Outline: The fifth weekday of February exists only in a leap year on the weekday of the first [<case>]
    Then <weekday> number <number> of <year>-<month> is "<date>"

    Examples:
      | case        | weekday   | number | year | month | date       |
      | CAL-NTH-001 | Thursday  | 5      | 0001 | 02    | absent     |
      | CAL-NTH-002 | Thursday  | -5     | 0001 | 02    | absent     |
      | CAL-NTH-003 | Friday    | 5      | 0001 | 02    | absent     |
      | CAL-NTH-004 | Friday    | -5     | 0001 | 02    | absent     |
      | CAL-NTH-005 | Tuesday   | 5      | 2000 | 02    | 2000-02-29 |
      | CAL-NTH-006 | Tuesday   | -5     | 2000 | 02    | 2000-02-01 |
      | CAL-NTH-007 | Wednesday | 5      | 2000 | 02    | absent     |
      | CAL-NTH-008 | Wednesday | -5     | 2000 | 02    | absent     |
      | CAL-NTH-009 | Sunday    | 5      | 2004 | 02    | 2004-02-29 |
      | CAL-NTH-010 | Sunday    | -5     | 2004 | 02    | 2004-02-01 |
      | CAL-NTH-011 | Monday    | 5      | 2004 | 02    | absent     |
      | CAL-NTH-012 | Monday    | -5     | 2004 | 02    | absent     |
      | CAL-NTH-013 | Friday    | 5      | 2008 | 02    | 2008-02-29 |
      | CAL-NTH-014 | Friday    | -5     | 2008 | 02    | 2008-02-01 |
      | CAL-NTH-015 | Saturday  | 5      | 2008 | 02    | absent     |
      | CAL-NTH-016 | Saturday  | -5     | 2008 | 02    | absent     |
      | CAL-NTH-017 | Wednesday | 5      | 2012 | 02    | 2012-02-29 |
      | CAL-NTH-018 | Wednesday | -5     | 2012 | 02    | 2012-02-01 |
      | CAL-NTH-019 | Thursday  | 5      | 2012 | 02    | absent     |
      | CAL-NTH-020 | Thursday  | -5     | 2012 | 02    | absent     |
      | CAL-NTH-021 | Monday    | 5      | 2016 | 02    | 2016-02-29 |
      | CAL-NTH-022 | Monday    | -5     | 2016 | 02    | 2016-02-01 |
      | CAL-NTH-023 | Tuesday   | 5      | 2016 | 02    | absent     |
      | CAL-NTH-024 | Tuesday   | -5     | 2016 | 02    | absent     |
      | CAL-NTH-025 | Saturday  | 5      | 2020 | 02    | 2020-02-29 |
      | CAL-NTH-026 | Saturday  | -5     | 2020 | 02    | 2020-02-01 |
      | CAL-NTH-027 | Sunday    | 5      | 2020 | 02    | absent     |
      | CAL-NTH-028 | Sunday    | -5     | 2020 | 02    | absent     |
      | CAL-NTH-029 | Thursday  | 5      | 2024 | 02    | 2024-02-29 |
      | CAL-NTH-030 | Thursday  | -5     | 2024 | 02    | 2024-02-01 |
      | CAL-NTH-031 | Friday    | 5      | 2024 | 02    | absent     |
      | CAL-NTH-032 | Friday    | -5     | 2024 | 02    | absent     |
      | CAL-NTH-033 | Tuesday   | 5      | 2039 | 02    | absent     |
      | CAL-NTH-034 | Tuesday   | -5     | 2039 | 02    | absent     |
      | CAL-NTH-035 | Wednesday | 5      | 2039 | 02    | absent     |
      | CAL-NTH-036 | Wednesday | -5     | 2039 | 02    | absent     |
      | CAL-NTH-037 | Wednesday | 5      | 2040 | 02    | 2040-02-29 |
      | CAL-NTH-038 | Wednesday | -5     | 2040 | 02    | 2040-02-01 |
      | CAL-NTH-039 | Thursday  | 5      | 2040 | 02    | absent     |
      | CAL-NTH-040 | Thursday  | -5     | 2040 | 02    | absent     |
      | CAL-NTH-041 | Monday    | 5      | 2100 | 02    | absent     |
      | CAL-NTH-042 | Monday    | -5     | 2100 | 02    | absent     |
      | CAL-NTH-043 | Tuesday   | 5      | 2100 | 02    | absent     |
      | CAL-NTH-044 | Tuesday   | -5     | 2100 | 02    | absent     |
      | CAL-NTH-045 | Monday    | 5      | 9999 | 02    | absent     |
      | CAL-NTH-046 | Monday    | -5     | 9999 | 02    | absent     |
      | CAL-NTH-047 | Tuesday   | 5      | 9999 | 02    | absent     |
      | CAL-NTH-048 | Tuesday   | -5     | 9999 | 02    | absent     |

  Scenario Outline: Weekdays on the first and last day of a month [<case>]
    Then <weekday> number <number> of <year>-<month> is "<date>"

    Examples:
      | case        | weekday   | number | year | month | date       |
      | CAL-NTH-049 | Thursday  | 1      | 2039 | 12    | 2039-12-01 |
      | CAL-NTH-050 | Thursday  | 4      | 2039 | 12    | 2039-12-22 |
      | CAL-NTH-051 | Thursday  | 5      | 2039 | 12    | 2039-12-29 |
      | CAL-NTH-052 | Thursday  | -1     | 2039 | 12    | 2039-12-29 |
      | CAL-NTH-053 | Thursday  | -4     | 2039 | 12    | 2039-12-08 |
      | CAL-NTH-054 | Thursday  | -5     | 2039 | 12    | 2039-12-01 |
      | CAL-NTH-055 | Saturday  | 1      | 2039 | 12    | 2039-12-03 |
      | CAL-NTH-056 | Saturday  | 4      | 2039 | 12    | 2039-12-24 |
      | CAL-NTH-057 | Saturday  | 5      | 2039 | 12    | 2039-12-31 |
      | CAL-NTH-058 | Saturday  | -1     | 2039 | 12    | 2039-12-31 |
      | CAL-NTH-059 | Saturday  | -4     | 2039 | 12    | 2039-12-10 |
      | CAL-NTH-060 | Saturday  | -5     | 2039 | 12    | 2039-12-03 |
      | CAL-NTH-061 | Wednesday | 1      | 2039 | 12    | 2039-12-07 |
      | CAL-NTH-062 | Wednesday | 4      | 2039 | 12    | 2039-12-28 |
      | CAL-NTH-063 | Wednesday | 5      | 2039 | 12    | absent     |
      | CAL-NTH-064 | Wednesday | -1     | 2039 | 12    | 2039-12-28 |
      | CAL-NTH-065 | Wednesday | -4     | 2039 | 12    | 2039-12-07 |
      | CAL-NTH-066 | Wednesday | -5     | 2039 | 12    | absent     |
      | CAL-NTH-067 | Sunday    | 1      | 2040 | 01    | 2040-01-01 |
      | CAL-NTH-068 | Sunday    | 4      | 2040 | 01    | 2040-01-22 |
      | CAL-NTH-069 | Sunday    | 5      | 2040 | 01    | 2040-01-29 |
      | CAL-NTH-070 | Sunday    | -1     | 2040 | 01    | 2040-01-29 |
      | CAL-NTH-071 | Sunday    | -4     | 2040 | 01    | 2040-01-08 |
      | CAL-NTH-072 | Sunday    | -5     | 2040 | 01    | 2040-01-01 |
      | CAL-NTH-073 | Tuesday   | 1      | 2040 | 01    | 2040-01-03 |
      | CAL-NTH-074 | Tuesday   | 4      | 2040 | 01    | 2040-01-24 |
      | CAL-NTH-075 | Tuesday   | 5      | 2040 | 01    | 2040-01-31 |
      | CAL-NTH-076 | Tuesday   | -1     | 2040 | 01    | 2040-01-31 |
      | CAL-NTH-077 | Tuesday   | -4     | 2040 | 01    | 2040-01-10 |
      | CAL-NTH-078 | Tuesday   | -5     | 2040 | 01    | 2040-01-03 |
      | CAL-NTH-079 | Saturday  | 1      | 2040 | 01    | 2040-01-07 |
      | CAL-NTH-080 | Saturday  | 4      | 2040 | 01    | 2040-01-28 |
      | CAL-NTH-081 | Saturday  | 5      | 2040 | 01    | absent     |
      | CAL-NTH-082 | Saturday  | -1     | 2040 | 01    | 2040-01-28 |
      | CAL-NTH-083 | Saturday  | -4     | 2040 | 01    | 2040-01-07 |
      | CAL-NTH-084 | Saturday  | -5     | 2040 | 01    | absent     |
      | CAL-NTH-085 | Thursday  | 1      | 2040 | 03    | 2040-03-01 |
      | CAL-NTH-086 | Thursday  | 4      | 2040 | 03    | 2040-03-22 |
      | CAL-NTH-087 | Thursday  | 5      | 2040 | 03    | 2040-03-29 |
      | CAL-NTH-088 | Thursday  | -1     | 2040 | 03    | 2040-03-29 |
      | CAL-NTH-089 | Thursday  | -4     | 2040 | 03    | 2040-03-08 |
      | CAL-NTH-090 | Thursday  | -5     | 2040 | 03    | 2040-03-01 |
      | CAL-NTH-091 | Saturday  | 1      | 2040 | 03    | 2040-03-03 |
      | CAL-NTH-092 | Saturday  | 4      | 2040 | 03    | 2040-03-24 |
      | CAL-NTH-093 | Saturday  | 5      | 2040 | 03    | 2040-03-31 |
      | CAL-NTH-094 | Saturday  | -1     | 2040 | 03    | 2040-03-31 |
      | CAL-NTH-095 | Saturday  | -4     | 2040 | 03    | 2040-03-10 |
      | CAL-NTH-096 | Saturday  | -5     | 2040 | 03    | 2040-03-03 |
      | CAL-NTH-097 | Wednesday | 1      | 2040 | 03    | 2040-03-07 |
      | CAL-NTH-098 | Wednesday | 4      | 2040 | 03    | 2040-03-28 |
      | CAL-NTH-099 | Wednesday | 5      | 2040 | 03    | absent     |
      | CAL-NTH-100 | Wednesday | -1     | 2040 | 03    | 2040-03-28 |
      | CAL-NTH-101 | Wednesday | -4     | 2040 | 03    | 2040-03-07 |
      | CAL-NTH-102 | Wednesday | -5     | 2040 | 03    | absent     |
      | CAL-NTH-103 | Sunday    | 1      | 2040 | 04    | 2040-04-01 |
      | CAL-NTH-104 | Sunday    | 4      | 2040 | 04    | 2040-04-22 |
      | CAL-NTH-105 | Sunday    | 5      | 2040 | 04    | 2040-04-29 |
      | CAL-NTH-106 | Sunday    | -1     | 2040 | 04    | 2040-04-29 |
      | CAL-NTH-107 | Sunday    | -4     | 2040 | 04    | 2040-04-08 |
      | CAL-NTH-108 | Sunday    | -5     | 2040 | 04    | 2040-04-01 |
      | CAL-NTH-109 | Monday    | 1      | 2040 | 04    | 2040-04-02 |
      | CAL-NTH-110 | Monday    | 4      | 2040 | 04    | 2040-04-23 |
      | CAL-NTH-111 | Monday    | 5      | 2040 | 04    | 2040-04-30 |
      | CAL-NTH-112 | Monday    | -1     | 2040 | 04    | 2040-04-30 |
      | CAL-NTH-113 | Monday    | -4     | 2040 | 04    | 2040-04-09 |
      | CAL-NTH-114 | Monday    | -5     | 2040 | 04    | 2040-04-02 |
      | CAL-NTH-115 | Saturday  | 1      | 2040 | 04    | 2040-04-07 |
      | CAL-NTH-116 | Saturday  | 4      | 2040 | 04    | 2040-04-28 |
      | CAL-NTH-117 | Saturday  | 5      | 2040 | 04    | absent     |
      | CAL-NTH-118 | Saturday  | -1     | 2040 | 04    | 2040-04-28 |
      | CAL-NTH-119 | Saturday  | -4     | 2040 | 04    | 2040-04-07 |
      | CAL-NTH-120 | Saturday  | -5     | 2040 | 04    | absent     |
      | CAL-NTH-121 | Monday    | 1      | 2100 | 02    | 2100-02-01 |
      | CAL-NTH-122 | Monday    | 4      | 2100 | 02    | 2100-02-22 |
      | CAL-NTH-123 | Monday    | 5      | 2100 | 02    | absent     |
      | CAL-NTH-124 | Monday    | -1     | 2100 | 02    | 2100-02-22 |
      | CAL-NTH-125 | Monday    | -4     | 2100 | 02    | 2100-02-01 |
      | CAL-NTH-126 | Monday    | -5     | 2100 | 02    | absent     |
      | CAL-NTH-127 | Sunday    | 1      | 2100 | 02    | 2100-02-07 |
      | CAL-NTH-128 | Sunday    | 4      | 2100 | 02    | 2100-02-28 |
      | CAL-NTH-129 | Sunday    | 5      | 2100 | 02    | absent     |
      | CAL-NTH-130 | Sunday    | -1     | 2100 | 02    | 2100-02-28 |
      | CAL-NTH-131 | Sunday    | -4     | 2100 | 02    | 2100-02-07 |
      | CAL-NTH-132 | Sunday    | -5     | 2100 | 02    | absent     |

  Scenario Outline: The 52nd and 53rd weekday of a year [<case>]
    Then <weekday> number <number> of <year> is "<date>"

    Examples:
      | case        | weekday  | number | year | date       |
      | CAL-NTH-133 | Saturday | 1      | 2000 | 2000-01-01 |
      | CAL-NTH-134 | Saturday | 52     | 2000 | 2000-12-23 |
      | CAL-NTH-135 | Saturday | 53     | 2000 | 2000-12-30 |
      | CAL-NTH-136 | Saturday | -1     | 2000 | 2000-12-30 |
      | CAL-NTH-137 | Saturday | -52    | 2000 | 2000-01-08 |
      | CAL-NTH-138 | Saturday | -53    | 2000 | 2000-01-01 |
      | CAL-NTH-139 | Sunday   | 1      | 2000 | 2000-01-02 |
      | CAL-NTH-140 | Sunday   | 52     | 2000 | 2000-12-24 |
      | CAL-NTH-141 | Sunday   | 53     | 2000 | 2000-12-31 |
      | CAL-NTH-142 | Sunday   | -1     | 2000 | 2000-12-31 |
      | CAL-NTH-143 | Sunday   | -52    | 2000 | 2000-01-09 |
      | CAL-NTH-144 | Sunday   | -53    | 2000 | 2000-01-02 |
      | CAL-NTH-145 | Friday   | 1      | 2000 | 2000-01-07 |
      | CAL-NTH-146 | Friday   | 52     | 2000 | 2000-12-29 |
      | CAL-NTH-147 | Friday   | 53     | 2000 | absent     |
      | CAL-NTH-148 | Friday   | -1     | 2000 | 2000-12-29 |
      | CAL-NTH-149 | Friday   | -52    | 2000 | 2000-01-07 |
      | CAL-NTH-150 | Friday   | -53    | 2000 | absent     |
      | CAL-NTH-151 | Saturday | 1      | 2039 | 2039-01-01 |
      | CAL-NTH-152 | Saturday | 52     | 2039 | 2039-12-24 |
      | CAL-NTH-153 | Saturday | 53     | 2039 | 2039-12-31 |
      | CAL-NTH-154 | Saturday | -1     | 2039 | 2039-12-31 |
      | CAL-NTH-155 | Saturday | -52    | 2039 | 2039-01-08 |
      | CAL-NTH-156 | Saturday | -53    | 2039 | 2039-01-01 |
      | CAL-NTH-157 | Friday   | 1      | 2039 | 2039-01-07 |
      | CAL-NTH-158 | Friday   | 52     | 2039 | 2039-12-30 |
      | CAL-NTH-159 | Friday   | 53     | 2039 | absent     |
      | CAL-NTH-160 | Friday   | -1     | 2039 | 2039-12-30 |
      | CAL-NTH-161 | Friday   | -52    | 2039 | 2039-01-07 |
      | CAL-NTH-162 | Friday   | -53    | 2039 | absent     |
      | CAL-NTH-163 | Sunday   | 1      | 2040 | 2040-01-01 |
      | CAL-NTH-164 | Sunday   | 52     | 2040 | 2040-12-23 |
      | CAL-NTH-165 | Sunday   | 53     | 2040 | 2040-12-30 |
      | CAL-NTH-166 | Sunday   | -1     | 2040 | 2040-12-30 |
      | CAL-NTH-167 | Sunday   | -52    | 2040 | 2040-01-08 |
      | CAL-NTH-168 | Sunday   | -53    | 2040 | 2040-01-01 |
      | CAL-NTH-169 | Monday   | 1      | 2040 | 2040-01-02 |
      | CAL-NTH-170 | Monday   | 52     | 2040 | 2040-12-24 |
      | CAL-NTH-171 | Monday   | 53     | 2040 | 2040-12-31 |
      | CAL-NTH-172 | Monday   | -1     | 2040 | 2040-12-31 |
      | CAL-NTH-173 | Monday   | -52    | 2040 | 2040-01-09 |
      | CAL-NTH-174 | Monday   | -53    | 2040 | 2040-01-02 |
      | CAL-NTH-175 | Saturday | 1      | 2040 | 2040-01-07 |
      | CAL-NTH-176 | Saturday | 52     | 2040 | 2040-12-29 |
      | CAL-NTH-177 | Saturday | 53     | 2040 | absent     |
      | CAL-NTH-178 | Saturday | -1     | 2040 | 2040-12-29 |
      | CAL-NTH-179 | Saturday | -52    | 2040 | 2040-01-07 |
      | CAL-NTH-180 | Saturday | -53    | 2040 | absent     |
      | CAL-NTH-181 | Friday   | 1      | 2100 | 2100-01-01 |
      | CAL-NTH-182 | Friday   | 52     | 2100 | 2100-12-24 |
      | CAL-NTH-183 | Friday   | 53     | 2100 | 2100-12-31 |
      | CAL-NTH-184 | Friday   | -1     | 2100 | 2100-12-31 |
      | CAL-NTH-185 | Friday   | -52    | 2100 | 2100-01-08 |
      | CAL-NTH-186 | Friday   | -53    | 2100 | 2100-01-01 |
      | CAL-NTH-187 | Thursday | 1      | 2100 | 2100-01-07 |
      | CAL-NTH-188 | Thursday | 52     | 2100 | 2100-12-30 |
      | CAL-NTH-189 | Thursday | 53     | 2100 | absent     |
      | CAL-NTH-190 | Thursday | -1     | 2100 | 2100-12-30 |
      | CAL-NTH-191 | Thursday | -52    | 2100 | 2100-01-07 |
      | CAL-NTH-192 | Thursday | -53    | 2100 | absent     |
