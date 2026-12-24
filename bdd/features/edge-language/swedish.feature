@edge-language @portable @reference-observed
Feature: Swedish text a native speaker would write
  The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.
  The wording comes from general knowledge of the language, not from the library.
  Scenarios tagged wording-not-understood keep the refusal of usual wording.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EL-SV-DATE Swedish dates: every month, short names, accents and impossible days, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-SV-DATE-001 | 31 januari 2041 | 2041-01-31 00:00:00 |
      | EL-SV-DATE-002 | 31 jan 2041 | 2041-01-31 00:00:00 |
      | EL-SV-DATE-004 | 28 feb 2041 | 2041-02-28 00:00:00 |
      | EL-SV-DATE-005 | 28 FEBRUARI 2041 | 2041-02-28 00:00:00 |
      | EL-SV-DATE-006 | 31 mars 2041 | 2041-03-31 00:00:00 |
      | EL-SV-DATE-007 | 31 mar 2041 | 2041-03-31 00:00:00 |
      | EL-SV-DATE-009 | 30 apr 2041 | 2041-04-30 00:00:00 |
      | EL-SV-DATE-010 | 31 maj 2041 | 2041-05-31 00:00:00 |
      | EL-SV-DATE-012 | 30 jun 2041 | 2041-06-30 00:00:00 |
      | EL-SV-DATE-013 | 31 juli 2041 | 2041-07-31 00:00:00 |
      | EL-SV-DATE-014 | 31 jul 2041 | 2041-07-31 00:00:00 |
      | EL-SV-DATE-016 | 31 aug 2041 | 2041-08-31 00:00:00 |
      | EL-SV-DATE-017 | 30 september 2041 | 2041-09-30 00:00:00 |
      | EL-SV-DATE-018 | 30 sep 2041 | 2041-09-30 00:00:00 |
      | EL-SV-DATE-020 | 31 okt 2041 | 2041-10-31 00:00:00 |
      | EL-SV-DATE-021 | 31 OKTOBER 2041 | 2041-10-31 00:00:00 |
      | EL-SV-DATE-022 | 30 november 2041 | 2041-11-30 00:00:00 |
      | EL-SV-DATE-023 | 30 nov 2041 | 2041-11-30 00:00:00 |
      | EL-SV-DATE-025 | 31 dec 2041 | 2041-12-31 00:00:00 |
      | EL-SV-DATE-029 | 1:a oktober 2041 | 2041-10-01 00:00:00 |
      | EL-SV-DATE-030 | 2:a oktober 2041 | 2041-10-02 00:00:00 |
      | EL-SV-DATE-031 | 3:e oktober 2041 | 2041-10-03 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-SV-DATE Swedish dates: every month, short names, accents and impossible days - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-SV-DATE-003 | den 28 februari 2041 |
      | EL-SV-DATE-008 | den 30 april 2041 |
      | EL-SV-DATE-011 | den 30 juni 2041 |
      | EL-SV-DATE-015 | den 31 augusti 2041 |
      | EL-SV-DATE-019 | den 31 oktober 2041 |
      | EL-SV-DATE-024 | den 31 december 2041 |

  Scenario Outline: EL-SV-DATE Swedish dates: every month, short names, accents and impossible days (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-SV-DATE-026 | 29 februari 2041 |
      | EL-SV-DATE-027 | 31 april 2041 |
      | EL-SV-DATE-028 | 32 oktober 2041 |

  Scenario Outline: EL-SV-DAY Swedish weekdays: agreement with the date, short names and counted weekdays, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-SV-DAY-001 | måndag 14 oktober 2041 | 2041-10-14 00:00:00 |
      | EL-SV-DAY-002 | mån 14 oktober 2041 | 2041-10-14 00:00:00 |
      | EL-SV-DAY-003 | måndag | 2041-10-14 00:00:00 |
      | EL-SV-DAY-004 | mandag 14 oktober 2041 | 2041-10-14 00:00:00 |
      | EL-SV-DAY-006 | tis 15 oktober 2041 | 2041-10-15 00:00:00 |
      | EL-SV-DAY-007 | tisdag | 2041-10-15 00:00:00 |
      | EL-SV-DAY-008 | onsdag 16 oktober 2041 | 2041-10-16 00:00:00 |
      | EL-SV-DAY-009 | ons 16 oktober 2041 | 2041-10-16 00:00:00 |
      | EL-SV-DAY-011 | onsdag | 2041-10-16 00:00:00 |
      | EL-SV-DAY-013 | tor 17 oktober 2041 | 2041-10-17 00:00:00 |
      | EL-SV-DAY-014 | torsdag | 2041-10-17 00:00:00 |
      | EL-SV-DAY-015 | fredag 18 oktober 2041 | 2041-10-18 00:00:00 |
      | EL-SV-DAY-016 | fre 18 oktober 2041 | 2041-10-18 00:00:00 |
      | EL-SV-DAY-017 | fredag | 2041-10-18 00:00:00 |
      | EL-SV-DAY-019 | lör 19 oktober 2041 | 2041-10-19 00:00:00 |
      | EL-SV-DAY-020 | lördag | 2041-10-19 00:00:00 |
      | EL-SV-DAY-021 | lordag 19 oktober 2041 | 2041-10-19 00:00:00 |
      | EL-SV-DAY-022 | söndag 20 oktober 2041 | 2041-10-20 00:00:00 |
      | EL-SV-DAY-023 | sön 20 oktober 2041 | 2041-10-20 00:00:00 |
      | EL-SV-DAY-025 | söndag | 2041-10-20 00:00:00 |
      | EL-SV-DAY-026 | sondag 20 oktober 2041 | 2041-10-20 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-SV-DAY Swedish weekdays: agreement with the date, short names and counted weekdays - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-SV-DAY-005 | tisdag den 15 oktober 2041 |
      | EL-SV-DAY-012 | torsdag den 17 oktober 2041 |
      | EL-SV-DAY-018 | lördag den 19 oktober 2041 |
      | EL-SV-DAY-027 | första måndagen i oktober 2041 |
      | EL-SV-DAY-028 | första måndag i oktober 2041 |
      | EL-SV-DAY-029 | sista måndagen i oktober 2041 |

  Scenario Outline: EL-SV-DAY Swedish weekdays: agreement with the date, short names and counted weekdays (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-SV-DAY-010 | lördag 16 oktober 2041 |
      | EL-SV-DAY-024 | onsdag 20 oktober 2041 |

  Scenario Outline: EL-SV-REL Swedish relative days, offsets, next and last, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-SV-REL-001 | i dag | 2041-10-17 00:00:00 |
      | EL-SV-REL-002 | idag | 2041-10-17 00:00:00 |
      | EL-SV-REL-003 | I dag | 2041-10-17 00:00:00 |
      | EL-SV-REL-004 | I DAG | 2041-10-17 00:00:00 |
      | EL-SV-REL-005 | i morgon | 2041-10-18 00:00:00 |
      | EL-SV-REL-006 | imorgon | 2041-10-18 00:00:00 |
      | EL-SV-REL-007 | I morgon | 2041-10-18 00:00:00 |
      | EL-SV-REL-008 | I MORGON | 2041-10-18 00:00:00 |
      | EL-SV-REL-009 | i går | 2041-10-16 00:00:00 |
      | EL-SV-REL-010 | igår | 2041-10-16 00:00:00 |
      | EL-SV-REL-011 | I går | 2041-10-16 00:00:00 |
      | EL-SV-REL-012 | I GÅR | 2041-10-16 00:00:00 |
      | EL-SV-REL-013 | i gar | 2041-10-16 00:00:00 |
      | EL-SV-REL-018 | nu | 2041-10-17 09:00:00 |
      | EL-SV-REL-019 | om 3 dagar | 2041-10-20 09:00:00 |
      | EL-SV-REL-020 | om tre dagar | 2041-10-20 09:00:00 |
      | EL-SV-REL-022 | 3 dagar sedan | 2041-10-14 09:00:00 |
      | EL-SV-REL-023 | om 2 veckor | 2041-10-31 09:00:00 |
      | EL-SV-REL-025 | 5 timmar sedan | 2041-10-17 04:00:00 |
      | EL-SV-REL-026 | om 5 timmar | 2041-10-17 14:00:00 |
      | EL-SV-REL-027 | om 6 månader | 2042-04-17 09:00:00 |
      | EL-SV-REL-029 | 1 år sedan | 2040-10-17 09:00:00 |
      | EL-SV-REL-030 | nästa måndag | 2041-10-21 00:00:00 |
      | EL-SV-REL-032 | förra måndag | 2041-10-14 00:00:00 |
      | EL-SV-REL-033 | nästa vecka | 2041-10-24 00:00:00 |
      | EL-SV-REL-035 | nästa år | 2042-10-17 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-SV-REL Swedish relative days, offsets, next and last - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-SV-REL-014 | i övermorgon |
      | EL-SV-REL-015 | övermorgon |
      | EL-SV-REL-016 | i förrgår |
      | EL-SV-REL-017 | förrgår |
      | EL-SV-REL-021 | för 3 dagar sedan |
      | EL-SV-REL-024 | för 5 timmar sedan |
      | EL-SV-REL-028 | för 1 år sedan |
      | EL-SV-REL-031 | förra måndagen |
      | EL-SV-REL-034 | förra månaden |

  Scenario Outline: EL-SV-TIME Swedish times of day, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EL-SV-TIME-001 | mitt på dagen | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-SV-TIME-003 | midnatt | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-SV-TIME-005 | kl. 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-SV-TIME-006 | kl. 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-SV-TIME-008 | klockan 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-SV-TIME-009 | klockan 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-SV-TIME-012 | 5:06 fm | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-SV-TIME-014 | 5:06 em | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-SV-TIME-015 | kl. 17.06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-SV-TIME-017 | 17:06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-SV-TIME-020 | 24:00 | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-SV-TIME Swedish times of day - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-SV-TIME-002 | klockan 12 | 2041-10-17 01:02:03 |
      | EL-SV-TIME-004 | vid midnatt | 2041-10-17 01:02:03 |
      | EL-SV-TIME-011 | 5:06 på morgonen | 2041-10-17 01:02:03 |
      | EL-SV-TIME-013 | 5:06 på eftermiddagen | 2041-10-17 01:02:03 |

  Scenario Outline: EL-SV-TIME Swedish times of day (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-SV-TIME-007 | kl. 25:00 | 2041-10-17 01:02:03 |
      | EL-SV-TIME-010 | klockan 25:00 | 2041-10-17 01:02:03 |
      | EL-SV-TIME-018 | 5:06 pm | 2041-10-17 01:02:03 |
      | EL-SV-TIME-019 | 5:06 am | 2041-10-17 01:02:03 |

  @suspected-bug
  Scenario Outline: EL-SV-TIME Swedish times of day - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result | note |
      | EL-SV-TIME-016 | 17.06 | 2041-10-17 01:02:03 | 2041-10-17 17:03:36 | the period is read as a decimal mark, so 6 minutes become 3 minutes 36 seconds; expected 2041-10-17 17:06:00 |

  Scenario Outline: EL-SV-JOIN Swedish dates and relative days joined with a time, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-SV-JOIN-001 | 17 oktober 2041 kl. 5:06 | 2041-10-17 05:06:00 |
      | EL-SV-JOIN-002 | kl. 5:06 17 oktober 2041 | 2041-10-17 05:06:00 |
      | EL-SV-JOIN-003 | 17 oktober 2041 17:06:07 | 2041-10-17 17:06:07 |
      | EL-SV-JOIN-004 | torsdag 17 oktober 2041 17:06 | 2041-10-17 17:06:00 |
      | EL-SV-JOIN-005 | i morgon kl. 5:06 | 2041-10-18 05:06:00 |
      | EL-SV-JOIN-006 | i morgon mitt på dagen | 2041-10-18 12:00:00 |
      | EL-SV-JOIN-007 | i går midnatt | 2041-10-16 00:00:00 |
      | EL-SV-JOIN-008 | 17 oktober 2041 kl. 5:06 EST | 2041-10-17 05:06:00 |
      | EL-SV-JOIN-009 | tor okt 17 17:06:07 UTC 2041 | 2041-10-17 17:06:07 |
      | EL-SV-JOIN-010 | 2041-10-17T17:06:07 | 2041-10-17 17:06:07 |
      | EL-SV-JOIN-011 | 17/10/2041 17:06 | 2041-10-17 17:06:00 |

  @suspected-bug
  Scenario Outline: EL-SV-JOIN Swedish dates and relative days joined with a time - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EL-SV-JOIN-012 | 17.10.2041 | 2041-10-17 17:10:12 | the usual numeric date is read as a clock time; expected 2041-10-17 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-SV-JOIN Swedish dates and relative days joined with a time - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-SV-JOIN-013 | 17.10.2041 17:06 |

  Scenario Outline: EL-SV-DUR Swedish durations in every unit, singular and plural, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EL-SV-DUR-001 | 2 år | 2:0:0:0:0:0:0 | standard |
      | EL-SV-DUR-002 | 3 månader | 0:3:0:0:0:0:0 | standard |
      | EL-SV-DUR-003 | 4 veckor | 0:0:4:0:0:0:0 | standard |
      | EL-SV-DUR-004 | 5 dagar | 0:0:0:5:0:0:0 | standard |
      | EL-SV-DUR-005 | 6 timmar | 0:0:0:0:6:0:0 | standard |
      | EL-SV-DUR-006 | 7 minuter | 0:0:0:0:0:7:0 | standard |
      | EL-SV-DUR-007 | 8 sekunder | 0:0:0:0:0:0:8 | standard |
      | EL-SV-DUR-008 | 1 år | 1:0:0:0:0:0:0 | standard |
      | EL-SV-DUR-009 | 1 månad | 0:1:0:0:0:0:0 | standard |
      | EL-SV-DUR-010 | 1 vecka | 0:0:1:0:0:0:0 | standard |
      | EL-SV-DUR-011 | 1 dag | 0:0:0:1:0:0:0 | standard |
      | EL-SV-DUR-012 | 1 timme | 0:0:0:0:1:0:0 | standard |
      | EL-SV-DUR-013 | 1 minut | 0:0:0:0:0:1:0 | standard |
      | EL-SV-DUR-014 | 1 sekund | 0:0:0:0:0:0:1 | standard |
      | EL-SV-DUR-016 | 2 dagar 3 timmar | 0:0:0:2:3:0:0 | standard |
      | EL-SV-DUR-019 | om 3 dagar | 0:0:0:3:0:0:0 | standard |
      | EL-SV-DUR-020 | 5 DAGAR | 0:0:0:5:0:0:0 | standard |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-SV-DUR Swedish durations in every unit, singular and plural - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-SV-DUR-015 | 2 dagar och 3 timmar |
      | EL-SV-DUR-018 | för 3 dagar sedan |

  @suspected-bug
  Scenario Outline: EL-SV-DUR Swedish durations in every unit, singular and plural - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind | note |
      | EL-SV-DUR-017 | 5 arbetsdagar | 0:0:0:0:0:0:5 | business | five working days are read as five seconds of working time; expected 0:0:0:5:0:0:0 b |

  Scenario Outline: EL-SV-REP Swedish repetitions, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | text | from | to | dates |
      | EL-SV-REP-001 | varje dag | 2041-10-30 | 2041-11-02 | 2041-10-30, 2041-10-31, 2041-11-01, 2041-11-02 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-SV-REP Swedish repetitions - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | text | from | to |
      | EL-SV-REP-002 | var 3:e dag | 2041-10-28 | 2041-11-05 |
      | EL-SV-REP-003 | var tredje dag | 2041-10-28 | 2041-11-05 |
      | EL-SV-REP-004 | sista dagen i varje månad | 2041-01-01 | 2041-04-30 |

  Scenario Outline: EL-SV-OUT Swedish names and ordinals in written dates, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Swedish"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EL-SV-OUT-001 | 2041-01-01 | %A %e %B | Tisdag {U+0020}1 Januari |
      | EL-SV-OUT-002 | 2041-01-01 | %a %b | Tis Jan |
      | EL-SV-OUT-003 | 2041-02-04 | %A %e %B | Måndag {U+0020}4 Februari |
      | EL-SV-OUT-004 | 2041-02-04 | %a %b | Mån Feb |
      | EL-SV-OUT-005 | 2041-03-07 | %A %e %B | Torsdag {U+0020}7 Mars |
      | EL-SV-OUT-006 | 2041-03-07 | %a %b | Tor Mar |
      | EL-SV-OUT-007 | 2041-04-10 | %A %e %B | Onsdag 10 April |
      | EL-SV-OUT-008 | 2041-04-10 | %a %b | Ons Apr |
      | EL-SV-OUT-009 | 2041-05-13 | %A %e %B | Måndag 13 Maj |
      | EL-SV-OUT-010 | 2041-05-13 | %a %b | Mån Maj |
      | EL-SV-OUT-011 | 2041-06-16 | %A %e %B | Söndag 16 Juni |
      | EL-SV-OUT-012 | 2041-06-16 | %a %b | Sön Jun |
      | EL-SV-OUT-013 | 2041-07-19 | %A %e %B | Fredag 19 Juli |
      | EL-SV-OUT-014 | 2041-07-19 | %a %b | Fre Jul |
      | EL-SV-OUT-015 | 2041-08-22 | %A %e %B | Torsdag 22 Augusti |
      | EL-SV-OUT-016 | 2041-08-22 | %a %b | Tor Aug |
      | EL-SV-OUT-017 | 2041-09-25 | %A %e %B | Onsdag 25 September |
      | EL-SV-OUT-018 | 2041-09-25 | %a %b | Ons Sep |
      | EL-SV-OUT-019 | 2041-10-28 | %A %e %B | Måndag 28 Oktober |
      | EL-SV-OUT-020 | 2041-10-28 | %a %b | Mån Okt |
      | EL-SV-OUT-021 | 2041-11-28 | %A %e %B | Torsdag 28 November |
      | EL-SV-OUT-022 | 2041-11-28 | %a %b | Tor Nov |
      | EL-SV-OUT-023 | 2041-12-28 | %A %e %B | Lördag 28 December |
      | EL-SV-OUT-024 | 2041-12-28 | %a %b | Lör Dec |
      | EL-SV-OUT-025 | 2041-10-01 | %E | 1:a |
      | EL-SV-OUT-026 | 2041-10-03 | %E | 3:e |
      | EL-SV-OUT-027 | 2041-10-21 | %E | 21:a |
      | EL-SV-OUT-028 | 2041-10-22 | %E | 22:a |
      | EL-SV-OUT-029 | 2041-10-23 | %E | 23:e |
      | EL-SV-OUT-030 | 2041-10-31 | %E | 31:a |
