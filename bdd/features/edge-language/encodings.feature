@edge-language @portable @reference-observed
Feature: Text in encodings other than UTF-8
  Cells hold raw bytes in hexadecimal. The setting is given after the language.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EL-ENC-NAMED Bytes read under the encoding that was named, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "<language>"
    And the setting "Encoding" is "<encoding>"
    And the setting "DateFormat" is "non-US"
    When I read the bytes "<bytes>"
    Then the result is "<result>"

    Examples:
      | case | language | encoding | bytes | result |
      | EL-ENC-NAMED-001 | Catalan | utf-8 | 37 20 6D 61 72 C3 A7 20 32 30 34 31 | 2041-03-07 00:00:00 |
      | EL-ENC-NAMED-002 | Catalan | iso-8859-1 | 37 20 6D 61 72 E7 20 32 30 34 31 | 2041-03-07 00:00:00 |
      | EL-ENC-NAMED-003 | Catalan | iso-8859-15 | 37 20 6D 61 72 E7 20 32 30 34 31 | 2041-03-07 00:00:00 |
      | EL-ENC-NAMED-004 | Catalan | cp1252 | 37 20 6D 61 72 E7 20 32 30 34 31 | 2041-03-07 00:00:00 |
      | EL-ENC-NAMED-009 | Finnish | utf-8 | 74 C3 A4 6E C3 A4 C3 A4 6E | 2041-10-17 00:00:00 |
      | EL-ENC-NAMED-010 | Finnish | iso-8859-1 | 74 E4 6E E4 E4 6E | 2041-10-17 00:00:00 |
      | EL-ENC-NAMED-011 | Finnish | iso-8859-15 | 74 E4 6E E4 E4 6E | 2041-10-17 00:00:00 |
      | EL-ENC-NAMED-012 | French | utf-8 | 33 31 20 61 6F C3 BB 74 20 32 30 34 31 | 2041-08-31 00:00:00 |
      | EL-ENC-NAMED-013 | French | iso-8859-1 | 33 31 20 61 6F FB 74 20 32 30 34 31 | 2041-08-31 00:00:00 |
      | EL-ENC-NAMED-014 | French | iso-8859-15 | 33 31 20 61 6F FB 74 20 32 30 34 31 | 2041-08-31 00:00:00 |
      | EL-ENC-NAMED-015 | French | cp1252 | 33 31 20 61 6F FB 74 20 32 30 34 31 | 2041-08-31 00:00:00 |
      | EL-ENC-NAMED-016 | French | cp850 | 33 31 20 61 6F 96 74 20 32 30 34 31 | 2041-08-31 00:00:00 |
      | EL-ENC-NAMED-017 | French | utf-8 | 32 35 20 64 C3 A9 63 65 6D 62 72 65 20 32 30 34 31 | 2041-12-25 00:00:00 |
      | EL-ENC-NAMED-018 | French | iso-8859-1 | 32 35 20 64 E9 63 65 6D 62 72 65 20 32 30 34 31 | 2041-12-25 00:00:00 |
      | EL-ENC-NAMED-019 | French | cp1252 | 32 35 20 64 E9 63 65 6D 62 72 65 20 32 30 34 31 | 2041-12-25 00:00:00 |
      | EL-ENC-NAMED-020 | German | utf-8 | 31 35 20 4D C3 A4 72 7A 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-NAMED-021 | German | iso-8859-1 | 31 35 20 4D E4 72 7A 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-NAMED-022 | German | iso-8859-15 | 31 35 20 4D E4 72 7A 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-NAMED-023 | German | cp1252 | 31 35 20 4D E4 72 7A 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-NAMED-024 | German | cp850 | 31 35 20 4D 84 72 7A 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-NAMED-025 | German | utf-8 | C3 BC 62 65 72 6D 6F 72 67 65 6E | 2041-10-19 00:00:00 |
      | EL-ENC-NAMED-026 | German | iso-8859-1 | FC 62 65 72 6D 6F 72 67 65 6E | 2041-10-19 00:00:00 |
      | EL-ENC-NAMED-027 | German | cp1252 | FC 62 65 72 6D 6F 72 67 65 6E | 2041-10-19 00:00:00 |
      | EL-ENC-NAMED-028 | Italian | utf-8 | 6C 75 6E 65 64 C3 AC 20 31 34 20 6F 74 74 6F 62 72 65 20 32 30 34 31 | 2041-10-14 00:00:00 |
      | EL-ENC-NAMED-029 | Italian | iso-8859-1 | 6C 75 6E 65 64 EC 20 31 34 20 6F 74 74 6F 62 72 65 20 32 30 34 31 | 2041-10-14 00:00:00 |
      | EL-ENC-NAMED-030 | Italian | cp1252 | 6C 75 6E 65 64 EC 20 31 34 20 6F 74 74 6F 62 72 65 20 32 30 34 31 | 2041-10-14 00:00:00 |
      | EL-ENC-NAMED-031 | Norwegian | utf-8 | 6C C3 B8 72 64 61 67 20 31 39 20 6F 6B 74 6F 62 65 72 20 32 30 34 31 | 2041-10-19 00:00:00 |
      | EL-ENC-NAMED-032 | Norwegian | iso-8859-1 | 6C F8 72 64 61 67 20 31 39 20 6F 6B 74 6F 62 65 72 20 32 30 34 31 | 2041-10-19 00:00:00 |
      | EL-ENC-NAMED-033 | Norwegian | cp1252 | 6C F8 72 64 61 67 20 31 39 20 6F 6B 74 6F 62 65 72 20 32 30 34 31 | 2041-10-19 00:00:00 |
      | EL-ENC-NAMED-034 | Polish | utf-8 | 31 35 20 77 72 7A 65 C5 9B 6E 69 61 20 32 30 34 31 | 2041-09-15 00:00:00 |
      | EL-ENC-NAMED-035 | Polish | iso-8859-2 | 31 35 20 77 72 7A 65 B6 6E 69 61 20 32 30 34 31 | 2041-09-15 00:00:00 |
      | EL-ENC-NAMED-036 | Polish | cp1250 | 31 35 20 77 72 7A 65 9C 6E 69 61 20 32 30 34 31 | 2041-09-15 00:00:00 |
      | EL-ENC-NAMED-037 | Polish | iso-8859-16 | 31 35 20 77 72 7A 65 F7 6E 69 61 20 32 30 34 31 | 2041-09-15 00:00:00 |
      | EL-ENC-NAMED-038 | Polish | utf-8 | C5 9B 72 6F 64 61 20 31 36 20 70 61 C5 BA 64 7A 69 65 72 6E 69 6B 61 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-NAMED-039 | Polish | iso-8859-2 | B6 72 6F 64 61 20 31 36 20 70 61 BC 64 7A 69 65 72 6E 69 6B 61 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-NAMED-040 | Polish | cp1250 | 9C 72 6F 64 61 20 31 36 20 70 61 9F 64 7A 69 65 72 6E 69 6B 61 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-NAMED-041 | Portuguese | utf-8 | 61 6D 61 6E 68 C3 A3 | 2041-10-18 00:00:00 |
      | EL-ENC-NAMED-042 | Portuguese | iso-8859-1 | 61 6D 61 6E 68 E3 | 2041-10-18 00:00:00 |
      | EL-ENC-NAMED-043 | Portuguese | cp1252 | 61 6D 61 6E 68 E3 | 2041-10-18 00:00:00 |
      | EL-ENC-NAMED-044 | Portuguese | utf-8 | 31 35 20 6D 61 72 C3 A7 6F 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-NAMED-045 | Portuguese | iso-8859-1 | 31 35 20 6D 61 72 E7 6F 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-NAMED-046 | Portuguese | cp1252 | 31 35 20 6D 61 72 E7 6F 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-NAMED-047 | Romanian | utf-8 | 73 C3 A2 6D 62 C4 83 74 C4 83 20 31 39 20 6F 63 74 6F 6D 62 72 69 65 20 32 30 34 31 | 2041-10-19 00:00:00 |
      | EL-ENC-NAMED-048 | Romanian | iso-8859-16 | 73 E2 6D 62 E3 74 E3 20 31 39 20 6F 63 74 6F 6D 62 72 69 65 20 32 30 34 31 | 2041-10-19 00:00:00 |
      | EL-ENC-NAMED-049 | Romanian | iso-8859-2 | 73 E2 6D 62 E3 74 E3 20 31 39 20 6F 63 74 6F 6D 62 72 69 65 20 32 30 34 31 | 2041-10-19 00:00:00 |
      | EL-ENC-NAMED-050 | Romanian | cp1250 | 73 E2 6D 62 E3 74 E3 20 31 39 20 6F 63 74 6F 6D 62 72 69 65 20 32 30 34 31 | 2041-10-19 00:00:00 |
      | EL-ENC-NAMED-051 | Russian | utf-8 | 31 35 20 D0 BC D0 B0 D1 80 D1 82 D0 B0 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-NAMED-052 | Russian | iso-8859-5 | 31 35 20 DC D0 E0 E2 D0 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-NAMED-053 | Russian | koi8-r | 31 35 20 CD C1 D2 D4 C1 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-NAMED-054 | Russian | cp1251 | 31 35 20 EC E0 F0 F2 E0 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-NAMED-055 | Russian | cp866 | 31 35 20 AC A0 E0 E2 A0 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-NAMED-056 | Russian | utf-8 | D0 B7 D0 B0 D0 B2 D1 82 D1 80 D0 B0 | 2041-10-18 00:00:00 |
      | EL-ENC-NAMED-057 | Russian | iso-8859-5 | D7 D0 D2 E2 E0 D0 | 2041-10-18 00:00:00 |
      | EL-ENC-NAMED-058 | Russian | koi8-r | DA C1 D7 D4 D2 C1 | 2041-10-18 00:00:00 |
      | EL-ENC-NAMED-059 | Russian | cp1251 | E7 E0 E2 F2 F0 E0 | 2041-10-18 00:00:00 |
      | EL-ENC-NAMED-060 | Russian | cp866 | A7 A0 A2 E2 E0 A0 | 2041-10-18 00:00:00 |
      | EL-ENC-NAMED-061 | Russian | utf-8 | D1 81 D1 80 D0 B5 D0 B4 D0 B0 2C 20 31 36 20 D0 BE D0 BA D1 82 D1 8F D0 B1 D1 80 D1 8F 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-NAMED-062 | Russian | iso-8859-5 | E1 E0 D5 D4 D0 2C 20 31 36 20 DE DA E2 EF D1 E0 EF 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-NAMED-063 | Russian | koi8-r | D3 D2 C5 C4 C1 2C 20 31 36 20 CF CB D4 D1 C2 D2 D1 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-NAMED-064 | Russian | cp1251 | F1 F0 E5 E4 E0 2C 20 31 36 20 EE EA F2 FF E1 F0 FF 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-NAMED-065 | Spanish | utf-8 | 6D 61 C3 B1 61 6E 61 | 2041-10-18 00:00:00 |
      | EL-ENC-NAMED-066 | Spanish | iso-8859-1 | 6D 61 F1 61 6E 61 | 2041-10-18 00:00:00 |
      | EL-ENC-NAMED-067 | Spanish | cp1252 | 6D 61 F1 61 6E 61 | 2041-10-18 00:00:00 |
      | EL-ENC-NAMED-068 | Spanish | iso-8859-15 | 6D 61 F1 61 6E 61 | 2041-10-18 00:00:00 |
      | EL-ENC-NAMED-069 | Spanish | utf-8 | 6D 69 C3 A9 72 63 6F 6C 65 73 20 31 36 20 6F 63 74 75 62 72 65 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-NAMED-070 | Spanish | iso-8859-1 | 6D 69 E9 72 63 6F 6C 65 73 20 31 36 20 6F 63 74 75 62 72 65 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-NAMED-071 | Spanish | cp1252 | 6D 69 E9 72 63 6F 6C 65 73 20 31 36 20 6F 63 74 75 62 72 65 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-NAMED-072 | Swedish | utf-8 | 6C C3 B6 72 64 61 67 20 31 39 20 6F 6B 74 6F 62 65 72 20 32 30 34 31 | 2041-10-19 00:00:00 |
      | EL-ENC-NAMED-073 | Swedish | iso-8859-1 | 6C F6 72 64 61 67 20 31 39 20 6F 6B 74 6F 62 65 72 20 32 30 34 31 | 2041-10-19 00:00:00 |
      | EL-ENC-NAMED-074 | Swedish | iso-8859-15 | 6C F6 72 64 61 67 20 31 39 20 6F 6B 74 6F 62 65 72 20 32 30 34 31 | 2041-10-19 00:00:00 |
      | EL-ENC-NAMED-075 | Turkish | utf-8 | 31 35 20 41 C4 9F 75 73 74 6F 73 20 32 30 34 31 | 2041-08-15 00:00:00 |
      | EL-ENC-NAMED-076 | Turkish | iso-8859-9 | 31 35 20 41 F0 75 73 74 6F 73 20 32 30 34 31 | 2041-08-15 00:00:00 |
      | EL-ENC-NAMED-077 | Turkish | cp1254 | 31 35 20 41 F0 75 73 74 6F 73 20 32 30 34 31 | 2041-08-15 00:00:00 |
      | EL-ENC-NAMED-078 | Turkish | utf-8 | 64 C3 BC 6E | 2041-10-16 00:00:00 |
      | EL-ENC-NAMED-079 | Turkish | iso-8859-9 | 64 FC 6E | 2041-10-16 00:00:00 |
      | EL-ENC-NAMED-080 | Turkish | iso-8859-1 | 64 FC 6E | 2041-10-16 00:00:00 |

  @suspected-bug
  Scenario Outline: EL-ENC-NAMED Bytes read under the encoding that was named - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "<language>"
    And the setting "Encoding" is "<encoding>"
    And the setting "DateFormat" is "non-US"
    When I read the bytes "<bytes>"
    Then the result is "<result>"

    Examples:
      | case | language | encoding | bytes | result | note |
      | EL-ENC-NAMED-005 | Danish | utf-8 | 73 C3 B8 6E 64 61 67 20 32 30 2E 20 6F 6B 74 6F 62 65 72 20 32 30 34 31 | 2041-10-20 20:00:00 | the day number with its period is read as an hour and the year as a day; expected 2041-10-20 00:00:00 |
      | EL-ENC-NAMED-006 | Danish | iso-8859-1 | 73 F8 6E 64 61 67 20 32 30 2E 20 6F 6B 74 6F 62 65 72 20 32 30 34 31 | 2041-10-20 20:00:00 | the day number with its period is read as an hour and the year as a day; expected 2041-10-20 00:00:00 |
      | EL-ENC-NAMED-007 | Danish | cp1252 | 73 F8 6E 64 61 67 20 32 30 2E 20 6F 6B 74 6F 62 65 72 20 32 30 34 31 | 2041-10-20 20:00:00 | the day number with its period is read as an hour and the year as a day; expected 2041-10-20 00:00:00 |
      | EL-ENC-NAMED-008 | Danish | iso-8859-15 | 73 F8 6E 64 61 67 20 32 30 2E 20 6F 6B 74 6F 62 65 72 20 32 30 34 31 | 2041-10-20 20:00:00 | the day number with its period is read as an hour and the year as a day; expected 2041-10-20 00:00:00 |

  Scenario Outline: EL-ENC-AUTO Bytes read with the encodings a language tries by itself, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "<language>"
    And the setting "Encoding" is "<encoding>"
    And the setting "DateFormat" is "non-US"
    When I read the bytes "<bytes>"
    Then the result is "<result>"

    Examples:
      | case | language | encoding | bytes | result |
      | EL-ENC-AUTO-001 | Catalan | {nothing} | 37 20 6D 61 72 C3 A7 20 32 30 34 31 | 2041-03-07 00:00:00 |
      | EL-ENC-AUTO-002 | Catalan | {nothing} | 37 20 6D 61 72 E7 20 32 30 34 31 | 2041-03-07 00:00:00 |
      | EL-ENC-AUTO-005 | Finnish | {nothing} | 74 C3 A4 6E C3 A4 C3 A4 6E | 2041-10-17 00:00:00 |
      | EL-ENC-AUTO-006 | Finnish | {nothing} | 74 E4 6E E4 E4 6E | 2041-10-17 00:00:00 |
      | EL-ENC-AUTO-007 | French | {nothing} | 33 31 20 61 6F C3 BB 74 20 32 30 34 31 | 2041-08-31 00:00:00 |
      | EL-ENC-AUTO-008 | French | {nothing} | 33 31 20 61 6F FB 74 20 32 30 34 31 | 2041-08-31 00:00:00 |
      | EL-ENC-AUTO-010 | French | {nothing} | 32 35 20 64 C3 A9 63 65 6D 62 72 65 20 32 30 34 31 | 2041-12-25 00:00:00 |
      | EL-ENC-AUTO-011 | French | {nothing} | 32 35 20 64 E9 63 65 6D 62 72 65 20 32 30 34 31 | 2041-12-25 00:00:00 |
      | EL-ENC-AUTO-012 | German | {nothing} | 31 35 20 4D C3 A4 72 7A 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-AUTO-013 | German | {nothing} | 31 35 20 4D E4 72 7A 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-AUTO-015 | German | {nothing} | C3 BC 62 65 72 6D 6F 72 67 65 6E | 2041-10-19 00:00:00 |
      | EL-ENC-AUTO-016 | German | {nothing} | FC 62 65 72 6D 6F 72 67 65 6E | 2041-10-19 00:00:00 |
      | EL-ENC-AUTO-017 | Italian | {nothing} | 6C 75 6E 65 64 C3 AC 20 31 34 20 6F 74 74 6F 62 72 65 20 32 30 34 31 | 2041-10-14 00:00:00 |
      | EL-ENC-AUTO-018 | Italian | {nothing} | 6C 75 6E 65 64 EC 20 31 34 20 6F 74 74 6F 62 72 65 20 32 30 34 31 | 2041-10-14 00:00:00 |
      | EL-ENC-AUTO-019 | Norwegian | {nothing} | 6C C3 B8 72 64 61 67 20 31 39 20 6F 6B 74 6F 62 65 72 20 32 30 34 31 | 2041-10-19 00:00:00 |
      | EL-ENC-AUTO-020 | Norwegian | {nothing} | 6C F8 72 64 61 67 20 31 39 20 6F 6B 74 6F 62 65 72 20 32 30 34 31 | 2041-10-19 00:00:00 |
      | EL-ENC-AUTO-021 | Polish | {nothing} | 31 35 20 77 72 7A 65 C5 9B 6E 69 61 20 32 30 34 31 | 2041-09-15 00:00:00 |
      | EL-ENC-AUTO-022 | Polish | {nothing} | 31 35 20 77 72 7A 65 B6 6E 69 61 20 32 30 34 31 | 2041-09-15 00:00:00 |
      | EL-ENC-AUTO-025 | Polish | {nothing} | C5 9B 72 6F 64 61 20 31 36 20 70 61 C5 BA 64 7A 69 65 72 6E 69 6B 61 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-AUTO-026 | Polish | {nothing} | B6 72 6F 64 61 20 31 36 20 70 61 BC 64 7A 69 65 72 6E 69 6B 61 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-AUTO-028 | Portuguese | {nothing} | 61 6D 61 6E 68 C3 A3 | 2041-10-18 00:00:00 |
      | EL-ENC-AUTO-029 | Portuguese | {nothing} | 61 6D 61 6E 68 E3 | 2041-10-18 00:00:00 |
      | EL-ENC-AUTO-030 | Portuguese | {nothing} | 31 35 20 6D 61 72 C3 A7 6F 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-AUTO-031 | Portuguese | {nothing} | 31 35 20 6D 61 72 E7 6F 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-AUTO-032 | Romanian | {nothing} | 73 C3 A2 6D 62 C4 83 74 C4 83 20 31 39 20 6F 63 74 6F 6D 62 72 69 65 20 32 30 34 31 | 2041-10-19 00:00:00 |
      | EL-ENC-AUTO-033 | Romanian | {nothing} | 73 E2 6D 62 E3 74 E3 20 31 39 20 6F 63 74 6F 6D 62 72 69 65 20 32 30 34 31 | 2041-10-19 00:00:00 |
      | EL-ENC-AUTO-034 | Russian | {nothing} | 31 35 20 D0 BC D0 B0 D1 80 D1 82 D0 B0 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-AUTO-035 | Russian | {nothing} | 31 35 20 DC D0 E0 E2 D0 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-AUTO-036 | Russian | {nothing} | 31 35 20 CD C1 D2 D4 C1 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-AUTO-037 | Russian | {nothing} | 31 35 20 EC E0 F0 F2 E0 20 32 30 34 31 | 2041-03-15 00:00:00 |
      | EL-ENC-AUTO-039 | Russian | {nothing} | D0 B7 D0 B0 D0 B2 D1 82 D1 80 D0 B0 | 2041-10-18 00:00:00 |
      | EL-ENC-AUTO-040 | Russian | {nothing} | D7 D0 D2 E2 E0 D0 | 2041-10-18 00:00:00 |
      | EL-ENC-AUTO-041 | Russian | {nothing} | DA C1 D7 D4 D2 C1 | 2041-10-18 00:00:00 |
      | EL-ENC-AUTO-042 | Russian | {nothing} | E7 E0 E2 F2 F0 E0 | 2041-10-18 00:00:00 |
      | EL-ENC-AUTO-044 | Russian | {nothing} | D1 81 D1 80 D0 B5 D0 B4 D0 B0 2C 20 31 36 20 D0 BE D0 BA D1 82 D1 8F D0 B1 D1 80 D1 8F 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-AUTO-045 | Russian | {nothing} | E1 E0 D5 D4 D0 2C 20 31 36 20 DE DA E2 EF D1 E0 EF 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-AUTO-046 | Russian | {nothing} | D3 D2 C5 C4 C1 2C 20 31 36 20 CF CB D4 D1 C2 D2 D1 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-AUTO-047 | Russian | {nothing} | F1 F0 E5 E4 E0 2C 20 31 36 20 EE EA F2 FF E1 F0 FF 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-AUTO-048 | Spanish | {nothing} | 6D 61 C3 B1 61 6E 61 | 2041-10-18 00:00:00 |
      | EL-ENC-AUTO-049 | Spanish | {nothing} | 6D 61 F1 61 6E 61 | 2041-10-18 00:00:00 |
      | EL-ENC-AUTO-050 | Spanish | {nothing} | 6D 69 C3 A9 72 63 6F 6C 65 73 20 31 36 20 6F 63 74 75 62 72 65 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-AUTO-051 | Spanish | {nothing} | 6D 69 E9 72 63 6F 6C 65 73 20 31 36 20 6F 63 74 75 62 72 65 20 32 30 34 31 | 2041-10-16 00:00:00 |
      | EL-ENC-AUTO-052 | Swedish | {nothing} | 6C C3 B6 72 64 61 67 20 31 39 20 6F 6B 74 6F 62 65 72 20 32 30 34 31 | 2041-10-19 00:00:00 |
      | EL-ENC-AUTO-053 | Swedish | {nothing} | 6C F6 72 64 61 67 20 31 39 20 6F 6B 74 6F 62 65 72 20 32 30 34 31 | 2041-10-19 00:00:00 |
      | EL-ENC-AUTO-054 | Turkish | {nothing} | 31 35 20 41 C4 9F 75 73 74 6F 73 20 32 30 34 31 | 2041-08-15 00:00:00 |
      | EL-ENC-AUTO-055 | Turkish | {nothing} | 31 35 20 41 F0 75 73 74 6F 73 20 32 30 34 31 | 2041-08-15 00:00:00 |
      | EL-ENC-AUTO-056 | Turkish | {nothing} | 64 C3 BC 6E | 2041-10-16 00:00:00 |
      | EL-ENC-AUTO-057 | Turkish | {nothing} | 64 FC 6E | 2041-10-16 00:00:00 |

  @suspected-bug
  Scenario Outline: EL-ENC-AUTO Bytes read with the encodings a language tries by itself - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "<language>"
    And the setting "Encoding" is "<encoding>"
    And the setting "DateFormat" is "non-US"
    When I read the bytes "<bytes>"
    Then the result is "<result>"

    Examples:
      | case | language | encoding | bytes | result | note |
      | EL-ENC-AUTO-003 | Danish | {nothing} | 73 C3 B8 6E 64 61 67 20 32 30 2E 20 6F 6B 74 6F 62 65 72 20 32 30 34 31 | 2041-10-20 20:00:00 | the day number with its period is read as an hour and the year as a day; expected 2041-10-20 00:00:00 |
      | EL-ENC-AUTO-004 | Danish | {nothing} | 73 F8 6E 64 61 67 20 32 30 2E 20 6F 6B 74 6F 62 65 72 20 32 30 34 31 | 2041-10-20 20:00:00 | the day number with its period is read as an hour and the year as a day; expected 2041-10-20 00:00:00 |

  @observed-compatibility
  Scenario Outline: EL-ENC-AUTO Bytes read with the encodings a language tries by itself - readings that differ from plain expectation (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "<language>"
    And the setting "Encoding" is "<encoding>"
    And the setting "DateFormat" is "non-US"
    When I read the bytes "<bytes>"
    Then it is refused

    Examples:
      | case | language | encoding | bytes | note |
      | EL-ENC-AUTO-009 | French | {nothing} | 33 31 20 61 6F 96 74 20 32 30 34 31 | that encoding is not among the ones the language tries |
      | EL-ENC-AUTO-014 | German | {nothing} | 31 35 20 4D 84 72 7A 20 32 30 34 31 | that encoding is not among the ones the language tries |
      | EL-ENC-AUTO-023 | Polish | {nothing} | 31 35 20 77 72 7A 65 9C 6E 69 61 20 32 30 34 31 | that encoding is not among the ones the language tries |
      | EL-ENC-AUTO-024 | Polish | {nothing} | 31 35 20 77 72 7A 65 F7 6E 69 61 20 32 30 34 31 | that encoding is not among the ones the language tries |
      | EL-ENC-AUTO-027 | Polish | {nothing} | 9C 72 6F 64 61 20 31 36 20 70 61 9F 64 7A 69 65 72 6E 69 6B 61 20 32 30 34 31 | that encoding is not among the ones the language tries |
      | EL-ENC-AUTO-038 | Russian | {nothing} | 31 35 20 AC A0 E0 E2 A0 20 32 30 34 31 | that encoding is not among the ones the language tries |
      | EL-ENC-AUTO-043 | Russian | {nothing} | A7 A0 A2 E2 E0 A0 | that encoding is not among the ones the language tries |

  Scenario Outline: EL-ENC-ODD Wide, wrong, broken and marked bytes, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "<language>"
    And the setting "Encoding" is "<encoding>"
    And the setting "DateFormat" is "non-US"
    When I read the bytes "<bytes>"
    Then the result is "<result>"

    Examples:
      | case | language | encoding | bytes | result |
      | EL-ENC-ODD-001 | French | utf-16 | FF FE 33 00 31 00 20 00 61 00 6F 00 FB 00 74 00 20 00 32 00 30 00 34 00 31 00 | 2041-08-31 00:00:00 |
      | EL-ENC-ODD-002 | French | utf-16le | 33 00 31 00 20 00 61 00 6F 00 FB 00 74 00 20 00 32 00 30 00 34 00 31 00 | 2041-08-31 00:00:00 |
      | EL-ENC-ODD-003 | French | utf-16be | 00 33 00 31 00 20 00 61 00 6F 00 FB 00 74 00 20 00 32 00 30 00 34 00 31 | 2041-08-31 00:00:00 |
      | EL-ENC-ODD-004 | English | utf-16 | FF FE 31 00 37 00 20 00 4F 00 63 00 74 00 6F 00 62 00 65 00 72 00 20 00 32 00 30 00 34 00 31 00 | 2041-10-17 00:00:00 |
      | EL-ENC-ODD-005 | English | utf-32 | FF FE 00 00 31 00 00 00 37 00 00 00 20 00 00 00 4F 00 00 00 63 00 00 00 74 00 00 00 6F 00 00 00 62 00 00 00 65 00 00 00 72 00 00 00 20 00 00 00 32 00 00 00 30 00 00 00 34 00 00 00 31 00 00 00 | 2041-10-17 00:00:00 |
      | EL-ENC-ODD-006 | English | ascii | 31 37 20 4F 63 74 6F 62 65 72 20 32 30 34 31 | 2041-10-17 00:00:00 |
      | EL-ENC-ODD-020 | English | iso-8859-1 | 31 37 A0 4F 63 74 6F 62 65 72 A0 32 30 34 31 | 2041-10-17 00:00:00 |
      | EL-ENC-ODD-021 | English | {nothing} | 31 37 C2 A0 4F 63 74 6F 62 65 72 C2 A0 32 30 34 31 | 2041-10-17 00:00:00 |
      | EL-ENC-ODD-025 | English | shiftjis | 31 37 20 4F 63 74 6F 62 65 72 20 32 30 34 31 | 2041-10-17 00:00:00 |

  Scenario Outline: EL-ENC-ODD Wide, wrong, broken and marked bytes (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "<language>"
    And the setting "Encoding" is "<encoding>"
    And the setting "DateFormat" is "non-US"
    When I read the bytes "<bytes>"
    Then it is refused

    Examples:
      | case | language | encoding | bytes |
      | EL-ENC-ODD-007 | English | utf-16 | 31 37 20 4F 63 74 6F 62 65 72 20 32 30 34 31 |
      | EL-ENC-ODD-008 | French | iso-8859-1 | 33 31 20 61 6F C3 BB 74 20 32 30 34 31 |
      | EL-ENC-ODD-009 | Russian | cp1251 | 31 35 20 CD C1 D2 D4 C1 20 32 30 34 31 |
      | EL-ENC-ODD-010 | Russian | koi8-r | 31 35 20 EC E0 F0 F2 E0 20 32 30 34 31 |
      | EL-ENC-ODD-011 | French | utf-8 | 33 31 20 61 6F FB 74 20 32 30 34 31 |
      | EL-ENC-ODD-012 | French | utf-8 | 33 31 20 61 6F C3 |
      | EL-ENC-ODD-013 | French | utf-8 | 33 31 20 61 6F C3 74 20 32 30 34 31 |
      | EL-ENC-ODD-014 | French | utf-8 | 33 31 20 61 6F C0 AF 74 20 32 30 34 31 |
      | EL-ENC-ODD-015 | English | utf-8 | EF BB BF 31 37 20 4F 63 74 6F 62 65 72 20 32 30 34 31 |
      | EL-ENC-ODD-016 | English | utf-8 | 31 37 20 4F 63 74 6F 62 65 72 20 32 30 34 31 FF |
      | EL-ENC-ODD-017 | English | utf-8 | 31 37 80 4F 63 74 6F 62 65 72 20 32 30 34 31 |
      | EL-ENC-ODD-018 | English | utf-8 | ED A0 80 20 32 30 34 31 2D 31 30 2D 31 37 |
      | EL-ENC-ODD-019 | English | ascii | 31 37 20 4F 63 74 6F 62 65 72 20 32 30 34 31 E9 |
      | EL-ENC-ODD-022 | English | {nothing} | 31 37 A0 4F 63 74 6F 62 65 72 A0 32 30 34 31 |
      | EL-ENC-ODD-023 | Russian | {nothing} | FF FE FD |

  @suspected-bug
  Scenario Outline: EL-ENC-ODD Wide, wrong, broken and marked bytes - suspected defects (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "<language>"
    And the setting "Encoding" is "<encoding>"
    And the setting "DateFormat" is "non-US"
    When I read the bytes "<bytes>"
    Then it is refused

    Examples:
      | case | language | encoding | bytes | note |
      | EL-ENC-ODD-024 | English | cp037 | F1 F7 40 D6 83 A3 96 82 85 99 40 F2 F0 F4 F1 | the named encoding is accepted but not decoded; expected 2041-10-17 00:00:00 |

  Scenario Outline: EL-ENC-OUT Bytes written under each output encoding, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "<language>"
    And the setting "Encoding" is "<encoding>"
    When I write "<date>" as bytes with the pattern "<pattern>"
    Then the written bytes are "<bytes>"

    Examples:
      | case | language | encoding | date | pattern | bytes |
      | EL-ENC-OUT-001 | French | {nothing} | 2041-08-15 | %B | 616FC3BB74 |
      | EL-ENC-OUT-002 | French | utf-8 | 2041-08-15 | %B | 616FC3BB74 |
      | EL-ENC-OUT-005 | French | iso-8859-1, | 2041-08-15 | %B | 616FC3BB74 |
      | EL-ENC-OUT-008 | French | {nothing} | 2041-02-15 | %B | 66C3A97672696572 |
      | EL-ENC-OUT-009 | French | utf-8 | 2041-02-15 | %B | 66C3A97672696572 |
      | EL-ENC-OUT-012 | French | iso-8859-1, | 2041-02-15 | %B | 66C3A97672696572 |
      | EL-ENC-OUT-015 | German | {nothing} | 2041-03-15 | %B | 4DC3A4727A |
      | EL-ENC-OUT-016 | German | utf-8 | 2041-03-15 | %B | 4DC3A4727A |
      | EL-ENC-OUT-019 | German | iso-8859-1, | 2041-03-15 | %B | 4DC3A4727A |
      | EL-ENC-OUT-022 | Spanish | {nothing} | 2041-10-16 | %A | 4D69C3A972636F6C6573 |
      | EL-ENC-OUT-023 | Spanish | utf-8 | 2041-10-16 | %A | 4D69C3A972636F6C6573 |
      | EL-ENC-OUT-026 | Spanish | iso-8859-1, | 2041-10-16 | %A | 4D69C3A972636F6C6573 |
      | EL-ENC-OUT-029 | Danish | {nothing} | 2041-10-20 | %A | 53C3B86E646167 |
      | EL-ENC-OUT-030 | Danish | utf-8 | 2041-10-20 | %A | 53C3B86E646167 |
      | EL-ENC-OUT-033 | Danish | iso-8859-1, | 2041-10-20 | %A | 53C3B86E646167 |
      | EL-ENC-OUT-036 | Swedish | {nothing} | 2041-10-19 | %A | 4CC3B672646167 |
      | EL-ENC-OUT-037 | Swedish | utf-8 | 2041-10-19 | %A | 4CC3B672646167 |
      | EL-ENC-OUT-040 | Swedish | iso-8859-1, | 2041-10-19 | %A | 4CC3B672646167 |
      | EL-ENC-OUT-043 | English | {nothing} | 2041-10-17 | %A %B | 5468757273646179204F63746F626572 |
      | EL-ENC-OUT-044 | English | utf-8 | 2041-10-17 | %A %B | 5468757273646179204F63746F626572 |
      | EL-ENC-OUT-045 | English | iso-8859-1 | 2041-10-17 | %A %B | 5468757273646179204F63746F626572 |
      | EL-ENC-OUT-046 | English | ,iso-8859-1 | 2041-10-17 | %A %B | 5468757273646179204F63746F626572 |
      | EL-ENC-OUT-047 | English | iso-8859-1, | 2041-10-17 | %A %B | 5468757273646179204F63746F626572 |
      | EL-ENC-OUT-048 | English | utf-8,iso-8859-1 | 2041-10-17 | %A %B | 5468757273646179204F63746F626572 |
      | EL-ENC-OUT-050 | Russian | {nothing} | 2041-03-15 | %B | D0BCD0B0D180D182D0B0 |
      | EL-ENC-OUT-054 | Russian | koi8-r, | 2041-03-15 | %B | D0BCD0B0D180D182D0B0 |
      | EL-ENC-OUT-055 | Polish | {nothing} | 2041-10-16 | %A | C59B726F6461 |

  @suspected-bug
  Scenario Outline: EL-ENC-OUT Bytes written under each output encoding - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "<language>"
    And the setting "Encoding" is "<encoding>"
    When I write "<date>" as bytes with the pattern "<pattern>"
    Then the written bytes are "<bytes>"

    Examples:
      | case | language | encoding | date | pattern | bytes | note |
      | EL-ENC-OUT-003 | French | iso-8859-1 | 2041-08-15 | %B | 616FC3BB74 | the output encoding has no effect, UTF-8 is always written; expected 616FFB74 |
      | EL-ENC-OUT-004 | French | ,iso-8859-1 | 2041-08-15 | %B | 616FC3BB74 | the output encoding has no effect, UTF-8 is always written; expected 616FFB74 |
      | EL-ENC-OUT-006 | French | utf-8,iso-8859-1 | 2041-08-15 | %B | 616FC3BB74 | the output encoding has no effect, UTF-8 is always written; expected 616FFB74 |
      | EL-ENC-OUT-007 | French | ,utf-16le | 2041-08-15 | %B | 616FC3BB74 | the output encoding has no effect, UTF-8 is always written; expected 61006F00FB007400 |
      | EL-ENC-OUT-010 | French | iso-8859-1 | 2041-02-15 | %B | 66C3A97672696572 | the output encoding has no effect, UTF-8 is always written; expected 66E97672696572 |
      | EL-ENC-OUT-011 | French | ,iso-8859-1 | 2041-02-15 | %B | 66C3A97672696572 | the output encoding has no effect, UTF-8 is always written; expected 66E97672696572 |
      | EL-ENC-OUT-013 | French | utf-8,iso-8859-1 | 2041-02-15 | %B | 66C3A97672696572 | the output encoding has no effect, UTF-8 is always written; expected 66E97672696572 |
      | EL-ENC-OUT-014 | French | ,utf-16le | 2041-02-15 | %B | 66C3A97672696572 | the output encoding has no effect, UTF-8 is always written; expected 6600E90076007200690065007200 |
      | EL-ENC-OUT-017 | German | iso-8859-1 | 2041-03-15 | %B | 4DC3A4727A | the output encoding has no effect, UTF-8 is always written; expected 4DE4727A |
      | EL-ENC-OUT-018 | German | ,iso-8859-1 | 2041-03-15 | %B | 4DC3A4727A | the output encoding has no effect, UTF-8 is always written; expected 4DE4727A |
      | EL-ENC-OUT-020 | German | utf-8,iso-8859-1 | 2041-03-15 | %B | 4DC3A4727A | the output encoding has no effect, UTF-8 is always written; expected 4DE4727A |
      | EL-ENC-OUT-021 | German | ,utf-16le | 2041-03-15 | %B | 4DC3A4727A | the output encoding has no effect, UTF-8 is always written; expected 4D00E40072007A00 |
      | EL-ENC-OUT-024 | Spanish | iso-8859-1 | 2041-10-16 | %A | 4D69C3A972636F6C6573 | the output encoding has no effect, UTF-8 is always written; expected 4D69E972636F6C6573 |
      | EL-ENC-OUT-025 | Spanish | ,iso-8859-1 | 2041-10-16 | %A | 4D69C3A972636F6C6573 | the output encoding has no effect, UTF-8 is always written; expected 4D69E972636F6C6573 |
      | EL-ENC-OUT-027 | Spanish | utf-8,iso-8859-1 | 2041-10-16 | %A | 4D69C3A972636F6C6573 | the output encoding has no effect, UTF-8 is always written; expected 4D69E972636F6C6573 |
      | EL-ENC-OUT-028 | Spanish | ,utf-16le | 2041-10-16 | %A | 4D69C3A972636F6C6573 | the output encoding has no effect, UTF-8 is always written; expected 4D006900E900720063006F006C0065007300 |
      | EL-ENC-OUT-031 | Danish | iso-8859-1 | 2041-10-20 | %A | 53C3B86E646167 | the output encoding has no effect, UTF-8 is always written; expected 53F86E646167 |
      | EL-ENC-OUT-032 | Danish | ,iso-8859-1 | 2041-10-20 | %A | 53C3B86E646167 | the output encoding has no effect, UTF-8 is always written; expected 53F86E646167 |
      | EL-ENC-OUT-034 | Danish | utf-8,iso-8859-1 | 2041-10-20 | %A | 53C3B86E646167 | the output encoding has no effect, UTF-8 is always written; expected 53F86E646167 |
      | EL-ENC-OUT-035 | Danish | ,utf-16le | 2041-10-20 | %A | 53C3B86E646167 | the output encoding has no effect, UTF-8 is always written; expected 5300F8006E00640061006700 |
      | EL-ENC-OUT-038 | Swedish | iso-8859-1 | 2041-10-19 | %A | 4CC3B672646167 | the output encoding has no effect, UTF-8 is always written; expected 4CF672646167 |
      | EL-ENC-OUT-039 | Swedish | ,iso-8859-1 | 2041-10-19 | %A | 4CC3B672646167 | the output encoding has no effect, UTF-8 is always written; expected 4CF672646167 |
      | EL-ENC-OUT-041 | Swedish | utf-8,iso-8859-1 | 2041-10-19 | %A | 4CC3B672646167 | the output encoding has no effect, UTF-8 is always written; expected 4CF672646167 |
      | EL-ENC-OUT-042 | Swedish | ,utf-16le | 2041-10-19 | %A | 4CC3B672646167 | the output encoding has no effect, UTF-8 is always written; expected 4C00F6007200640061006700 |
      | EL-ENC-OUT-049 | English | ,utf-16le | 2041-10-17 | %A %B | 5468757273646179204F63746F626572 | the output encoding has no effect, UTF-8 is always written; expected 5400680075007200730064006100790020004F00630074006F00620065007200 |
      | EL-ENC-OUT-051 | Russian | koi8-r | 2041-03-15 | %B | D0BCD0B0D180D182D0B0 | the output encoding has no effect, UTF-8 is always written; expected CDC1D2D4C1 |
      | EL-ENC-OUT-052 | Russian | cp1251 | 2041-03-15 | %B | D0BCD0B0D180D182D0B0 | the output encoding has no effect, UTF-8 is always written; expected ECE0F0F2E0 |
      | EL-ENC-OUT-053 | Russian | ,cp1251 | 2041-03-15 | %B | D0BCD0B0D180D182D0B0 | the output encoding has no effect, UTF-8 is always written; expected ECE0F0F2E0 |
      | EL-ENC-OUT-056 | Polish | iso-8859-2 | 2041-10-16 | %A | C59B726F6461 | the output encoding has no effect, UTF-8 is always written; expected B6726F6461 |
      | EL-ENC-OUT-057 | Polish | ,iso-8859-2 | 2041-10-16 | %A | C59B726F6461 | the output encoding has no effect, UTF-8 is always written; expected B6726F6461 |
