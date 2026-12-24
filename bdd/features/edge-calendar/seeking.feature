@edge-calendar
Feature: Seek a weekday or a clock time across calendar edges
  Strictly never keeps the present day. Inclusively may keep it. By time compares
  the wanted clock time with the present one.

  Scenario Outline: Seek a weekday over the end of a year, a leap day and a century [<case>]
    Without a clock time the present one is kept.
    Given the date "<date>"
    When I seek <direction> <rule> to <weekday>
    Then the date is "<found>"

    Examples:
      | case         | date                | direction | rule        | weekday   | found               |
      | CAL-SEEK-001 | 2039-12-31 18:15:00 | forward   | strictly    | Saturday  | 2040-01-07 18:15:00 |
      | CAL-SEEK-002 | 2039-12-31 18:15:00 | forward   | inclusively | Saturday  | 2039-12-31 18:15:00 |
      | CAL-SEEK-003 | 2039-12-31 18:15:00 | forward   | by time     | Saturday  | 2040-01-07 18:15:00 |
      | CAL-SEEK-004 | 2039-12-31 18:15:00 | back      | strictly    | Saturday  | 2039-12-24 18:15:00 |
      | CAL-SEEK-005 | 2039-12-31 18:15:00 | back      | inclusively | Saturday  | 2039-12-31 18:15:00 |
      | CAL-SEEK-006 | 2039-12-31 18:15:00 | back      | by time     | Saturday  | 2039-12-24 18:15:00 |
      | CAL-SEEK-007 | 2039-12-31 18:15:00 | forward   | strictly    | Sunday    | 2040-01-01 18:15:00 |
      | CAL-SEEK-008 | 2039-12-31 18:15:00 | forward   | inclusively | Sunday    | 2040-01-01 18:15:00 |
      | CAL-SEEK-009 | 2039-12-31 18:15:00 | forward   | by time     | Sunday    | 2040-01-01 18:15:00 |
      | CAL-SEEK-010 | 2039-12-31 18:15:00 | back      | strictly    | Sunday    | 2039-12-25 18:15:00 |
      | CAL-SEEK-011 | 2039-12-31 18:15:00 | back      | inclusively | Sunday    | 2039-12-25 18:15:00 |
      | CAL-SEEK-012 | 2039-12-31 18:15:00 | back      | by time     | Sunday    | 2039-12-25 18:15:00 |
      | CAL-SEEK-013 | 2039-12-31 18:15:00 | forward   | strictly    | Friday    | 2040-01-06 18:15:00 |
      | CAL-SEEK-014 | 2039-12-31 18:15:00 | forward   | inclusively | Friday    | 2040-01-06 18:15:00 |
      | CAL-SEEK-015 | 2039-12-31 18:15:00 | forward   | by time     | Friday    | 2040-01-06 18:15:00 |
      | CAL-SEEK-016 | 2039-12-31 18:15:00 | back      | strictly    | Friday    | 2039-12-30 18:15:00 |
      | CAL-SEEK-017 | 2039-12-31 18:15:00 | back      | inclusively | Friday    | 2039-12-30 18:15:00 |
      | CAL-SEEK-018 | 2039-12-31 18:15:00 | back      | by time     | Friday    | 2039-12-30 18:15:00 |
      | CAL-SEEK-019 | 2040-02-29 18:15:00 | forward   | strictly    | Wednesday | 2040-03-07 18:15:00 |
      | CAL-SEEK-020 | 2040-02-29 18:15:00 | forward   | inclusively | Wednesday | 2040-02-29 18:15:00 |
      | CAL-SEEK-021 | 2040-02-29 18:15:00 | forward   | by time     | Wednesday | 2040-03-07 18:15:00 |
      | CAL-SEEK-022 | 2040-02-29 18:15:00 | back      | strictly    | Wednesday | 2040-02-22 18:15:00 |
      | CAL-SEEK-023 | 2040-02-29 18:15:00 | back      | inclusively | Wednesday | 2040-02-29 18:15:00 |
      | CAL-SEEK-024 | 2040-02-29 18:15:00 | back      | by time     | Wednesday | 2040-02-22 18:15:00 |
      | CAL-SEEK-025 | 2040-02-29 18:15:00 | forward   | strictly    | Thursday  | 2040-03-01 18:15:00 |
      | CAL-SEEK-026 | 2040-02-29 18:15:00 | forward   | inclusively | Thursday  | 2040-03-01 18:15:00 |
      | CAL-SEEK-027 | 2040-02-29 18:15:00 | forward   | by time     | Thursday  | 2040-03-01 18:15:00 |
      | CAL-SEEK-028 | 2040-02-29 18:15:00 | back      | strictly    | Thursday  | 2040-02-23 18:15:00 |
      | CAL-SEEK-029 | 2040-02-29 18:15:00 | back      | inclusively | Thursday  | 2040-02-23 18:15:00 |
      | CAL-SEEK-030 | 2040-02-29 18:15:00 | back      | by time     | Thursday  | 2040-02-23 18:15:00 |
      | CAL-SEEK-031 | 2040-02-29 18:15:00 | forward   | strictly    | Tuesday   | 2040-03-06 18:15:00 |
      | CAL-SEEK-032 | 2040-02-29 18:15:00 | forward   | inclusively | Tuesday   | 2040-03-06 18:15:00 |
      | CAL-SEEK-033 | 2040-02-29 18:15:00 | forward   | by time     | Tuesday   | 2040-03-06 18:15:00 |
      | CAL-SEEK-034 | 2040-02-29 18:15:00 | back      | strictly    | Tuesday   | 2040-02-28 18:15:00 |
      | CAL-SEEK-035 | 2040-02-29 18:15:00 | back      | inclusively | Tuesday   | 2040-02-28 18:15:00 |
      | CAL-SEEK-036 | 2040-02-29 18:15:00 | back      | by time     | Tuesday   | 2040-02-28 18:15:00 |
      | CAL-SEEK-037 | 2100-02-28 18:15:00 | forward   | strictly    | Sunday    | 2100-03-07 18:15:00 |
      | CAL-SEEK-038 | 2100-02-28 18:15:00 | forward   | inclusively | Sunday    | 2100-02-28 18:15:00 |
      | CAL-SEEK-039 | 2100-02-28 18:15:00 | forward   | by time     | Sunday    | 2100-03-07 18:15:00 |
      | CAL-SEEK-040 | 2100-02-28 18:15:00 | back      | strictly    | Sunday    | 2100-02-21 18:15:00 |
      | CAL-SEEK-041 | 2100-02-28 18:15:00 | back      | inclusively | Sunday    | 2100-02-28 18:15:00 |
      | CAL-SEEK-042 | 2100-02-28 18:15:00 | back      | by time     | Sunday    | 2100-02-21 18:15:00 |
      | CAL-SEEK-043 | 2100-02-28 18:15:00 | forward   | strictly    | Monday    | 2100-03-01 18:15:00 |
      | CAL-SEEK-044 | 2100-02-28 18:15:00 | forward   | inclusively | Monday    | 2100-03-01 18:15:00 |
      | CAL-SEEK-045 | 2100-02-28 18:15:00 | forward   | by time     | Monday    | 2100-03-01 18:15:00 |
      | CAL-SEEK-046 | 2100-02-28 18:15:00 | back      | strictly    | Monday    | 2100-02-22 18:15:00 |
      | CAL-SEEK-047 | 2100-02-28 18:15:00 | back      | inclusively | Monday    | 2100-02-22 18:15:00 |
      | CAL-SEEK-048 | 2100-02-28 18:15:00 | back      | by time     | Monday    | 2100-02-22 18:15:00 |
      | CAL-SEEK-049 | 2100-02-28 18:15:00 | forward   | strictly    | Saturday  | 2100-03-06 18:15:00 |
      | CAL-SEEK-050 | 2100-02-28 18:15:00 | forward   | inclusively | Saturday  | 2100-03-06 18:15:00 |
      | CAL-SEEK-051 | 2100-02-28 18:15:00 | forward   | by time     | Saturday  | 2100-03-06 18:15:00 |
      | CAL-SEEK-052 | 2100-02-28 18:15:00 | back      | strictly    | Saturday  | 2100-02-27 18:15:00 |
      | CAL-SEEK-053 | 2100-02-28 18:15:00 | back      | inclusively | Saturday  | 2100-02-27 18:15:00 |
      | CAL-SEEK-054 | 2100-02-28 18:15:00 | back      | by time     | Saturday  | 2100-02-27 18:15:00 |
      | CAL-SEEK-055 | 2000-01-01 18:15:00 | forward   | strictly    | Saturday  | 2000-01-08 18:15:00 |
      | CAL-SEEK-056 | 2000-01-01 18:15:00 | forward   | inclusively | Saturday  | 2000-01-01 18:15:00 |
      | CAL-SEEK-057 | 2000-01-01 18:15:00 | forward   | by time     | Saturday  | 2000-01-08 18:15:00 |
      | CAL-SEEK-058 | 2000-01-01 18:15:00 | back      | strictly    | Saturday  | 1999-12-25 18:15:00 |
      | CAL-SEEK-059 | 2000-01-01 18:15:00 | back      | inclusively | Saturday  | 2000-01-01 18:15:00 |
      | CAL-SEEK-060 | 2000-01-01 18:15:00 | back      | by time     | Saturday  | 1999-12-25 18:15:00 |
      | CAL-SEEK-061 | 2000-01-01 18:15:00 | forward   | strictly    | Sunday    | 2000-01-02 18:15:00 |
      | CAL-SEEK-062 | 2000-01-01 18:15:00 | forward   | inclusively | Sunday    | 2000-01-02 18:15:00 |
      | CAL-SEEK-063 | 2000-01-01 18:15:00 | forward   | by time     | Sunday    | 2000-01-02 18:15:00 |
      | CAL-SEEK-064 | 2000-01-01 18:15:00 | back      | strictly    | Sunday    | 1999-12-26 18:15:00 |
      | CAL-SEEK-065 | 2000-01-01 18:15:00 | back      | inclusively | Sunday    | 1999-12-26 18:15:00 |
      | CAL-SEEK-066 | 2000-01-01 18:15:00 | back      | by time     | Sunday    | 1999-12-26 18:15:00 |
      | CAL-SEEK-067 | 2000-01-01 18:15:00 | forward   | strictly    | Friday    | 2000-01-07 18:15:00 |
      | CAL-SEEK-068 | 2000-01-01 18:15:00 | forward   | inclusively | Friday    | 2000-01-07 18:15:00 |
      | CAL-SEEK-069 | 2000-01-01 18:15:00 | forward   | by time     | Friday    | 2000-01-07 18:15:00 |
      | CAL-SEEK-070 | 2000-01-01 18:15:00 | back      | strictly    | Friday    | 1999-12-31 18:15:00 |
      | CAL-SEEK-071 | 2000-01-01 18:15:00 | back      | inclusively | Friday    | 1999-12-31 18:15:00 |
      | CAL-SEEK-072 | 2000-01-01 18:15:00 | back      | by time     | Friday    | 1999-12-31 18:15:00 |

  Scenario Outline: Seek the present weekday at a clock time around the present one [<case>]
    Given the date "<date>"
    When I seek <direction> <rule> to <weekday> at "<time>"
    Then the date is "<found>"

    Examples:
      | case         | date                | direction | rule        | weekday   | time     | found               |
      | CAL-SEEK-073 | 2040-02-29 18:15:00 | forward   | strictly    | Wednesday | 18:15:00 | 2040-03-07 18:15:00 |
      | CAL-SEEK-074 | 2040-02-29 18:15:00 | forward   | strictly    | Wednesday | 18:14:59 | 2040-03-07 18:14:59 |
      | CAL-SEEK-075 | 2040-02-29 18:15:00 | forward   | strictly    | Wednesday | 18:15:01 | 2040-03-07 18:15:01 |
      | CAL-SEEK-076 | 2040-02-29 18:15:00 | forward   | strictly    | Wednesday | 00:00:00 | 2040-03-07 00:00:00 |
      | CAL-SEEK-077 | 2040-02-29 18:15:00 | forward   | strictly    | Wednesday | 23:59:59 | 2040-03-07 23:59:59 |
      | CAL-SEEK-078 | 2040-02-29 18:15:00 | forward   | inclusively | Wednesday | 18:15:00 | 2040-02-29 18:15:00 |
      | CAL-SEEK-079 | 2040-02-29 18:15:00 | forward   | inclusively | Wednesday | 18:14:59 | 2040-02-29 18:14:59 |
      | CAL-SEEK-080 | 2040-02-29 18:15:00 | forward   | inclusively | Wednesday | 18:15:01 | 2040-02-29 18:15:01 |
      | CAL-SEEK-081 | 2040-02-29 18:15:00 | forward   | inclusively | Wednesday | 00:00:00 | 2040-02-29 00:00:00 |
      | CAL-SEEK-082 | 2040-02-29 18:15:00 | forward   | inclusively | Wednesday | 23:59:59 | 2040-02-29 23:59:59 |
      | CAL-SEEK-083 | 2040-02-29 18:15:00 | forward   | by time     | Wednesday | 18:15:00 | 2040-03-07 18:15:00 |
      | CAL-SEEK-084 | 2040-02-29 18:15:00 | forward   | by time     | Wednesday | 18:14:59 | 2040-03-07 18:14:59 |
      | CAL-SEEK-085 | 2040-02-29 18:15:00 | forward   | by time     | Wednesday | 18:15:01 | 2040-02-29 18:15:01 |
      | CAL-SEEK-086 | 2040-02-29 18:15:00 | forward   | by time     | Wednesday | 00:00:00 | 2040-03-07 00:00:00 |
      | CAL-SEEK-087 | 2040-02-29 18:15:00 | forward   | by time     | Wednesday | 23:59:59 | 2040-02-29 23:59:59 |
      | CAL-SEEK-088 | 2040-02-29 18:15:00 | back      | strictly    | Wednesday | 18:15:00 | 2040-02-22 18:15:00 |
      | CAL-SEEK-089 | 2040-02-29 18:15:00 | back      | strictly    | Wednesday | 18:14:59 | 2040-02-22 18:14:59 |
      | CAL-SEEK-090 | 2040-02-29 18:15:00 | back      | strictly    | Wednesday | 18:15:01 | 2040-02-22 18:15:01 |
      | CAL-SEEK-091 | 2040-02-29 18:15:00 | back      | strictly    | Wednesday | 00:00:00 | 2040-02-22 00:00:00 |
      | CAL-SEEK-092 | 2040-02-29 18:15:00 | back      | strictly    | Wednesday | 23:59:59 | 2040-02-22 23:59:59 |
      | CAL-SEEK-093 | 2040-02-29 18:15:00 | back      | inclusively | Wednesday | 18:15:00 | 2040-02-29 18:15:00 |
      | CAL-SEEK-094 | 2040-02-29 18:15:00 | back      | inclusively | Wednesday | 18:14:59 | 2040-02-29 18:14:59 |
      | CAL-SEEK-095 | 2040-02-29 18:15:00 | back      | inclusively | Wednesday | 18:15:01 | 2040-02-29 18:15:01 |
      | CAL-SEEK-096 | 2040-02-29 18:15:00 | back      | inclusively | Wednesday | 00:00:00 | 2040-02-29 00:00:00 |
      | CAL-SEEK-097 | 2040-02-29 18:15:00 | back      | inclusively | Wednesday | 23:59:59 | 2040-02-29 23:59:59 |
      | CAL-SEEK-098 | 2040-02-29 18:15:00 | back      | by time     | Wednesday | 18:15:00 | 2040-02-22 18:15:00 |
      | CAL-SEEK-099 | 2040-02-29 18:15:00 | back      | by time     | Wednesday | 18:14:59 | 2040-02-29 18:14:59 |
      | CAL-SEEK-100 | 2040-02-29 18:15:00 | back      | by time     | Wednesday | 18:15:01 | 2040-02-22 18:15:01 |
      | CAL-SEEK-101 | 2040-02-29 18:15:00 | back      | by time     | Wednesday | 00:00:00 | 2040-02-29 00:00:00 |
      | CAL-SEEK-102 | 2040-02-29 18:15:00 | back      | by time     | Wednesday | 23:59:59 | 2040-02-22 23:59:59 |

  Scenario Outline: Seek a clock pattern over midnight, a year end and a leap day [<case>]
    A star leaves a leading clock field open.
    Given the date "<date>"
    When I seek <direction> <rule> at "<time>"
    Then the date is "<found>"

    Examples:
      | case         | date                | direction | rule        | time     | found               |
      | CAL-SEEK-103 | 2039-12-31 23:59:59 | forward   | strictly    | 00:00:00 | 2040-01-01 00:00:00 |
      | CAL-SEEK-104 | 2039-12-31 23:59:59 | forward   | inclusively | 00:00:00 | 2040-01-01 00:00:00 |
      | CAL-SEEK-105 | 2039-12-31 23:59:59 | back      | strictly    | 00:00:00 | 2039-12-31 00:00:00 |
      | CAL-SEEK-106 | 2039-12-31 23:59:59 | back      | inclusively | 00:00:00 | 2039-12-31 00:00:00 |
      | CAL-SEEK-107 | 2039-12-31 23:59:59 | forward   | strictly    | 23:59:59 | 2040-01-01 23:59:59 |
      | CAL-SEEK-108 | 2039-12-31 23:59:59 | forward   | inclusively | 23:59:59 | 2039-12-31 23:59:59 |
      | CAL-SEEK-109 | 2039-12-31 23:59:59 | back      | strictly    | 23:59:59 | 2039-12-30 23:59:59 |
      | CAL-SEEK-110 | 2039-12-31 23:59:59 | back      | inclusively | 23:59:59 | 2039-12-31 23:59:59 |
      | CAL-SEEK-111 | 2039-12-31 23:59:59 | forward   | strictly    | *:00:00  | 2040-01-01 00:00:00 |
      | CAL-SEEK-112 | 2039-12-31 23:59:59 | forward   | inclusively | *:00:00  | 2040-01-01 00:00:00 |
      | CAL-SEEK-113 | 2039-12-31 23:59:59 | back      | strictly    | *:00:00  | 2039-12-31 23:00:00 |
      | CAL-SEEK-114 | 2039-12-31 23:59:59 | back      | inclusively | *:00:00  | 2039-12-31 23:00:00 |
      | CAL-SEEK-115 | 2039-12-31 23:59:59 | forward   | strictly    | *:*:00   | 2040-01-01 00:00:00 |
      | CAL-SEEK-116 | 2039-12-31 23:59:59 | forward   | inclusively | *:*:00   | 2040-01-01 00:00:00 |
      | CAL-SEEK-117 | 2039-12-31 23:59:59 | back      | strictly    | *:*:00   | 2039-12-31 23:59:00 |
      | CAL-SEEK-118 | 2039-12-31 23:59:59 | back      | inclusively | *:*:00   | 2039-12-31 23:59:00 |
      | CAL-SEEK-119 | 2039-12-31 23:59:59 | forward   | strictly    | *:59:59  | 2040-01-01 00:59:59 |
      | CAL-SEEK-120 | 2039-12-31 23:59:59 | forward   | inclusively | *:59:59  | 2039-12-31 23:59:59 |
      | CAL-SEEK-121 | 2039-12-31 23:59:59 | back      | strictly    | *:59:59  | 2039-12-31 22:59:59 |
      | CAL-SEEK-122 | 2039-12-31 23:59:59 | back      | inclusively | *:59:59  | 2039-12-31 23:59:59 |
      | CAL-SEEK-123 | 2040-01-01 00:00:00 | forward   | strictly    | 00:00:00 | 2040-01-02 00:00:00 |
      | CAL-SEEK-124 | 2040-01-01 00:00:00 | forward   | inclusively | 00:00:00 | 2040-01-01 00:00:00 |
      | CAL-SEEK-125 | 2040-01-01 00:00:00 | back      | strictly    | 00:00:00 | 2039-12-31 00:00:00 |
      | CAL-SEEK-126 | 2040-01-01 00:00:00 | back      | inclusively | 00:00:00 | 2040-01-01 00:00:00 |
      | CAL-SEEK-127 | 2040-01-01 00:00:00 | forward   | strictly    | 23:59:59 | 2040-01-01 23:59:59 |
      | CAL-SEEK-128 | 2040-01-01 00:00:00 | forward   | inclusively | 23:59:59 | 2040-01-01 23:59:59 |
      | CAL-SEEK-129 | 2040-01-01 00:00:00 | back      | strictly    | 23:59:59 | 2039-12-31 23:59:59 |
      | CAL-SEEK-130 | 2040-01-01 00:00:00 | back      | inclusively | 23:59:59 | 2039-12-31 23:59:59 |
      | CAL-SEEK-131 | 2040-01-01 00:00:00 | forward   | strictly    | *:00:00  | 2040-01-01 01:00:00 |
      | CAL-SEEK-132 | 2040-01-01 00:00:00 | forward   | inclusively | *:00:00  | 2040-01-01 00:00:00 |
      | CAL-SEEK-133 | 2040-01-01 00:00:00 | back      | strictly    | *:00:00  | 2039-12-31 23:00:00 |
      | CAL-SEEK-134 | 2040-01-01 00:00:00 | back      | inclusively | *:00:00  | 2040-01-01 00:00:00 |
      | CAL-SEEK-135 | 2040-01-01 00:00:00 | forward   | strictly    | *:*:00   | 2040-01-01 00:01:00 |
      | CAL-SEEK-136 | 2040-01-01 00:00:00 | forward   | inclusively | *:*:00   | 2040-01-01 00:00:00 |
      | CAL-SEEK-137 | 2040-01-01 00:00:00 | back      | strictly    | *:*:00   | 2039-12-31 23:59:00 |
      | CAL-SEEK-138 | 2040-01-01 00:00:00 | back      | inclusively | *:*:00   | 2040-01-01 00:00:00 |
      | CAL-SEEK-139 | 2040-01-01 00:00:00 | forward   | strictly    | *:59:59  | 2040-01-01 00:59:59 |
      | CAL-SEEK-140 | 2040-01-01 00:00:00 | forward   | inclusively | *:59:59  | 2040-01-01 00:59:59 |
      | CAL-SEEK-141 | 2040-01-01 00:00:00 | back      | strictly    | *:59:59  | 2039-12-31 23:59:59 |
      | CAL-SEEK-142 | 2040-01-01 00:00:00 | back      | inclusively | *:59:59  | 2039-12-31 23:59:59 |
      | CAL-SEEK-143 | 2040-02-28 18:15:00 | forward   | strictly    | 18       | 2040-02-29 18:00:00 |
      | CAL-SEEK-144 | 2040-02-28 18:15:00 | forward   | inclusively | 18       | 2040-02-29 18:00:00 |
      | CAL-SEEK-145 | 2040-02-28 18:15:00 | back      | strictly    | 18       | 2040-02-28 18:00:00 |
      | CAL-SEEK-146 | 2040-02-28 18:15:00 | back      | inclusively | 18       | 2040-02-28 18:00:00 |
      | CAL-SEEK-147 | 2040-02-28 18:15:00 | forward   | strictly    | 18:15    | 2040-02-29 18:15:00 |
      | CAL-SEEK-148 | 2040-02-28 18:15:00 | forward   | inclusively | 18:15    | 2040-02-28 18:15:00 |
      | CAL-SEEK-149 | 2040-02-28 18:15:00 | back      | strictly    | 18:15    | 2040-02-27 18:15:00 |
      | CAL-SEEK-150 | 2040-02-28 18:15:00 | back      | inclusively | 18:15    | 2040-02-28 18:15:00 |
      | CAL-SEEK-151 | 2040-02-28 18:15:00 | forward   | strictly    | 18:30    | 2040-02-28 18:30:00 |
      | CAL-SEEK-152 | 2040-02-28 18:15:00 | forward   | inclusively | 18:30    | 2040-02-28 18:30:00 |
      | CAL-SEEK-153 | 2040-02-28 18:15:00 | back      | strictly    | 18:30    | 2040-02-27 18:30:00 |
      | CAL-SEEK-154 | 2040-02-28 18:15:00 | back      | inclusively | 18:30    | 2040-02-27 18:30:00 |
      | CAL-SEEK-155 | 2040-02-28 18:15:00 | forward   | strictly    | 00:00    | 2040-02-29 00:00:00 |
      | CAL-SEEK-156 | 2040-02-28 18:15:00 | forward   | inclusively | 00:00    | 2040-02-29 00:00:00 |
      | CAL-SEEK-157 | 2040-02-28 18:15:00 | back      | strictly    | 00:00    | 2040-02-28 00:00:00 |
      | CAL-SEEK-158 | 2040-02-28 18:15:00 | back      | inclusively | 00:00    | 2040-02-28 00:00:00 |
      | CAL-SEEK-159 | 2040-02-28 18:15:00 | forward   | strictly    | *:15     | 2040-02-28 19:15:00 |
      | CAL-SEEK-160 | 2040-02-28 18:15:00 | forward   | inclusively | *:15     | 2040-02-28 18:15:00 |
      | CAL-SEEK-161 | 2040-02-28 18:15:00 | back      | strictly    | *:15     | 2040-02-28 17:15:00 |
      | CAL-SEEK-162 | 2040-02-28 18:15:00 | back      | inclusively | *:15     | 2040-02-28 18:15:00 |
      | CAL-SEEK-163 | 2040-02-28 18:15:00 | forward   | strictly    | *:16     | 2040-02-28 18:16:00 |
      | CAL-SEEK-164 | 2040-02-28 18:15:00 | forward   | inclusively | *:16     | 2040-02-28 18:16:00 |
      | CAL-SEEK-165 | 2040-02-28 18:15:00 | back      | strictly    | *:16     | 2040-02-28 17:16:00 |
      | CAL-SEEK-166 | 2040-02-28 18:15:00 | back      | inclusively | *:16     | 2040-02-28 17:16:00 |
      | CAL-SEEK-167 | 2040-02-28 18:15:00 | forward   | strictly    | *:*:30   | 2040-02-28 18:15:30 |
      | CAL-SEEK-168 | 2040-02-28 18:15:00 | forward   | inclusively | *:*:30   | 2040-02-28 18:15:30 |
      | CAL-SEEK-169 | 2040-02-28 18:15:00 | back      | strictly    | *:*:30   | 2040-02-28 18:14:30 |
      | CAL-SEEK-170 | 2040-02-28 18:15:00 | back      | inclusively | *:*:30   | 2040-02-28 18:14:30 |
