@edge-language @portable @reference-observed
Feature: Dutch text a native speaker would write
  The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.
  The wording comes from general knowledge of the language, not from the library.
  Scenarios tagged wording-not-understood keep the refusal of usual wording.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EL-NL-DATE Dutch dates: every month, short names, accents and impossible days, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-NL-DATE-001 | 31 januari 2041 | 2041-01-31 00:00:00 |
      | EL-NL-DATE-002 | 31 jan 2041 | 2041-01-31 00:00:00 |
      | EL-NL-DATE-003 | 28 februari 2041 | 2041-02-28 00:00:00 |
      | EL-NL-DATE-004 | 28 feb 2041 | 2041-02-28 00:00:00 |
      | EL-NL-DATE-005 | 28 FEBRUARI 2041 | 2041-02-28 00:00:00 |
      | EL-NL-DATE-006 | 31 maart 2041 | 2041-03-31 00:00:00 |
      | EL-NL-DATE-007 | 31 mrt 2041 | 2041-03-31 00:00:00 |
      | EL-NL-DATE-008 | 30 april 2041 | 2041-04-30 00:00:00 |
      | EL-NL-DATE-009 | 30 apr 2041 | 2041-04-30 00:00:00 |
      | EL-NL-DATE-010 | 31 mei 2041 | 2041-05-31 00:00:00 |
      | EL-NL-DATE-011 | 30 juni 2041 | 2041-06-30 00:00:00 |
      | EL-NL-DATE-012 | 30 jun 2041 | 2041-06-30 00:00:00 |
      | EL-NL-DATE-013 | 31 juli 2041 | 2041-07-31 00:00:00 |
      | EL-NL-DATE-014 | 31 jul 2041 | 2041-07-31 00:00:00 |
      | EL-NL-DATE-015 | 31 augustus 2041 | 2041-08-31 00:00:00 |
      | EL-NL-DATE-016 | 31 aug 2041 | 2041-08-31 00:00:00 |
      | EL-NL-DATE-017 | 30 september 2041 | 2041-09-30 00:00:00 |
      | EL-NL-DATE-018 | 30 sep 2041 | 2041-09-30 00:00:00 |
      | EL-NL-DATE-019 | 31 oktober 2041 | 2041-10-31 00:00:00 |
      | EL-NL-DATE-020 | 31 okt 2041 | 2041-10-31 00:00:00 |
      | EL-NL-DATE-021 | 31 OKTOBER 2041 | 2041-10-31 00:00:00 |
      | EL-NL-DATE-022 | 30 november 2041 | 2041-11-30 00:00:00 |
      | EL-NL-DATE-023 | 30 nov 2041 | 2041-11-30 00:00:00 |
      | EL-NL-DATE-024 | 31 december 2041 | 2041-12-31 00:00:00 |
      | EL-NL-DATE-025 | 31 dec 2041 | 2041-12-31 00:00:00 |

  Scenario Outline: EL-NL-DATE Dutch dates: every month, short names, accents and impossible days (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-NL-DATE-026 | 29 februari 2041 |
      | EL-NL-DATE-027 | 31 april 2041 |
      | EL-NL-DATE-028 | 32 oktober 2041 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-NL-DATE Dutch dates: every month, short names, accents and impossible days - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-NL-DATE-029 | 1e oktober 2041 |
      | EL-NL-DATE-030 | 2e oktober 2041 |
      | EL-NL-DATE-031 | 3e oktober 2041 |

  Scenario Outline: EL-NL-DAY Dutch weekdays: agreement with the date, short names and counted weekdays, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-NL-DAY-001 | maandag 14 oktober 2041 | 2041-10-14 00:00:00 |
      | EL-NL-DAY-002 | ma 14 oktober 2041 | 2041-10-14 00:00:00 |
      | EL-NL-DAY-003 | maandag | 2041-10-14 00:00:00 |
      | EL-NL-DAY-004 | dinsdag 15 oktober 2041 | 2041-10-15 00:00:00 |
      | EL-NL-DAY-005 | di 15 oktober 2041 | 2041-10-15 00:00:00 |
      | EL-NL-DAY-006 | dinsdag | 2041-10-15 00:00:00 |
      | EL-NL-DAY-007 | woensdag 16 oktober 2041 | 2041-10-16 00:00:00 |
      | EL-NL-DAY-008 | wo 16 oktober 2041 | 2041-10-16 00:00:00 |
      | EL-NL-DAY-010 | woensdag | 2041-10-16 00:00:00 |
      | EL-NL-DAY-011 | donderdag 17 oktober 2041 | 2041-10-17 00:00:00 |
      | EL-NL-DAY-012 | do 17 oktober 2041 | 2041-10-17 00:00:00 |
      | EL-NL-DAY-013 | donderdag | 2041-10-17 00:00:00 |
      | EL-NL-DAY-014 | vrijdag 18 oktober 2041 | 2041-10-18 00:00:00 |
      | EL-NL-DAY-015 | vr 18 oktober 2041 | 2041-10-18 00:00:00 |
      | EL-NL-DAY-016 | vrijdag | 2041-10-18 00:00:00 |
      | EL-NL-DAY-017 | zaterdag 19 oktober 2041 | 2041-10-19 00:00:00 |
      | EL-NL-DAY-018 | za 19 oktober 2041 | 2041-10-19 00:00:00 |
      | EL-NL-DAY-019 | zaterdag | 2041-10-19 00:00:00 |
      | EL-NL-DAY-020 | zondag 20 oktober 2041 | 2041-10-20 00:00:00 |
      | EL-NL-DAY-021 | zo 20 oktober 2041 | 2041-10-20 00:00:00 |
      | EL-NL-DAY-023 | zondag | 2041-10-20 00:00:00 |
      | EL-NL-DAY-024 | eerste maandag van oktober 2041 | 2041-10-07 00:00:00 |
      | EL-NL-DAY-025 | laatste maandag van oktober 2041 | 2041-10-28 00:00:00 |

  Scenario Outline: EL-NL-DAY Dutch weekdays: agreement with the date, short names and counted weekdays (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-NL-DAY-009 | zaterdag 16 oktober 2041 |
      | EL-NL-DAY-022 | woensdag 20 oktober 2041 |

  Scenario Outline: EL-NL-REL Dutch relative days, offsets, next and last, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-NL-REL-001 | vandaag | 2041-10-17 00:00:00 |
      | EL-NL-REL-002 | Vandaag | 2041-10-17 00:00:00 |
      | EL-NL-REL-003 | VANDAAG | 2041-10-17 00:00:00 |
      | EL-NL-REL-004 | morgen | 2041-10-18 00:00:00 |
      | EL-NL-REL-005 | Morgen | 2041-10-18 00:00:00 |
      | EL-NL-REL-006 | MORGEN | 2041-10-18 00:00:00 |
      | EL-NL-REL-007 | gisteren | 2041-10-16 00:00:00 |
      | EL-NL-REL-008 | Gisteren | 2041-10-16 00:00:00 |
      | EL-NL-REL-009 | GISTEREN | 2041-10-16 00:00:00 |
      | EL-NL-REL-010 | overmorgen | 2041-10-19 00:00:00 |
      | EL-NL-REL-011 | eergisteren | 2041-10-15 00:00:00 |
      | EL-NL-REL-012 | nu | 2041-10-17 09:00:00 |
      | EL-NL-REL-013 | over 3 dagen | 2041-10-20 09:00:00 |
      | EL-NL-REL-014 | over drie dagen | 2041-10-20 09:00:00 |
      | EL-NL-REL-015 | 3 dagen geleden | 2041-10-14 09:00:00 |
      | EL-NL-REL-016 | drie dagen geleden | 2041-10-14 09:00:00 |
      | EL-NL-REL-017 | over 2 weken | 2041-10-31 09:00:00 |
      | EL-NL-REL-018 | 5 uur geleden | 2041-10-17 04:00:00 |
      | EL-NL-REL-019 | over 5 uur | 2041-10-17 14:00:00 |
      | EL-NL-REL-020 | over 6 maanden | 2042-04-17 09:00:00 |
      | EL-NL-REL-021 | 1 jaar geleden | 2040-10-17 09:00:00 |
      | EL-NL-REL-022 | volgende maandag | 2041-10-21 00:00:00 |
      | EL-NL-REL-024 | vorige maandag | 2041-10-14 00:00:00 |
      | EL-NL-REL-026 | volgende week | 2041-10-24 00:00:00 |
      | EL-NL-REL-027 | vorige maand | 2041-09-17 00:00:00 |
      | EL-NL-REL-028 | volgend jaar | 2042-10-17 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-NL-REL Dutch relative days, offsets, next and last - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-NL-REL-023 | aanstaande maandag |

  @suspected-bug
  Scenario Outline: EL-NL-REL Dutch relative days, offsets, next and last - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EL-NL-REL-025 | afgelopen maandag | 2041-12-30 00:00:00 | read as the last such weekday of the year; expected 2041-10-14 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-NL-TIME Dutch times of day - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-NL-TIME-001 | 12 uur 's middags | 2041-10-17 01:02:03 |
      | EL-NL-TIME-002 | middag | 2041-10-17 01:02:03 |
      | EL-NL-TIME-008 | om 5:06 uur | 2041-10-17 01:02:03 |
      | EL-NL-TIME-009 | om 23:59:59 uur | 2041-10-17 01:02:03 |
      | EL-NL-TIME-013 | 17.06 uur | 2041-10-17 01:02:03 |

  Scenario Outline: EL-NL-TIME Dutch times of day, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EL-NL-TIME-003 | middernacht | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-NL-TIME-004 | om middernacht | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-NL-TIME-005 | om 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-NL-TIME-006 | om 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-NL-TIME-011 | 5:06 's ochtends | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-NL-TIME-012 | 5:06 's middags | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-NL-TIME-014 | 17u06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-NL-TIME-015 | 17:06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-NL-TIME-016 | 5:06 pm | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-NL-TIME-017 | 5:06 am | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-NL-TIME-018 | 24:00 | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |

  Scenario Outline: EL-NL-TIME Dutch times of day (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-NL-TIME-007 | om 25:00 | 2041-10-17 01:02:03 |
      | EL-NL-TIME-010 | om 25:00 uur | 2041-10-17 01:02:03 |

  Scenario Outline: EL-NL-JOIN Dutch dates and relative days joined with a time, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-NL-JOIN-001 | 17 oktober 2041 om 5:06 | 2041-10-17 05:06:00 |
      | EL-NL-JOIN-002 | om 5:06 17 oktober 2041 | 2041-10-17 05:06:00 |
      | EL-NL-JOIN-003 | 17 oktober 2041 17:06:07 | 2041-10-17 17:06:07 |
      | EL-NL-JOIN-004 | donderdag 17 oktober 2041 17:06 | 2041-10-17 17:06:00 |
      | EL-NL-JOIN-005 | morgen om 5:06 | 2041-10-18 05:06:00 |
      | EL-NL-JOIN-007 | gisteren middernacht | 2041-10-16 00:00:00 |
      | EL-NL-JOIN-008 | 17 oktober 2041 om 5:06 EST | 2041-10-17 05:06:00 |
      | EL-NL-JOIN-009 | do okt 17 17:06:07 UTC 2041 | 2041-10-17 17:06:07 |
      | EL-NL-JOIN-010 | 2041-10-17T17:06:07 | 2041-10-17 17:06:07 |
      | EL-NL-JOIN-011 | 17/10/2041 17:06 | 2041-10-17 17:06:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-NL-JOIN Dutch dates and relative days joined with a time - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-NL-JOIN-006 | morgen 12 uur 's middags |
      | EL-NL-JOIN-013 | 17.10.2041 17:06 |

  @suspected-bug
  Scenario Outline: EL-NL-JOIN Dutch dates and relative days joined with a time - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EL-NL-JOIN-012 | 17.10.2041 | 2041-10-17 17:10:12 | the usual numeric date is read as a clock time; expected 2041-10-17 00:00:00 |

  Scenario Outline: EL-NL-DUR Dutch durations in every unit, singular and plural, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EL-NL-DUR-001 | 2 jaar | 2:0:0:0:0:0:0 | standard |
      | EL-NL-DUR-002 | 3 maanden | 0:3:0:0:0:0:0 | standard |
      | EL-NL-DUR-003 | 4 weken | 0:0:4:0:0:0:0 | standard |
      | EL-NL-DUR-004 | 5 dagen | 0:0:0:5:0:0:0 | standard |
      | EL-NL-DUR-005 | 6 uur | 0:0:0:0:6:0:0 | standard |
      | EL-NL-DUR-006 | 7 minuten | 0:0:0:0:0:7:0 | standard |
      | EL-NL-DUR-007 | 8 seconden | 0:0:0:0:0:0:8 | standard |
      | EL-NL-DUR-008 | 1 jaar | 1:0:0:0:0:0:0 | standard |
      | EL-NL-DUR-009 | 1 maand | 0:1:0:0:0:0:0 | standard |
      | EL-NL-DUR-010 | 1 week | 0:0:1:0:0:0:0 | standard |
      | EL-NL-DUR-011 | 1 dag | 0:0:0:1:0:0:0 | standard |
      | EL-NL-DUR-012 | 1 uur | 0:0:0:0:1:0:0 | standard |
      | EL-NL-DUR-013 | 1 minuut | 0:0:0:0:0:1:0 | standard |
      | EL-NL-DUR-014 | 1 seconde | 0:0:0:0:0:0:1 | standard |
      | EL-NL-DUR-016 | 2 dagen 3 uur | 0:0:0:2:3:0:0 | standard |
      | EL-NL-DUR-018 | 3 dagen geleden | 0:0:0:-3:0:0:0 | standard |
      | EL-NL-DUR-019 | over 3 dagen | 0:0:0:3:0:0:0 | standard |
      | EL-NL-DUR-020 | 5 DAGEN | 0:0:0:5:0:0:0 | standard |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-NL-DUR Dutch durations in every unit, singular and plural - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-NL-DUR-015 | 2 dagen en 3 uur |

  @suspected-bug
  Scenario Outline: EL-NL-DUR Dutch durations in every unit, singular and plural - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind | note |
      | EL-NL-DUR-017 | 5 werkdagen | 0:0:0:0:0:0:5 | business | five working days are read as five seconds of working time; expected 0:0:0:5:0:0:0 b |

  Scenario Outline: EL-NL-REP Dutch repetitions, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | text | from | to | dates |
      | EL-NL-REP-001 | elke dag | 2041-10-30 | 2041-11-02 | 2041-10-30, 2041-10-31, 2041-11-01, 2041-11-02 |
      | EL-NL-REP-003 | elke 3 dagen | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |
      | EL-NL-REP-004 | elke derde dag | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |
      | EL-NL-REP-005 | laatste dag van elke maand | 2041-01-01 | 2041-04-30 | 2041-01-31, 2041-02-28, 2041-03-31, 2041-04-30 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-NL-REP Dutch repetitions - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | text | from | to |
      | EL-NL-REP-002 | iedere dag | 2041-10-30 | 2041-11-02 |

  Scenario Outline: EL-NL-OUT Dutch names and ordinals in written dates, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Dutch"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EL-NL-OUT-001 | 2041-01-01 | %A %e %B | dinsdag {U+0020}1 januari |
      | EL-NL-OUT-002 | 2041-01-01 | %a %b | di jan |
      | EL-NL-OUT-003 | 2041-02-04 | %A %e %B | maandag {U+0020}4 februari |
      | EL-NL-OUT-004 | 2041-02-04 | %a %b | ma feb |
      | EL-NL-OUT-005 | 2041-03-07 | %A %e %B | donderdag {U+0020}7 maart |
      | EL-NL-OUT-006 | 2041-03-07 | %a %b | do maa |
      | EL-NL-OUT-007 | 2041-04-10 | %A %e %B | woensdag 10 april |
      | EL-NL-OUT-008 | 2041-04-10 | %a %b | wo apr |
      | EL-NL-OUT-009 | 2041-05-13 | %A %e %B | maandag 13 mei |
      | EL-NL-OUT-010 | 2041-05-13 | %a %b | ma mei |
      | EL-NL-OUT-011 | 2041-06-16 | %A %e %B | zondag 16 juni |
      | EL-NL-OUT-012 | 2041-06-16 | %a %b | zon jun |
      | EL-NL-OUT-013 | 2041-07-19 | %A %e %B | vrijdag 19 juli |
      | EL-NL-OUT-014 | 2041-07-19 | %a %b | vr jul |
      | EL-NL-OUT-015 | 2041-08-22 | %A %e %B | donderdag 22 augustus |
      | EL-NL-OUT-016 | 2041-08-22 | %a %b | do aug |
      | EL-NL-OUT-017 | 2041-09-25 | %A %e %B | woensdag 25 september |
      | EL-NL-OUT-018 | 2041-09-25 | %a %b | wo sep |
      | EL-NL-OUT-019 | 2041-10-28 | %A %e %B | maandag 28 oktober |
      | EL-NL-OUT-020 | 2041-10-28 | %a %b | ma oct |
      | EL-NL-OUT-021 | 2041-11-28 | %A %e %B | donderdag 28 november |
      | EL-NL-OUT-022 | 2041-11-28 | %a %b | do nov |
      | EL-NL-OUT-023 | 2041-12-28 | %A %e %B | zaterdag 28 december |
      | EL-NL-OUT-024 | 2041-12-28 | %a %b | zat dec |
      | EL-NL-OUT-025 | 2041-10-01 | %E | 1ste |
      | EL-NL-OUT-026 | 2041-10-03 | %E | 3de |
      | EL-NL-OUT-027 | 2041-10-21 | %E | 21ste |
      | EL-NL-OUT-028 | 2041-10-22 | %E | 22ste |
      | EL-NL-OUT-029 | 2041-10-23 | %E | 23ste |
      | EL-NL-OUT-030 | 2041-10-31 | %E | 31ste |
