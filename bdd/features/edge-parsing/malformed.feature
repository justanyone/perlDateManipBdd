@edge-parsing @portable @reference-observed
Feature: Malformed, hostile and overlong text
  The expected outcome is a refusal unless the text holds a complete date.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EP-BAD Malformed, hostile and overlong text (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-BAD-001 | {nothing} |
      | EP-BAD-002 | {U+0020} |
      | EP-BAD-003 | {40 x SPACE} |
      | EP-BAD-004 | {U+000A} |
      | EP-BAD-005 | {U+0000} |
      | EP-BAD-006 | 2041-10-17{U+0000} |
      | EP-BAD-007 | Oct{U+0000}17 2041 |
      | EP-BAD-008 | 2041-10-17{U+0000}rm |
      | EP-BAD-009 | 2041-10-17{U+0007} |
      | EP-BAD-010 | 2041-10-17{U+007F} |
      | EP-BAD-011 | {U+FEFF}2041-10-17 |
      | EP-BAD-012 | {U+200E}2041-10-17 |
      | EP-BAD-013 | 2041{U+200B}-10-17 |
      | EP-BAD-014 | 2041-10-17{U+200B} |
      | EP-BAD-015 | 2041{U+00AD}-10-17 |
      | EP-BAD-016 | 2041‐10‐17 |
      | EP-BAD-017 | 2041−10−17 |
      | EP-BAD-018 | 2041—10—17 |
      | EP-BAD-019 | 2041／10／17 |
      | EP-BAD-020 | ２０４１-１０-１７ |
      | EP-BAD-021 | ٢٠٤١-١٠-١٧ |
      | EP-BAD-022 | २०४१-१०-१७ |
      | EP-BAD-023 | 2041年10月17日 |
      | EP-BAD-025 | Ⅹ 17 2041 |
      | EP-BAD-026 | Осt 17 2041 |
      | EP-BAD-027 | Oct 17 ２０41 |
      | EP-BAD-030 | 📅 2041-10-17 |
      | EP-BAD-031 | 2041-10-17 📅 |
      | EP-BAD-032 | 2041-10-17; |
      | EP-BAD-033 | 2041-10-17'-- |
      | EP-BAD-034 | {U+0022}2041-10-17{U+0022} |
      | EP-BAD-035 | '2041-10-17' |
      | EP-BAD-036 | (2041-10-17) |
      | EP-BAD-037 | [2041-10-17] |
      | EP-BAD-038 | {U+003C}2041-10-17{U+003E} |
      | EP-BAD-039 | $(2041-10-17) |
      | EP-BAD-040 | %Y-%m-%d |
      | EP-BAD-041 | 2041-10-17%00 |
      | EP-BAD-042 | .* |
      | EP-BAD-043 | {U+005C}d{U+007B}4{U+007D} |
      | EP-BAD-044 | (?:2041) |
      | EP-BAD-045 | ( |
      | EP-BAD-046 | ) |
      | EP-BAD-047 | [ |
      | EP-BAD-048 | * |
      | EP-BAD-049 | + |
      | EP-BAD-050 | {U+005C} |
      | EP-BAD-051 | - |
      | EP-BAD-052 | -- |
      | EP-BAD-053 | --- |
      | EP-BAD-056 | / |
      | EP-BAD-057 | . |
      | EP-BAD-058 | , |
      | EP-BAD-059 | NaN |
      | EP-BAD-060 | Inf |
      | EP-BAD-061 | 1e9 |
      | EP-BAD-062 | 1E400 |
      | EP-BAD-063 | 0x7F9 |
      | EP-BAD-064 | 0b11 |
      | EP-BAD-070 | undef |
      | EP-BAD-071 | null |
      | EP-BAD-072 | None |
      | EP-BAD-073 | true |
      | EP-BAD-074 | ARRAY(0x55d0) |
      | EP-BAD-075 | 2041-10-17T |
      | EP-BAD-076 | 2041-10- |
      | EP-BAD-077 | 2041- |
      | EP-BAD-078 | 2041-1 |
      | EP-BAD-079 | 2041--17 |
      | EP-BAD-080 | 2041-10-17- |
      | EP-BAD-081 | Octtober |
      | EP-BAD-082 | {200 x 9} |
      | EP-BAD-083 | {20 x 1} |
      | EP-BAD-084 | {14 x 9} |
      | EP-BAD-087 | {20000 x 1} |
      | EP-BAD-088 | {20000 x a} |
      | EP-BAD-089 | {20000 x -} |
      | EP-BAD-091 | {5000 x Oct } |
      | EP-BAD-092 | {5000 x 1:} |
      | EP-BAD-093 | {5000 x 1 day } |
      | EP-BAD-094 | {3000 x é} |
      | EP-BAD-099 | in {400 x 9} days |
      | EP-BAD-100 | in 99999999999999999999 days |
      | EP-BAD-101 | in 9223372036854775807 seconds |
      | EP-BAD-102 | in 9223372036854775808 seconds |
      | EP-BAD-103 | {400 x 9} days ago |
      | EP-BAD-104 | {19 x 9} seconds ago |
      | EP-BAD-105 | 2041-10-17 +{200 x 0} |
      | EP-BAD-106 | 2041-10-17 {500 x A}/{500 x B} |

  @suspected-bug
  Scenario Outline: EP-BAD Malformed, hostile and overlong text - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EP-BAD-024 | Oct 1７ 2041 | 2041-10-01 00:00:00 | a digit of another script is matched, then dropped; expected a refusal |
      | EP-BAD-054 | : | 2040-02-28 10:20:30 | text without any number or word is read as the present moment; expected a refusal |
      | EP-BAD-055 | :: | 2040-02-28 10:20:30 | text without any number or word is read as the present moment; expected a refusal |
      | EP-BAD-065 | -0 | 2040-02-28 10:20:30 | digits without a date meaning become an offset in seconds |
      | EP-BAD-066 | +0 | 2040-02-28 10:20:30 | digits without a date meaning become an offset in seconds |
      | EP-BAD-067 | -1 | 2040-02-28 10:20:29 | digits without a date meaning become an offset in seconds |
      | EP-BAD-085 | {8 x 0} | 2040-02-28 10:20:30 | digits without a date meaning become an offset in seconds; expected a refusal |
      | EP-BAD-086 | {8 x 9} | 2043-04-30 20:07:09 | digits without a date meaning become an offset in seconds; expected a refusal |

  Scenario Outline: EP-BAD Malformed, hostile and overlong text, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-BAD-028 | Oct{U+3000}17{U+3000}2041 | 2041-10-17 00:00:00 |
      | EP-BAD-029 | Oct{U+2009}17{U+2009}2041 | 2041-10-17 00:00:00 |
      | EP-BAD-068 | 0.0 | 2040-02-28 00:00:00 |
      | EP-BAD-069 | 1/2 | 2040-01-02 00:00:00 |
      | EP-BAD-095 | 2041-10-17{20000 x SPACE} | 2041-10-17 00:00:00 |
      | EP-BAD-096 | {20000 x SPACE}2041-10-17 | 2041-10-17 00:00:00 |
      | EP-BAD-098 | 2041-10-17 12:00:00.{20000 x 1} | 2041-10-17 12:00:00 |

  @hang @suspected-bug
  Scenario Outline: EP-BAD Malformed, hostile and overlong text - calls that do not come back (no result), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And at most 10 seconds are allowed for a call
    When I read the text "<text>"
    Then it gives no result

    Examples:
      | case | text | note |
      | EP-BAD-090 | {20000 x SPACE}x | the call does not come back in reasonable time |
      | EP-BAD-097 | Oct{20000 x SPACE}17 2041 | the call does not come back in reasonable time |

  @suspected-bug
  Scenario Outline: EP-UDIG Digits of other scripts beside ASCII digits - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EP-UDIG-001 | 2041-10-1７ | 2041-10-01 00:00:00 | a digit of another script is matched, then dropped; expected a refusal |
      | EP-UDIG-002 | 17 October 204１ | 0204-10-17 00:00:00 | a digit of another script is matched, then dropped; expected a refusal |
      | EP-UDIG-003 | 1７/10/2041 | 2041-01-10 00:00:00 | a digit of another script is matched, then dropped; expected a refusal |
      | EP-UDIG-004 | 1７:05 | 2040-02-28 10:21:35 | a digit of another script is matched, then dropped; expected a refusal |
      | EP-UDIG-005 | 3３ days ago | 2040-02-25 10:20:30 | a digit of another script is matched, then dropped; expected a refusal |
      | EP-UDIG-006 | in １ day | 2040-02-28 10:20:30 | a digit of another script is matched, then dropped; expected a refusal |
      | EP-UDIG-010 | Oct 1१ 2041 | 2041-10-01 00:00:00 | a digit of another script is matched, then dropped; expected a refusal |
      | EP-UDIG-011 | ٣ days ago | 2040-02-28 10:20:30 | a digit of another script is matched, then dropped; expected a refusal |

  Scenario Outline: EP-UDIG Digits of other scripts beside ASCII digits (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-UDIG-007 | 2041-10-17 1７:05 |
      | EP-UDIG-008 | 12:3４ pm |

  Scenario Outline: EP-UDIG Digits of other scripts beside ASCII digits, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-UDIG-009 | Oct{200 x SPACE}17 2041 | 2041-10-17 00:00:00 |
