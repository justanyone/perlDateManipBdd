@edge-parsing @portable @reference-observed
Feature: Reading text with an explicit pattern
  Each directive at the limits of its field, literal text and unusual patterns.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EP-PAT Each pattern directive at the limits of its field, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read "<text>" with the pattern "<pattern>"
    Then the result is "<result>"

    Examples:
      | case | pattern | text | result |
      | EP-PAT-001 | %Y-%m-%d | 2041-01-01 | 2041-01-01 00:00:00 |
      | EP-PAT-002 | %Y-%m-%d | 2041-12-31 | 2041-12-31 00:00:00 |
      | EP-PAT-006 | %Y-%m-%d | 2044-02-29 | 2044-02-29 00:00:00 |
      | EP-PAT-009 | %Y-%m-%d | 0002-01-01 | 0002-01-01 00:00:00 |
      | EP-PAT-010 | %Y-%m-%d | 9999-12-31 | 9999-12-31 00:00:00 |
      | EP-PAT-014 | %Y-%f-%e | 2041-1-7 | 2041-01-07 00:00:00 |
      | EP-PAT-015 | %Y-%f-%e | 2041- 1- 7 | 2041-01-07 00:00:00 |
      | EP-PAT-016 | %Y-%f-%e | 2041-01-07 | 2041-01-07 00:00:00 |
      | EP-PAT-017 | %y%m%d | 411017 | 2041-10-17 00:00:00 |
      | EP-PAT-018 | %y%m%d | 501017 | 2050-10-17 00:00:00 |
      | EP-PAT-019 | %y%m%d | 511017 | 1951-10-17 00:00:00 |
      | EP-PAT-020 | %Y%m%d | 20411017 | 2041-10-17 00:00:00 |
      | EP-PAT-021 | %Y%m%d%H%M%S | 20411017235959 | 2041-10-17 23:59:59 |
      | EP-PAT-022 | %Y%j | 2041001 | 2041-01-01 00:00:00 |
      | EP-PAT-023 | %Y%j | 2041365 | 2041-12-31 00:00:00 |
      | EP-PAT-025 | %Y%j | 2044366 | 2044-12-31 00:00:00 |
      | EP-PAT-028 | %Y-%m-%d %H:%M | 2041-10-17 00:00 | 2041-10-17 00:00:00 |
      | EP-PAT-029 | %Y-%m-%d %H:%M | 2041-10-17 23:59 | 2041-10-17 23:59:00 |
      | EP-PAT-030 | %Y-%m-%d %H:%M | 2041-12-31 24:00 | 2042-01-01 00:00:00 |
      | EP-PAT-035 | %Y-%m-%d %k:%M | 2041-10-17 5:06 | 2041-10-17 05:06:00 |
      | EP-PAT-036 | %Y-%m-%d %k:%M | 2041-10-17  5:06 | 2041-10-17 05:06:00 |
      | EP-PAT-037 | %Y-%m-%d %k:%M | 2041-10-17 23:06 | 2041-10-17 23:06:00 |
      | EP-PAT-038 | %Y-%m-%d %H:%M:%S | 2041-10-17 05:06:59 | 2041-10-17 05:06:59 |
      | EP-PAT-042 | %Y-%m-%d %I:%M %p | 2041-10-17 12:00 am | 2041-10-17 00:00:00 |
      | EP-PAT-043 | %Y-%m-%d %I:%M %p | 2041-10-17 12:59 PM | 2041-10-17 12:59:00 |
      | EP-PAT-044 | %Y-%m-%d %I:%M %p | 2041-10-17 11:59 PM | 2041-10-17 23:59:00 |
      | EP-PAT-047 | %Y-%m-%d %I:%M | 2041-10-17 11:59 | 2041-10-17 11:59:00 |
      | EP-PAT-049 | %Y-%m-%d %H:%M %p | 2041-10-17 23:59 AM | 2041-10-17 23:59:00 |
      | EP-PAT-050 | %Y-%m-%d %i:%M %p | 2041-10-17 1:05 pm | 2041-10-17 13:05:00 |
      | EP-PAT-051 | %A %d %B %Y | Thursday 17 October 2041 | 2041-10-17 00:00:00 |
      | EP-PAT-053 | %a %d %b %Y | Thu 17 Oct 2041 | 2041-10-17 00:00:00 |
      | EP-PAT-054 | %a %d %b %Y | THU 17 OCT 2041 | 2041-10-17 00:00:00 |
      | EP-PAT-056 | %b %d %Y | Sept 17 2041 | 2041-09-17 00:00:00 |
      | EP-PAT-057 | %b %d %Y | September 17 2041 | 2041-09-17 00:00:00 |
      | EP-PAT-058 | %B %d %Y | Sep 17 2041 | 2041-09-17 00:00:00 |
      | EP-PAT-059 | %h %d %Y | Sep 17 2041 | 2041-09-17 00:00:00 |
      | EP-PAT-060 | %w %Y-%m-%d | 4 2041-10-17 | 2041-10-17 00:00:00 |
      | EP-PAT-063 | %w %Y-%m-%d | 7 2041-10-20 | 2041-10-20 00:00:00 |
      | EP-PAT-065 | %B %E, %Y | October 31st, 2041 | 2041-10-31 00:00:00 |
      | EP-PAT-067 | %B %E, %Y | October thirty-first, 2041 | 2041-10-31 00:00:00 |
      | EP-PAT-069 | %G-W%W-%w | 2041-W01-1 | 2040-12-31 00:00:00 |
      | EP-PAT-073 | %L-W%U | 2041-W01 | 2040-12-30 00:00:00 |
      | EP-PAT-074 | %s | 1 | 1970-01-01 00:00:01 |
      | EP-PAT-076 | %s | 2147483648 | 2038-01-19 03:14:08 |
      | EP-PAT-077 | %s | 1.5 | 1970-01-01 00:00:01 |
      | EP-PAT-078 | %o | 86400 | 1970-01-02 00:00:00 |
      | EP-PAT-079 | %z %Y-%m-%d %H:%M | +05:30 2041-10-17 05:06 | 2041-10-17 05:06:00 |
      | EP-PAT-081 | %Y-%m-%d %H:%M %Z | 2041-10-17 05:06 Europe/Paris | 2041-10-17 05:06:00 |
      | EP-PAT-084 | %Y-%m-%d %H:%M %z | 2041-10-17 05:06 Z | 2041-10-17 05:06:00 |

  Scenario Outline: EP-PAT Each pattern directive at the limits of its field (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read "<text>" with the pattern "<pattern>"
    Then it is refused

    Examples:
      | case | pattern | text |
      | EP-PAT-003 | %Y-%m-%d | 2041-13-01 |
      | EP-PAT-004 | %Y-%m-%d | 2041-00-01 |
      | EP-PAT-005 | %Y-%m-%d | 2041-02-29 |
      | EP-PAT-007 | %Y-%m-%d | 2041-04-31 |
      | EP-PAT-008 | %Y-%m-%d | 2041-10-32 |
      | EP-PAT-011 | %Y-%m-%d | 0000-01-01 |
      | EP-PAT-012 | %Y-%m-%d | 41-10-17 |
      | EP-PAT-013 | %Y-%m-%d | 2041-1-7 |
      | EP-PAT-024 | %Y%j | 2041366 |
      | EP-PAT-026 | %Y%j | 2041000 |
      | EP-PAT-027 | %Y%j | 204160 |
      | EP-PAT-032 | %Y-%m-%d %H:%M | 2041-10-17 25:00 |
      | EP-PAT-033 | %Y-%m-%d %H:%M | 2041-10-17 23:60 |
      | EP-PAT-034 | %Y-%m-%d %H:%M | 2041-10-17 5:06 |
      | EP-PAT-039 | %Y-%m-%d %H:%M:%S | 2041-10-17 05:06:60 |
      | EP-PAT-040 | %Y-%m-%d %H | 2041-10-17 05 |
      | EP-PAT-041 | %Y-%m-%d %M | 2041-10-17 05 |
      | EP-PAT-045 | %Y-%m-%d %I:%M %p | 2041-10-17 13:00 PM |
      | EP-PAT-048 | %Y-%m-%d %H:%M %p | 2041-10-17 23:59 PM |
      | EP-PAT-052 | %A %d %B %Y | Friday 17 October 2041 |
      | EP-PAT-055 | %a %d %b %Y | Fri 17 Oct 2041 |
      | EP-PAT-061 | %w %Y-%m-%d | 5 2041-10-17 |
      | EP-PAT-062 | %w %Y-%m-%d | 0 2041-10-17 |
      | EP-PAT-064 | %w %Y-%m-%d | 0 2041-10-20 |
      | EP-PAT-066 | %B %E, %Y | October 1th, 2041 |
      | EP-PAT-082 | %Y-%m-%d %H:%M %Z | 2041-10-17 05:06 (EDT) |
      | EP-PAT-083 | %Y-%m-%d %H:%M %z | 2041-10-17 05:06 +25:00 |

  @suspected-bug
  Scenario Outline: EP-PAT Each pattern directive at the limits of its field - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read "<text>" with the pattern "<pattern>"
    Then the result is "<result>"

    Examples:
      | case | pattern | text | result | note |
      | EP-PAT-031 | %Y-%m-%d %H:%M | 2041-10-17 24:01 | 2041-10-18 00:00:00 | minutes after hour 24 are dropped; expected a refusal |
      | EP-PAT-046 | %Y-%m-%d %I:%M %p | 2041-10-17 00:30 AM | 2041-10-17 00:30:00 | hour 00 is accepted on the 12-hour clock; expected a refusal |
      | EP-PAT-070 | %G-W%W | 2041-W54 | 2042-01-06 00:00:00 | the week does not exist in that year; expected a refusal |
      | EP-PAT-071 | %G-W%W | 2041-W00 | 2040-12-31 00:00:00 | the week does not exist in that year; expected a refusal |
      | EP-PAT-072 | %G-W%W | 2041-W53 | 2041-12-30 00:00:00 | the week does not exist in that year; expected a refusal |
      | EP-PAT-075 | %s | -1 | 1970-01-01 00:00:01 | the minus sign is ignored; expected 1969-12-31 23:59:59 |
      | EP-PAT-080 | %Y-%m-%d %H:%M %Z | 2041-10-17 05:06 Nowhere/City | 2041-10-17 05:06:00 | an unknown zone name is ignored; expected a refusal |

  @suspected-bug
  Scenario Outline: EP-PAT Each pattern directive at the limits of its field - suspected defects (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read "<text>" with the pattern "<pattern>"
    Then it is refused

    Examples:
      | case | pattern | text | note |
      | EP-PAT-068 | %G-W%W-%w | 2043-W53-4 | only the first day of a week can be read with its weekday; expected 2043-12-31 00:00:00 |

  Scenario Outline: EP-PATLIT Literal, composite and unusual patterns, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read "<text>" with the pattern "<pattern>"
    Then the result is "<result>"

    Examples:
      | case | pattern | text | result |
      | EP-PATLIT-001 | %c | Thu Oct 17 05:06:07 2041 | 2041-10-17 05:06:07 |
      | EP-PATLIT-002 | %u | Thu Oct 17 05:06:07 EDT 2041 | 2041-10-17 05:06:07 |
      | EP-PATLIT-003 | %C | Thu Oct 17 05:06:07 EDT 2041 | 2041-10-17 05:06:07 |
      | EP-PATLIT-004 | %g | Thu, 17 Oct 2041 05:06:07 EDT | 2041-10-17 05:06:07 |
      | EP-PATLIT-005 | %D | 10/17/41 | 2041-10-17 00:00:00 |
      | EP-PATLIT-006 | %x | 10/17/41 | 2041-10-17 00:00:00 |
      | EP-PATLIT-008 | %D %r | 10/17/41 05:06:07 PM | 2041-10-17 17:06:07 |
      | EP-PATLIT-009 | %Y-%m-%d %T | 2041-10-17 05:06:07 | 2041-10-17 05:06:07 |
      | EP-PATLIT-010 | %Y-%m-%d %X | 2041-10-17 05:06:07 | 2041-10-17 05:06:07 |
      | EP-PATLIT-011 | %Y-%m-%d %R | 2041-10-17 05:06 | 2041-10-17 05:06:00 |
      | EP-PATLIT-012 | %V | 1017050641 | 2041-10-17 05:06:00 |
      | EP-PATLIT-013 | %Q | 20411017 | 2041-10-17 00:00:00 |
      | EP-PATLIT-014 | %q | 20411017050607 | 2041-10-17 05:06:07 |
      | EP-PATLIT-015 | %P | 2041101705:06:07 | 2041-10-17 05:06:07 |
      | EP-PATLIT-016 | %O | 2041-10-17T05:06:07 | 2041-10-17 05:06:07 |
      | EP-PATLIT-017 | %F | Thursday, October 17, 2041 | 2041-10-17 00:00:00 |
      | EP-PATLIT-018 | %K | 2041-290 | 2041-10-17 00:00:00 |
      | EP-PATLIT-023 | %% %Y-%m-%d | % 2041-10-17 | 2041-10-17 00:00:00 |
      | EP-PATLIT-024 | %Y%t%m%t%d | 2041{U+0009}10{U+0009}17 | 2041-10-17 00:00:00 |
      | EP-PATLIT-026 | %Y%+%m%+%d | 2041+10+17 | 2041-10-17 00:00:00 |
      | EP-PATLIT-027 | %Y.%m.%d | 2041.10.17 | 2041-10-17 00:00:00 |
      | EP-PATLIT-028 | %Y.%m.%d | 2041x10x17 | 2041-10-17 00:00:00 |
      | EP-PATLIT-029 | %Y{U+005C}.%m{U+005C}.%d | 2041.10.17 | 2041-10-17 00:00:00 |
      | EP-PATLIT-031 | %Y(-?)%m(-?)%d | 20411017 | 2041-10-17 00:00:00 |
      | EP-PATLIT-035 | %Y-%m-%d | 2041-10-17x | 2041-10-17 00:00:00 |
      | EP-PATLIT-036 | %Y-%m-%d | x2041-10-17 | 2041-10-17 00:00:00 |
      | EP-PATLIT-037 | %Y-%m-%d | 12041-10-171 | 2041-10-17 00:00:00 |
      | EP-PATLIT-043 | %Y-%m-%d % | 2041-10-17 % | 2041-10-17 00:00:00 |
      | EP-PATLIT-050 | %H:%M | 05:06 | 2040-02-28 05:06:00 |
      | EP-PATLIT-053 | %m/%d | 10/17 | 2040-10-17 00:00:00 |
      | EP-PATLIT-054 | %m/%d | 02/29 | 2040-02-29 00:00:00 |

  @suspected-bug
  Scenario Outline: EP-PATLIT Literal, composite and unusual patterns - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read "<text>" with the pattern "<pattern>"
    Then the result is "<result>"

    Examples:
      | case | pattern | text | result | note |
      | EP-PATLIT-007 | %x | 10/17/2041 | 2020-10-17 00:00:00 | the four-digit year is cut to two digits |
      | EP-PATLIT-020 | %l | Oct 17 05:06 | 2040-02-28 00:00:00 | the text is matched but its fields are ignored |
      | EP-PATLIT-021 | %l | Oct 17  2041 | 2040-02-28 00:00:00 | the text is matched but its fields are ignored |
      | EP-PATLIT-039 | {nothing} | 2041-10-17 | 2040-02-28 00:00:00 | a pattern without any field gives the present day; expected a refusal |
      | EP-PATLIT-042 | % | 2041 | 2040-02-28 00:00:00 | a pattern without any field gives the present day; expected a refusal |
      | EP-PATLIT-046 | %é | 41 | 2040-02-28 00:00:00 | a pattern without any field gives the present day; expected a refusal |
      | EP-PATLIT-049 | hello | hello | 2040-02-28 00:00:00 | a pattern without any field gives the present day |

  @suspected-bug
  Scenario Outline: EP-PATLIT Literal, composite and unusual patterns - suspected defects (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read "<text>" with the pattern "<pattern>"
    Then it is refused

    Examples:
      | case | pattern | text | note |
      | EP-PATLIT-019 | %J | 2041-W42-4 | week 42 with its weekday cannot be read back; expected 2041-10-17 00:00:00 |

  Scenario Outline: EP-PATLIT Literal, composite and unusual patterns (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read "<text>" with the pattern "<pattern>"
    Then it is refused

    Examples:
      | case | pattern | text |
      | EP-PATLIT-022 | %N | 2041101705:06:07 |
      | EP-PATLIT-025 | %Y%n%m%n%d | 2041{U+000A}10{U+000A}17 |
      | EP-PATLIT-030 | %Y{U+005C}.%m{U+005C}.%d | 2041x10x17 |
      | EP-PATLIT-032 | %Y %m %d | 2041  10  17 |
      | EP-PATLIT-033 | ^%Y-%m-%d | x2041-10-17 |
      | EP-PATLIT-034 | %Y-%m-%d$ | 2041-10-17x |
      | EP-PATLIT-038 | %Y-%m-%d | {nothing} |
      | EP-PATLIT-040 | %Y-%m-%d | {20000 x 1} |
      | EP-PATLIT-044 | %5Y-%m-%d | 2041-10-17 |
      | EP-PATLIT-045 | %Ey | 41 |
      | EP-PATLIT-051 | %d | 17 |
      | EP-PATLIT-052 | %m | 10 |
      | EP-PATLIT-055 | %p | pm |
      | EP-PATLIT-056 | %A | Thursday |
      | EP-PATLIT-057 | %Y-%m-%d %d | 2041-10-17 17 |
      | EP-PATLIT-058 | %Y-%m-%d %y | 2041-10-17 41 |
      | EP-PATLIT-059 | %j %m | 290 10 |
      | EP-PATLIT-060 | %H:%M %I | 17:00 05 |

  @observed-compatibility
  Scenario Outline: EP-PATLIT Literal, composite and unusual patterns - readings that differ from plain expectation, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read "<text>" with the pattern "<pattern>"
    Then the result is "<result>"

    Examples:
      | case | pattern | text | result | note |
      | EP-PATLIT-041 | %Y-%m-%d | {5000 x 2041-10-} | 2041-10-20 00:00:00 | a pattern is not anchored |

  @suspected-bug
  Scenario Outline: EP-PATLIT Literal, composite and unusual patterns - suspected defects (no result), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read "<text>" with the pattern "<pattern>"
    Then it gives no result

    Examples:
      | case | pattern | text | note |
      | EP-PATLIT-047 | [%Y-%m-%d | [2041-10-17 | the call raises instead of reporting a refusal |
      | EP-PATLIT-048 | (%Y-%m-%d | (2041-10-17 | the call raises instead of reporting a refusal |
