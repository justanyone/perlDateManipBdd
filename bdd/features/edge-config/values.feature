@edge-config @portable @reference-observed
Feature: Setting values at and beyond their limits
  A refused value is reported and does not replace the old one.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EC-VAL Values at and beyond the limits of a setting, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I change the setting "<name>" to "<value>"
    Then the setting is accepted

    Examples:
      | case | name | value |
      | EC-VAL-001 | FirstDay | 1 |
      | EC-VAL-002 | FirstDay | 7 |
      | EC-VAL-015 | WorkWeekBeg | 1 |
      | EC-VAL-016 | WorkWeekBeg | 4 |
      | EC-VAL-024 | WorkWeekEnd | 2 |
      | EC-VAL-025 | WorkWeekEnd | 7 |
      | EC-VAL-032 | WorkDayBeg | 0 |
      | EC-VAL-033 | WorkDayBeg | 00:00 |
      | EC-VAL-034 | WorkDayBeg | 0:00 |
      | EC-VAL-035 | WorkDayBeg | 00:00:00 |
      | EC-VAL-036 | WorkDayBeg | 16:59:59 |
      | EC-VAL-037 | WorkDayBeg | 8:30 |
      | EC-VAL-038 | WorkDayBeg | 0830 |
      | EC-VAL-048 | WorkDayEnd | 24:00 |
      | EC-VAL-049 | WorkDayEnd | 24:00:00 |
      | EC-VAL-050 | WorkDayEnd | 24 |
      | EC-VAL-051 | WorkDayEnd | 08:00:01 |
      | EC-VAL-052 | WorkDayEnd | 23:59:59 |
      | EC-VAL-060 | WorkDay24Hr | 0 |
      | EC-VAL-061 | WorkDay24Hr | 1 |
      | EC-VAL-062 | YYtoYYYY | 0 |
      | EC-VAL-063 | YYtoYYYY | 1 |
      | EC-VAL-064 | YYtoYYYY | 99 |
      | EC-VAL-065 | YYtoYYYY | 100 |
      | EC-VAL-066 | YYtoYYYY | c |
      | EC-VAL-067 | YYtoYYYY | C |
      | EC-VAL-068 | YYtoYYYY | c19 |
      | EC-VAL-069 | YYtoYYYY | c0000 |
      | EC-VAL-070 | YYtoYYYY | c9999 |
      | EC-VAL-071 | YYtoYYYY | c99 |
      | EC-VAL-072 | YYtoYYYY | c00 |
      | EC-VAL-081 | DefaultTime | midnight |
      | EC-VAL-082 | DefaultTime | curr |
      | EC-VAL-083 | DefaultTime | MIDNIGHT |
      | EC-VAL-084 | DefaultTime | Curr |
      | EC-VAL-090 | Format_MMMYYYY | first |
      | EC-VAL-091 | Format_MMMYYYY | last |
      | EC-VAL-092 | Format_MMMYYYY | First |
      | EC-VAL-093 | Format_MMMYYYY | {nothing} |
      | EC-VAL-097 | RecurRange | none |
      | EC-VAL-098 | RecurRange | day |
      | EC-VAL-099 | RecurRange | week |
      | EC-VAL-100 | RecurRange | month |
      | EC-VAL-101 | RecurRange | year |
      | EC-VAL-102 | RecurRange | all |
      | EC-VAL-107 | MaxRecurAttempts | 1 |
      | EC-VAL-108 | MaxRecurAttempts | 1000000 |
      | EC-VAL-114 | Week1ofYear | jan1 |
      | EC-VAL-115 | Week1ofYear | jan7 |
      | EC-VAL-116 | Week1ofYear | dow1 |
      | EC-VAL-117 | Week1ofYear | dow7 |
      | EC-VAL-118 | Week1ofYear | firstday |
      | EC-VAL-128 | Language | English |
      | EC-VAL-129 | Language | english |
      | EC-VAL-130 | Language | ENGLISH |
      | EC-VAL-131 | Language | en |
      | EC-VAL-132 | Language | EN_US |
      | EC-VAL-133 | Language | Norwegian |
      | EC-VAL-134 | Language | nb_NO |
      | EC-VAL-135 | Language | Nederlands |
      | EC-VAL-136 | Language | sv |
      | EC-VAL-137 | Language | tr_TR |
      | EC-VAL-147 | Encoding | utf-8 |
      | EC-VAL-148 | Encoding | UTF8 |
      | EC-VAL-149 | Encoding | utf8 |
      | EC-VAL-150 | Encoding | latin1 |
      | EC-VAL-151 | Encoding | ISO-8859-15 |
      | EC-VAL-152 | Encoding | cp1252 |
      | EC-VAL-153 | Encoding | koi8-r |
      | EC-VAL-154 | Encoding | ascii |
      | EC-VAL-155 | Encoding | utf-16 |
      | EC-VAL-156 | Encoding | shiftjis |
      | EC-VAL-157 | Encoding | {nothing} |
      | EC-VAL-158 | Encoding | , |
      | EC-VAL-159 | Encoding | utf-8,latin1 |
      | EC-VAL-165 | DateFormat | US |
      | EC-VAL-166 | DateFormat | non-US |
      | EC-VAL-167 | PeriodTimeSep | 0 |
      | EC-VAL-168 | PeriodTimeSep | 1 |
      | EC-VAL-169 | TomorrowFirst | 0 |
      | EC-VAL-170 | TomorrowFirst | 1 |
      | EC-VAL-171 | Use_POSIX_Printf | 0 |
      | EC-VAL-172 | Use_POSIX_Printf | 1 |
      | EC-VAL-173 | Printable | 0 |
      | EC-VAL-174 | Printable | 1 |
      | EC-VAL-175 | Printable | 2 |
      | EC-VAL-178 | ForceDate | 2041-10-17-05:06:07 |
      | EC-VAL-179 | ForceDate | 2041101705:06:07 |
      | EC-VAL-180 | ForceDate | 2041-10-17-05:06:07,Asia/Tokyo |
      | EC-VAL-181 | ForceDate | 2040-02-29-00:00:00 |
      | EC-VAL-182 | ForceDate | 2041-10-17-05:06:07,EST |
      | EC-VAL-183 | ForceDate | now |
      | EC-VAL-184 | ForceDate | now,Asia/Tokyo |
      | EC-VAL-185 | ForceDate | zone,Asia/Tokyo |
      | EC-VAL-201 | EraseHolidays | 1 |
      | EC-VAL-202 | EraseHolidays | 0 |
      | EC-VAL-205 | firstday | 7 |
      | EC-VAL-210 | EraseEvents | 1 |
      | EC-VAL-211 | EraseEvents | 0 |

  Scenario Outline: EC-VAL Values at and beyond the limits of a setting (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I change the setting "<name>" to "<value>"
    Then the setting is refused

    Examples:
      | case | name | value |
      | EC-VAL-003 | FirstDay | 0 |
      | EC-VAL-004 | FirstDay | 8 |
      | EC-VAL-005 | FirstDay | -1 |
      | EC-VAL-006 | FirstDay | 1.5 |
      | EC-VAL-008 | FirstDay | {nothing} |
      | EC-VAL-011 | FirstDay | one |
      | EC-VAL-012 | FirstDay | １ |
      | EC-VAL-014 | FirstDay | 99999999999999999999 |
      | EC-VAL-017 | WorkWeekBeg | 0 |
      | EC-VAL-018 | WorkWeekBeg | 5 |
      | EC-VAL-019 | WorkWeekBeg | 6 |
      | EC-VAL-020 | WorkWeekBeg | 8 |
      | EC-VAL-021 | WorkWeekBeg | {nothing} |
      | EC-VAL-022 | WorkWeekBeg | Monday |
      | EC-VAL-026 | WorkWeekEnd | 1 |
      | EC-VAL-027 | WorkWeekEnd | 0 |
      | EC-VAL-028 | WorkWeekEnd | 8 |
      | EC-VAL-029 | WorkWeekEnd | {nothing} |
      | EC-VAL-030 | WorkWeekEnd | Friday |
      | EC-VAL-031 | WorkWeekEnd | 7.0 |
      | EC-VAL-040 | WorkDayBeg | 17:00:01 |
      | EC-VAL-041 | WorkDayBeg | 24:00 |
      | EC-VAL-042 | WorkDayBeg | -1 |
      | EC-VAL-043 | WorkDayBeg | 8am |
      | EC-VAL-044 | WorkDayBeg | {nothing} |
      | EC-VAL-045 | WorkDayBeg | 8:60 |
      | EC-VAL-046 | WorkDayBeg | 8:30:60 |
      | EC-VAL-047 | WorkDayBeg | 8:5 |
      | EC-VAL-054 | WorkDayEnd | 07:59:59 |
      | EC-VAL-055 | WorkDayEnd | 24:01 |
      | EC-VAL-056 | WorkDayEnd | 25 |
      | EC-VAL-057 | WorkDayEnd | 5pm |
      | EC-VAL-058 | WorkDayEnd | {nothing} |
      | EC-VAL-059 | WorkDayEnd | 17:60 |
      | EC-VAL-073 | YYtoYYYY | -1 |
      | EC-VAL-074 | YYtoYYYY | {nothing} |
      | EC-VAL-075 | YYtoYYYY | c1 |
      | EC-VAL-076 | YYtoYYYY | c123 |
      | EC-VAL-077 | YYtoYYYY | c12345 |
      | EC-VAL-078 | YYtoYYYY | x19 |
      | EC-VAL-079 | YYtoYYYY | 89.5 |
      | EC-VAL-080 | YYtoYYYY | cc |
      | EC-VAL-085 | DefaultTime | {nothing} |
      | EC-VAL-086 | DefaultTime | now |
      | EC-VAL-087 | DefaultTime | current |
      | EC-VAL-088 | DefaultTime | 12:00 |
      | EC-VAL-089 | DefaultTime | 0 |
      | EC-VAL-094 | Format_MMMYYYY | 1 |
      | EC-VAL-095 | Format_MMMYYYY | middle |
      | EC-VAL-096 | Format_MMMYYYY | firstday |
      | EC-VAL-103 | RecurRange | {nothing} |
      | EC-VAL-104 | RecurRange | days |
      | EC-VAL-105 | RecurRange | hour |
      | EC-VAL-106 | RecurRange | decade |
      | EC-VAL-119 | Week1ofYear | jan0 |
      | EC-VAL-120 | Week1ofYear | jan8 |
      | EC-VAL-121 | Week1ofYear | jan04 |
      | EC-VAL-122 | Week1ofYear | dow0 |
      | EC-VAL-123 | Week1ofYear | dow8 |
      | EC-VAL-124 | Week1ofYear | {nothing} |
      | EC-VAL-125 | Week1ofYear | jan 4 |
      | EC-VAL-126 | Week1ofYear | 4 |
      | EC-VAL-127 | Week1ofYear | {U+0020}jan4 |
      | EC-VAL-138 | Language | {nothing} |
      | EC-VAL-139 | Language | Englisch |
      | EC-VAL-140 | Language | en-US |
      | EC-VAL-141 | Language | e |
      | EC-VAL-142 | Language | English{U+0020} |
      | EC-VAL-143 | Language | de_AT |
      | EC-VAL-144 | Language | no |
      | EC-VAL-145 | Language | zh |
      | EC-VAL-146 | Language | ../english |
      | EC-VAL-160 | Encoding | utf-9 |
      | EC-VAL-161 | Encoding | none |
      | EC-VAL-164 | Encoding | {U+0020}bogus |
      | EC-VAL-187 | ForceDate | 2041-10-17 |
      | EC-VAL-188 | ForceDate | 2041-10-17 05:06:07 |
      | EC-VAL-190 | ForceDate | 2041-10-17-05:06 |
      | EC-VAL-192 | ForceDate | {nothing} |
      | EC-VAL-193 | ForceDate | today |
      | EC-VAL-194 | ForceDate | 2041-10-17-05:06:07, |
      | EC-VAL-195 | ForceDate | 2041-10-17-05:06:07,Mars/Base |
      | EC-VAL-196 | ForceDate | 2041-10-17T05:06:07 |
      | EC-VAL-197 | ForceDate | 0000-01-01-00:00:00 |
      | EC-VAL-198 | ConfigFile | /nonexistent.cnf |
      | EC-VAL-199 | ConfigFile | / |
      | EC-VAL-203 | NoSuchName | 1 |
      | EC-VAL-204 | NoSuchName | {nothing} |
      | EC-VAL-206 | firstday | 9 |
      | EC-VAL-207 | Jan1Week1 | 0 |
      | EC-VAL-208 | Jan1Week1 | 1 |
      | EC-VAL-209 | Jan1Week1 | 2 |
      | EC-VAL-212 | SetDate | garbage |
      | EC-VAL-214 | TZ | UTC |
      | EC-VAL-215 | TZ | Nowhere/City |

  @observed-compatibility
  Scenario Outline: EC-VAL Values at and beyond the limits of a setting - readings that differ from plain expectation, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I change the setting "<name>" to "<value>"
    Then the setting is accepted

    Examples:
      | case | name | value | note |
      | EC-VAL-007 | FirstDay | 07 | blanks and leading zeros around a number are tolerated |
      | EC-VAL-009 | FirstDay | {U+0020}1 | blanks and leading zeros around a number are tolerated |
      | EC-VAL-010 | FirstDay | 1{U+0020} | blanks and leading zeros around a number are tolerated |
      | EC-VAL-013 | FirstDay | 1{U+000A} | blanks and leading zeros around a number are tolerated |
      | EC-VAL-023 | WorkWeekBeg | 02 | blanks and leading zeros around a number are tolerated |
      | EC-VAL-189 | ForceDate | 2041-10-17-24:00:00 | the end of the day is stored as the next midnight |
      | EC-VAL-200 | ConfigFile | {nothing} | an empty file name asks for nothing |

  @suspected-bug
  Scenario Outline: EC-VAL Values at and beyond the limits of a setting - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I change the setting "<name>" to "<value>"
    Then the setting is accepted

    Examples:
      | case | name | value | note |
      | EC-VAL-039 | WorkDayBeg | 17:00 | the day may end when it begins; every later calculation fails; expected a refusal |
      | EC-VAL-053 | WorkDayEnd | 08:00 | the day may end when it begins; every later calculation fails; expected a refusal |
      | EC-VAL-109 | MaxRecurAttempts | 0 | the value is not checked; expected a refusal |
      | EC-VAL-110 | MaxRecurAttempts | -1 | the value is not checked; expected a refusal |
      | EC-VAL-111 | MaxRecurAttempts | x | the value is not checked; expected a refusal |
      | EC-VAL-112 | MaxRecurAttempts | {nothing} | the value is not checked; expected a refusal |
      | EC-VAL-113 | MaxRecurAttempts | 1.5 | the value is not checked; expected a refusal |
      | EC-VAL-162 | Encoding | utf-8;latin1 | a list of wrong shape is taken as one name; expected a refusal |
      | EC-VAL-163 | Encoding | utf-8,latin1,ascii | a list of wrong shape is taken as one name; expected a refusal |
      | EC-VAL-176 | Printable | 3 | the value is not checked; expected a refusal |
      | EC-VAL-177 | Printable | -1 | the value is not checked; expected a refusal |
      | EC-VAL-186 | ForceDate | 2041-02-29-00:00:00 | an impossible moment is stored; expected a refusal |
      | EC-VAL-191 | ForceDate | 2041-13-01-00:00:00 | an impossible moment is stored; expected a refusal |
      | EC-VAL-213 | SetDate | 2041-02-29-00:00:00 | an impossible moment is stored; expected a refusal |
