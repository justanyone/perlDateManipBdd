@edge-parsing @portable @reference-observed
Feature: Relative words and offsets from awkward moments
  The clock stands at the ends of days, months and years, on a leap day and beside clock changes.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EP-REL Relative words at the ends of days, months and years, case <case>
    Given the clock stands at "<clock>" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | clock | text | result |
      | EP-REL-001 | 2039-12-31 23:59:59 | now | 2039-12-31 23:59:59 |
      | EP-REL-002 | 2039-12-31 23:59:59 | today | 2039-12-31 00:00:00 |
      | EP-REL-003 | 2039-12-31 23:59:59 | tomorrow | 2040-01-01 00:00:00 |
      | EP-REL-004 | 2039-12-31 23:59:59 | yesterday | 2039-12-30 00:00:00 |
      | EP-REL-005 | 2039-12-31 23:59:59 | next week | 2040-01-07 00:00:00 |
      | EP-REL-006 | 2039-12-31 23:59:59 | last week | 2039-12-24 00:00:00 |
      | EP-REL-007 | 2039-12-31 23:59:59 | next month | 2040-01-31 00:00:00 |
      | EP-REL-008 | 2039-12-31 23:59:59 | last month | 2039-11-30 00:00:00 |
      | EP-REL-009 | 2039-12-31 23:59:59 | next year | 2040-12-31 00:00:00 |
      | EP-REL-010 | 2039-12-31 23:59:59 | last year | 2038-12-31 00:00:00 |
      | EP-REL-011 | 2039-12-31 23:59:59 | in 1 month | 2040-01-31 23:59:59 |
      | EP-REL-012 | 2039-12-31 23:59:59 | 1 month ago | 2039-11-30 23:59:59 |
      | EP-REL-013 | 2039-12-31 23:59:59 | in 4 years | 2043-12-31 23:59:59 |
      | EP-REL-014 | 2039-12-31 23:59:59 | in 90 minutes | 2040-01-01 01:29:59 |
      | EP-REL-015 | 2039-12-31 23:59:59 | 1 second ago | 2039-12-31 23:59:58 |
      | EP-REL-016 | 2041-01-01 00:00:00 | now | 2041-01-01 00:00:00 |
      | EP-REL-017 | 2041-01-01 00:00:00 | today | 2041-01-01 00:00:00 |
      | EP-REL-018 | 2041-01-01 00:00:00 | tomorrow | 2041-01-02 00:00:00 |
      | EP-REL-019 | 2041-01-01 00:00:00 | yesterday | 2040-12-31 00:00:00 |
      | EP-REL-020 | 2041-01-01 00:00:00 | next week | 2041-01-08 00:00:00 |
      | EP-REL-021 | 2041-01-01 00:00:00 | last week | 2040-12-25 00:00:00 |
      | EP-REL-022 | 2041-01-01 00:00:00 | next month | 2041-02-01 00:00:00 |
      | EP-REL-023 | 2041-01-01 00:00:00 | last month | 2040-12-01 00:00:00 |
      | EP-REL-024 | 2041-01-01 00:00:00 | next year | 2042-01-01 00:00:00 |
      | EP-REL-025 | 2041-01-01 00:00:00 | last year | 2040-01-01 00:00:00 |
      | EP-REL-026 | 2041-01-01 00:00:00 | in 1 month | 2041-02-01 00:00:00 |
      | EP-REL-027 | 2041-01-01 00:00:00 | 1 month ago | 2040-12-01 00:00:00 |
      | EP-REL-028 | 2041-01-01 00:00:00 | in 4 years | 2045-01-01 00:00:00 |
      | EP-REL-029 | 2041-01-01 00:00:00 | in 90 minutes | 2041-01-01 01:30:00 |
      | EP-REL-030 | 2041-01-01 00:00:00 | 1 second ago | 2040-12-31 23:59:59 |
      | EP-REL-031 | 2040-02-29 12:00:00 | now | 2040-02-29 12:00:00 |
      | EP-REL-032 | 2040-02-29 12:00:00 | today | 2040-02-29 00:00:00 |
      | EP-REL-033 | 2040-02-29 12:00:00 | tomorrow | 2040-03-01 00:00:00 |
      | EP-REL-034 | 2040-02-29 12:00:00 | yesterday | 2040-02-28 00:00:00 |
      | EP-REL-035 | 2040-02-29 12:00:00 | next week | 2040-03-07 00:00:00 |
      | EP-REL-036 | 2040-02-29 12:00:00 | last week | 2040-02-22 00:00:00 |
      | EP-REL-037 | 2040-02-29 12:00:00 | next month | 2040-03-29 00:00:00 |
      | EP-REL-038 | 2040-02-29 12:00:00 | last month | 2040-01-29 00:00:00 |
      | EP-REL-039 | 2040-02-29 12:00:00 | next year | 2041-02-28 00:00:00 |
      | EP-REL-040 | 2040-02-29 12:00:00 | last year | 2039-02-28 00:00:00 |
      | EP-REL-041 | 2040-02-29 12:00:00 | in 1 month | 2040-03-29 12:00:00 |
      | EP-REL-042 | 2040-02-29 12:00:00 | 1 month ago | 2040-01-29 12:00:00 |
      | EP-REL-043 | 2040-02-29 12:00:00 | in 4 years | 2044-02-29 12:00:00 |
      | EP-REL-044 | 2040-02-29 12:00:00 | in 90 minutes | 2040-02-29 13:30:00 |
      | EP-REL-045 | 2040-02-29 12:00:00 | 1 second ago | 2040-02-29 11:59:59 |
      | EP-REL-046 | 2041-03-31 07:08:09 | now | 2041-03-31 07:08:09 |
      | EP-REL-047 | 2041-03-31 07:08:09 | today | 2041-03-31 00:00:00 |
      | EP-REL-048 | 2041-03-31 07:08:09 | tomorrow | 2041-04-01 00:00:00 |
      | EP-REL-049 | 2041-03-31 07:08:09 | yesterday | 2041-03-30 00:00:00 |
      | EP-REL-050 | 2041-03-31 07:08:09 | next week | 2041-04-07 00:00:00 |
      | EP-REL-051 | 2041-03-31 07:08:09 | last week | 2041-03-24 00:00:00 |
      | EP-REL-052 | 2041-03-31 07:08:09 | next month | 2041-04-30 00:00:00 |
      | EP-REL-053 | 2041-03-31 07:08:09 | last month | 2041-02-28 00:00:00 |
      | EP-REL-054 | 2041-03-31 07:08:09 | next year | 2042-03-31 00:00:00 |
      | EP-REL-055 | 2041-03-31 07:08:09 | last year | 2040-03-31 00:00:00 |
      | EP-REL-056 | 2041-03-31 07:08:09 | in 1 month | 2041-04-30 07:08:09 |
      | EP-REL-057 | 2041-03-31 07:08:09 | 1 month ago | 2041-02-28 07:08:09 |
      | EP-REL-058 | 2041-03-31 07:08:09 | in 4 years | 2045-03-31 07:08:09 |
      | EP-REL-059 | 2041-03-31 07:08:09 | in 90 minutes | 2041-03-31 08:38:09 |
      | EP-REL-060 | 2041-03-31 07:08:09 | 1 second ago | 2041-03-31 07:08:08 |
      | EP-REL-061 | 2041-01-31 07:08:09 | now | 2041-01-31 07:08:09 |
      | EP-REL-062 | 2041-01-31 07:08:09 | today | 2041-01-31 00:00:00 |
      | EP-REL-063 | 2041-01-31 07:08:09 | tomorrow | 2041-02-01 00:00:00 |
      | EP-REL-064 | 2041-01-31 07:08:09 | yesterday | 2041-01-30 00:00:00 |
      | EP-REL-065 | 2041-01-31 07:08:09 | next week | 2041-02-07 00:00:00 |
      | EP-REL-066 | 2041-01-31 07:08:09 | last week | 2041-01-24 00:00:00 |
      | EP-REL-067 | 2041-01-31 07:08:09 | next month | 2041-02-28 00:00:00 |
      | EP-REL-068 | 2041-01-31 07:08:09 | last month | 2040-12-31 00:00:00 |
      | EP-REL-069 | 2041-01-31 07:08:09 | next year | 2042-01-31 00:00:00 |
      | EP-REL-070 | 2041-01-31 07:08:09 | last year | 2040-01-31 00:00:00 |
      | EP-REL-071 | 2041-01-31 07:08:09 | in 1 month | 2041-02-28 07:08:09 |
      | EP-REL-072 | 2041-01-31 07:08:09 | 1 month ago | 2040-12-31 07:08:09 |
      | EP-REL-073 | 2041-01-31 07:08:09 | in 4 years | 2045-01-31 07:08:09 |
      | EP-REL-074 | 2041-01-31 07:08:09 | in 90 minutes | 2041-01-31 08:38:09 |
      | EP-REL-075 | 2041-01-31 07:08:09 | 1 second ago | 2041-01-31 07:08:08 |
      | EP-REL-076 | 2100-02-28 07:08:09 | now | 2100-02-28 07:08:09 |
      | EP-REL-077 | 2100-02-28 07:08:09 | today | 2100-02-28 00:00:00 |
      | EP-REL-078 | 2100-02-28 07:08:09 | tomorrow | 2100-03-01 00:00:00 |
      | EP-REL-079 | 2100-02-28 07:08:09 | yesterday | 2100-02-27 00:00:00 |
      | EP-REL-080 | 2100-02-28 07:08:09 | next week | 2100-03-07 00:00:00 |
      | EP-REL-081 | 2100-02-28 07:08:09 | last week | 2100-02-21 00:00:00 |
      | EP-REL-082 | 2100-02-28 07:08:09 | next month | 2100-03-28 00:00:00 |
      | EP-REL-083 | 2100-02-28 07:08:09 | last month | 2100-01-28 00:00:00 |
      | EP-REL-084 | 2100-02-28 07:08:09 | next year | 2101-02-28 00:00:00 |
      | EP-REL-085 | 2100-02-28 07:08:09 | last year | 2099-02-28 00:00:00 |
      | EP-REL-086 | 2100-02-28 07:08:09 | in 1 month | 2100-03-28 07:08:09 |
      | EP-REL-087 | 2100-02-28 07:08:09 | 1 month ago | 2100-01-28 07:08:09 |
      | EP-REL-088 | 2100-02-28 07:08:09 | in 4 years | 2104-02-28 07:08:09 |
      | EP-REL-089 | 2100-02-28 07:08:09 | in 90 minutes | 2100-02-28 08:38:09 |
      | EP-REL-090 | 2100-02-28 07:08:09 | 1 second ago | 2100-02-28 07:08:08 |

  Scenario Outline: EP-RELDOW A bare, next or last weekday asked on every weekday, case <case>
    Given the clock stands at "<clock>" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | clock | text | result |
      | EP-RELDOW-001 | 2041-10-14 09:00:00 | next Monday | 2041-10-21 00:00:00 |
      | EP-RELDOW-002 | 2041-10-14 09:00:00 | last Monday | 2041-10-07 00:00:00 |
      | EP-RELDOW-003 | 2041-10-14 09:00:00 | Monday | 2041-10-14 00:00:00 |
      | EP-RELDOW-004 | 2041-10-14 09:00:00 | next Tuesday | 2041-10-15 00:00:00 |
      | EP-RELDOW-005 | 2041-10-14 09:00:00 | last Tuesday | 2041-10-08 00:00:00 |
      | EP-RELDOW-006 | 2041-10-14 09:00:00 | Tuesday | 2041-10-15 00:00:00 |
      | EP-RELDOW-007 | 2041-10-14 09:00:00 | next Sunday | 2041-10-20 00:00:00 |
      | EP-RELDOW-008 | 2041-10-14 09:00:00 | last Sunday | 2041-10-13 00:00:00 |
      | EP-RELDOW-009 | 2041-10-14 09:00:00 | Sunday | 2041-10-20 00:00:00 |
      | EP-RELDOW-010 | 2041-10-15 09:00:00 | next Tuesday | 2041-10-22 00:00:00 |
      | EP-RELDOW-011 | 2041-10-15 09:00:00 | last Tuesday | 2041-10-08 00:00:00 |
      | EP-RELDOW-012 | 2041-10-15 09:00:00 | Tuesday | 2041-10-15 00:00:00 |
      | EP-RELDOW-013 | 2041-10-15 09:00:00 | next Wednesday | 2041-10-16 00:00:00 |
      | EP-RELDOW-014 | 2041-10-15 09:00:00 | last Wednesday | 2041-10-09 00:00:00 |
      | EP-RELDOW-015 | 2041-10-15 09:00:00 | Wednesday | 2041-10-16 00:00:00 |
      | EP-RELDOW-016 | 2041-10-15 09:00:00 | next Monday | 2041-10-21 00:00:00 |
      | EP-RELDOW-017 | 2041-10-15 09:00:00 | last Monday | 2041-10-14 00:00:00 |
      | EP-RELDOW-018 | 2041-10-15 09:00:00 | Monday | 2041-10-14 00:00:00 |
      | EP-RELDOW-019 | 2041-10-16 09:00:00 | next Wednesday | 2041-10-23 00:00:00 |
      | EP-RELDOW-020 | 2041-10-16 09:00:00 | last Wednesday | 2041-10-09 00:00:00 |
      | EP-RELDOW-021 | 2041-10-16 09:00:00 | Wednesday | 2041-10-16 00:00:00 |
      | EP-RELDOW-022 | 2041-10-16 09:00:00 | next Thursday | 2041-10-17 00:00:00 |
      | EP-RELDOW-023 | 2041-10-16 09:00:00 | last Thursday | 2041-10-10 00:00:00 |
      | EP-RELDOW-024 | 2041-10-16 09:00:00 | Thursday | 2041-10-17 00:00:00 |
      | EP-RELDOW-025 | 2041-10-16 09:00:00 | next Tuesday | 2041-10-22 00:00:00 |
      | EP-RELDOW-026 | 2041-10-16 09:00:00 | last Tuesday | 2041-10-15 00:00:00 |
      | EP-RELDOW-027 | 2041-10-16 09:00:00 | Tuesday | 2041-10-15 00:00:00 |
      | EP-RELDOW-028 | 2041-10-17 09:00:00 | next Thursday | 2041-10-24 00:00:00 |
      | EP-RELDOW-029 | 2041-10-17 09:00:00 | last Thursday | 2041-10-10 00:00:00 |
      | EP-RELDOW-030 | 2041-10-17 09:00:00 | Thursday | 2041-10-17 00:00:00 |
      | EP-RELDOW-031 | 2041-10-17 09:00:00 | next Friday | 2041-10-18 00:00:00 |
      | EP-RELDOW-032 | 2041-10-17 09:00:00 | last Friday | 2041-10-11 00:00:00 |
      | EP-RELDOW-033 | 2041-10-17 09:00:00 | Friday | 2041-10-18 00:00:00 |
      | EP-RELDOW-034 | 2041-10-17 09:00:00 | next Wednesday | 2041-10-23 00:00:00 |
      | EP-RELDOW-035 | 2041-10-17 09:00:00 | last Wednesday | 2041-10-16 00:00:00 |
      | EP-RELDOW-036 | 2041-10-17 09:00:00 | Wednesday | 2041-10-16 00:00:00 |
      | EP-RELDOW-037 | 2041-10-18 09:00:00 | next Friday | 2041-10-25 00:00:00 |
      | EP-RELDOW-038 | 2041-10-18 09:00:00 | last Friday | 2041-10-11 00:00:00 |
      | EP-RELDOW-039 | 2041-10-18 09:00:00 | Friday | 2041-10-18 00:00:00 |
      | EP-RELDOW-040 | 2041-10-18 09:00:00 | next Saturday | 2041-10-19 00:00:00 |
      | EP-RELDOW-041 | 2041-10-18 09:00:00 | last Saturday | 2041-10-12 00:00:00 |
      | EP-RELDOW-042 | 2041-10-18 09:00:00 | Saturday | 2041-10-19 00:00:00 |
      | EP-RELDOW-043 | 2041-10-18 09:00:00 | next Thursday | 2041-10-24 00:00:00 |
      | EP-RELDOW-044 | 2041-10-18 09:00:00 | last Thursday | 2041-10-17 00:00:00 |
      | EP-RELDOW-045 | 2041-10-18 09:00:00 | Thursday | 2041-10-17 00:00:00 |
      | EP-RELDOW-046 | 2041-10-19 09:00:00 | next Saturday | 2041-10-26 00:00:00 |
      | EP-RELDOW-047 | 2041-10-19 09:00:00 | last Saturday | 2041-10-12 00:00:00 |
      | EP-RELDOW-048 | 2041-10-19 09:00:00 | Saturday | 2041-10-19 00:00:00 |
      | EP-RELDOW-049 | 2041-10-19 09:00:00 | next Sunday | 2041-10-20 00:00:00 |
      | EP-RELDOW-050 | 2041-10-19 09:00:00 | last Sunday | 2041-10-13 00:00:00 |
      | EP-RELDOW-051 | 2041-10-19 09:00:00 | Sunday | 2041-10-20 00:00:00 |
      | EP-RELDOW-052 | 2041-10-19 09:00:00 | next Friday | 2041-10-25 00:00:00 |
      | EP-RELDOW-053 | 2041-10-19 09:00:00 | last Friday | 2041-10-18 00:00:00 |
      | EP-RELDOW-054 | 2041-10-19 09:00:00 | Friday | 2041-10-18 00:00:00 |
      | EP-RELDOW-055 | 2041-10-20 09:00:00 | next Sunday | 2041-10-27 00:00:00 |
      | EP-RELDOW-056 | 2041-10-20 09:00:00 | last Sunday | 2041-10-13 00:00:00 |
      | EP-RELDOW-057 | 2041-10-20 09:00:00 | Sunday | 2041-10-20 00:00:00 |
      | EP-RELDOW-058 | 2041-10-20 09:00:00 | next Monday | 2041-10-21 00:00:00 |
      | EP-RELDOW-059 | 2041-10-20 09:00:00 | last Monday | 2041-10-14 00:00:00 |
      | EP-RELDOW-060 | 2041-10-20 09:00:00 | Monday | 2041-10-14 00:00:00 |
      | EP-RELDOW-061 | 2041-10-20 09:00:00 | next Saturday | 2041-10-26 00:00:00 |
      | EP-RELDOW-062 | 2041-10-20 09:00:00 | last Saturday | 2041-10-19 00:00:00 |
      | EP-RELDOW-063 | 2041-10-20 09:00:00 | Saturday | 2041-10-19 00:00:00 |

  Scenario Outline: EP-OFFSET Offsets from the clock in English, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-OFFSET-001 | in 0 days | 2040-02-28 10:20:30 |
      | EP-OFFSET-002 | 0 days ago | 2040-02-28 10:20:30 |
      | EP-OFFSET-003 | in 36 hours | 2040-02-29 22:20:30 |
      | EP-OFFSET-004 | in 1 day 12 hours | 2040-02-29 22:20:30 |
      | EP-OFFSET-005 | in 100 days | 2040-06-07 10:20:30 |
      | EP-OFFSET-006 | in 1000000 seconds | 2040-03-11 00:07:10 |
      | EP-OFFSET-007 | in 2147483648 seconds | 2108-03-18 13:34:38 |
      | EP-OFFSET-008 | in 4294967296 seconds | 2176-04-05 16:48:46 |
      | EP-OFFSET-009 | in 86400 seconds | 2040-02-29 10:20:30 |
      | EP-OFFSET-010 | 3 weeks, 2 days ago | 2040-02-05 10:20:30 |
      | EP-OFFSET-011 | in 1 year 2 months 3 days | 2041-05-01 10:20:30 |
      | EP-OFFSET-012 | in 7959 years | 9999-02-28 10:20:30 |
      | EP-OFFSET-014 | 2039 years ago | 0001-02-28 10:20:30 |
      | EP-OFFSET-016 | in 24000 months | 4040-02-28 10:20:30 |
      | EP-OFFSET-017 | in 12 months | 2041-02-28 10:20:30 |
      | EP-OFFSET-021 | in one day | 2040-02-29 10:20:30 |
      | EP-OFFSET-022 | in ten days | 2040-03-09 10:20:30 |
      | EP-OFFSET-023 | in twenty days | 2040-03-19 10:20:30 |
      | EP-OFFSET-024 | in thirty-one days | 2040-03-30 10:20:30 |
      | EP-OFFSET-025 | in thirty-two days | 2040-03-31 10:20:30 |
      | EP-OFFSET-026 | in 32 days | 2040-03-31 10:20:30 |
      | EP-OFFSET-035 | in 1 day | 2040-02-29 10:20:30 |
      | EP-OFFSET-036 | in 1 days | 2040-02-29 10:20:30 |
      | EP-OFFSET-037 | in 2 day | 2040-03-01 10:20:30 |
      | EP-OFFSET-038 | in 3d | 2040-03-02 10:20:30 |
      | EP-OFFSET-041 | in 3 Days | 2040-03-02 10:20:30 |
      | EP-OFFSET-042 | IN 3 DAYS | 2040-03-02 10:20:30 |
      | EP-OFFSET-043 | In 3 days | 2040-03-02 10:20:30 |
      | EP-OFFSET-044 | in 3 hr | 2040-02-28 13:20:30 |
      | EP-OFFSET-045 | in 3 hrs | 2040-02-28 13:20:30 |
      | EP-OFFSET-047 | in 3 min | 2040-02-28 10:23:30 |
      | EP-OFFSET-048 | in 3 mins | 2040-02-28 10:23:30 |
      | EP-OFFSET-049 | in 3 mn | 2040-02-28 10:23:30 |
      | EP-OFFSET-054 | in 3 s | 2040-02-28 10:20:33 |
      | EP-OFFSET-055 | in 3 sec | 2040-02-28 10:20:33 |
      | EP-OFFSET-056 | in 3 secs | 2040-02-28 10:20:33 |
      | EP-OFFSET-058 | in 3 wk | 2040-03-20 10:20:30 |
      | EP-OFFSET-059 | in 3 wks | 2040-03-20 10:20:30 |
      | EP-OFFSET-061 | in 3 yr | 2043-02-28 10:20:30 |
      | EP-OFFSET-062 | in 3 yrs | 2043-02-28 10:20:30 |
      | EP-OFFSET-064 | 3 days | 2040-03-02 10:20:30 |
      | EP-OFFSET-065 | +3 days | 2040-03-02 10:20:30 |
      | EP-OFFSET-066 | -3 days | 2040-02-25 10:20:30 |
      | EP-OFFSET-067 | 3 days later | 2040-03-02 10:20:30 |
      | EP-OFFSET-068 | 3 days from now | 2040-03-02 10:20:30 |
      | EP-OFFSET-071 | 3 days before now | 2040-02-25 10:20:30 |
      | EP-OFFSET-073 | 3 days in | 2040-03-02 10:20:30 |
      | EP-OFFSET-075 | ago 3 days | 2040-02-25 10:20:30 |
      | EP-OFFSET-076 | in -3 days | 2040-02-25 10:20:30 |
      | EP-OFFSET-077 | -3 days ago | 2040-03-02 10:20:30 |
      | EP-OFFSET-078 | in +3 days | 2040-03-02 10:20:30 |
      | EP-OFFSET-091 | previous month | 2040-01-28 00:00:00 |
      | EP-OFFSET-092 | previous Friday | 2040-02-24 00:00:00 |
      | EP-OFFSET-093 | following Friday | 2040-03-02 00:00:00 |
      | EP-OFFSET-096 | NEXT FRIDAY | 2040-03-02 00:00:00 |
      | EP-OFFSET-097 | Next Friday | 2040-03-02 00:00:00 |
      | EP-OFFSET-099 | next  Friday | 2040-03-02 00:00:00 |
      | EP-OFFSET-100 | next Fri | 2040-03-02 00:00:00 |
      | EP-OFFSET-101 | last Fri | 2040-02-24 00:00:00 |
      | EP-OFFSET-103 | next Friday at 5pm | 2040-03-02 17:00:00 |
      | EP-OFFSET-104 | 5pm next Friday | 2040-03-02 17:00:00 |
      | EP-OFFSET-105 | next Friday 5pm EST | 2040-03-02 17:00:00 |
      | EP-OFFSET-109 | Friday next | 2040-03-02 00:00:00 |
      | EP-OFFSET-112 | Friday in 2 weeks | 2040-03-16 10:20:30 |
      | EP-OFFSET-113 | in 2 weeks on Friday | 2040-03-16 10:20:30 |
      | EP-OFFSET-114 | 2 weeks ago Friday | 2040-02-17 10:20:30 |
      | EP-OFFSET-115 | 2 weeks ago on Friday | 2040-02-17 10:20:30 |
      | EP-OFFSET-116 | Friday in 1 month | 2040-03-30 10:20:30 |
      | EP-OFFSET-117 | in 1 day at 5pm | 2040-02-29 17:00:00 |
      | EP-OFFSET-118 | in 1 day 5pm | 2040-02-29 17:00:00 |
      | EP-OFFSET-119 | 5pm in 1 day | 2040-02-29 17:00:00 |
      | EP-OFFSET-120 | in 1 day at noon | 2040-02-29 12:00:00 |
      | EP-OFFSET-121 | in 1 day at midnight | 2040-02-29 00:00:00 |
      | EP-OFFSET-124 | now EST | 2040-02-28 05:20:30 |
      | EP-OFFSET-129 | tomorrow noon | 2040-02-29 12:00:00 |
      | EP-OFFSET-130 | tomorrow 24:00 | 2040-03-01 00:00:00 |
      | EP-OFFSET-131 | tomorrow 9:15 am | 2040-02-29 09:15:00 |
      | EP-OFFSET-132 | 9:15am tomorrow | 2040-02-29 09:15:00 |
      | EP-OFFSET-134 | TOMORROW | 2040-02-29 00:00:00 |
      | EP-OFFSET-135 | toMorrow | 2040-02-29 00:00:00 |
      | EP-OFFSET-139 | tomorrow, | 2040-02-29 00:00:00 |
      | EP-OFFSET-141 | yesterday 23:59:59 | 2040-02-27 23:59:59 |
      | EP-OFFSET-142 | yesterday at noon | 2040-02-27 12:00:00 |
      | EP-OFFSET-143 | yesterday week | 2040-03-05 00:00:00 |

  @suspected-bug
  Scenario Outline: EP-OFFSET Offsets from the clock in English - suspected defects (no result), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it gives no result

    Examples:
      | case | text | note |
      | EP-OFFSET-013 | in 7960 years | the call raises instead of reporting a refusal; expected a refusal |
      | EP-OFFSET-015 | 2040 years ago | the call raises instead of reporting a refusal; expected a refusal |

  @observed-compatibility
  Scenario Outline: EP-OFFSET Offsets from the clock in English - readings that differ from plain expectation (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EP-OFFSET-018 | in 1 hour, 1 minute, and 1 second | list words are not known |

  Scenario Outline: EP-OFFSET Offsets from the clock in English (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-OFFSET-019 | in a day |
      | EP-OFFSET-020 | in an hour |
      | EP-OFFSET-028 | in 1,5 hours |
      | EP-OFFSET-030 | in half an hour |
      | EP-OFFSET-031 | in a couple of days |
      | EP-OFFSET-032 | in 1 fortnight |
      | EP-OFFSET-033 | in 1 decade |
      | EP-OFFSET-034 | in 1 quarter |
      | EP-OFFSET-051 | in 3 mon |
      | EP-OFFSET-052 | in 3 mos |
      | EP-OFFSET-063 | in 3 ms |
      | EP-OFFSET-070 | 3 days from today |
      | EP-OFFSET-072 | 3 days after tomorrow |
      | EP-OFFSET-074 | in 3 days ago |
      | EP-OFFSET-079 | in 3 days 4 hours ago |
      | EP-OFFSET-080 | in 3 days in 4 hours |
      | EP-OFFSET-081 | day after tomorrow |
      | EP-OFFSET-082 | the day after tomorrow |
      | EP-OFFSET-083 | day before yesterday |
      | EP-OFFSET-086 | tonight |
      | EP-OFFSET-087 | this week |
      | EP-OFFSET-088 | this Friday |
      | EP-OFFSET-089 | this month |
      | EP-OFFSET-090 | next fortnight |
      | EP-OFFSET-094 | coming Friday |
      | EP-OFFSET-095 | past Friday |
      | EP-OFFSET-098 | nextFriday |
      | EP-OFFSET-102 | next F |
      | EP-OFFSET-106 | next day |
      | EP-OFFSET-107 | next hour |
      | EP-OFFSET-108 | next Friday week |
      | EP-OFFSET-110 | Friday next week |
      | EP-OFFSET-111 | week from Friday |
      | EP-OFFSET-122 | in 1 day 1 hour at noon |
      | EP-OFFSET-123 | now + 3 days |
      | EP-OFFSET-125 | now at noon |
      | EP-OFFSET-126 | tomorrow today |
      | EP-OFFSET-127 | today tomorrow |
      | EP-OFFSET-128 | tomorrow tomorrow |
      | EP-OFFSET-133 | tomorrowish |
      | EP-OFFSET-136 | to morrow |
      | EP-OFFSET-137 | tomorow |
      | EP-OFFSET-138 | tomorrow. |
      | EP-OFFSET-140 | tomorrow! |

  @suspected-bug
  Scenario Outline: EP-OFFSET Offsets from the clock in English - suspected defects (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EP-OFFSET-027 | in 1.5 hours | the clock parser takes the decimal number first; expected 2040-02-28 11:50:30 |
      | EP-OFFSET-029 | in 0.5 days | the clock parser takes the decimal number first; expected 2040-02-28 22:20:30 |

  @suspected-bug
  Scenario Outline: EP-OFFSET Offsets from the clock in English - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EP-OFFSET-039 | in 3 d | 2040-02-28 10:20:33 | the unit letter after a blank is taken as a zone letter and the number as seconds; expected 2040-03-02 10:20:30 |
      | EP-OFFSET-040 | in 3 D | 2040-02-28 10:20:33 | the unit letter after a blank is taken as a zone letter and the number as seconds |
      | EP-OFFSET-046 | in 3 h | 2040-02-28 10:20:33 | the unit letter after a blank is taken as a zone letter and the number as seconds; expected 2040-02-28 13:20:30 |
      | EP-OFFSET-050 | in 3 m | 2040-02-28 10:20:33 | the unit letter after a blank is taken as a zone letter and the number as seconds |
      | EP-OFFSET-053 | in 3 M | 2040-02-28 10:20:33 | the unit letter after a blank is taken as a zone letter and the number as seconds |
      | EP-OFFSET-057 | in 3 w | 2040-02-28 10:20:33 | the unit letter after a blank is taken as a zone letter and the number as seconds; expected 2040-03-20 10:20:30 |
      | EP-OFFSET-060 | in 3 y | 2040-02-28 10:20:33 | the unit letter after a blank is taken as a zone letter and the number as seconds; expected 2043-02-28 10:20:30 |
      | EP-OFFSET-069 | 3 days hence | 2040-02-25 10:20:30 | hence points to the future |

  @observed-compatibility
  Scenario Outline: EP-OFFSET Offsets from the clock in English - readings that differ from plain expectation, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EP-OFFSET-084 | overmorrow | 2040-03-01 00:00:00 | the rare words are known |
      | EP-OFFSET-085 | ereyesterday | 2040-02-26 00:00:00 | the rare words are known |

  Scenario Outline: EP-RELDST Offsets across clock changes in New York, case <case>
    Given the clock stands at "<clock>" in zone "America/New_York"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | clock | text | result |
      | EP-RELDST-001 | 2041-03-09 12:00:00 | in 24 hours | 2041-03-10 13:00:00 |
      | EP-RELDST-002 | 2041-03-09 12:00:00 | in 1 day | 2041-03-10 12:00:00 |
      | EP-RELDST-003 | 2041-03-10 01:30:00 | in 1 hour | 2041-03-10 03:30:00 |
      | EP-RELDST-004 | 2041-03-10 03:30:00 | 1 hour ago | 2041-03-10 01:30:00 |
      | EP-RELDST-005 | 2041-03-09 02:30:00 | in 1 day | 2041-03-10 03:30:00 |
      | EP-RELDST-006 | 2041-03-11 02:30:00 | 1 day ago | 2041-03-10 01:30:00 |
      | EP-RELDST-007 | 2041-03-09 02:30:00 | tomorrow | 2041-03-10 00:00:00 |
      | EP-RELDST-009 | 2041-02-10 02:30:00 | in 1 month | 2041-03-10 03:30:00 |
      | EP-RELDST-010 | 2041-11-02 12:00:00 | in 24 hours | 2041-11-03 11:00:00 |
      | EP-RELDST-011 | 2041-11-02 12:00:00 | in 1 day | 2041-11-03 12:00:00 |
      | EP-RELDST-012 | 2041-11-03 00:30:00 | in 1 hour | 2041-11-03 01:30:00 |
      | EP-RELDST-013 | 2041-11-03 00:30:00 | in 2 hours | 2041-11-03 01:30:00 |
      | EP-RELDST-014 | 2041-11-03 00:30:00 | in 3 hours | 2041-11-03 02:30:00 |
      | EP-RELDST-015 | 2041-11-03 03:30:00 | 2 hours ago | 2041-11-03 01:30:00 |
      | EP-RELDST-016 | 2041-11-03 12:00:00 | 1 day ago | 2041-11-02 12:00:00 |
      | EP-RELDST-017 | 2041-11-03 12:00:00 | 24 hours ago | 2041-11-02 13:00:00 |

  Scenario Outline: EP-RELDST Offsets across clock changes in New York (refused), case <case>
    Given the clock stands at "<clock>" in zone "America/New_York"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | clock | text |
      | EP-RELDST-008 | 2041-03-09 02:30:00 | tomorrow 2:30 |

  Scenario Outline: EP-RELBUS Working-day offsets in English, case <case>
    Given the clock stands at "<clock>" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | clock | text | result |
      | EP-RELBUS-001 | 2041-10-18 10:00:00 | in 1 business day | 2041-10-21 10:00:00 |
      | EP-RELBUS-002 | 2041-10-18 10:00:00 | in 5 business days | 2041-10-25 10:00:00 |
      | EP-RELBUS-003 | 2041-10-18 18:00:00 | in 1 business day | 2041-10-22 08:00:00 |
      | EP-RELBUS-004 | 2041-10-19 10:00:00 | in 1 business day | 2041-10-22 08:00:00 |
      | EP-RELBUS-005 | 2041-10-20 10:00:00 | in 0 business days | 2041-10-21 08:00:00 |
      | EP-RELBUS-006 | 2041-10-21 10:00:00 | 1 business day ago | 2041-10-18 10:00:00 |
      | EP-RELBUS-007 | 2041-10-21 07:00:00 | 1 business day ago | 2041-10-18 08:00:00 |
      | EP-RELBUS-008 | 2041-10-18 16:00:00 | in 2 business hours | 2041-10-21 09:00:00 |
      | EP-RELBUS-009 | 2041-10-18 17:00:00 | in 1 business hour | 2041-10-21 09:00:00 |
      | EP-RELBUS-010 | 2041-10-21 08:00:00 | 1 business hour ago | 2041-10-18 16:00:00 |
      | EP-RELBUS-013 | 2041-10-18 10:00:00 | business in 1 day | 2041-10-21 10:00:00 |
      | EP-RELBUS-014 | 2041-10-18 10:00:00 | in 1 day business | 2041-10-21 10:00:00 |
      | EP-RELBUS-016 | 2041-10-18 10:00:00 | exactly in 1 day | 2041-10-19 10:00:00 |
      | EP-RELBUS-017 | 2041-10-18 10:00:00 | in 1 business week | 2041-10-25 10:00:00 |
      | EP-RELBUS-018 | 2041-10-18 10:00:00 | in 1 business month | 2041-11-18 10:00:00 |

  Scenario Outline: EP-RELBUS Working-day offsets in English (refused), case <case>
    Given the clock stands at "<clock>" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | clock | text |
      | EP-RELBUS-011 | 2041-10-18 10:00:00 | in 1 working day |
      | EP-RELBUS-012 | 2041-10-18 10:00:00 | in 1 work day |
      | EP-RELBUS-015 | 2041-10-18 10:00:00 | in 1 exact day |

  Scenario Outline: EP-EPOCH Counted seconds since 1970 as text, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>", which is "<universal>" in universal time

    Examples:
      | case | text | result | universal |
      | EP-EPOCH-001 | epoch 1 | 1970-01-01 00:00:01 | 1970-01-01 00:00:01 |
      | EP-EPOCH-002 | epoch 59 | 1970-01-01 00:00:59 | 1970-01-01 00:00:59 |
      | EP-EPOCH-003 | epoch 86399 | 1970-01-01 23:59:59 | 1970-01-01 23:59:59 |
      | EP-EPOCH-004 | epoch 86400 | 1970-01-02 00:00:00 | 1970-01-02 00:00:00 |
      | EP-EPOCH-005 | epoch 951827696 | 2000-02-29 12:34:56 | 2000-02-29 12:34:56 |
      | EP-EPOCH-006 | epoch 2147483647 | 2038-01-19 03:14:07 | 2038-01-19 03:14:07 |
      | EP-EPOCH-007 | epoch 2147483648 | 2038-01-19 03:14:08 | 2038-01-19 03:14:08 |
      | EP-EPOCH-008 | epoch 4294967295 | 2106-02-07 06:28:15 | 2106-02-07 06:28:15 |
      | EP-EPOCH-009 | epoch 4294967296 | 2106-02-07 06:28:16 | 2106-02-07 06:28:16 |
      | EP-EPOCH-010 | epoch 253402214400 | 9999-12-31 00:00:00 | 9999-12-31 00:00:00 |
      | EP-EPOCH-012 | epoch -1 | 1969-12-31 23:59:59 | 1969-12-31 23:59:59 |
      | EP-EPOCH-013 | epoch -86400 | 1969-12-31 00:00:00 | 1969-12-31 00:00:00 |
      | EP-EPOCH-014 | epoch -2208988800 | 1900-01-01 00:00:00 | 1900-01-01 00:00:00 |
      | EP-EPOCH-017 | epoch +1 | 1970-01-01 00:00:01 | 1970-01-01 00:00:01 |
      | EP-EPOCH-023 | Epoch 1 | 1970-01-01 00:00:01 | 1970-01-01 00:00:01 |
      | EP-EPOCH-024 | EPOCH 1 | 1970-01-01 00:00:01 | 1970-01-01 00:00:01 |
      | EP-EPOCH-027 | epoch 0 UTC | 1970-01-01 00:00:00 | 1970-01-01 00:00:00 |
      | EP-EPOCH-028 | epoch 0 Asia/Tokyo | 1970-01-01 09:00:00 | 1970-01-01 00:00:00 |

  @suspected-bug
  Scenario Outline: EP-EPOCH Counted seconds since 1970 as text - suspected defects (no result), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it gives no result

    Examples:
      | case | text | note |
      | EP-EPOCH-011 | epoch 253402300799 | the call raises instead of reporting a refusal; expected 9999-12-31 23:59:59 / 9999-12-31 23:59:59 |
      | EP-EPOCH-015 | epoch 253402300800 | the call raises instead of reporting a refusal; expected a refusal |

  @suspected-bug
  Scenario Outline: EP-EPOCH Counted seconds since 1970 as text - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>", which is "<universal>" in universal time

    Examples:
      | case | text | result | universal | note |
      | EP-EPOCH-016 | epoch 99999999999999999999 | 1969-12-31 23:59:59 | 1969-12-31 23:59:59 | a count beyond the range becomes one second before 1970; expected a refusal |

  Scenario Outline: EP-EPOCH Counted seconds since 1970 as text (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-EPOCH-018 | epoch 1.5 |
      | EP-EPOCH-019 | epoch 1,000 |
      | EP-EPOCH-020 | epoch |
      | EP-EPOCH-021 | epoch x |
      | EP-EPOCH-022 | epoch1 |
      | EP-EPOCH-025 | @1 |
      | EP-EPOCH-026 | 1 epoch |
