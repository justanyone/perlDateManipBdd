@edge-language @portable @reference-observed
Feature: German text a native speaker would write
  The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.
  The wording comes from general knowledge of the language, not from the library.
  Scenarios tagged wording-not-understood keep the refusal of usual wording.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EL-DE-DATE German dates: every month, short names, accents and impossible days, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-DE-DATE-001 | 31. Januar 2041 | 2041-01-31 00:00:00 |
      | EL-DE-DATE-002 | 31 Jan 2041 | 2041-01-31 00:00:00 |
      | EL-DE-DATE-003 | 28. Februar 2041 | 2041-02-28 00:00:00 |
      | EL-DE-DATE-004 | 28 Feb 2041 | 2041-02-28 00:00:00 |
      | EL-DE-DATE-005 | 28 FEBRUAR 2041 | 2041-02-28 00:00:00 |
      | EL-DE-DATE-006 | 31. März 2041 | 2041-03-31 00:00:00 |
      | EL-DE-DATE-007 | 31 Mär 2041 | 2041-03-31 00:00:00 |
      | EL-DE-DATE-008 | 31 Marz 2041 | 2041-03-31 00:00:00 |
      | EL-DE-DATE-010 | 30. April 2041 | 2041-04-30 00:00:00 |
      | EL-DE-DATE-011 | 30 Apr 2041 | 2041-04-30 00:00:00 |
      | EL-DE-DATE-012 | 31. Mai 2041 | 2041-05-31 00:00:00 |
      | EL-DE-DATE-013 | 30. Juni 2041 | 2041-06-30 00:00:00 |
      | EL-DE-DATE-014 | 30 Jun 2041 | 2041-06-30 00:00:00 |
      | EL-DE-DATE-015 | 31. Juli 2041 | 2041-07-31 00:00:00 |
      | EL-DE-DATE-016 | 31 Jul 2041 | 2041-07-31 00:00:00 |
      | EL-DE-DATE-017 | 31. August 2041 | 2041-08-31 00:00:00 |
      | EL-DE-DATE-018 | 31 Aug 2041 | 2041-08-31 00:00:00 |
      | EL-DE-DATE-019 | 30. September 2041 | 2041-09-30 00:00:00 |
      | EL-DE-DATE-020 | 30 Sep 2041 | 2041-09-30 00:00:00 |
      | EL-DE-DATE-021 | 31. Oktober 2041 | 2041-10-31 00:00:00 |
      | EL-DE-DATE-022 | 31 Okt 2041 | 2041-10-31 00:00:00 |
      | EL-DE-DATE-023 | 31 OKTOBER 2041 | 2041-10-31 00:00:00 |
      | EL-DE-DATE-024 | 30. November 2041 | 2041-11-30 00:00:00 |
      | EL-DE-DATE-025 | 30 Nov 2041 | 2041-11-30 00:00:00 |
      | EL-DE-DATE-026 | 31. Dezember 2041 | 2041-12-31 00:00:00 |
      | EL-DE-DATE-027 | 31 Dez 2041 | 2041-12-31 00:00:00 |
      | EL-DE-DATE-031 | 1. Oktober 2041 | 2041-10-01 00:00:00 |
      | EL-DE-DATE-032 | 2. Oktober 2041 | 2041-10-02 00:00:00 |
      | EL-DE-DATE-033 | 3. Oktober 2041 | 2041-10-03 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-DE-DATE German dates: every month, short names, accents and impossible days - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-DE-DATE-009 | 31 Ma{U+0308}rz 2041 |

  Scenario Outline: EL-DE-DATE German dates: every month, short names, accents and impossible days (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-DE-DATE-028 | 29. Februar 2041 |
      | EL-DE-DATE-029 | 31. April 2041 |
      | EL-DE-DATE-030 | 32. Oktober 2041 |

  Scenario Outline: EL-DE-DAY German weekdays: agreement with the date, short names and counted weekdays, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-DE-DAY-001 | Montag, 14. Oktober 2041 | 2041-10-14 00:00:00 |
      | EL-DE-DAY-002 | Mo 14 Oktober 2041 | 2041-10-14 00:00:00 |
      | EL-DE-DAY-003 | Montag | 2041-10-14 00:00:00 |
      | EL-DE-DAY-005 | Di 15 Oktober 2041 | 2041-10-15 00:00:00 |
      | EL-DE-DAY-006 | Dienstag | 2041-10-15 00:00:00 |
      | EL-DE-DAY-007 | Mittwoch, 16. Oktober 2041 | 2041-10-16 00:00:00 |
      | EL-DE-DAY-008 | Mi 16 Oktober 2041 | 2041-10-16 00:00:00 |
      | EL-DE-DAY-010 | Mittwoch | 2041-10-16 00:00:00 |
      | EL-DE-DAY-012 | Do 17 Oktober 2041 | 2041-10-17 00:00:00 |
      | EL-DE-DAY-013 | Donnerstag | 2041-10-17 00:00:00 |
      | EL-DE-DAY-014 | Freitag, 18. Oktober 2041 | 2041-10-18 00:00:00 |
      | EL-DE-DAY-015 | Fr 18 Oktober 2041 | 2041-10-18 00:00:00 |
      | EL-DE-DAY-016 | Freitag | 2041-10-18 00:00:00 |
      | EL-DE-DAY-018 | Sa 19 Oktober 2041 | 2041-10-19 00:00:00 |
      | EL-DE-DAY-019 | Samstag | 2041-10-19 00:00:00 |
      | EL-DE-DAY-020 | Sonntag, 20. Oktober 2041 | 2041-10-20 00:00:00 |
      | EL-DE-DAY-021 | So 20 Oktober 2041 | 2041-10-20 00:00:00 |
      | EL-DE-DAY-023 | Sonntag | 2041-10-20 00:00:00 |
      | EL-DE-DAY-024 | erster Montag im Oktober 2041 | 2041-10-07 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-DE-DAY German weekdays: agreement with the date, short names and counted weekdays - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-DE-DAY-004 | Dienstag, den 15. Oktober 2041 |
      | EL-DE-DAY-011 | Donnerstag, den 17. Oktober 2041 |
      | EL-DE-DAY-017 | Samstag, den 19. Oktober 2041 |
      | EL-DE-DAY-025 | letzter Montag im Oktober 2041 |

  Scenario Outline: EL-DE-DAY German weekdays: agreement with the date, short names and counted weekdays (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-DE-DAY-009 | Samstag, 16. Oktober 2041 |
      | EL-DE-DAY-022 | Mittwoch, 20. Oktober 2041 |

  Scenario Outline: EL-DE-REL German relative days, offsets, next and last, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-DE-REL-001 | heute | 2041-10-17 00:00:00 |
      | EL-DE-REL-002 | Heute | 2041-10-17 00:00:00 |
      | EL-DE-REL-003 | HEUTE | 2041-10-17 00:00:00 |
      | EL-DE-REL-004 | morgen | 2041-10-18 00:00:00 |
      | EL-DE-REL-005 | Morgen | 2041-10-18 00:00:00 |
      | EL-DE-REL-006 | MORGEN | 2041-10-18 00:00:00 |
      | EL-DE-REL-007 | gestern | 2041-10-16 00:00:00 |
      | EL-DE-REL-008 | Gestern | 2041-10-16 00:00:00 |
      | EL-DE-REL-009 | GESTERN | 2041-10-16 00:00:00 |
      | EL-DE-REL-010 | übermorgen | 2041-10-19 00:00:00 |
      | EL-DE-REL-012 | jetzt | 2041-10-17 09:00:00 |
      | EL-DE-REL-013 | in 3 Tagen | 2041-10-20 09:00:00 |
      | EL-DE-REL-014 | in drei Tagen | 2041-10-20 09:00:00 |
      | EL-DE-REL-015 | vor 3 Tagen | 2041-10-14 09:00:00 |
      | EL-DE-REL-016 | vor drei Tagen | 2041-10-14 09:00:00 |
      | EL-DE-REL-017 | in 2 Wochen | 2041-10-31 09:00:00 |
      | EL-DE-REL-018 | vor 5 Stunden | 2041-10-17 04:00:00 |
      | EL-DE-REL-019 | in 5 Stunden | 2041-10-17 14:00:00 |
      | EL-DE-REL-020 | in 6 Monaten | 2042-04-17 09:00:00 |
      | EL-DE-REL-021 | vor 1 Jahr | 2040-10-17 09:00:00 |
      | EL-DE-REL-023 | nächsten Montag | 2041-10-21 00:00:00 |
      | EL-DE-REL-025 | letzten Montag | 2041-10-14 00:00:00 |
      | EL-DE-REL-027 | nächste Woche | 2041-10-24 00:00:00 |
      | EL-DE-REL-028 | letzten Monat | 2041-09-17 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-DE-REL German relative days, offsets, next and last - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-DE-REL-011 | vorgestern |
      | EL-DE-REL-022 | vor einem Jahr |
      | EL-DE-REL-024 | kommenden Montag |
      | EL-DE-REL-026 | vorigen Montag |
      | EL-DE-REL-029 | nächstes Jahr |

  Scenario Outline: EL-DE-TIME German times of day, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EL-DE-TIME-001 | Mittag | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-DE-TIME-003 | Mitternacht | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-DE-TIME-004 | um Mitternacht | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-DE-TIME-005 | um 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-DE-TIME-006 | um 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-DE-TIME-016 | 17:06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-DE-TIME-019 | 24:00 | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-DE-TIME German times of day - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-DE-TIME-002 | mittags | 2041-10-17 01:02:03 |
      | EL-DE-TIME-008 | um 5:06 Uhr | 2041-10-17 01:02:03 |
      | EL-DE-TIME-009 | um 23:59:59 Uhr | 2041-10-17 01:02:03 |
      | EL-DE-TIME-011 | 5:06 Uhr morgens | 2041-10-17 01:02:03 |
      | EL-DE-TIME-012 | 5:06 Uhr nachmittags | 2041-10-17 01:02:03 |
      | EL-DE-TIME-013 | 17.06 Uhr | 2041-10-17 01:02:03 |
      | EL-DE-TIME-014 | 17 Uhr 06 | 2041-10-17 01:02:03 |
      | EL-DE-TIME-015 | 17 Uhr | 2041-10-17 01:02:03 |

  Scenario Outline: EL-DE-TIME German times of day (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-DE-TIME-007 | um 25:00 | 2041-10-17 01:02:03 |
      | EL-DE-TIME-010 | um 25:00 Uhr | 2041-10-17 01:02:03 |
      | EL-DE-TIME-017 | 5:06 pm | 2041-10-17 01:02:03 |
      | EL-DE-TIME-018 | 5:06 am | 2041-10-17 01:02:03 |

  Scenario Outline: EL-DE-JOIN German dates and relative days joined with a time, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-DE-JOIN-001 | 17. Oktober 2041 um 5:06 | 2041-10-17 05:06:00 |
      | EL-DE-JOIN-002 | um 5:06 17. Oktober 2041 | 2041-10-17 05:06:00 |
      | EL-DE-JOIN-003 | 17. Oktober 2041 17:06:07 | 2041-10-17 17:06:07 |
      | EL-DE-JOIN-004 | Donnerstag, 17. Oktober 2041 17:06 | 2041-10-17 17:06:00 |
      | EL-DE-JOIN-005 | morgen um 5:06 | 2041-10-18 05:06:00 |
      | EL-DE-JOIN-006 | morgen Mittag | 2041-10-18 12:00:00 |
      | EL-DE-JOIN-007 | gestern Mitternacht | 2041-10-16 00:00:00 |
      | EL-DE-JOIN-008 | 17. Oktober 2041 um 5:06 EST | 2041-10-17 05:06:00 |
      | EL-DE-JOIN-009 | Do Okt 17 17:06:07 UTC 2041 | 2041-10-17 17:06:07 |
      | EL-DE-JOIN-010 | 2041-10-17T17:06:07 | 2041-10-17 17:06:07 |
      | EL-DE-JOIN-011 | 17/10/2041 17:06 | 2041-10-17 17:06:00 |
      | EL-DE-JOIN-012 | 17.10.2041 | 2041-10-17 00:00:00 |
      | EL-DE-JOIN-013 | 17.10.2041 17:06 | 2041-10-17 17:06:00 |

  Scenario Outline: EL-DE-DUR German durations in every unit, singular and plural, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EL-DE-DUR-001 | 2 Jahre | 2:0:0:0:0:0:0 | standard |
      | EL-DE-DUR-002 | 3 Monate | 0:3:0:0:0:0:0 | standard |
      | EL-DE-DUR-003 | 4 Wochen | 0:0:4:0:0:0:0 | standard |
      | EL-DE-DUR-004 | 5 Tage | 0:0:0:5:0:0:0 | standard |
      | EL-DE-DUR-005 | 6 Stunden | 0:0:0:0:6:0:0 | standard |
      | EL-DE-DUR-006 | 7 Minuten | 0:0:0:0:0:7:0 | standard |
      | EL-DE-DUR-007 | 8 Sekunden | 0:0:0:0:0:0:8 | standard |
      | EL-DE-DUR-008 | 1 Jahr | 1:0:0:0:0:0:0 | standard |
      | EL-DE-DUR-009 | 1 Monat | 0:1:0:0:0:0:0 | standard |
      | EL-DE-DUR-010 | 1 Woche | 0:0:1:0:0:0:0 | standard |
      | EL-DE-DUR-011 | 1 Tag | 0:0:0:1:0:0:0 | standard |
      | EL-DE-DUR-012 | 1 Stunde | 0:0:0:0:1:0:0 | standard |
      | EL-DE-DUR-013 | 1 Minute | 0:0:0:0:0:1:0 | standard |
      | EL-DE-DUR-014 | 1 Sekunde | 0:0:0:0:0:0:1 | standard |
      | EL-DE-DUR-016 | 2 Tage 3 Stunden | 0:0:0:2:3:0:0 | standard |
      | EL-DE-DUR-019 | vor 3 Tagen | 0:0:0:-3:0:0:0 | standard |
      | EL-DE-DUR-020 | in 3 Tagen | 0:0:0:3:0:0:0 | standard |
      | EL-DE-DUR-021 | 5 TAGE | 0:0:0:5:0:0:0 | standard |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-DE-DUR German durations in every unit, singular and plural - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-DE-DUR-015 | 2 Tage und 3 Stunden |
      | EL-DE-DUR-017 | 5 Arbeitstage |
      | EL-DE-DUR-018 | 5 Werktage |

  Scenario Outline: EL-DE-REP German repetitions, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | text | from | to | dates |
      | EL-DE-REP-001 | jeden Tag | 2041-10-30 | 2041-11-02 | 2041-10-30, 2041-10-31, 2041-11-01, 2041-11-02 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-DE-REP German repetitions - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | text | from | to |
      | EL-DE-REP-002 | täglich | 2041-10-30 | 2041-11-02 |
      | EL-DE-REP-003 | alle 3 Tage | 2041-10-28 | 2041-11-05 |
      | EL-DE-REP-004 | jeden dritten Tag | 2041-10-28 | 2041-11-05 |
      | EL-DE-REP-005 | letzter Tag jeden Monats | 2041-01-01 | 2041-04-30 |

  Scenario Outline: EL-DE-OUT German names and ordinals in written dates, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "German"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EL-DE-OUT-001 | 2041-01-01 | %A %e %B | Dienstag {U+0020}1 Januar |
      | EL-DE-OUT-002 | 2041-01-01 | %a %b | Di Jän |
      | EL-DE-OUT-003 | 2041-02-04 | %A %e %B | Montag {U+0020}4 Februar |
      | EL-DE-OUT-004 | 2041-02-04 | %a %b | Mo Feb |
      | EL-DE-OUT-005 | 2041-03-07 | %A %e %B | Donnerstag {U+0020}7 März |
      | EL-DE-OUT-006 | 2041-03-07 | %a %b | Do Mär |
      | EL-DE-OUT-007 | 2041-04-10 | %A %e %B | Mittwoch 10 April |
      | EL-DE-OUT-008 | 2041-04-10 | %a %b | Mi Apr |
      | EL-DE-OUT-009 | 2041-05-13 | %A %e %B | Montag 13 Mai |
      | EL-DE-OUT-010 | 2041-05-13 | %a %b | Mo Mai |
      | EL-DE-OUT-011 | 2041-06-16 | %A %e %B | Sonntag 16 Juni |
      | EL-DE-OUT-012 | 2041-06-16 | %a %b | So Jun |
      | EL-DE-OUT-013 | 2041-07-19 | %A %e %B | Freitag 19 Juli |
      | EL-DE-OUT-014 | 2041-07-19 | %a %b | Fr Jul |
      | EL-DE-OUT-015 | 2041-08-22 | %A %e %B | Donnerstag 22 August |
      | EL-DE-OUT-016 | 2041-08-22 | %a %b | Do Aug |
      | EL-DE-OUT-017 | 2041-09-25 | %A %e %B | Mittwoch 25 September |
      | EL-DE-OUT-018 | 2041-09-25 | %a %b | Mi Sep |
      | EL-DE-OUT-019 | 2041-10-28 | %A %e %B | Montag 28 Oktober |
      | EL-DE-OUT-020 | 2041-10-28 | %a %b | Mo Okt |
      | EL-DE-OUT-021 | 2041-11-28 | %A %e %B | Donnerstag 28 November |
      | EL-DE-OUT-022 | 2041-11-28 | %a %b | Do Nov |
      | EL-DE-OUT-023 | 2041-12-28 | %A %e %B | Samstag 28 Dezember |
      | EL-DE-OUT-024 | 2041-12-28 | %a %b | Sa Dez |
      | EL-DE-OUT-025 | 2041-10-01 | %E | 1. |
      | EL-DE-OUT-026 | 2041-10-03 | %E | 3. |
      | EL-DE-OUT-027 | 2041-10-21 | %E | 21. |
      | EL-DE-OUT-028 | 2041-10-22 | %E | 22. |
      | EL-DE-OUT-029 | 2041-10-23 | %E | 23. |
      | EL-DE-OUT-030 | 2041-10-31 | %E | 31. |
