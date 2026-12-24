@edge-format @portable @reference-observed
Feature: Zone and counted-second fields
  Unusual offsets, clock changes and zones named in the text.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EF-ZONE Zone and counted-second fields in unusual zones, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "<zone>"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | zone | date | pattern | written |
      | EF-ZONE-001 | America/St_Johns | 2041-01-15 12:00:00 | %z %Z | -0330 NST |
      | EF-ZONE-002 | America/St_Johns | 2041-01-15 12:00:00 | %N | -03:30:00 |
      | EF-ZONE-003 | America/St_Johns | 2041-01-15 12:00:00 | %s %o | 2241876600 2241864000 |
      | EF-ZONE-004 | America/St_Johns | 2041-07-15 12:00:00 | %z %Z | -0230 NDT |
      | EF-ZONE-005 | America/St_Johns | 2041-07-15 12:00:00 | %N | -02:30:00 |
      | EF-ZONE-006 | America/St_Johns | 2041-07-15 12:00:00 | %s %o | 2257511400 2257498800 |
      | EF-ZONE-007 | Asia/Kathmandu | 2041-07-15 12:00:00 | %z %Z | +0545 +0545 |
      | EF-ZONE-008 | Asia/Kathmandu | 2041-07-15 12:00:00 | %N | +05:45:00 |
      | EF-ZONE-009 | Asia/Kathmandu | 2041-07-15 12:00:00 | %s %o | 2257481700 2257501500 |
      | EF-ZONE-010 | Pacific/Kiritimati | 2041-07-15 00:00:00 | %z %Z | +1400 +14 |
      | EF-ZONE-011 | Pacific/Kiritimati | 2041-07-15 00:00:00 | %N | +14:00:00 |
      | EF-ZONE-012 | Pacific/Kiritimati | 2041-07-15 00:00:00 | %s %o | 2257408800 2257370400 |
      | EF-ZONE-013 | Pacific/Pago_Pago | 2041-07-15 23:59:59 | %z %Z | -1100 SST |
      | EF-ZONE-014 | Pacific/Pago_Pago | 2041-07-15 23:59:59 | %N | -11:00:00 |
      | EF-ZONE-015 | Pacific/Pago_Pago | 2041-07-15 23:59:59 | %s %o | 2257585199 2257545599 |
      | EF-ZONE-016 | Pacific/Chatham | 2041-07-15 12:00:00 | %z %Z | +1245 +1245 |
      | EF-ZONE-017 | Pacific/Chatham | 2041-07-15 12:00:00 | %N | +12:45:00 |
      | EF-ZONE-018 | Pacific/Chatham | 2041-07-15 12:00:00 | %s %o | 2257456500 2257502400 |
      | EF-ZONE-019 | Pacific/Chatham | 2041-01-15 12:00:00 | %z %Z | +1345 +1345 |
      | EF-ZONE-020 | Pacific/Chatham | 2041-01-15 12:00:00 | %N | +13:45:00 |
      | EF-ZONE-021 | Pacific/Chatham | 2041-01-15 12:00:00 | %s %o | 2241814500 2241860400 |
      | EF-ZONE-022 | Europe/Dublin | 2041-07-15 12:00:00 | %z %Z | +0100 IST |
      | EF-ZONE-023 | Europe/Dublin | 2041-07-15 12:00:00 | %N | +01:00:00 |
      | EF-ZONE-024 | Europe/Dublin | 2041-07-15 12:00:00 | %s %o | 2257498800 2257502400 |
      | EF-ZONE-025 | Africa/Casablanca | 2019-07-15 12:00:00 | %z %Z | +0100 +01 |
      | EF-ZONE-026 | Africa/Casablanca | 2019-07-15 12:00:00 | %N | +01:00:00 |
      | EF-ZONE-027 | Africa/Casablanca | 2019-07-15 12:00:00 | %s %o | 1563188400 1563188400 |
      | EF-ZONE-034 | Asia/Kolkata | 2041-07-15 00:00:00 | %z %Z | +0530 IST |
      | EF-ZONE-035 | Asia/Kolkata | 2041-07-15 00:00:00 | %N | +05:30:00 |
      | EF-ZONE-036 | Asia/Kolkata | 2041-07-15 00:00:00 | %s %o | 2257439400 2257459200 |
      | EF-ZONE-037 | America/New_York | 2041-03-10 01:59:59 | %z %Z | -0500 EST |
      | EF-ZONE-038 | America/New_York | 2041-03-10 01:59:59 | %N | -05:00:00 |
      | EF-ZONE-039 | America/New_York | 2041-03-10 01:59:59 | %s %o | 2246511599 2246493599 |
      | EF-ZONE-040 | America/New_York | 2041-03-10 03:00:00 | %z %Z | -0400 EDT |
      | EF-ZONE-041 | America/New_York | 2041-03-10 03:00:00 | %N | -04:00:00 |
      | EF-ZONE-042 | America/New_York | 2041-03-10 03:00:00 | %s %o | 2246511600 2246493600 |

  @suspected-bug
  Scenario Outline: EF-ZONE Zone and counted-second fields in unusual zones - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "<zone>"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | zone | date | pattern | written | note |
      | EF-ZONE-028 | Etc/GMT+12 | 2041-07-15 12:00:00 | %z %Z | +1200 GMT+12 | the sign of Etc/GMT names is reversed; expected -1200 -12 |
      | EF-ZONE-029 | Etc/GMT+12 | 2041-07-15 12:00:00 | %N | +12:00:00 | the sign of Etc/GMT names is reversed; expected -12:00:00 |
      | EF-ZONE-030 | Etc/GMT+12 | 2041-07-15 12:00:00 | %s %o | 2257459200 2257502400 | the sign of Etc/GMT names is reversed; expected 2257545600 2257502400 |
      | EF-ZONE-031 | Etc/GMT-14 | 2041-07-15 12:00:00 | %z %Z | -1400 GMT-14 | the sign of Etc/GMT names is reversed; expected +1400 +14 |
      | EF-ZONE-032 | Etc/GMT-14 | 2041-07-15 12:00:00 | %N | -14:00:00 | the sign of Etc/GMT names is reversed; expected +14:00:00 |
      | EF-ZONE-033 | Etc/GMT-14 | 2041-07-15 12:00:00 | %s %o | 2257552800 2257502400 | the sign of Etc/GMT names is reversed; expected 2257452000 2257502400 |

  Scenario Outline: EF-TEXTZONE Zone fields of a date whose text names another zone, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EF-TEXTZONE-001 | 2041-07-15 12:00:00 EST | %z %Z %s | -0500 EST 2257520400 |
      | EF-TEXTZONE-002 | 2041-07-15 12:00:00 Asia/Tokyo | %z %Z %s | +0900 JST 2257470000 |
      | EF-TEXTZONE-005 | 2041-07-15 12:00:00 PDT | %z %Z %s | -0700 PDT 2257527600 |

  @observed-compatibility
  Scenario Outline: EF-TEXTZONE Zone fields of a date whose text names another zone - readings that differ from plain expectation, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written | note |
      | EF-TEXTZONE-003 | 2041-07-15 12:00:00 +05:30 | %z %Z %s | +0530 +0530 2257482600 | the zone text is written back as it was typed |
      | EF-TEXTZONE-004 | 2041-07-15 12:00:00 Z | %z %Z %s | +0000 Z 2257502400 | the zone text is written back as it was typed |
