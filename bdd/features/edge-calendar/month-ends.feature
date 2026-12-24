@edge-calendar
Feature: Last days of months and clock limits
  A date is asked for with a clock, because the existence question takes both.

  Scenario Outline: The length of February follows the 4, 100 and 400 year rules [<case>]
    Then the length of month <month> is "<days>"

    Examples:
      | case        | month   | days |
      | CAL-END-001 | 0001-02 | 28   |
      | CAL-END-002 | 0003-02 | 28   |
      | CAL-END-003 | 0004-02 | 29   |
      | CAL-END-004 | 0008-02 | 29   |
      | CAL-END-005 | 0096-02 | 29   |
      | CAL-END-006 | 0100-02 | 28   |
      | CAL-END-007 | 0104-02 | 29   |
      | CAL-END-008 | 0200-02 | 28   |
      | CAL-END-009 | 0400-02 | 29   |
      | CAL-END-010 | 0500-02 | 28   |
      | CAL-END-011 | 0800-02 | 29   |
      | CAL-END-012 | 1000-02 | 28   |
      | CAL-END-013 | 1200-02 | 29   |
      | CAL-END-014 | 1600-02 | 29   |
      | CAL-END-015 | 1700-02 | 28   |
      | CAL-END-016 | 1800-02 | 28   |
      | CAL-END-017 | 1900-02 | 28   |
      | CAL-END-018 | 1904-02 | 29   |
      | CAL-END-019 | 1996-02 | 29   |
      | CAL-END-020 | 2000-02 | 29   |
      | CAL-END-021 | 2038-02 | 28   |
      | CAL-END-022 | 2100-02 | 28   |
      | CAL-END-023 | 2200-02 | 28   |
      | CAL-END-024 | 2300-02 | 28   |
      | CAL-END-025 | 2400-02 | 29   |
      | CAL-END-026 | 4000-02 | 29   |
      | CAL-END-027 | 8000-02 | 29   |
      | CAL-END-028 | 9996-02 | 29   |
      | CAL-END-029 | 9999-02 | 28   |

  Scenario Outline: The last day of a month exists and the next one does not [<case>]
    Hour 24 is accepted only as the last instant of a day. Second 60 is never accepted, also not at real leap seconds.
    Then the existence of <date> is "<exists>"

    Examples:
      | case        | date                 | exists |
      | CAL-END-030 | 1900-01-31 23:59:59  | yes    |
      | CAL-END-031 | 1900-01-32 00:00:00  | no     |
      | CAL-END-032 | 1900-02-28 23:59:59  | yes    |
      | CAL-END-033 | 1900-02-29 00:00:00  | no     |
      | CAL-END-034 | 1900-03-31 23:59:59  | yes    |
      | CAL-END-035 | 1900-03-32 00:00:00  | no     |
      | CAL-END-036 | 1900-04-30 23:59:59  | yes    |
      | CAL-END-037 | 1900-04-31 00:00:00  | no     |
      | CAL-END-038 | 1900-05-31 23:59:59  | yes    |
      | CAL-END-039 | 1900-05-32 00:00:00  | no     |
      | CAL-END-040 | 1900-06-30 23:59:59  | yes    |
      | CAL-END-041 | 1900-06-31 00:00:00  | no     |
      | CAL-END-042 | 1900-07-31 23:59:59  | yes    |
      | CAL-END-043 | 1900-07-32 00:00:00  | no     |
      | CAL-END-044 | 1900-08-31 23:59:59  | yes    |
      | CAL-END-045 | 1900-08-32 00:00:00  | no     |
      | CAL-END-046 | 1900-09-30 23:59:59  | yes    |
      | CAL-END-047 | 1900-09-31 00:00:00  | no     |
      | CAL-END-048 | 1900-10-31 23:59:59  | yes    |
      | CAL-END-049 | 1900-10-32 00:00:00  | no     |
      | CAL-END-050 | 1900-11-30 23:59:59  | yes    |
      | CAL-END-051 | 1900-11-31 00:00:00  | no     |
      | CAL-END-052 | 1900-12-31 23:59:59  | yes    |
      | CAL-END-053 | 1900-12-32 00:00:00  | no     |
      | CAL-END-054 | 2000-01-31 23:59:59  | yes    |
      | CAL-END-055 | 2000-01-32 00:00:00  | no     |
      | CAL-END-056 | 2000-02-29 23:59:59  | yes    |
      | CAL-END-057 | 2000-02-30 00:00:00  | no     |
      | CAL-END-058 | 2000-03-31 23:59:59  | yes    |
      | CAL-END-059 | 2000-03-32 00:00:00  | no     |
      | CAL-END-060 | 2000-04-30 23:59:59  | yes    |
      | CAL-END-061 | 2000-04-31 00:00:00  | no     |
      | CAL-END-062 | 2000-05-31 23:59:59  | yes    |
      | CAL-END-063 | 2000-05-32 00:00:00  | no     |
      | CAL-END-064 | 2000-06-30 23:59:59  | yes    |
      | CAL-END-065 | 2000-06-31 00:00:00  | no     |
      | CAL-END-066 | 2000-07-31 23:59:59  | yes    |
      | CAL-END-067 | 2000-07-32 00:00:00  | no     |
      | CAL-END-068 | 2000-08-31 23:59:59  | yes    |
      | CAL-END-069 | 2000-08-32 00:00:00  | no     |
      | CAL-END-070 | 2000-09-30 23:59:59  | yes    |
      | CAL-END-071 | 2000-09-31 00:00:00  | no     |
      | CAL-END-072 | 2000-10-31 23:59:59  | yes    |
      | CAL-END-073 | 2000-10-32 00:00:00  | no     |
      | CAL-END-074 | 2000-11-30 23:59:59  | yes    |
      | CAL-END-075 | 2000-11-31 00:00:00  | no     |
      | CAL-END-076 | 2000-12-31 23:59:59  | yes    |
      | CAL-END-077 | 2000-12-32 00:00:00  | no     |
      | CAL-END-078 | 2039-01-31 23:59:59  | yes    |
      | CAL-END-079 | 2039-01-32 00:00:00  | no     |
      | CAL-END-080 | 2039-02-28 23:59:59  | yes    |
      | CAL-END-081 | 2039-02-29 00:00:00  | no     |
      | CAL-END-082 | 2039-03-31 23:59:59  | yes    |
      | CAL-END-083 | 2039-03-32 00:00:00  | no     |
      | CAL-END-084 | 2039-04-30 23:59:59  | yes    |
      | CAL-END-085 | 2039-04-31 00:00:00  | no     |
      | CAL-END-086 | 2039-05-31 23:59:59  | yes    |
      | CAL-END-087 | 2039-05-32 00:00:00  | no     |
      | CAL-END-088 | 2039-06-30 23:59:59  | yes    |
      | CAL-END-089 | 2039-06-31 00:00:00  | no     |
      | CAL-END-090 | 2039-07-31 23:59:59  | yes    |
      | CAL-END-091 | 2039-07-32 00:00:00  | no     |
      | CAL-END-092 | 2039-08-31 23:59:59  | yes    |
      | CAL-END-093 | 2039-08-32 00:00:00  | no     |
      | CAL-END-094 | 2039-09-30 23:59:59  | yes    |
      | CAL-END-095 | 2039-09-31 00:00:00  | no     |
      | CAL-END-096 | 2039-10-31 23:59:59  | yes    |
      | CAL-END-097 | 2039-10-32 00:00:00  | no     |
      | CAL-END-098 | 2039-11-30 23:59:59  | yes    |
      | CAL-END-099 | 2039-11-31 00:00:00  | no     |
      | CAL-END-100 | 2039-12-31 23:59:59  | yes    |
      | CAL-END-101 | 2039-12-32 00:00:00  | no     |
      | CAL-END-102 | 2040-02-29 23:59:59  | yes    |
      | CAL-END-103 | 2040-02-30 00:00:00  | no     |
      | CAL-END-104 | 2100-02-29 00:00:00  | no     |
      | CAL-END-105 | 2400-02-29 00:00:00  | yes    |
      | CAL-END-106 | 0004-02-29 00:00:00  | yes    |
      | CAL-END-107 | 0100-02-29 00:00:00  | no     |
      | CAL-END-108 | 0400-02-29 00:00:00  | yes    |
      | CAL-END-109 | 9999-12-31 23:59:59  | yes    |
      | CAL-END-110 | 0001-01-01 00:00:00  | yes    |
      | CAL-END-111 | 0-12-31 23:59:59     | no     |
      | CAL-END-112 | 10000-01-01 00:00:00 | no     |
      | CAL-END-113 | 2016-12-31 23:59:60  | no     |
      | CAL-END-114 | 2015-06-30 23:59:60  | no     |
      | CAL-END-115 | 2040-06-30 24:00:00  | yes    |
      | CAL-END-116 | 2040-06-30 24:00:01  | no     |
      | CAL-END-117 | 2040-06-30 24:01:00  | no     |
      | CAL-END-118 | 2040-06-30 25:00:00  | no     |
      | CAL-END-119 | 2040-06-30 23:60:00  | no     |
      | CAL-END-120 | 2040-0-10 00:00:00   | no     |
      | CAL-END-121 | 2040-13-10 00:00:00  | no     |
      | CAL-END-122 | 2040-06-0 00:00:00   | no     |

  Scenario Outline: Hour 24 is the first instant of the next day [<case>]
    When I read the date "<text>"
    Then the date is "<date>"

    Examples:
      | case        | text                | date                |
      | CAL-END-123 | 2040-02-28 24:00:00 | 2040-02-29 00:00:00 |
      | CAL-END-124 | 2040-02-29 24:00:00 | 2040-03-01 00:00:00 |
      | CAL-END-125 | 2039-02-28 24:00:00 | 2039-03-01 00:00:00 |
      | CAL-END-126 | 2100-02-28 24:00:00 | 2100-03-01 00:00:00 |
      | CAL-END-127 | 2040-12-31 24:00:00 | 2041-01-01 00:00:00 |
      | CAL-END-128 | 2040-06-30 24:00:00 | 2040-07-01 00:00:00 |
      | CAL-END-129 | 1999-12-31 24:00:00 | 2000-01-01 00:00:00 |
      | CAL-END-130 | 0001-01-01 24:00:00 | 0001-01-02 00:00:00 |

  Scenario Outline: A date text that names no real instant: refused [<case>]
    When I read the date "<text>"
    Then the request is refused

    Examples:
      | case        | text                |
      | CAL-END-131 | 2039-02-29 00:00:00 |
      | CAL-END-132 | 2100-02-29 12:00:00 |
      | CAL-END-133 | 2040-04-31 00:00:00 |
      | CAL-END-134 | 2016-12-31 23:59:60 |
      | CAL-END-135 | 9999-12-31 24:00:00 |
      | CAL-END-136 | 0000-12-31 00:00:00 |
      | CAL-END-137 | 2040-06-30 24:00:01 |
      | CAL-END-138 | 2040-00-01 00:00:00 |
      | CAL-END-139 | 2040-01-00 00:00:00 |
      | CAL-END-140 | 2039-366            |
      | CAL-END-141 | 2040-367            |
      | CAL-END-142 | 2040-000            |
      | CAL-END-143 | 2040-W01-0          |
      | CAL-END-144 | 2040-W01-8          |
      | CAL-END-145 | 2040-W00-1          |

  @suspected-bug
  Scenario Outline: A date text that names no real instant: differs from the independent answer [<case>]
    When I read the date "<text>"
    Then the request is "<date>"

    Examples:
      | case        | text       | date                | independent date |
      | CAL-END-146 | 2039-W53-1 | 2040-01-02 00:00:00 | refused          |
