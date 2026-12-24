@edge-language @portable @reference-observed
Feature: Italian text a native speaker would write
  The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.
  The wording comes from general knowledge of the language, not from the library.
  Scenarios tagged wording-not-understood keep the refusal of usual wording.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EL-IT-DATE Italian dates: every month, short names, accents and impossible days, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-IT-DATE-001 | 31 gennaio 2041 | 2041-01-31 00:00:00 |
      | EL-IT-DATE-002 | 31 gen 2041 | 2041-01-31 00:00:00 |
      | EL-IT-DATE-003 | 28 febbraio 2041 | 2041-02-28 00:00:00 |
      | EL-IT-DATE-004 | 28 feb 2041 | 2041-02-28 00:00:00 |
      | EL-IT-DATE-005 | 28 FEBBRAIO 2041 | 2041-02-28 00:00:00 |
      | EL-IT-DATE-006 | 31 marzo 2041 | 2041-03-31 00:00:00 |
      | EL-IT-DATE-008 | 30 aprile 2041 | 2041-04-30 00:00:00 |
      | EL-IT-DATE-009 | 30 apr 2041 | 2041-04-30 00:00:00 |
      | EL-IT-DATE-010 | 31 maggio 2041 | 2041-05-31 00:00:00 |
      | EL-IT-DATE-011 | 31 mag 2041 | 2041-05-31 00:00:00 |
      | EL-IT-DATE-012 | 30 giugno 2041 | 2041-06-30 00:00:00 |
      | EL-IT-DATE-013 | 30 giu 2041 | 2041-06-30 00:00:00 |
      | EL-IT-DATE-014 | 31 luglio 2041 | 2041-07-31 00:00:00 |
      | EL-IT-DATE-015 | 31 lug 2041 | 2041-07-31 00:00:00 |
      | EL-IT-DATE-016 | 31 agosto 2041 | 2041-08-31 00:00:00 |
      | EL-IT-DATE-017 | 31 ago 2041 | 2041-08-31 00:00:00 |
      | EL-IT-DATE-018 | 30 settembre 2041 | 2041-09-30 00:00:00 |
      | EL-IT-DATE-019 | 30 set 2041 | 2041-09-30 00:00:00 |
      | EL-IT-DATE-020 | 31 ottobre 2041 | 2041-10-31 00:00:00 |
      | EL-IT-DATE-021 | 31 ott 2041 | 2041-10-31 00:00:00 |
      | EL-IT-DATE-022 | 31 OTTOBRE 2041 | 2041-10-31 00:00:00 |
      | EL-IT-DATE-023 | 30 novembre 2041 | 2041-11-30 00:00:00 |
      | EL-IT-DATE-024 | 30 nov 2041 | 2041-11-30 00:00:00 |
      | EL-IT-DATE-025 | 31 dicembre 2041 | 2041-12-31 00:00:00 |
      | EL-IT-DATE-026 | 31 dic 2041 | 2041-12-31 00:00:00 |
      | EL-IT-DATE-031 | 2 ottobre 2041 | 2041-10-02 00:00:00 |
      | EL-IT-DATE-032 | 3 ottobre 2041 | 2041-10-03 00:00:00 |

  @suspected-bug
  Scenario Outline: EL-IT-DATE Italian dates: every month, short names, accents and impossible days - suspected defects (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EL-IT-DATE-007 | 31 mar 2041 | the short month name is taken as the weekday; expected 2041-03-31 00:00:00 |

  Scenario Outline: EL-IT-DATE Italian dates: every month, short names, accents and impossible days (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-IT-DATE-027 | 29 febbraio 2041 |
      | EL-IT-DATE-028 | 31 aprile 2041 |
      | EL-IT-DATE-029 | 32 ottobre 2041 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-IT-DATE Italian dates: every month, short names, accents and impossible days - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-IT-DATE-030 | 1° ottobre 2041 |

  Scenario Outline: EL-IT-DAY Italian weekdays: agreement with the date, short names and counted weekdays, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-IT-DAY-001 | lunedì 14 ottobre 2041 | 2041-10-14 00:00:00 |
      | EL-IT-DAY-002 | lun 14 ottobre 2041 | 2041-10-14 00:00:00 |
      | EL-IT-DAY-003 | lunedì | 2041-10-14 00:00:00 |
      | EL-IT-DAY-004 | lunedi 14 ottobre 2041 | 2041-10-14 00:00:00 |
      | EL-IT-DAY-005 | martedì 15 ottobre 2041 | 2041-10-15 00:00:00 |
      | EL-IT-DAY-006 | mar 15 ottobre 2041 | 2041-10-15 00:00:00 |
      | EL-IT-DAY-007 | martedì | 2041-10-15 00:00:00 |
      | EL-IT-DAY-008 | martedi 15 ottobre 2041 | 2041-10-15 00:00:00 |
      | EL-IT-DAY-009 | mercoledì 16 ottobre 2041 | 2041-10-16 00:00:00 |
      | EL-IT-DAY-010 | mer 16 ottobre 2041 | 2041-10-16 00:00:00 |
      | EL-IT-DAY-012 | mercoledì | 2041-10-16 00:00:00 |
      | EL-IT-DAY-013 | mercoledi 16 ottobre 2041 | 2041-10-16 00:00:00 |
      | EL-IT-DAY-014 | giovedì 17 ottobre 2041 | 2041-10-17 00:00:00 |
      | EL-IT-DAY-015 | gio 17 ottobre 2041 | 2041-10-17 00:00:00 |
      | EL-IT-DAY-016 | giovedì | 2041-10-17 00:00:00 |
      | EL-IT-DAY-017 | giovedi 17 ottobre 2041 | 2041-10-17 00:00:00 |
      | EL-IT-DAY-018 | venerdì 18 ottobre 2041 | 2041-10-18 00:00:00 |
      | EL-IT-DAY-019 | ven 18 ottobre 2041 | 2041-10-18 00:00:00 |
      | EL-IT-DAY-020 | venerdì | 2041-10-18 00:00:00 |
      | EL-IT-DAY-021 | venerdi 18 ottobre 2041 | 2041-10-18 00:00:00 |
      | EL-IT-DAY-022 | sabato 19 ottobre 2041 | 2041-10-19 00:00:00 |
      | EL-IT-DAY-023 | sab 19 ottobre 2041 | 2041-10-19 00:00:00 |
      | EL-IT-DAY-024 | sabato | 2041-10-19 00:00:00 |
      | EL-IT-DAY-025 | domenica 20 ottobre 2041 | 2041-10-20 00:00:00 |
      | EL-IT-DAY-026 | dom 20 ottobre 2041 | 2041-10-20 00:00:00 |
      | EL-IT-DAY-028 | domenica | 2041-10-20 00:00:00 |
      | EL-IT-DAY-029 | primo lunedì di ottobre 2041 | 2041-10-07 00:00:00 |
      | EL-IT-DAY-030 | ultimo lunedì di ottobre 2041 | 2041-10-28 00:00:00 |

  Scenario Outline: EL-IT-DAY Italian weekdays: agreement with the date, short names and counted weekdays (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-IT-DAY-011 | sabato 16 ottobre 2041 |
      | EL-IT-DAY-027 | mercoledì 20 ottobre 2041 |

  Scenario Outline: EL-IT-REL Italian relative days, offsets, next and last, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-IT-REL-001 | oggi | 2041-10-17 00:00:00 |
      | EL-IT-REL-002 | Oggi | 2041-10-17 00:00:00 |
      | EL-IT-REL-003 | OGGI | 2041-10-17 00:00:00 |
      | EL-IT-REL-004 | domani | 2041-10-18 00:00:00 |
      | EL-IT-REL-005 | Domani | 2041-10-18 00:00:00 |
      | EL-IT-REL-006 | DOMANI | 2041-10-18 00:00:00 |
      | EL-IT-REL-007 | ieri | 2041-10-16 00:00:00 |
      | EL-IT-REL-008 | Ieri | 2041-10-16 00:00:00 |
      | EL-IT-REL-009 | IERI | 2041-10-16 00:00:00 |
      | EL-IT-REL-010 | dopodomani | 2041-10-19 00:00:00 |
      | EL-IT-REL-013 | adesso | 2041-10-17 09:00:00 |
      | EL-IT-REL-015 | fra 3 giorni | 2041-10-20 09:00:00 |
      | EL-IT-REL-018 | 3 giorni fa | 2041-10-14 09:00:00 |
      | EL-IT-REL-019 | tre giorni fa | 2041-10-14 09:00:00 |
      | EL-IT-REL-020 | fra 2 settimane | 2041-10-31 09:00:00 |
      | EL-IT-REL-022 | 5 ore fa | 2041-10-17 04:00:00 |
      | EL-IT-REL-023 | fra 5 ore | 2041-10-17 14:00:00 |
      | EL-IT-REL-025 | fra 6 mesi | 2042-04-17 09:00:00 |
      | EL-IT-REL-026 | 1 anno fa | 2040-10-17 09:00:00 |
      | EL-IT-REL-028 | lunedì prossimo | 2041-10-21 00:00:00 |
      | EL-IT-REL-029 | prossimo lunedì | 2041-10-21 00:00:00 |
      | EL-IT-REL-030 | lunedì scorso | 2041-10-14 00:00:00 |
      | EL-IT-REL-031 | scorso lunedì | 2041-10-14 00:00:00 |
      | EL-IT-REL-033 | prossima settimana | 2041-10-24 00:00:00 |
      | EL-IT-REL-035 | scorso mese | 2041-09-17 00:00:00 |
      | EL-IT-REL-037 | prossimo anno | 2042-10-17 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-IT-REL Italian relative days, offsets, next and last - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-IT-REL-011 | l'altro ieri |
      | EL-IT-REL-012 | ieri l'altro |
      | EL-IT-REL-014 | ora |
      | EL-IT-REL-016 | tra 3 giorni |
      | EL-IT-REL-017 | tra tre giorni |
      | EL-IT-REL-021 | tra 2 settimane |
      | EL-IT-REL-024 | tra 5 ore |
      | EL-IT-REL-027 | un anno fa |
      | EL-IT-REL-032 | la settimana prossima |
      | EL-IT-REL-034 | il mese scorso |
      | EL-IT-REL-036 | l'anno prossimo |

  Scenario Outline: EL-IT-TIME Italian times of day, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EL-IT-TIME-001 | mezzogiorno | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-IT-TIME-003 | mezzanotte | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-IT-TIME-005 | alle 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-IT-TIME-006 | alle 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-IT-TIME-016 | 17:06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-IT-TIME-017 | 5:06 pm | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-IT-TIME-018 | 5:06 am | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-IT-TIME-019 | 24:00 | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-IT-TIME Italian times of day - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-IT-TIME-002 | a mezzogiorno | 2041-10-17 01:02:03 |
      | EL-IT-TIME-004 | a mezzanotte | 2041-10-17 01:02:03 |
      | EL-IT-TIME-008 | alle ore 5:06 | 2041-10-17 01:02:03 |
      | EL-IT-TIME-009 | alle ore 23:59:59 | 2041-10-17 01:02:03 |
      | EL-IT-TIME-011 | 5:06 di mattina | 2041-10-17 01:02:03 |
      | EL-IT-TIME-012 | 5:06 di pomeriggio | 2041-10-17 01:02:03 |
      | EL-IT-TIME-013 | 5:06 del pomeriggio | 2041-10-17 01:02:03 |
      | EL-IT-TIME-015 | ore 17:06 | 2041-10-17 01:02:03 |

  Scenario Outline: EL-IT-TIME Italian times of day (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-IT-TIME-007 | alle 25:00 | 2041-10-17 01:02:03 |
      | EL-IT-TIME-010 | alle ore 25:00 | 2041-10-17 01:02:03 |

  @suspected-bug
  Scenario Outline: EL-IT-TIME Italian times of day - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result | note |
      | EL-IT-TIME-014 | 17.06 | 2041-10-17 01:02:03 | 2041-10-17 17:03:36 | the period is read as a decimal mark, so 6 minutes become 3 minutes 36 seconds; expected 2041-10-17 17:06:00 |

  Scenario Outline: EL-IT-JOIN Italian dates and relative days joined with a time, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-IT-JOIN-001 | 17 ottobre 2041 alle 5:06 | 2041-10-17 05:06:00 |
      | EL-IT-JOIN-002 | alle 5:06 17 ottobre 2041 | 2041-10-17 05:06:00 |
      | EL-IT-JOIN-003 | 17 ottobre 2041 17:06:07 | 2041-10-17 17:06:07 |
      | EL-IT-JOIN-004 | giovedì 17 ottobre 2041 17:06 | 2041-10-17 17:06:00 |
      | EL-IT-JOIN-005 | domani alle 5:06 | 2041-10-18 05:06:00 |
      | EL-IT-JOIN-006 | domani mezzogiorno | 2041-10-18 12:00:00 |
      | EL-IT-JOIN-007 | ieri mezzanotte | 2041-10-16 00:00:00 |
      | EL-IT-JOIN-008 | 17 ottobre 2041 alle 5:06 EST | 2041-10-17 05:06:00 |
      | EL-IT-JOIN-009 | gio ott 17 17:06:07 UTC 2041 | 2041-10-17 17:06:07 |
      | EL-IT-JOIN-010 | 2041-10-17T17:06:07 | 2041-10-17 17:06:07 |
      | EL-IT-JOIN-011 | 17/10/2041 17:06 | 2041-10-17 17:06:00 |
      | EL-IT-JOIN-012 | 17.10.2041 | 2041-10-17 00:00:00 |
      | EL-IT-JOIN-013 | 17.10.2041 17:06 | 2041-10-17 17:06:00 |

  Scenario Outline: EL-IT-DUR Italian durations in every unit, singular and plural, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EL-IT-DUR-001 | 2 anni | 2:0:0:0:0:0:0 | standard |
      | EL-IT-DUR-002 | 3 mesi | 0:3:0:0:0:0:0 | standard |
      | EL-IT-DUR-003 | 4 settimane | 0:0:4:0:0:0:0 | standard |
      | EL-IT-DUR-004 | 5 giorni | 0:0:0:5:0:0:0 | standard |
      | EL-IT-DUR-005 | 6 ore | 0:0:0:0:6:0:0 | standard |
      | EL-IT-DUR-006 | 7 minuti | 0:0:0:0:0:7:0 | standard |
      | EL-IT-DUR-007 | 8 secondi | 0:0:0:0:0:0:8 | standard |
      | EL-IT-DUR-008 | 1 anno | 1:0:0:0:0:0:0 | standard |
      | EL-IT-DUR-009 | 1 mese | 0:1:0:0:0:0:0 | standard |
      | EL-IT-DUR-010 | 1 settimana | 0:0:1:0:0:0:0 | standard |
      | EL-IT-DUR-011 | 1 giorno | 0:0:0:1:0:0:0 | standard |
      | EL-IT-DUR-012 | 1 ora | 0:0:0:0:1:0:0 | standard |
      | EL-IT-DUR-013 | 1 minuto | 0:0:0:0:0:1:0 | standard |
      | EL-IT-DUR-014 | 1 secondo | 0:0:0:0:0:0:1 | standard |
      | EL-IT-DUR-016 | 2 giorni 3 ore | 0:0:0:2:3:0:0 | standard |
      | EL-IT-DUR-017 | 5 giorni lavorativi | 0:0:0:5:0:0:0 | business |
      | EL-IT-DUR-018 | 3 giorni fa | 0:0:0:-3:0:0:0 | standard |
      | EL-IT-DUR-019 | fra 3 giorni | 0:0:0:3:0:0:0 | standard |
      | EL-IT-DUR-020 | 5 GIORNI | 0:0:0:5:0:0:0 | standard |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-IT-DUR Italian durations in every unit, singular and plural - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-IT-DUR-015 | 2 giorni e 3 ore |

  Scenario Outline: EL-IT-REP Italian repetitions, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | text | from | to | dates |
      | EL-IT-REP-001 | ogni giorno | 2041-10-30 | 2041-11-02 | 2041-10-30, 2041-10-31, 2041-11-01, 2041-11-02 |
      | EL-IT-REP-003 | ogni 3 giorni | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |
      | EL-IT-REP-004 | ogni tre giorni | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |
      | EL-IT-REP-005 | ultimo giorno di ogni mese | 2041-01-01 | 2041-04-30 | 2041-01-31, 2041-02-28, 2041-03-31, 2041-04-30 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-IT-REP Italian repetitions - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | text | from | to |
      | EL-IT-REP-002 | tutti i giorni | 2041-10-30 | 2041-11-02 |

  Scenario Outline: EL-IT-OUT Italian names and ordinals in written dates, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Italian"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EL-IT-OUT-001 | 2041-01-01 | %A %e %B | Martedì {U+0020}1 Gennaio |
      | EL-IT-OUT-002 | 2041-01-01 | %a %b | Mar Gen |
      | EL-IT-OUT-003 | 2041-02-04 | %A %e %B | Lunedì {U+0020}4 Febbraio |
      | EL-IT-OUT-004 | 2041-02-04 | %a %b | Lun Feb |
      | EL-IT-OUT-005 | 2041-03-07 | %A %e %B | Giovedì {U+0020}7 Marzo |
      | EL-IT-OUT-006 | 2041-03-07 | %a %b | Gio Mar |
      | EL-IT-OUT-007 | 2041-04-10 | %A %e %B | Mercoledì 10 Aprile |
      | EL-IT-OUT-008 | 2041-04-10 | %a %b | Mer Apr |
      | EL-IT-OUT-009 | 2041-05-13 | %A %e %B | Lunedì 13 Maggio |
      | EL-IT-OUT-010 | 2041-05-13 | %a %b | Lun Mag |
      | EL-IT-OUT-011 | 2041-06-16 | %A %e %B | Domenica 16 Giugno |
      | EL-IT-OUT-012 | 2041-06-16 | %a %b | Dom Giu |
      | EL-IT-OUT-013 | 2041-07-19 | %A %e %B | Venerdì 19 Luglio |
      | EL-IT-OUT-014 | 2041-07-19 | %a %b | Ven Lug |
      | EL-IT-OUT-015 | 2041-08-22 | %A %e %B | Giovedì 22 Agosto |
      | EL-IT-OUT-016 | 2041-08-22 | %a %b | Gio Ago |
      | EL-IT-OUT-017 | 2041-09-25 | %A %e %B | Mercoledì 25 Settembre |
      | EL-IT-OUT-018 | 2041-09-25 | %a %b | Mer Set |
      | EL-IT-OUT-019 | 2041-10-28 | %A %e %B | Lunedì 28 Ottobre |
      | EL-IT-OUT-020 | 2041-10-28 | %a %b | Lun Ott |
      | EL-IT-OUT-021 | 2041-11-28 | %A %e %B | Giovedì 28 Novembre |
      | EL-IT-OUT-022 | 2041-11-28 | %a %b | Gio Nov |
      | EL-IT-OUT-023 | 2041-12-28 | %A %e %B | Sabato 28 Dicembre |
      | EL-IT-OUT-024 | 2041-12-28 | %a %b | Sab Dic |
      | EL-IT-OUT-025 | 2041-10-01 | %E | 1o |
      | EL-IT-OUT-026 | 2041-10-03 | %E | 3o |
      | EL-IT-OUT-027 | 2041-10-21 | %E | 21o |
      | EL-IT-OUT-028 | 2041-10-22 | %E | 22o |
      | EL-IT-OUT-029 | 2041-10-23 | %E | 23o |
      | EL-IT-OUT-030 | 2041-10-31 | %E | 31o |
