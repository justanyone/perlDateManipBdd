@edge-language @portable @reference-observed
Feature: French text a native speaker would write
  The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.
  The wording comes from general knowledge of the language, not from the library.
  Scenarios tagged wording-not-understood keep the refusal of usual wording.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EL-FR-DATE French dates: every month, short names, accents and impossible days, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-FR-DATE-001 | 31 janvier 2041 | 2041-01-31 00:00:00 |
      | EL-FR-DATE-002 | 31 janv 2041 | 2041-01-31 00:00:00 |
      | EL-FR-DATE-003 | 28 février 2041 | 2041-02-28 00:00:00 |
      | EL-FR-DATE-004 | 28 févr 2041 | 2041-02-28 00:00:00 |
      | EL-FR-DATE-005 | 28 FÉVRIER 2041 | 2041-02-28 00:00:00 |
      | EL-FR-DATE-006 | 28 fevrier 2041 | 2041-02-28 00:00:00 |
      | EL-FR-DATE-008 | 31 mars 2041 | 2041-03-31 00:00:00 |
      | EL-FR-DATE-009 | 30 avril 2041 | 2041-04-30 00:00:00 |
      | EL-FR-DATE-010 | 30 avr 2041 | 2041-04-30 00:00:00 |
      | EL-FR-DATE-011 | 31 mai 2041 | 2041-05-31 00:00:00 |
      | EL-FR-DATE-012 | 30 juin 2041 | 2041-06-30 00:00:00 |
      | EL-FR-DATE-013 | 31 juillet 2041 | 2041-07-31 00:00:00 |
      | EL-FR-DATE-014 | 31 juil 2041 | 2041-07-31 00:00:00 |
      | EL-FR-DATE-015 | 31 août 2041 | 2041-08-31 00:00:00 |
      | EL-FR-DATE-016 | 31 aout 2041 | 2041-08-31 00:00:00 |
      | EL-FR-DATE-018 | 30 septembre 2041 | 2041-09-30 00:00:00 |
      | EL-FR-DATE-019 | 30 sept 2041 | 2041-09-30 00:00:00 |
      | EL-FR-DATE-020 | 31 octobre 2041 | 2041-10-31 00:00:00 |
      | EL-FR-DATE-021 | 31 oct 2041 | 2041-10-31 00:00:00 |
      | EL-FR-DATE-022 | 31 OCTOBRE 2041 | 2041-10-31 00:00:00 |
      | EL-FR-DATE-023 | 30 novembre 2041 | 2041-11-30 00:00:00 |
      | EL-FR-DATE-024 | 30 nov 2041 | 2041-11-30 00:00:00 |
      | EL-FR-DATE-025 | 31 décembre 2041 | 2041-12-31 00:00:00 |
      | EL-FR-DATE-026 | 31 déc 2041 | 2041-12-31 00:00:00 |
      | EL-FR-DATE-027 | 31 decembre 2041 | 2041-12-31 00:00:00 |
      | EL-FR-DATE-032 | 1er octobre 2041 | 2041-10-01 00:00:00 |
      | EL-FR-DATE-033 | 2 octobre 2041 | 2041-10-02 00:00:00 |
      | EL-FR-DATE-034 | 3 octobre 2041 | 2041-10-03 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-FR-DATE French dates: every month, short names, accents and impossible days - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-FR-DATE-007 | 28 fe{U+0301}vrier 2041 |
      | EL-FR-DATE-017 | 31 aou{U+0302}t 2041 |
      | EL-FR-DATE-028 | 31 de{U+0301}cembre 2041 |

  Scenario Outline: EL-FR-DATE French dates: every month, short names, accents and impossible days (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-FR-DATE-029 | 29 février 2041 |
      | EL-FR-DATE-030 | 31 avril 2041 |
      | EL-FR-DATE-031 | 32 octobre 2041 |

  Scenario Outline: EL-FR-DAY French weekdays: agreement with the date, short names and counted weekdays, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-FR-DAY-001 | lundi 14 octobre 2041 | 2041-10-14 00:00:00 |
      | EL-FR-DAY-002 | lun 14 octobre 2041 | 2041-10-14 00:00:00 |
      | EL-FR-DAY-003 | lundi | 2041-10-14 00:00:00 |
      | EL-FR-DAY-005 | mar 15 octobre 2041 | 2041-10-15 00:00:00 |
      | EL-FR-DAY-006 | mardi | 2041-10-15 00:00:00 |
      | EL-FR-DAY-007 | mercredi 16 octobre 2041 | 2041-10-16 00:00:00 |
      | EL-FR-DAY-008 | mer 16 octobre 2041 | 2041-10-16 00:00:00 |
      | EL-FR-DAY-010 | mercredi | 2041-10-16 00:00:00 |
      | EL-FR-DAY-012 | jeu 17 octobre 2041 | 2041-10-17 00:00:00 |
      | EL-FR-DAY-013 | jeudi | 2041-10-17 00:00:00 |
      | EL-FR-DAY-014 | vendredi 18 octobre 2041 | 2041-10-18 00:00:00 |
      | EL-FR-DAY-015 | ven 18 octobre 2041 | 2041-10-18 00:00:00 |
      | EL-FR-DAY-016 | vendredi | 2041-10-18 00:00:00 |
      | EL-FR-DAY-018 | sam 19 octobre 2041 | 2041-10-19 00:00:00 |
      | EL-FR-DAY-019 | samedi | 2041-10-19 00:00:00 |
      | EL-FR-DAY-020 | dimanche 20 octobre 2041 | 2041-10-20 00:00:00 |
      | EL-FR-DAY-021 | dim 20 octobre 2041 | 2041-10-20 00:00:00 |
      | EL-FR-DAY-023 | dimanche | 2041-10-20 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-FR-DAY French weekdays: agreement with the date, short names and counted weekdays - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-FR-DAY-004 | le mardi 15 octobre 2041 |
      | EL-FR-DAY-011 | le jeudi 17 octobre 2041 |
      | EL-FR-DAY-017 | le samedi 19 octobre 2041 |
      | EL-FR-DAY-024 | premier lundi d'octobre 2041 |
      | EL-FR-DAY-025 | 1er lundi d'octobre 2041 |
      | EL-FR-DAY-026 | dernier lundi d'octobre 2041 |

  Scenario Outline: EL-FR-DAY French weekdays: agreement with the date, short names and counted weekdays (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-FR-DAY-009 | samedi 16 octobre 2041 |
      | EL-FR-DAY-022 | mercredi 20 octobre 2041 |

  Scenario Outline: EL-FR-REL French relative days, offsets, next and last, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-FR-REL-001 | aujourd'hui | 2041-10-17 00:00:00 |
      | EL-FR-REL-002 | Aujourd'hui | 2041-10-17 00:00:00 |
      | EL-FR-REL-003 | AUJOURD'HUI | 2041-10-17 00:00:00 |
      | EL-FR-REL-004 | demain | 2041-10-18 00:00:00 |
      | EL-FR-REL-005 | Demain | 2041-10-18 00:00:00 |
      | EL-FR-REL-006 | DEMAIN | 2041-10-18 00:00:00 |
      | EL-FR-REL-007 | hier | 2041-10-16 00:00:00 |
      | EL-FR-REL-008 | Hier | 2041-10-16 00:00:00 |
      | EL-FR-REL-009 | HIER | 2041-10-16 00:00:00 |
      | EL-FR-REL-014 | maintenant | 2041-10-17 09:00:00 |
      | EL-FR-REL-015 | dans 3 jours | 2041-10-20 09:00:00 |
      | EL-FR-REL-016 | dans trois jours | 2041-10-20 09:00:00 |
      | EL-FR-REL-017 | il y a 3 jours | 2041-10-14 09:00:00 |
      | EL-FR-REL-018 | il y a trois jours | 2041-10-14 09:00:00 |
      | EL-FR-REL-019 | dans 2 semaines | 2041-10-31 09:00:00 |
      | EL-FR-REL-020 | il y a 5 heures | 2041-10-17 04:00:00 |
      | EL-FR-REL-021 | dans 5 heures | 2041-10-17 14:00:00 |
      | EL-FR-REL-022 | dans 6 mois | 2042-04-17 09:00:00 |
      | EL-FR-REL-023 | il y a 1 an | 2040-10-17 09:00:00 |
      | EL-FR-REL-024 | il y a un an | 2040-10-17 09:00:00 |
      | EL-FR-REL-025 | lundi prochain | 2041-10-21 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-FR-REL French relative days, offsets, next and last - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-FR-REL-010 | après-demain |
      | EL-FR-REL-011 | après demain |
      | EL-FR-REL-012 | avant-hier |
      | EL-FR-REL-013 | avant hier |
      | EL-FR-REL-027 | la semaine prochaine |
      | EL-FR-REL-028 | semaine prochaine |
      | EL-FR-REL-029 | le mois dernier |
      | EL-FR-REL-030 | mois dernier |
      | EL-FR-REL-031 | l'année prochaine |
      | EL-FR-REL-032 | l'an prochain |

  @suspected-bug
  Scenario Outline: EL-FR-REL French relative days, offsets, next and last - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EL-FR-REL-026 | lundi dernier | 2041-12-30 00:00:00 | read as the last such weekday of the year; expected 2041-10-14 00:00:00 |

  Scenario Outline: EL-FR-TIME French times of day, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EL-FR-TIME-001 | midi | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-FR-TIME-002 | à midi | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-FR-TIME-003 | minuit | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-FR-TIME-004 | à minuit | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-FR-TIME-005 | à 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-FR-TIME-006 | à 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-FR-TIME-008 | 5h06 du matin | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-FR-TIME-009 | 5:06 du matin | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-FR-TIME-011 | 5:06 du soir | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-FR-TIME-012 | 17h06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-FR-TIME-015 | 17:06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-FR-TIME-018 | 24:00 | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |

  Scenario Outline: EL-FR-TIME French times of day (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-FR-TIME-007 | à 25:00 | 2041-10-17 01:02:03 |
      | EL-FR-TIME-016 | 5:06 pm | 2041-10-17 01:02:03 |
      | EL-FR-TIME-017 | 5:06 am | 2041-10-17 01:02:03 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-FR-TIME French times of day - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-FR-TIME-010 | 5h06 de l'après-midi | 2041-10-17 01:02:03 |
      | EL-FR-TIME-013 | 17 h 06 | 2041-10-17 01:02:03 |
      | EL-FR-TIME-014 | 17 h | 2041-10-17 01:02:03 |

  Scenario Outline: EL-FR-JOIN French dates and relative days joined with a time, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-FR-JOIN-001 | 17 octobre 2041 à 5:06 | 2041-10-17 05:06:00 |
      | EL-FR-JOIN-002 | à 5:06 17 octobre 2041 | 2041-10-17 05:06:00 |
      | EL-FR-JOIN-003 | 17 octobre 2041 17:06:07 | 2041-10-17 17:06:07 |
      | EL-FR-JOIN-004 | jeudi 17 octobre 2041 17:06 | 2041-10-17 17:06:00 |
      | EL-FR-JOIN-005 | demain à 5:06 | 2041-10-18 05:06:00 |
      | EL-FR-JOIN-006 | demain midi | 2041-10-18 12:00:00 |
      | EL-FR-JOIN-007 | hier minuit | 2041-10-16 00:00:00 |
      | EL-FR-JOIN-008 | 17 octobre 2041 à 5:06 EST | 2041-10-17 05:06:00 |
      | EL-FR-JOIN-009 | jeu oct 17 17:06:07 UTC 2041 | 2041-10-17 17:06:07 |
      | EL-FR-JOIN-010 | 2041-10-17T17:06:07 | 2041-10-17 17:06:07 |
      | EL-FR-JOIN-011 | 17/10/2041 17:06 | 2041-10-17 17:06:00 |
      | EL-FR-JOIN-012 | 17.10.2041 | 2041-10-17 00:00:00 |
      | EL-FR-JOIN-013 | 17.10.2041 17:06 | 2041-10-17 17:06:00 |

  Scenario Outline: EL-FR-DUR French durations in every unit, singular and plural, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EL-FR-DUR-001 | 2 ans | 2:0:0:0:0:0:0 | standard |
      | EL-FR-DUR-002 | 3 mois | 0:3:0:0:0:0:0 | standard |
      | EL-FR-DUR-003 | 4 semaines | 0:0:4:0:0:0:0 | standard |
      | EL-FR-DUR-004 | 5 jours | 0:0:0:5:0:0:0 | standard |
      | EL-FR-DUR-005 | 6 heures | 0:0:0:0:6:0:0 | standard |
      | EL-FR-DUR-006 | 7 minutes | 0:0:0:0:0:7:0 | standard |
      | EL-FR-DUR-007 | 8 secondes | 0:0:0:0:0:0:8 | standard |
      | EL-FR-DUR-008 | 1 an | 1:0:0:0:0:0:0 | standard |
      | EL-FR-DUR-009 | 1 mois | 0:1:0:0:0:0:0 | standard |
      | EL-FR-DUR-010 | 1 semaine | 0:0:1:0:0:0:0 | standard |
      | EL-FR-DUR-011 | 1 jour | 0:0:0:1:0:0:0 | standard |
      | EL-FR-DUR-012 | 1 heure | 0:0:0:0:1:0:0 | standard |
      | EL-FR-DUR-013 | 1 minute | 0:0:0:0:0:1:0 | standard |
      | EL-FR-DUR-014 | 1 seconde | 0:0:0:0:0:0:1 | standard |
      | EL-FR-DUR-016 | 2 jours 3 heures | 0:0:0:2:3:0:0 | standard |
      | EL-FR-DUR-017 | 5 jours ouvrables | 0:0:0:5:0:0:0 | business |
      | EL-FR-DUR-019 | il y a 3 jours | 0:0:0:-3:0:0:0 | standard |
      | EL-FR-DUR-020 | dans 3 jours | 0:0:0:3:0:0:0 | standard |
      | EL-FR-DUR-021 | 5 JOURS | 0:0:0:5:0:0:0 | standard |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-FR-DUR French durations in every unit, singular and plural - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-FR-DUR-015 | 2 jours et 3 heures |
      | EL-FR-DUR-018 | 5 jours ouvrés |

  Scenario Outline: EL-FR-REP French repetitions, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | text | from | to | dates |
      | EL-FR-REP-001 | chaque jour | 2041-10-30 | 2041-11-02 | 2041-10-30, 2041-10-31, 2041-11-01, 2041-11-02 |
      | EL-FR-REP-002 | tous les jours | 2041-10-30 | 2041-11-02 | 2041-10-30, 2041-10-31, 2041-11-01, 2041-11-02 |
      | EL-FR-REP-003 | tous les 3 jours | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |
      | EL-FR-REP-004 | tous les trois jours | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |
      | EL-FR-REP-005 | dernier jour de chaque mois | 2041-01-01 | 2041-04-30 | 2041-01-31, 2041-02-28, 2041-03-31, 2041-04-30 |

  Scenario Outline: EL-FR-OUT French names and ordinals in written dates, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "French"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EL-FR-OUT-001 | 2041-01-01 | %A %e %B | mardi {U+0020}1 janvier |
      | EL-FR-OUT-002 | 2041-01-01 | %a %b | mar jan |
      | EL-FR-OUT-003 | 2041-02-04 | %A %e %B | lundi {U+0020}4 février |
      | EL-FR-OUT-004 | 2041-02-04 | %a %b | lun fév |
      | EL-FR-OUT-005 | 2041-03-07 | %A %e %B | jeudi {U+0020}7 mars |
      | EL-FR-OUT-006 | 2041-03-07 | %a %b | jeu mar |
      | EL-FR-OUT-007 | 2041-04-10 | %A %e %B | mercredi 10 avril |
      | EL-FR-OUT-008 | 2041-04-10 | %a %b | mer avr |
      | EL-FR-OUT-009 | 2041-05-13 | %A %e %B | lundi 13 mai |
      | EL-FR-OUT-010 | 2041-05-13 | %a %b | lun mai |
      | EL-FR-OUT-011 | 2041-06-16 | %A %e %B | dimanche 16 juin |
      | EL-FR-OUT-012 | 2041-06-16 | %a %b | dim juin |
      | EL-FR-OUT-013 | 2041-07-19 | %A %e %B | vendredi 19 juillet |
      | EL-FR-OUT-014 | 2041-07-19 | %a %b | ven juil |
      | EL-FR-OUT-015 | 2041-08-22 | %A %e %B | jeudi 22 août |
      | EL-FR-OUT-016 | 2041-08-22 | %a %b | jeu août |
      | EL-FR-OUT-017 | 2041-09-25 | %A %e %B | mercredi 25 septembre |
      | EL-FR-OUT-018 | 2041-09-25 | %a %b | mer sept |
      | EL-FR-OUT-019 | 2041-10-28 | %A %e %B | lundi 28 octobre |
      | EL-FR-OUT-020 | 2041-10-28 | %a %b | lun oct |
      | EL-FR-OUT-021 | 2041-11-28 | %A %e %B | jeudi 28 novembre |
      | EL-FR-OUT-022 | 2041-11-28 | %a %b | jeu nov |
      | EL-FR-OUT-023 | 2041-12-28 | %A %e %B | samedi 28 décembre |
      | EL-FR-OUT-024 | 2041-12-28 | %a %b | sam déc |
      | EL-FR-OUT-025 | 2041-10-01 | %E | 1er |
      | EL-FR-OUT-026 | 2041-10-03 | %E | 3e |
      | EL-FR-OUT-027 | 2041-10-21 | %E | 21e |
      | EL-FR-OUT-028 | 2041-10-22 | %E | 22e |
      | EL-FR-OUT-029 | 2041-10-23 | %E | 23e |
      | EL-FR-OUT-030 | 2041-10-31 | %E | 31e |
