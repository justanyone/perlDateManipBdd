@edge-config @portable @reference-observed
Feature: Settings that act together
  Language with numeric order, and the fixed moment with its zone.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EC-MIX Settings that act together, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "Language" is "<language>"
    And the setting "DateFormat" is "<order>"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | language | order | text | result |
      | EC-MIX-001 | French | US | 3/4/2041 | 2041-03-04 00:00:00 |
      | EC-MIX-002 | French | non-US | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-MIX-003 | German | US | 3.4.2041 | 2041-03-04 00:00:00 |
      | EC-MIX-004 | German | non-US | 3.4.2041 | 2041-04-03 00:00:00 |
      | EC-MIX-005 | Russian | non-US | 31.12.2041 | 2041-12-31 00:00:00 |
      | EC-MIX-007 | Turkish | non-US | 31.12.2041 | 2041-12-31 00:00:00 |
      | EC-MIX-008 | Polish | non-US | 31-12-2041 | 2041-12-31 00:00:00 |
      | EC-MIX-012 | French | non-US | 2041-04-03 | 2041-04-03 00:00:00 |
      | EC-MIX-017 | Dutch | non-US | 5 pm | 2040-02-28 17:00:00 |

  Scenario Outline: EC-MIX Settings that act together (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "Language" is "<language>"
    And the setting "DateFormat" is "<order>"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | language | order | text |
      | EC-MIX-006 | Russian | US | 31.12.2041 |
      | EC-MIX-009 | French | non-US | tomorrow |
      | EC-MIX-010 | French | non-US | 3 March 2041 |
      | EC-MIX-011 | French | non-US | noon |
      | EC-MIX-013 | French | non-US | now |
      | EC-MIX-014 | German | non-US | now |
      | EC-MIX-016 | Dutch | non-US | 1st maart 2041 |

  @observed-compatibility
  Scenario Outline: EC-MIX Settings that act together - readings that differ from plain expectation, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "Language" is "<language>"
    And the setting "DateFormat" is "<order>"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | language | order | text | result | note |
      | EC-MIX-015 | Spanish | non-US | epoch 1 | 1970-01-01 00:00:01 | the counted-seconds word is the same in every language |

  Scenario Outline: EC-CLOCK The fixed moment and zone decide words and missing fields, case <case>
    Given the clock stands at "<clock>" in zone "<zone>"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | clock | zone | text | result |
      | EC-CLOCK-001 | 2041-12-31 23:59:59 | Pacific/Kiritimati | tomorrow | 2042-01-01 00:00:00 |
      | EC-CLOCK-002 | 2041-12-31 23:59:59 | Pacific/Kiritimati | now UTC | 2041-12-31 09:59:59 |
      | EC-CLOCK-003 | 2041-12-31 23:59:59 | America/New_York | now Asia/Tokyo | 2042-01-01 13:59:59 |
      | EC-CLOCK-004 | 2041-12-31 23:59:59 | America/New_York | today Asia/Tokyo | 2041-12-31 00:00:00 |
      | EC-CLOCK-005 | 2041-12-31 23:59:59 | America/New_York | Jan 1 | 2041-01-01 00:00:00 |
      | EC-CLOCK-006 | 2041-12-31 23:59:59 | America/New_York | 5:00 | 2041-12-31 05:00:00 |
      | EC-CLOCK-007 | 2041-12-31 23:59:59 | America/New_York | 5:00 Asia/Tokyo | 2041-12-31 05:00:00 |
      | EC-CLOCK-009 | 2041-03-10 03:00:00 | America/New_York | in 1 day | 2041-03-11 03:00:00 |
      | EC-CLOCK-010 | 2041-11-03 01:30:00 | America/New_York | now UTC | 2041-11-03 06:30:00 |
      | EC-CLOCK-012 | 0001-01-02 00:00:00 | Etc/UTC | tomorrow | 0001-01-03 00:00:00 |
      | EC-CLOCK-013 | 9999-12-30 12:00:00 | Etc/UTC | tomorrow | 9999-12-31 00:00:00 |

  Scenario Outline: EC-CLOCK The fixed moment and zone decide words and missing fields (refused), case <case>
    Given the clock stands at "<clock>" in zone "<zone>"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | clock | zone | text |
      | EC-CLOCK-008 | 2041-03-10 03:00:00 | America/New_York | 2:30 |

  @suspected-bug
  Scenario Outline: EC-CLOCK The fixed moment and zone decide words and missing fields - suspected defects (no result), case <case>
    Given the clock stands at "<clock>" in zone "<zone>"
    When I read the text "<text>"
    Then it gives no result

    Examples:
      | case | clock | zone | text | note |
      | EC-CLOCK-011 | 0001-01-02 00:00:00 | Etc/UTC | yesterday | the call raises instead of reporting a refusal; expected a refusal |
      | EC-CLOCK-014 | 9999-12-31 00:00:00 | Etc/UTC | tomorrow | the call raises instead of reporting a refusal; expected a refusal |
      | EC-CLOCK-015 | 9999-12-30 12:00:00 | Etc/UTC | next year | the call raises instead of reporting a refusal; expected a refusal |
