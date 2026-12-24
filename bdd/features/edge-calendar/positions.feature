@edge-calendar
Feature: Weekday, day of the year and day number at the turns of the calendar
  The calendar is the Gregorian one carried back to year 1, without a Julian switch.

  Scenario Outline: The place of a date in the week, the year and the day count [<case>]
    Then the weekday of <date> is "<weekday>"
    And the day of the year of <date> is "<ordinal>"
    And the day number of <date> is "<number>"

    Examples:
      | case        | date       | weekday   | ordinal | number  |
      | CAL-POS-001 | 0001-02-28 | Wednesday | 59      | 59      |
      | CAL-POS-002 | 0001-03-01 | Thursday  | 60      | 60      |
      | CAL-POS-003 | 0001-12-31 | Monday    | 365     | 365     |
      | CAL-POS-004 | 0004-02-28 | Saturday  | 59      | 1154    |
      | CAL-POS-005 | 0004-03-01 | Monday    | 61      | 1156    |
      | CAL-POS-006 | 0004-12-31 | Friday    | 366     | 1461    |
      | CAL-POS-007 | 0004-02-29 | Sunday    | 60      | 1155    |
      | CAL-POS-008 | 0100-02-28 | Sunday    | 59      | 36218   |
      | CAL-POS-009 | 0100-03-01 | Monday    | 60      | 36219   |
      | CAL-POS-010 | 0100-12-31 | Friday    | 365     | 36524   |
      | CAL-POS-011 | 0200-02-28 | Friday    | 59      | 72742   |
      | CAL-POS-012 | 0200-03-01 | Saturday  | 60      | 72743   |
      | CAL-POS-013 | 0200-12-31 | Wednesday | 365     | 73048   |
      | CAL-POS-014 | 0300-02-28 | Wednesday | 59      | 109266  |
      | CAL-POS-015 | 0300-03-01 | Thursday  | 60      | 109267  |
      | CAL-POS-016 | 0300-12-31 | Monday    | 365     | 109572  |
      | CAL-POS-017 | 0400-02-28 | Monday    | 59      | 145790  |
      | CAL-POS-018 | 0400-03-01 | Wednesday | 61      | 145792  |
      | CAL-POS-019 | 0400-12-31 | Sunday    | 366     | 146097  |
      | CAL-POS-020 | 0400-02-29 | Tuesday   | 60      | 145791  |
      | CAL-POS-021 | 1000-02-28 | Friday    | 59      | 364936  |
      | CAL-POS-022 | 1000-03-01 | Saturday  | 60      | 364937  |
      | CAL-POS-023 | 1000-12-31 | Wednesday | 365     | 365242  |
      | CAL-POS-024 | 1582-02-28 | Sunday    | 59      | 577507  |
      | CAL-POS-025 | 1582-03-01 | Monday    | 60      | 577508  |
      | CAL-POS-026 | 1582-12-31 | Friday    | 365     | 577813  |
      | CAL-POS-027 | 1600-02-28 | Monday    | 59      | 584081  |
      | CAL-POS-028 | 1600-03-01 | Wednesday | 61      | 584083  |
      | CAL-POS-029 | 1600-12-31 | Sunday    | 366     | 584388  |
      | CAL-POS-030 | 1600-02-29 | Tuesday   | 60      | 584082  |
      | CAL-POS-031 | 1700-02-28 | Sunday    | 59      | 620606  |
      | CAL-POS-032 | 1700-03-01 | Monday    | 60      | 620607  |
      | CAL-POS-033 | 1700-12-31 | Friday    | 365     | 620912  |
      | CAL-POS-034 | 1752-02-28 | Monday    | 59      | 639598  |
      | CAL-POS-035 | 1752-03-01 | Wednesday | 61      | 639600  |
      | CAL-POS-036 | 1752-12-31 | Sunday    | 366     | 639905  |
      | CAL-POS-037 | 1752-02-29 | Tuesday   | 60      | 639599  |
      | CAL-POS-038 | 1800-02-28 | Friday    | 59      | 657130  |
      | CAL-POS-039 | 1800-03-01 | Saturday  | 60      | 657131  |
      | CAL-POS-040 | 1800-12-31 | Wednesday | 365     | 657436  |
      | CAL-POS-041 | 1900-02-28 | Wednesday | 59      | 693654  |
      | CAL-POS-042 | 1900-03-01 | Thursday  | 60      | 693655  |
      | CAL-POS-043 | 1900-12-31 | Monday    | 365     | 693960  |
      | CAL-POS-044 | 1970-02-28 | Saturday  | 59      | 719221  |
      | CAL-POS-045 | 1970-03-01 | Sunday    | 60      | 719222  |
      | CAL-POS-046 | 1970-12-31 | Thursday  | 365     | 719527  |
      | CAL-POS-047 | 2000-02-28 | Monday    | 59      | 730178  |
      | CAL-POS-048 | 2000-03-01 | Wednesday | 61      | 730180  |
      | CAL-POS-049 | 2000-12-31 | Sunday    | 366     | 730485  |
      | CAL-POS-050 | 2000-02-29 | Tuesday   | 60      | 730179  |
      | CAL-POS-051 | 2100-02-28 | Sunday    | 59      | 766703  |
      | CAL-POS-052 | 2100-03-01 | Monday    | 60      | 766704  |
      | CAL-POS-053 | 2100-12-31 | Friday    | 365     | 767009  |
      | CAL-POS-054 | 2400-02-28 | Monday    | 59      | 876275  |
      | CAL-POS-055 | 2400-03-01 | Wednesday | 61      | 876277  |
      | CAL-POS-056 | 2400-12-31 | Sunday    | 366     | 876582  |
      | CAL-POS-057 | 2400-02-29 | Tuesday   | 60      | 876276  |
      | CAL-POS-058 | 4000-02-28 | Monday    | 59      | 1460663 |
      | CAL-POS-059 | 4000-03-01 | Wednesday | 61      | 1460665 |
      | CAL-POS-060 | 4000-12-31 | Sunday    | 366     | 1460970 |
      | CAL-POS-061 | 4000-02-29 | Tuesday   | 60      | 1460664 |
      | CAL-POS-062 | 9999-02-28 | Sunday    | 59      | 3651753 |
      | CAL-POS-063 | 9999-03-01 | Monday    | 60      | 3651754 |
      | CAL-POS-064 | 9999-12-31 | Friday    | 365     | 3652059 |
      | CAL-POS-065 | 0001-01-01 | Monday    | 1       | 1       |
      | CAL-POS-066 | 0001-01-02 | Tuesday   | 2       | 2       |
      | CAL-POS-067 | 0002-01-01 | Tuesday   | 1       | 366     |
      | CAL-POS-068 | 1582-10-04 | Monday    | 277     | 577725  |
      | CAL-POS-069 | 1582-10-05 | Tuesday   | 278     | 577726  |
      | CAL-POS-070 | 1582-10-14 | Thursday  | 287     | 577735  |
      | CAL-POS-071 | 1582-10-15 | Friday    | 288     | 577736  |
      | CAL-POS-072 | 1752-09-02 | Saturday  | 246     | 639785  |
      | CAL-POS-073 | 1752-09-03 | Sunday    | 247     | 639786  |
      | CAL-POS-074 | 1752-09-13 | Wednesday | 257     | 639796  |
      | CAL-POS-075 | 1752-09-14 | Thursday  | 258     | 639797  |
      | CAL-POS-076 | 1969-12-31 | Wednesday | 365     | 719162  |
      | CAL-POS-077 | 1970-01-01 | Thursday  | 1       | 719163  |
      | CAL-POS-078 | 2000-01-01 | Saturday  | 1       | 730120  |
      | CAL-POS-079 | 2038-01-19 | Tuesday   | 19      | 744018  |

  Scenario Outline: The date that has a day number [<case>]
    Then the date with day number <number> is "<date>"

    Examples:
      | case        | number  | date       |
      | CAL-POS-080 | 1       | 0001-01-01 |
      | CAL-POS-081 | 2       | 0001-01-02 |
      | CAL-POS-082 | 59      | 0001-02-28 |
      | CAL-POS-083 | 60      | 0001-03-01 |
      | CAL-POS-084 | 365     | 0001-12-31 |
      | CAL-POS-085 | 366     | 0002-01-01 |
      | CAL-POS-086 | 730     | 0002-12-31 |
      | CAL-POS-087 | 1095    | 0003-12-31 |
      | CAL-POS-088 | 1096    | 0004-01-01 |
      | CAL-POS-089 | 1461    | 0004-12-31 |
      | CAL-POS-090 | 1462    | 0005-01-01 |
      | CAL-POS-091 | 36524   | 0100-12-31 |
      | CAL-POS-092 | 36525   | 0101-01-01 |
      | CAL-POS-093 | 146097  | 0400-12-31 |
      | CAL-POS-094 | 146098  | 0401-01-01 |
      | CAL-POS-095 | 577735  | 1582-10-14 |
      | CAL-POS-096 | 577736  | 1582-10-15 |
      | CAL-POS-097 | 577737  | 1582-10-16 |
      | CAL-POS-098 | 719162  | 1969-12-31 |
      | CAL-POS-099 | 719163  | 1970-01-01 |
      | CAL-POS-100 | 730179  | 2000-02-29 |
      | CAL-POS-101 | 730180  | 2000-03-01 |
      | CAL-POS-102 | 730485  | 2000-12-31 |
      | CAL-POS-103 | 766644  | 2099-12-31 |
      | CAL-POS-104 | 3652058 | 9999-12-30 |
      | CAL-POS-105 | 3652059 | 9999-12-31 |

  @suspected-bug
  Scenario Outline: Day numbers outside years 1 to 9999: differs from the independent answer [<case>]
    No date in the supported years has this number.
    Then the date with day number <number> is "<date>"

    Examples:
      | case        | number  | date        | independent date |
      | CAL-POS-106 | 0       | 0000-12-31  | absent           |
      | CAL-POS-107 | -1      | 0000-12-30  | absent           |
      | CAL-POS-108 | 3652060 | 10000-01-01 | absent           |
      | CAL-POS-109 | 3652061 | 10000-01-02 | absent           |

  Scenario Outline: The date on a numbered day of a year [<case>]
    Then day <day> of the year <year> is "<date>"

    Examples:
      | case        | year | day | date       |
      | CAL-POS-110 | 1    | 59  | 0001-02-28 |
      | CAL-POS-111 | 1    | 60  | 0001-03-01 |
      | CAL-POS-112 | 1    | 61  | 0001-03-02 |
      | CAL-POS-113 | 1    | 365 | 0001-12-31 |
      | CAL-POS-114 | 4    | 59  | 0004-02-28 |
      | CAL-POS-115 | 4    | 60  | 0004-02-29 |
      | CAL-POS-116 | 4    | 61  | 0004-03-01 |
      | CAL-POS-117 | 4    | 365 | 0004-12-30 |
      | CAL-POS-118 | 4    | 366 | 0004-12-31 |
      | CAL-POS-119 | 100  | 59  | 0100-02-28 |
      | CAL-POS-120 | 100  | 60  | 0100-03-01 |
      | CAL-POS-121 | 100  | 61  | 0100-03-02 |
      | CAL-POS-122 | 100  | 365 | 0100-12-31 |
      | CAL-POS-123 | 400  | 59  | 0400-02-28 |
      | CAL-POS-124 | 400  | 60  | 0400-02-29 |
      | CAL-POS-125 | 400  | 61  | 0400-03-01 |
      | CAL-POS-126 | 400  | 365 | 0400-12-30 |
      | CAL-POS-127 | 400  | 366 | 0400-12-31 |
      | CAL-POS-128 | 1900 | 59  | 1900-02-28 |
      | CAL-POS-129 | 1900 | 60  | 1900-03-01 |
      | CAL-POS-130 | 1900 | 61  | 1900-03-02 |
      | CAL-POS-131 | 1900 | 365 | 1900-12-31 |
      | CAL-POS-132 | 2000 | 59  | 2000-02-28 |
      | CAL-POS-133 | 2000 | 60  | 2000-02-29 |
      | CAL-POS-134 | 2000 | 61  | 2000-03-01 |
      | CAL-POS-135 | 2000 | 365 | 2000-12-30 |
      | CAL-POS-136 | 2000 | 366 | 2000-12-31 |
      | CAL-POS-137 | 2039 | 59  | 2039-02-28 |
      | CAL-POS-138 | 2039 | 60  | 2039-03-01 |
      | CAL-POS-139 | 2039 | 61  | 2039-03-02 |
      | CAL-POS-140 | 2039 | 365 | 2039-12-31 |
      | CAL-POS-141 | 2040 | 59  | 2040-02-28 |
      | CAL-POS-142 | 2040 | 60  | 2040-02-29 |
      | CAL-POS-143 | 2040 | 61  | 2040-03-01 |
      | CAL-POS-144 | 2040 | 365 | 2040-12-30 |
      | CAL-POS-145 | 2040 | 366 | 2040-12-31 |
      | CAL-POS-146 | 2100 | 59  | 2100-02-28 |
      | CAL-POS-147 | 2100 | 60  | 2100-03-01 |
      | CAL-POS-148 | 2100 | 61  | 2100-03-02 |
      | CAL-POS-149 | 2100 | 365 | 2100-12-31 |
      | CAL-POS-150 | 9999 | 59  | 9999-02-28 |
      | CAL-POS-151 | 9999 | 60  | 9999-03-01 |
      | CAL-POS-152 | 9999 | 61  | 9999-03-02 |
      | CAL-POS-153 | 9999 | 365 | 9999-12-31 |

  @suspected-bug
  Scenario Outline: The date on a numbered day of a year: differs from the independent answer [<case>]
    The day number is past the end of the year.
    Then day <day> of the year <year> is "<date>"

    Examples:
      | case        | year | day | date       | independent date |
      | CAL-POS-154 | 1    | 366 | 0001-13-01 | absent           |
      | CAL-POS-155 | 100  | 366 | 0100-13-01 | absent           |
      | CAL-POS-156 | 1900 | 366 | 1900-13-01 | absent           |
      | CAL-POS-157 | 2039 | 366 | 2039-13-01 | absent           |
      | CAL-POS-158 | 2100 | 366 | 2100-13-01 | absent           |
      | CAL-POS-159 | 9999 | 366 | 9999-13-01 | absent           |

  @suspected-bug
  Scenario Outline: Day numbers outside every year: differs from the independent answer [<case>]
    The day number is outside the year.
    Then day <day> of the year <year> is "<date>"

    Examples:
      | case        | year | day  | date         | independent date |
      | CAL-POS-160 | 2039 | 0    | 2039-01-00   | absent           |
      | CAL-POS-161 | 2040 | 0    | 2040-01-00   | absent           |
      | CAL-POS-162 | 2040 | -1   | 2040-01--1   | absent           |
      | CAL-POS-163 | 2040 | 367  | 2040-13-01   | absent           |
      | CAL-POS-164 | 2039 | -365 | 2039-01--365 | absent           |

  Scenario Outline: A fractional day of the year carries a clock time [<case>]
    Then day <day> of the year <year> is "<moment>"

    Examples:
      | case        | year | day      | moment              |
      | CAL-POS-165 | 2040 | 1.25     | 2040-01-01 06:00:00 |
      | CAL-POS-166 | 2040 | 1.5      | 2040-01-01 12:00:00 |
      | CAL-POS-167 | 2040 | 59.75    | 2040-02-28 18:00:00 |
      | CAL-POS-168 | 2040 | 60.125   | 2040-02-29 03:00:00 |
      | CAL-POS-169 | 2040 | 60.999   | 2040-02-29 23:58:33 |
      | CAL-POS-170 | 2040 | 366.5    | 2040-12-31 12:00:00 |
      | CAL-POS-171 | 2040 | 365.0625 | 2040-12-30 01:30:00 |
      | CAL-POS-172 | 2039 | 59.5     | 2039-02-28 12:00:00 |
      | CAL-POS-173 | 2039 | 60.5     | 2039-03-01 12:00:00 |
      | CAL-POS-174 | 2039 | 365.75   | 2039-12-31 18:00:00 |
      | CAL-POS-175 | 2039 | 31.03125 | 2039-01-31 00:45:00 |
