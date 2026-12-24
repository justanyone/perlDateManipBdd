@edge-parsing @portable @reference-observed
Feature: Offsets, abbreviations and zone names behind a time
  Each row states the civil time and the same moment in universal time.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EP-OFF Offsets behind a time, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>", which is "<universal>" in universal time

    Examples:
      | case | text | result | universal |
      | EP-OFF-001 | 2039-03-04 12:00:00 +00:00 | 2039-03-04 12:00:00 | 2039-03-04 12:00:00 |
      | EP-OFF-002 | 2039-03-04 12:00:00 -00:00 | 2039-03-04 12:00:00 | 2039-03-04 12:00:00 |
      | EP-OFF-003 | 2039-03-04 12:00:00 +01:00 | 2039-03-04 12:00:00 | 2039-03-04 11:00:00 |
      | EP-OFF-004 | 2039-03-04 12:00:00 -01:00 | 2039-03-04 12:00:00 | 2039-03-04 13:00:00 |
      | EP-OFF-005 | 2039-03-04 12:00:00 +14:00 | 2039-03-04 12:00:00 | 2039-03-03 22:00:00 |
      | EP-OFF-006 | 2039-03-04T12:00:00+14:00 | 2039-03-04 12:00:00 | 2039-03-03 22:00:00 |
      | EP-OFF-007 | 2039-03-04 12:00:00 +13:00 | 2039-03-04 12:00:00 | 2039-03-03 23:00:00 |
      | EP-OFF-008 | 2039-03-04 12:00:00 -11:00 | 2039-03-04 12:00:00 | 2039-03-04 23:00:00 |
      | EP-OFF-009 | 2039-03-04 12:00:00 -12:00 | 2039-03-04 12:00:00 | 2039-03-05 00:00:00 |
      | EP-OFF-010 | 2039-03-04T12:00:00-12:00 | 2039-03-04 12:00:00 | 2039-03-05 00:00:00 |
      | EP-OFF-011 | 2039-03-04 12:00:00 +05:30 | 2039-03-04 12:00:00 | 2039-03-04 06:30:00 |
      | EP-OFF-012 | 2039-03-04T12:00:00+05:30 | 2039-03-04 12:00:00 | 2039-03-04 06:30:00 |
      | EP-OFF-013 | 2039-03-04 12:00:00 +05:45 | 2039-03-04 12:00:00 | 2039-03-04 06:15:00 |
      | EP-OFF-014 | 2039-03-04 12:00:00 -03:30 | 2039-03-04 12:00:00 | 2039-03-04 15:30:00 |
      | EP-OFF-015 | 2039-03-04 12:00:00 +0930 | 2039-03-04 12:00:00 | 2039-03-04 02:30:00 |
      | EP-OFF-016 | 2039-03-04T12:00:00+0930 | 2039-03-04 12:00:00 | 2039-03-04 02:30:00 |
      | EP-OFF-018 | 2039-03-04 12:00:00 +08:45 | 2039-03-04 12:00:00 | 2039-03-04 03:15:00 |
      | EP-OFF-019 | 2039-03-04 12:00:00 -0930 | 2039-03-04 12:00:00 | 2039-03-04 21:30:00 |
      | EP-OFF-020 | 2039-03-04 12:00:00 +11 | 2039-03-04 12:00:00 | 2039-03-04 01:00:00 |
      | EP-OFF-021 | 2039-03-04 12:00:00 -04 | 2039-03-04 12:00:00 | 2039-03-04 16:00:00 |
      | EP-OFF-022 | 2039-03-04T12:00:00-04 | 2039-03-04 12:00:00 | 2039-03-04 16:00:00 |
      | EP-OFF-034 | 2039-03-04 12:00 +05:30:00 | 2039-03-04 12:00:00 | 2039-03-04 06:30:00 |
      | EP-OFF-036 | 2039-03-04 12:00 +053000 | 2039-03-04 12:00:00 | 2039-03-04 06:30:00 |
      | EP-OFF-043 | 2039-03-04 12:00 GMT+5 | 2039-03-04 12:00:00 | 2039-03-04 07:00:00 |
      | EP-OFF-044 | 2039-03-04 12:00 GMT-5 | 2039-03-04 12:00:00 | 2039-03-04 17:00:00 |
      | EP-OFF-047 | 2039-03-04 12:00 +01:00 CET | 2039-03-04 12:00:00 | 2039-03-04 11:00:00 |
      | EP-OFF-048 | 2039-03-04 12:00 +01:00 (CET) | 2039-03-04 12:00:00 | 2039-03-04 11:00:00 |
      | EP-OFF-049 | 2039-03-04 12:00 +0100 (CET) | 2039-03-04 12:00:00 | 2039-03-04 11:00:00 |

  @observed-compatibility
  Scenario Outline: EP-OFF Offsets behind a time - readings that differ from plain expectation (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EP-OFF-017 | 2039-03-04 12:00:00 +12:45 | New Zealand's outlying islands use +12:45 only in the southern winter |
      | EP-OFF-023 | 2039-03-04 12:00:00 +5 | an offset hour needs two digits |
      | EP-OFF-024 | 2039-03-04 12:00:00 -5 | an offset hour needs two digits |
      | EP-OFF-025 | 2039-03-04 12:00:00 +5:30 | an offset hour needs two digits |
      | EP-OFF-040 | 2039-03-04 12:00 +0 | an offset hour needs two digits |

  Scenario Outline: EP-OFF Offsets behind a time (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-OFF-026 | 2039-03-04 12:00 +15:00 |
      | EP-OFF-028 | 2039-03-04 12:00 +24:00 |
      | EP-OFF-029 | 2039-03-04 12:00 +99:99 |
      | EP-OFF-030 | 2039-03-04 12:00 +05:60 |
      | EP-OFF-031 | 2039-03-04 12:00 +05:3 |
      | EP-OFF-032 | 2039-03-04 12:00 +053 |
      | EP-OFF-033 | 2039-03-04 12:00 +05:07 |
      | EP-OFF-035 | 2039-03-04 12:00 +05:30:01 |
      | EP-OFF-037 | 2039-03-04 12:00 + 05:30 |
      | EP-OFF-038 | 2039-03-04 12:00 -+05:30 |
      | EP-OFF-039 | 2039-03-04 12:00 −05:00 |
      | EP-OFF-041 | 2039-03-04 12:00 (+05:30) |
      | EP-OFF-042 | 2039-03-04 12:00 UTC+5 |
      | EP-OFF-050 | 2039-03-04 12:00 +0200 (CET) |

  @suspected-bug
  Scenario Outline: EP-OFF Offsets behind a time - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>", which is "<universal>" in universal time

    Examples:
      | case | text | result | universal | note |
      | EP-OFF-027 | 2039-03-04 12:00 -13:00 | 2039-03-04 12:00:00 | 2039-03-05 01:00:00 | the sign of Etc/GMT names is reversed: Etc/GMT+5 lies west of Greenwich; expected a refusal |
      | EP-OFF-045 | 2039-03-04 12:00 Etc/GMT+5 | 2039-03-04 12:00:00 | 2039-03-04 07:00:00 | the sign of Etc/GMT names is reversed: Etc/GMT+5 lies west of Greenwich; expected 2039-03-04 12:00:00 / 2039-03-04 17:00:00 |
      | EP-OFF-046 | 2039-03-04 12:00 Etc/GMT-14 | 2039-03-04 12:00:00 | 2039-03-05 02:00:00 | the sign of Etc/GMT names is reversed: Etc/GMT+5 lies west of Greenwich; expected 2039-03-04 12:00:00 / 2039-03-03 22:00:00 |

  Scenario Outline: EP-ABBR Names and abbreviations of zones behind a time, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>", which is "<universal>" in universal time

    Examples:
      | case | text | result | universal |
      | EP-ABBR-001 | 2039-03-04 12:00 Z | 2039-03-04 12:00:00 | 2039-03-04 12:00:00 |
      | EP-ABBR-002 | 2039-03-04 12:00Z | 2039-03-04 12:00:00 | 2039-03-04 12:00:00 |
      | EP-ABBR-003 | 2039-03-04 12:00z | 2039-03-04 12:00:00 | 2039-03-04 12:00:00 |
      | EP-ABBR-004 | 2039-03-04T12:00:00Z | 2039-03-04 12:00:00 | 2039-03-04 12:00:00 |
      | EP-ABBR-005 | 2039-03-04 12:00 UT | 2039-03-04 12:00:00 | 2039-03-04 12:00:00 |
      | EP-ABBR-006 | 2039-03-04 12:00 GMT | 2039-03-04 12:00:00 | 2039-03-04 12:00:00 |
      | EP-ABBR-007 | 2039-03-04 12:00 utc | 2039-03-04 12:00:00 | 2039-03-04 12:00:00 |
      | EP-ABBR-012 | 2039-03-04 12:00 EST | 2039-03-04 12:00:00 | 2039-03-04 17:00:00 |
      | EP-ABBR-013 | 2039-03-04 12:00 est | 2039-03-04 12:00:00 | 2039-03-04 17:00:00 |
      | EP-ABBR-015 | 2039-07-04 12:00 EDT | 2039-07-04 12:00:00 | 2039-07-04 16:00:00 |
      | EP-ABBR-016 | 2039-07-04 12:00 EST | 2039-07-04 12:00:00 | 2039-07-04 17:00:00 |
      | EP-ABBR-017 | 2039-03-04 12:00 PST | 2039-03-04 12:00:00 | 2039-03-04 20:00:00 |
      | EP-ABBR-018 | 2039-07-04 12:00 PDT | 2039-07-04 12:00:00 | 2039-07-04 19:00:00 |
      | EP-ABBR-019 | 2039-07-04 12:00 BST | 2039-07-04 12:00:00 | 2039-07-04 11:00:00 |
      | EP-ABBR-020 | 2039-03-04 12:00 IST | 2039-03-04 12:00:00 | 2039-03-04 06:30:00 |
      | EP-ABBR-021 | 2039-03-04 12:00 CST | 2039-03-04 12:00:00 | 2039-03-04 18:00:00 |
      | EP-ABBR-022 | 2039-03-04 12:00 JST | 2039-03-04 12:00:00 | 2039-03-04 03:00:00 |
      | EP-ABBR-023 | 2039-07-04 12:00 AEST | 2039-07-04 12:00:00 | 2039-07-04 02:00:00 |
      | EP-ABBR-024 | 2039-01-04 12:00 AEDT | 2039-01-04 12:00:00 | 2039-01-04 01:00:00 |
      | EP-ABBR-025 | 2039-07-04 12:00 CEST | 2039-07-04 12:00:00 | 2039-07-04 10:00:00 |
      | EP-ABBR-027 | 2039-03-04 12:00 Asia/Kathmandu | 2039-03-04 12:00:00 | 2039-03-04 06:15:00 |
      | EP-ABBR-028 | 2039-03-04 12:00 asia/KATHMANDU | 2039-03-04 12:00:00 | 2039-03-04 06:15:00 |
      | EP-ABBR-029 | 2039-03-04 12:00 America/Argentina/Buenos_Aires | 2039-03-04 12:00:00 | 2039-03-04 15:00:00 |
      | EP-ABBR-030 | 2039-03-04 12:00 America/Port-au-Prince | 2039-03-04 12:00:00 | 2039-03-04 17:00:00 |
      | EP-ABBR-031 | 2039-07-04 12:00 Australia/Lord_Howe | 2039-07-04 12:00:00 | 2039-07-04 01:30:00 |
      | EP-ABBR-032 | 2039-01-04 12:00 Australia/Lord_Howe | 2039-01-04 12:00:00 | 2039-01-04 01:00:00 |
      | EP-ABBR-033 | 2039-03-04 12:00 Pacific/Kiritimati | 2039-03-04 12:00:00 | 2039-03-03 22:00:00 |
      | EP-ABBR-034 | 2039-03-04 12:00 US/Eastern | 2039-03-04 12:00:00 | 2039-03-04 17:00:00 |
      | EP-ABBR-038 | 2039-03-04 12:00 in Europe/Paris | 2039-03-04 12:00:00 | 2039-03-04 11:00:00 |
      | EP-ABBR-042 | 12:00 EST 2039-03-04 | 2039-03-04 12:00:00 | 2039-03-04 17:00:00 |
      | EP-ABBR-043 | EST 2039-03-04 12:00 | 2039-03-04 12:00:00 | 2039-03-04 17:00:00 |
      | EP-ABBR-044 | 2039-03-04 EST | 2039-03-04 00:00:00 | 2039-03-04 05:00:00 |
      | EP-ABBR-045 | 2039-03-04 +05:30 | 2039-03-04 00:00:00 | 2039-03-03 18:30:00 |
      | EP-ABBR-046 | March 4 2039 Asia/Tokyo | 2039-03-04 00:00:00 | 2039-03-03 15:00:00 |
      | EP-ABBR-047 | March 4 2039 12:00 PM PST | 2039-03-04 12:00:00 | 2039-03-04 20:00:00 |
      | EP-ABBR-048 | March 4 2039 12PM PST | 2039-03-04 12:00:00 | 2039-03-04 20:00:00 |

  @observed-compatibility
  Scenario Outline: EP-ABBR Names and abbreviations of zones behind a time - readings that differ from plain expectation, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>", which is "<universal>" in universal time

    Examples:
      | case | text | result | universal | note |
      | EP-ABBR-008 | 2039-03-04 12:00 A | 2039-03-04 12:00:00 | 2039-03-04 13:00:00 | letter zones have the reversed signs of RFC 822 |
      | EP-ABBR-010 | 2039-03-04 12:00 M | 2039-03-04 12:00:00 | 2039-03-05 00:00:00 | letter zones have the reversed signs of RFC 822 |
      | EP-ABBR-011 | 2039-03-04 12:00 Y | 2039-03-04 12:00:00 | 2039-03-04 00:00:00 | letter zones have the reversed signs of RFC 822 |

  Scenario Outline: EP-ABBR Names and abbreviations of zones behind a time (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-ABBR-009 | 2039-03-04 12:00 J |
      | EP-ABBR-014 | 2039-03-04 12:00 EDT |
      | EP-ABBR-026 | 2039-03-04 12:00 MEZ |
      | EP-ABBR-035 | 2039-03-04 12:00 Paris |
      | EP-ABBR-036 | 2039-03-04 12:00 Europe / Paris |
      | EP-ABBR-037 | 2039-03-04 12:00 Europe/ |
      | EP-ABBR-039 | 2039-03-04 12:00 (EST) |
      | EP-ABBR-040 | 2039-03-04 12:00 EST EST |
      | EP-ABBR-041 | 2039-03-04 12:00 EST PST |

  Scenario Outline: EP-SHIFT Times beside a clock change of the local zone, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "<zone>"
    When I read the text "<text>"
    Then the result is "<result>", which is "<universal>" in universal time

    Examples:
      | case | zone | text | result | universal |
      | EP-SHIFT-001 | America/New_York | 2039-03-13 01:59:59 | 2039-03-13 01:59:59 | 2039-03-13 06:59:59 |
      | EP-SHIFT-004 | America/New_York | 2039-03-13 03:00:00 | 2039-03-13 03:00:00 | 2039-03-13 07:00:00 |
      | EP-SHIFT-006 | America/New_York | 2039-11-06 00:59:59 | 2039-11-06 00:59:59 | 2039-11-06 04:59:59 |
      | EP-SHIFT-007 | America/New_York | 2039-11-06 01:00:00 | 2039-11-06 01:00:00 | 2039-11-06 06:00:00 |
      | EP-SHIFT-008 | America/New_York | 2039-11-06 01:59:59 EST | 2039-11-06 01:59:59 | 2039-11-06 06:59:59 |
      | EP-SHIFT-009 | America/New_York | 2039-11-06 01:59:59 EDT | 2039-11-06 01:59:59 | 2039-11-06 05:59:59 |
      | EP-SHIFT-010 | America/New_York | 2039-11-06 02:00:00 | 2039-11-06 02:00:00 | 2039-11-06 07:00:00 |
      | EP-SHIFT-013 | Europe/London | 2039-03-27 02:00:00 | 2039-03-27 02:00:00 | 2039-03-27 01:00:00 |
      | EP-SHIFT-014 | Europe/London | 2039-10-30 01:30:00 GMT | 2039-10-30 01:30:00 | 2039-10-30 01:30:00 |
      | EP-SHIFT-015 | Europe/London | 2039-10-30 01:30:00 BST | 2039-10-30 01:30:00 | 2039-10-30 00:30:00 |
      | EP-SHIFT-017 | Australia/Lord_Howe | 2039-10-02 02:30:00 | 2039-10-02 02:30:00 | 2039-10-01 15:30:00 |
      | EP-SHIFT-018 | Australia/Lord_Howe | 2039-04-03 01:29:59 | 2039-04-03 01:29:59 | 2039-04-02 14:29:59 |
      | EP-SHIFT-019 | Australia/Lord_Howe | 2039-04-03 02:00:00 | 2039-04-03 02:00:00 | 2039-04-02 15:30:00 |
      | EP-SHIFT-021 | Pacific/Apia | 2011-12-29 23:59:59 | 2011-12-29 23:59:59 | 2011-12-30 09:59:59 |
      | EP-SHIFT-022 | Pacific/Apia | 2011-12-31 00:00:00 | 2011-12-31 00:00:00 | 2011-12-30 10:00:00 |
      | EP-SHIFT-026 | America/Sao_Paulo | 2017-10-15 01:00:00 | 2017-10-15 01:00:00 | 2017-10-15 03:00:00 |
      | EP-SHIFT-027 | Asia/Kolkata | 2039-03-04 00:00:00 | 2039-03-04 00:00:00 | 2039-03-03 18:30:00 |
      | EP-SHIFT-032 | Etc/UTC | 0001-01-02 00:00:00 | 0001-01-02 00:00:00 | 0001-01-02 00:00:00 |

  Scenario Outline: EP-SHIFT Times beside a clock change of the local zone (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "<zone>"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | zone | text |
      | EP-SHIFT-002 | America/New_York | 2039-03-13 02:00:00 |
      | EP-SHIFT-003 | America/New_York | 2039-03-13 02:59:59 |
      | EP-SHIFT-005 | America/New_York | March 13 2039 2:30 am |
      | EP-SHIFT-011 | America/New_York | 2039-11-06 02:00:00 EDT |
      | EP-SHIFT-012 | Europe/London | 2039-03-27 01:30:00 |
      | EP-SHIFT-016 | Australia/Lord_Howe | 2039-10-02 02:15:00 |
      | EP-SHIFT-020 | Pacific/Apia | 2011-12-30 12:00:00 |
      | EP-SHIFT-023 | America/Sao_Paulo | 2017-10-15 00:00:00 |
      | EP-SHIFT-024 | America/Sao_Paulo | 2017-10-15 |
      | EP-SHIFT-025 | America/Sao_Paulo | October 15 2017 |
      | EP-SHIFT-031 | Etc/UTC | 0001-01-01 00:00:00 |

  @suspected-bug
  Scenario Outline: EP-SHIFT Times beside a clock change of the local zone - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "<zone>"
    When I read the text "<text>"
    Then the result is "<result>", which is "<universal>" in universal time

    Examples:
      | case | zone | text | result | universal | note |
      | EP-SHIFT-028 | Etc/GMT+12 | 9999-12-31 12:00:00 | 9999-12-31 12:00:00 | 9999-12-31 00:00:00 | the sign of Etc/GMT names is reversed: Etc/GMT+5 lies west of Greenwich (and the range check follows the reversed sign); expected a refusal |
      | EP-SHIFT-029 | Etc/GMT-14 | 0001-01-01 12:00:00 | 0001-01-01 12:00:00 | 0001-01-02 02:00:00 | the sign of Etc/GMT names is reversed: Etc/GMT+5 lies west of Greenwich (and the range check follows the reversed sign); expected a refusal |

  @suspected-bug
  Scenario Outline: EP-SHIFT Times beside a clock change of the local zone - suspected defects (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "<zone>"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | zone | text | note |
      | EP-SHIFT-030 | Etc/UTC | 9999-12-31 23:59:59 | a time inside the documented range of years is refused; expected 9999-12-31 23:59:59 / 9999-12-31 23:59:59 |
