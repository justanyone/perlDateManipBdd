@edge-parsing @portable @reference-observed
Feature: Numeric dates at the limits of the calendar
  Month ends, ordinal days, weeks at the ends of years, shortened forms and
  fractions of a clock field, in English with month-first numeric order.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EP-DAY Calendar limits of a numeric date, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-DAY-001 | 2039-02-28 | 2039-02-28 00:00:00 |
      | EP-DAY-003 | 2040-01-31 | 2040-01-31 00:00:00 |
      | EP-DAY-004 | 2040-02-29 | 2040-02-29 00:00:00 |
      | EP-DAY-006 | 2040-03-31 | 2040-03-31 00:00:00 |
      | EP-DAY-007 | 2040-04-30 | 2040-04-30 00:00:00 |
      | EP-DAY-009 | 2040-05-31 | 2040-05-31 00:00:00 |
      | EP-DAY-010 | 2040-06-30 | 2040-06-30 00:00:00 |
      | EP-DAY-012 | 2040-07-31 | 2040-07-31 00:00:00 |
      | EP-DAY-013 | 2040-08-31 | 2040-08-31 00:00:00 |
      | EP-DAY-014 | 2040-09-30 | 2040-09-30 00:00:00 |
      | EP-DAY-016 | 2040-10-31 | 2040-10-31 00:00:00 |
      | EP-DAY-017 | 2040-11-30 | 2040-11-30 00:00:00 |
      | EP-DAY-019 | 2040-12-31 | 2040-12-31 00:00:00 |
      | EP-DAY-020 | April 30, 2040 | 2040-04-30 00:00:00 |
      | EP-DAY-022 | June 30, 2040 | 2040-06-30 00:00:00 |
      | EP-DAY-024 | September 30, 2040 | 2040-09-30 00:00:00 |
      | EP-DAY-026 | November 30, 2040 | 2040-11-30 00:00:00 |
      | EP-DAY-028 | February 29, 2040 | 2040-02-29 00:00:00 |
      | EP-DAY-030 | 16000229 | 1600-02-29 00:00:00 |
      | EP-DAY-031 | 1600-060 | 1600-02-29 00:00:00 |
      | EP-DAY-032 | 1600-366 | 1600-12-31 00:00:00 |
      | EP-DAY-034 | 1700-060 | 1700-03-01 00:00:00 |
      | EP-DAY-037 | 1800-060 | 1800-03-01 00:00:00 |
      | EP-DAY-039 | 20000229 | 2000-02-29 00:00:00 |
      | EP-DAY-040 | 2000-060 | 2000-02-29 00:00:00 |
      | EP-DAY-041 | 2000-366 | 2000-12-31 00:00:00 |
      | EP-DAY-043 | 2100-060 | 2100-03-01 00:00:00 |
      | EP-DAY-046 | 2200-060 | 2200-03-01 00:00:00 |
      | EP-DAY-049 | 2300-060 | 2300-03-01 00:00:00 |
      | EP-DAY-051 | 24000229 | 2400-02-29 00:00:00 |
      | EP-DAY-052 | 2400-060 | 2400-02-29 00:00:00 |
      | EP-DAY-053 | 2400-366 | 2400-12-31 00:00:00 |
      | EP-DAY-060 | 2040-001 | 2040-01-01 00:00:00 |
      | EP-DAY-061 | 2040001 | 2040-01-01 00:00:00 |
      | EP-DAY-064 | 2039-365 | 2039-12-31 00:00:00 |
      | EP-DAY-065 | 2040-059 | 2040-02-28 00:00:00 |
      | EP-DAY-066 | 2040-061 | 2040-03-01 00:00:00 |
      | EP-DAY-067 | 0002-01-01 | 0002-01-01 00:00:00 |
      | EP-DAY-068 | 0099-12-31 | 0099-12-31 00:00:00 |
      | EP-DAY-069 | 0100-01-01 | 0100-01-01 00:00:00 |
      | EP-DAY-070 | 0999-12-31 | 0999-12-31 00:00:00 |
      | EP-DAY-071 | 1000-01-01 | 1000-01-01 00:00:00 |
      | EP-DAY-072 | 1582-10-04 | 1582-10-04 00:00:00 |
      | EP-DAY-073 | 1582-10-10 | 1582-10-10 00:00:00 |
      | EP-DAY-074 | 1582-10-15 | 1582-10-15 00:00:00 |
      | EP-DAY-075 | 1752-09-05 | 1752-09-05 00:00:00 |
      | EP-DAY-076 | 9999-01-01 | 9999-01-01 00:00:00 |
      | EP-DAY-077 | 9998-12-31 | 9998-12-31 00:00:00 |

  Scenario Outline: EP-DAY Calendar limits of a numeric date (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-DAY-002 | 2039-02-29 |
      | EP-DAY-005 | 2040-02-30 |
      | EP-DAY-008 | 2040-04-31 |
      | EP-DAY-011 | 2040-06-31 |
      | EP-DAY-015 | 2040-09-31 |
      | EP-DAY-018 | 2040-11-31 |
      | EP-DAY-021 | April 31, 2040 |
      | EP-DAY-023 | June 31, 2040 |
      | EP-DAY-025 | September 31, 2040 |
      | EP-DAY-027 | November 31, 2040 |
      | EP-DAY-029 | February 30, 2040 |
      | EP-DAY-033 | 17000229 |
      | EP-DAY-035 | 1700-366 |
      | EP-DAY-036 | 18000229 |
      | EP-DAY-038 | 1800-366 |
      | EP-DAY-042 | 21000229 |
      | EP-DAY-044 | 2100-366 |
      | EP-DAY-045 | 22000229 |
      | EP-DAY-047 | 2200-366 |
      | EP-DAY-048 | 23000229 |
      | EP-DAY-050 | 2300-366 |
      | EP-DAY-054 | 2040-00-10 |
      | EP-DAY-055 | 2040-13-10 |
      | EP-DAY-056 | 2040-02-00 |
      | EP-DAY-057 | 2040-12-32 |
      | EP-DAY-062 | 2040-000 |
      | EP-DAY-063 | 2040-367 |
      | EP-DAY-078 | 0000-12-31 |
      | EP-DAY-079 | -2040-02-29 |
      | EP-DAY-080 | +2040-02-29 |
      | EP-DAY-081 | 12040-02-29 |

  @suspected-bug
  Scenario Outline: EP-DAY Calendar limits of a numeric date - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EP-DAY-058 | 20401301 | 2040-10-21 13:22:11 | an impossible digit date becomes an offset in seconds; expected a refusal |
      | EP-DAY-059 | 20400001 | 2040-10-21 13:00:31 | an impossible digit date becomes an offset in seconds; expected a refusal |

  Scenario Outline: EP-WEEK Week-based numeric dates at the ends of years, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-WEEK-001 | 2020-W01-3 | 2020-01-01 00:00:00 |
      | EP-WEEK-002 | 2020W534 | 2020-12-31 00:00:00 |
      | EP-WEEK-003 | 2020-W53-5 | 2021-01-01 00:00:00 |
      | EP-WEEK-004 | 2021W525 | 2021-12-31 00:00:00 |
      | EP-WEEK-005 | 2021-W52-6 | 2022-01-01 00:00:00 |
      | EP-WEEK-006 | 2022W526 | 2022-12-31 00:00:00 |
      | EP-WEEK-007 | 2022-W52-7 | 2023-01-01 00:00:00 |
      | EP-WEEK-008 | 2023W527 | 2023-12-31 00:00:00 |
      | EP-WEEK-009 | 2024-W01-1 | 2024-01-01 00:00:00 |
      | EP-WEEK-010 | 2025W012 | 2024-12-31 00:00:00 |
      | EP-WEEK-011 | 2025-W01-3 | 2025-01-01 00:00:00 |
      | EP-WEEK-012 | 2026W013 | 2025-12-31 00:00:00 |
      | EP-WEEK-013 | 2026-W01-4 | 2026-01-01 00:00:00 |
      | EP-WEEK-014 | 2026W534 | 2026-12-31 00:00:00 |
      | EP-WEEK-015 | 2026-W53-5 | 2027-01-01 00:00:00 |
      | EP-WEEK-016 | 2027W525 | 2027-12-31 00:00:00 |
      | EP-WEEK-017 | 2027-W52-6 | 2028-01-01 00:00:00 |
      | EP-WEEK-018 | 2028W527 | 2028-12-31 00:00:00 |
      | EP-WEEK-019 | 2032-W01-4 | 2032-01-01 00:00:00 |
      | EP-WEEK-020 | 2032W535 | 2032-12-31 00:00:00 |
      | EP-WEEK-021 | 2036-W01-2 | 2036-01-01 00:00:00 |
      | EP-WEEK-022 | 2037W013 | 2036-12-31 00:00:00 |
      | EP-WEEK-023 | 2037-W01-4 | 2037-01-01 00:00:00 |
      | EP-WEEK-024 | 2037W534 | 2037-12-31 00:00:00 |
      | EP-WEEK-027 | 2037-W53-7 | 2038-01-03 00:00:00 |
      | EP-WEEK-028 | 2037-W53-1 | 2037-12-28 00:00:00 |
      | EP-WEEK-035 | 2043-W53-7 | 2044-01-03 00:00:00 |
      | EP-WEEK-036 | 2043-W53-1 | 2043-12-28 00:00:00 |
      | EP-WEEK-041 | 2040W09 | 2040-02-27 00:00:00 |
      | EP-WEEK-042 | 2040-w09-3 | 2040-02-29 00:00:00 |
      | EP-WEEK-043 | 2040w093 | 2040-02-29 00:00:00 |
      | EP-WEEK-047 | 40-W09-3 | 2040-02-29 00:00:00 |
      | EP-WEEK-048 | 40W093 | 2040-02-29 00:00:00 |
      | EP-WEEK-051 | W09 | 2040-02-27 00:00:00 |
      | EP-WEEK-052 | -W09-3 | 2040-02-29 00:00:00 |
      | EP-WEEK-053 | -W-3 | 2040-02-29 00:00:00 |

  @suspected-bug
  Scenario Outline: EP-WEEK Week-based numeric dates at the ends of years - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EP-WEEK-025 | 2036-W53-7 | 2037-01-04 00:00:00 | the year has only 52 weeks; expected a refusal |
      | EP-WEEK-026 | 2036-W53-1 | 2036-12-29 00:00:00 | the year has only 52 weeks; expected a refusal |
      | EP-WEEK-029 | 2038-W53-7 | 2039-01-09 00:00:00 | the year has only 52 weeks; expected a refusal |
      | EP-WEEK-030 | 2038-W53-1 | 2039-01-03 00:00:00 | the year has only 52 weeks; expected a refusal |
      | EP-WEEK-031 | 2039-W53-7 | 2040-01-08 00:00:00 | the year has only 52 weeks; expected a refusal |
      | EP-WEEK-032 | 2039-W53-1 | 2040-01-02 00:00:00 | the year has only 52 weeks; expected a refusal |
      | EP-WEEK-033 | 2040-W53-7 | 2041-01-06 00:00:00 | the year has only 52 weeks; expected a refusal |
      | EP-WEEK-034 | 2040-W53-1 | 2040-12-31 00:00:00 | the year has only 52 weeks; expected a refusal |

  Scenario Outline: EP-WEEK Week-based numeric dates at the ends of years (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-WEEK-037 | 2040-W00-1 |
      | EP-WEEK-038 | 2040-W01-0 |
      | EP-WEEK-039 | 2040-W01-8 |
      | EP-WEEK-040 | 2040-W1-1 |
      | EP-WEEK-044 | 2040-W093 |
      | EP-WEEK-045 | 2040W09-3 |
      | EP-WEEK-046 | 2040-W9 |
      | EP-WEEK-049 | W09-3 |
      | EP-WEEK-050 | W093 |
      | EP-WEEK-054 | W-3 |

  Scenario Outline: EP-PART Shortened numeric dates take missing fields from the clock, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-PART-001 | 2040 | 2040-01-01 00:00:00 |
      | EP-PART-002 | 2040-02 | 2040-02-01 00:00:00 |
      | EP-PART-003 | -0229 | 2040-02-28 10:02:29 |
      | EP-PART-004 | --0229 | 2040-02-29 00:00:00 |
      | EP-PART-005 | --02-29 | 2040-02-29 00:00:00 |
      | EP-PART-006 | --02 | 2040-02-01 00:00:00 |
      | EP-PART-007 | ---29 | 2040-02-29 00:00:00 |
      | EP-PART-009 | -060 | 2040-02-29 00:00:00 |
      | EP-PART-012 | 19 | 1900-01-01 00:00:00 |
      | EP-PART-013 | -19 | 2019-01-01 00:00:00 |
      | EP-PART-015 | 99 | 9900-01-01 00:00:00 |
      | EP-PART-016 | 9999 | 9999-01-01 00:00:00 |
      | EP-PART-020 | 12 | 1200-01-01 00:00:00 |
      | EP-PART-023 | 20390228 | 2039-02-28 00:00:00 |
      | EP-PART-024 | 39-060 | 2039-03-01 00:00:00 |
      | EP-PART-025 | 39060 | 2039-03-01 00:00:00 |
      | EP-PART-027 | 2039-2-28 | 2039-02-28 00:00:00 |
      | EP-PART-028 | 2039-02-8 | 2039-02-08 00:00:00 |
      | EP-PART-029 | 2039/02/28 | 2039-02-28 00:00:00 |
      | EP-PART-030 | 2039/2/8 | 2039-02-08 00:00:00 |
      | EP-PART-031 | 2039.2.8 | 2039-02-08 00:00:00 |
      | EP-PART-032 | 2039 2 8 | 2039-02-08 00:00:00 |
      | EP-PART-034 | 2039:02:28 | 2039-02-28 00:00:00 |

  Scenario Outline: EP-PART Shortened numeric dates take missing fields from the clock (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-PART-008 | ---31 |
      | EP-PART-011 | -02-29 |
      | EP-PART-014 | 00 |
      | EP-PART-017 | 0000 |
      | EP-PART-018 | 0001 |
      | EP-PART-021 | 2039-0229 |
      | EP-PART-022 | 203902-28 |
      | EP-PART-026 | 390229 |
      | EP-PART-033 | 2039_02_28 |
      | EP-PART-035 | 2039-02/28 |
      | EP-PART-036 | 2039–02–28 |

  @suspected-bug
  Scenario Outline: EP-PART Shortened numeric dates take missing fields from the clock - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EP-PART-010 | 060 | 2040-02-28 10:21:30 | half-written or senseless digits become an offset in seconds |
      | EP-PART-019 | 1 | 2040-02-28 10:20:31 | half-written or senseless digits become an offset in seconds |

  Scenario Outline: EP-JOIN Joining a numeric date and a time, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-JOIN-001 | 2039-03-04T05:06:07 | 2039-03-04 05:06:07 |
      | EP-JOIN-002 | 2039-03-04t05:06:07 | 2039-03-04 05:06:07 |
      | EP-JOIN-003 | 2039-03-04 05:06:07 | 2039-03-04 05:06:07 |
      | EP-JOIN-004 | 2039-03-04  05:06:07 | 2039-03-04 05:06:07 |
      | EP-JOIN-008 | 2039-03-04{U+0009}05:06:07 | 2039-03-04 05:06:07 |
      | EP-JOIN-009 | 2039-03-04{U+000A}05:06:07 | 2039-03-04 05:06:07 |
      | EP-JOIN-010 | 2039-03-04-05:06:07 | 2039-03-04 05:06:07 |
      | EP-JOIN-013 | 2039-03-04 at 05:06:07 | 2039-03-04 05:06:07 |
      | EP-JOIN-015 | 20390304T0506 | 2039-03-04 05:06:00 |
      | EP-JOIN-016 | 20390304T050607 | 2039-03-04 05:06:07 |
      | EP-JOIN-017 | 20390304 050607 | 2039-03-04 05:06:07 |
      | EP-JOIN-018 | 20390304T05:06:07 | 2039-03-04 05:06:07 |
      | EP-JOIN-019 | 2039-03-04T050607 | 2039-03-04 05:06:07 |
      | EP-JOIN-020 | 2039030405:06:07 | 2039-03-04 05:06:07 |
      | EP-JOIN-021 | 20390304050607 | 2039-03-04 05:06:07 |
      | EP-JOIN-022 | 203903040506 | 2039-03-04 05:06:00 |
      | EP-JOIN-023 | 2039030405 | 2039-03-04 05:00:00 |
      | EP-JOIN-024 | 2039-03-04T05 | 2039-03-04 05:00:00 |
      | EP-JOIN-027 | 2039-03-04 5:06 | 2039-03-04 05:06:00 |
      | EP-JOIN-028 | 2039-W10-5T05:06:07 | 2039-03-11 05:06:07 |
      | EP-JOIN-030 | 2039-063T05:06:07 | 2039-03-04 05:06:07 |
      | EP-JOIN-031 | 2039063T050607 | 2039-03-04 05:06:07 |
      | EP-JOIN-035 | 05:06:07 2039-03-04 | 2039-03-04 05:06:07 |

  Scenario Outline: EP-JOIN Joining a numeric date and a time (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-JOIN-005 | 2039-03-04 T05:06:07 |
      | EP-JOIN-006 | 2039-03-04T 05:06:07 |
      | EP-JOIN-007 | 2039-03-04T{U+0009}05:06:07 |
      | EP-JOIN-011 | 2039-03-04_05:06:07 |
      | EP-JOIN-012 | 2039-03-04,05:06:07 |
      | EP-JOIN-014 | 2039-03-04 on 05:06:07 |
      | EP-JOIN-025 | 2039-03-04T5 |
      | EP-JOIN-026 | 2039-03-04T5:06 |
      | EP-JOIN-029 | 2039-W10T05:06 |
      | EP-JOIN-032 | 2039-03-04T |
      | EP-JOIN-033 | T05:06:07 |
      | EP-JOIN-034 | T050607 |
      | EP-JOIN-036 | 05:06:07T2039-03-04 |
      | EP-JOIN-037 | 2039-03T05:06 |
      | EP-JOIN-038 | 2039-03-04T05:06:07T05:06:07 |
      | EP-JOIN-039 | 2039-03-04 2039-03-05 |
      | EP-JOIN-040 | 05:06 07:08 |

  Scenario Outline: EP-FRAC Fractional clock fields, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-FRAC-001 | 2039-03-04T05.5 | 2039-03-04 05:30:00 |
      | EP-FRAC-002 | 2039-03-04T05,25 | 2039-03-04 05:15:00 |
      | EP-FRAC-003 | 2039-03-04T05:06.5 | 2039-03-04 05:06:30 |
      | EP-FRAC-004 | 2039-03-04T05:06,75 | 2039-03-04 05:06:45 |
      | EP-FRAC-005 | 2039-03-04T0506.5 | 2039-03-04 05:06:30 |
      | EP-FRAC-006 | 2039-03-04T05:06:07.999999 | 2039-03-04 05:06:07 |
      | EP-FRAC-007 | 2039-03-04T05:06:07,000001 | 2039-03-04 05:06:07 |
      | EP-FRAC-008 | 2039-03-04T05:06:07. | 2039-03-04 05:06:07 |
      | EP-FRAC-010 | 2039-03-04T23:59.999 | 2039-03-04 23:59:59 |
      | EP-FRAC-011 | 2039-03-04T23.9999 | 2039-03-04 23:59:59 |
      | EP-FRAC-016 | 2039-03-04T00:00:00.0 | 2039-03-04 00:00:00 |
      | EP-FRAC-017 | 2039-03-04T05:06:07.1234567890123456789012345 | 2039-03-04 05:06:07 |
      | EP-FRAC-020 | 05:06.5 pm | 2040-02-28 17:06:30 |
      | EP-FRAC-021 | 5.5 pm | 2040-02-28 17:30:00 |

  @suspected-bug
  Scenario Outline: EP-FRAC Fractional clock fields - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EP-FRAC-009 | 2039-03-04T05:06:07.x | 2039-03-04 05:06:07 | text after the seconds point is not checked; expected a refusal |

  Scenario Outline: EP-FRAC Fractional clock fields (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-FRAC-012 | 2039-03-04T24.0 |
      | EP-FRAC-013 | 2039-03-04T24:00.0 |
      | EP-FRAC-014 | 2039-03-04T24:00:00.0 |
      | EP-FRAC-015 | 2039-03-04T24:00:00.1 |
      | EP-FRAC-018 | 2039-03-04T05.1.2 |
      | EP-FRAC-019 | 2039-03-04T05:06.5:07 |

  Scenario Outline: EP-LIMIT The first and last days of the supported range, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-LIMIT-001 | 9999-12-31 00:00:00 | 9999-12-31 00:00:00 |
      | EP-LIMIT-004 | 9999-12-30 23:59:59 | 9999-12-30 23:59:59 |
      | EP-LIMIT-005 | 9999-12-30 24:00:00 | 9999-12-31 00:00:00 |
      | EP-LIMIT-008 | December 31 9999 | 9999-12-31 00:00:00 |
      | EP-LIMIT-009 | January 2 0001 | 0001-01-02 00:00:00 |
      | EP-LIMIT-010 | 9999-365 | 9999-12-31 00:00:00 |
      | EP-LIMIT-011 | 9999-W52-5 | 9999-12-31 00:00:00 |
      | EP-LIMIT-013 | last Friday in December 9999 | 9999-12-31 00:00:00 |

  @suspected-bug
  Scenario Outline: EP-LIMIT The first and last days of the supported range - suspected defects (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EP-LIMIT-002 | 9999-12-31 00:00:01 | a time inside the documented range of years is refused; expected 9999-12-31 00:00:01 |
      | EP-LIMIT-003 | 9999-12-31 12:00:00 | a time inside the documented range of years is refused; expected 9999-12-31 12:00:00 |
      | EP-LIMIT-006 | 0001-01-01 12:00:00 | a time inside the documented range of years is refused; expected 0001-01-01 12:00:00 |
      | EP-LIMIT-007 | 0001-01-01 23:59:59 | a time inside the documented range of years is refused; expected 0001-01-01 23:59:59 |

  Scenario Outline: EP-LIMIT The first and last days of the supported range (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-LIMIT-012 | 9999-W52-6 |

  Scenario Outline: EP-CLOCKPART Shortened dates when the clock stands at an awkward day (refused), case <case>
    Given the clock stands at "<clock>" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | clock | text |
      | EP-CLOCKPART-001 | 2041-02-28 12:00:00 | --0229 |
      | EP-CLOCKPART-003 | 2041-02-28 12:00:00 | Feb 29 |
      | EP-CLOCKPART-004 | 2041-02-28 12:00:00 | 2/29 |
      | EP-CLOCKPART-005 | 2041-04-10 12:00:00 | ---31 |
      | EP-CLOCKPART-009 | 2041-05-10 12:00:00 | -366 |
      | EP-CLOCKPART-013 | 2041-04-10 12:00:00 | 31st |

  Scenario Outline: EP-CLOCKPART Shortened dates when the clock stands at an awkward day, case <case>
    Given the clock stands at "<clock>" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | clock | text | result |
      | EP-CLOCKPART-002 | 2040-02-28 12:00:00 | --0229 | 2040-02-29 00:00:00 |
      | EP-CLOCKPART-006 | 2041-05-10 12:00:00 | ---31 | 2041-05-31 00:00:00 |
      | EP-CLOCKPART-007 | 2041-05-10 12:00:00 | ---01 | 2041-05-01 00:00:00 |
      | EP-CLOCKPART-008 | 2041-05-10 12:00:00 | --12 | 2041-12-01 00:00:00 |
      | EP-CLOCKPART-010 | 2044-05-10 12:00:00 | -366 | 2044-12-31 00:00:00 |
      | EP-CLOCKPART-011 | 2041-01-31 12:00:00 | Feb 2041 | 2041-02-20 00:00:00 |
      | EP-CLOCKPART-012 | 2041-03-31 12:00:00 | 1st | 2041-03-01 00:00:00 |
      | EP-CLOCKPART-014 | 2041-05-10 12:00:00 | 31st | 2041-05-31 00:00:00 |
      | EP-CLOCKPART-015 | 2040-12-31 12:00:00 | Jan 1 | 2040-01-01 00:00:00 |
      | EP-CLOCKPART-016 | 2041-01-01 12:00:00 | Dec 31 | 2041-12-31 00:00:00 |
      | EP-CLOCKPART-017 | 2040-12-31 12:00:00 | 1/1 | 2040-01-01 00:00:00 |
      | EP-CLOCKPART-018 | 2040-12-31 12:00:00 | -W-1 | 2040-12-31 00:00:00 |
      | EP-CLOCKPART-019 | 2041-01-01 12:00:00 | -W-1 | 2040-12-31 00:00:00 |
      | EP-CLOCKPART-020 | 2044-01-01 12:00:00 | -W-7 | 2044-01-03 00:00:00 |
      | EP-CLOCKPART-021 | 2044-01-01 12:00:00 | -W53-5 | 2045-01-06 00:00:00 |
      | EP-CLOCKPART-022 | 2040-12-31 12:00:00 | -W01-1 | 2040-01-02 00:00:00 |
      | EP-CLOCKPART-023 | 2040-12-31 12:00:00 | Sunday week 1 | 2040-01-08 00:00:00 |
      | EP-CLOCKPART-024 | 2099-12-31 12:00:00 | 00-01-01 | 2100-01-01 00:00:00 |
