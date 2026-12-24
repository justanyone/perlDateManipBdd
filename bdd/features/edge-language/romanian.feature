@edge-language @portable @reference-observed
Feature: Romanian text a native speaker would write
  The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.
  The wording comes from general knowledge of the language, not from the library.
  Scenarios tagged wording-not-understood keep the refusal of usual wording.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EL-RO-DATE Romanian dates: every month, short names, accents and impossible days, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-RO-DATE-001 | 31 ianuarie 2041 | 2041-01-31 00:00:00 |
      | EL-RO-DATE-002 | 31 ian 2041 | 2041-01-31 00:00:00 |
      | EL-RO-DATE-003 | 28 februarie 2041 | 2041-02-28 00:00:00 |
      | EL-RO-DATE-004 | 28 feb 2041 | 2041-02-28 00:00:00 |
      | EL-RO-DATE-005 | 28 FEBRUARIE 2041 | 2041-02-28 00:00:00 |
      | EL-RO-DATE-006 | 31 martie 2041 | 2041-03-31 00:00:00 |
      | EL-RO-DATE-008 | 30 aprilie 2041 | 2041-04-30 00:00:00 |
      | EL-RO-DATE-009 | 30 apr 2041 | 2041-04-30 00:00:00 |
      | EL-RO-DATE-010 | 31 mai 2041 | 2041-05-31 00:00:00 |
      | EL-RO-DATE-011 | 30 iunie 2041 | 2041-06-30 00:00:00 |
      | EL-RO-DATE-012 | 30 iun 2041 | 2041-06-30 00:00:00 |
      | EL-RO-DATE-013 | 31 iulie 2041 | 2041-07-31 00:00:00 |
      | EL-RO-DATE-014 | 31 iul 2041 | 2041-07-31 00:00:00 |
      | EL-RO-DATE-015 | 31 august 2041 | 2041-08-31 00:00:00 |
      | EL-RO-DATE-016 | 31 aug 2041 | 2041-08-31 00:00:00 |
      | EL-RO-DATE-017 | 30 septembrie 2041 | 2041-09-30 00:00:00 |
      | EL-RO-DATE-018 | 30 sept 2041 | 2041-09-30 00:00:00 |
      | EL-RO-DATE-019 | 31 octombrie 2041 | 2041-10-31 00:00:00 |
      | EL-RO-DATE-020 | 31 oct 2041 | 2041-10-31 00:00:00 |
      | EL-RO-DATE-021 | 31 OCTOMBRIE 2041 | 2041-10-31 00:00:00 |
      | EL-RO-DATE-022 | 30 noiembrie 2041 | 2041-11-30 00:00:00 |
      | EL-RO-DATE-023 | 30 noi 2041 | 2041-11-30 00:00:00 |
      | EL-RO-DATE-024 | 31 decembrie 2041 | 2041-12-31 00:00:00 |
      | EL-RO-DATE-025 | 31 dec 2041 | 2041-12-31 00:00:00 |
      | EL-RO-DATE-029 | 1 octombrie 2041 | 2041-10-01 00:00:00 |
      | EL-RO-DATE-030 | 2 octombrie 2041 | 2041-10-02 00:00:00 |
      | EL-RO-DATE-031 | 3 octombrie 2041 | 2041-10-03 00:00:00 |

  @suspected-bug
  Scenario Outline: EL-RO-DATE Romanian dates: every month, short names, accents and impossible days - suspected defects (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EL-RO-DATE-007 | 31 mar 2041 | the short month name is taken as the weekday; expected 2041-03-31 00:00:00 |

  Scenario Outline: EL-RO-DATE Romanian dates: every month, short names, accents and impossible days (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-RO-DATE-026 | 29 februarie 2041 |
      | EL-RO-DATE-027 | 31 aprilie 2041 |
      | EL-RO-DATE-028 | 32 octombrie 2041 |

  Scenario Outline: EL-RO-DAY Romanian weekdays: agreement with the date, short names and counted weekdays, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-RO-DAY-001 | luni, 14 octombrie 2041 | 2041-10-14 00:00:00 |
      | EL-RO-DAY-002 | lun 14 octombrie 2041 | 2041-10-14 00:00:00 |
      | EL-RO-DAY-003 | luni | 2041-10-14 00:00:00 |
      | EL-RO-DAY-004 | marți, 15 octombrie 2041 | 2041-10-15 00:00:00 |
      | EL-RO-DAY-005 | mar 15 octombrie 2041 | 2041-10-15 00:00:00 |
      | EL-RO-DAY-006 | marți | 2041-10-15 00:00:00 |
      | EL-RO-DAY-007 | marti 15 octombrie 2041 | 2041-10-15 00:00:00 |
      | EL-RO-DAY-008 | miercuri, 16 octombrie 2041 | 2041-10-16 00:00:00 |
      | EL-RO-DAY-009 | mie 16 octombrie 2041 | 2041-10-16 00:00:00 |
      | EL-RO-DAY-011 | miercuri | 2041-10-16 00:00:00 |
      | EL-RO-DAY-012 | joi, 17 octombrie 2041 | 2041-10-17 00:00:00 |
      | EL-RO-DAY-013 | joi 17 octombrie 2041 | 2041-10-17 00:00:00 |
      | EL-RO-DAY-014 | joi | 2041-10-17 00:00:00 |
      | EL-RO-DAY-015 | vineri, 18 octombrie 2041 | 2041-10-18 00:00:00 |
      | EL-RO-DAY-016 | vin 18 octombrie 2041 | 2041-10-18 00:00:00 |
      | EL-RO-DAY-017 | vineri | 2041-10-18 00:00:00 |
      | EL-RO-DAY-018 | sâmbătă, 19 octombrie 2041 | 2041-10-19 00:00:00 |
      | EL-RO-DAY-019 | sâm 19 octombrie 2041 | 2041-10-19 00:00:00 |
      | EL-RO-DAY-020 | sâmbătă | 2041-10-19 00:00:00 |
      | EL-RO-DAY-021 | sambata 19 octombrie 2041 | 2041-10-19 00:00:00 |
      | EL-RO-DAY-022 | duminică, 20 octombrie 2041 | 2041-10-20 00:00:00 |
      | EL-RO-DAY-023 | dum 20 octombrie 2041 | 2041-10-20 00:00:00 |
      | EL-RO-DAY-025 | duminică | 2041-10-20 00:00:00 |
      | EL-RO-DAY-026 | duminica 20 octombrie 2041 | 2041-10-20 00:00:00 |
      | EL-RO-DAY-027 | prima luni din octombrie 2041 | 2041-10-07 00:00:00 |
      | EL-RO-DAY-028 | ultima luni din octombrie 2041 | 2041-10-28 00:00:00 |

  Scenario Outline: EL-RO-DAY Romanian weekdays: agreement with the date, short names and counted weekdays (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-RO-DAY-010 | sâmbătă, 16 octombrie 2041 |
      | EL-RO-DAY-024 | miercuri, 20 octombrie 2041 |

  Scenario Outline: EL-RO-REL Romanian relative days, offsets, next and last, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-RO-REL-001 | astăzi | 2041-10-17 00:00:00 |
      | EL-RO-REL-002 | azi | 2041-10-17 00:00:00 |
      | EL-RO-REL-003 | Astăzi | 2041-10-17 00:00:00 |
      | EL-RO-REL-004 | ASTĂZI | 2041-10-17 00:00:00 |
      | EL-RO-REL-005 | astazi | 2041-10-17 00:00:00 |
      | EL-RO-REL-010 | ieri | 2041-10-16 00:00:00 |
      | EL-RO-REL-011 | Ieri | 2041-10-16 00:00:00 |
      | EL-RO-REL-012 | IERI | 2041-10-16 00:00:00 |
      | EL-RO-REL-014 | alaltăieri | 2041-10-15 00:00:00 |
      | EL-RO-REL-015 | acum | 2041-10-17 09:00:00 |
      | EL-RO-REL-017 | în 3 zile | 2041-10-20 09:00:00 |
      | EL-RO-REL-020 | 3 zile în urmă | 2041-10-14 09:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-RO-REL Romanian relative days, offsets, next and last - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-RO-REL-006 | mâine |
      | EL-RO-REL-007 | Mâine |
      | EL-RO-REL-008 | MÂINE |
      | EL-RO-REL-009 | maine |
      | EL-RO-REL-013 | poimâine |
      | EL-RO-REL-016 | peste 3 zile |
      | EL-RO-REL-018 | peste trei zile |
      | EL-RO-REL-019 | acum 3 zile |
      | EL-RO-REL-021 | peste 2 săptămâni |
      | EL-RO-REL-022 | acum 5 ore |
      | EL-RO-REL-023 | peste 5 ore |
      | EL-RO-REL-024 | peste 6 luni |
      | EL-RO-REL-025 | acum 1 an |
      | EL-RO-REL-026 | acum un an |
      | EL-RO-REL-027 | lunea viitoare |
      | EL-RO-REL-028 | luni viitoare |
      | EL-RO-REL-029 | lunea trecută |
      | EL-RO-REL-030 | luni trecută |
      | EL-RO-REL-031 | săptămâna viitoare |
      | EL-RO-REL-032 | luna trecută |
      | EL-RO-REL-033 | anul viitor |

  Scenario Outline: EL-RO-TIME Romanian times of day, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EL-RO-TIME-001 | amiază | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-RO-TIME-002 | la amiază | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-RO-TIME-003 | miezul nopții | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-RO-TIME-004 | la miezul nopții | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-RO-TIME-005 | la 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-RO-TIME-006 | la 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-RO-TIME-018 | 17:06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-RO-TIME-019 | 5:06 pm | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-RO-TIME-020 | 5:06 am | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-RO-TIME-021 | 24:00 | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |

  Scenario Outline: EL-RO-TIME Romanian times of day (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-RO-TIME-007 | la 25:00 | 2041-10-17 01:02:03 |
      | EL-RO-TIME-010 | la ora 25:00 | 2041-10-17 01:02:03 |
      | EL-RO-TIME-013 | ora 25:00 | 2041-10-17 01:02:03 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-RO-TIME Romanian times of day - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-RO-TIME-008 | la ora 5:06 | 2041-10-17 01:02:03 |
      | EL-RO-TIME-009 | la ora 23:59:59 | 2041-10-17 01:02:03 |
      | EL-RO-TIME-011 | ora 5:06 | 2041-10-17 01:02:03 |
      | EL-RO-TIME-012 | ora 23:59:59 | 2041-10-17 01:02:03 |
      | EL-RO-TIME-014 | 5:06 dimineața | 2041-10-17 01:02:03 |
      | EL-RO-TIME-015 | 5:06 după-amiaza | 2041-10-17 01:02:03 |
      | EL-RO-TIME-017 | ora 17.06 | 2041-10-17 01:02:03 |

  @suspected-bug
  Scenario Outline: EL-RO-TIME Romanian times of day - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result | note |
      | EL-RO-TIME-016 | 17.06 | 2041-10-17 01:02:03 | 2041-10-17 17:03:36 | the period is read as a decimal mark, so 6 minutes become 3 minutes 36 seconds; expected 2041-10-17 17:06:00 |

  Scenario Outline: EL-RO-JOIN Romanian dates and relative days joined with a time, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-RO-JOIN-001 | 17 octombrie 2041 la 5:06 | 2041-10-17 05:06:00 |
      | EL-RO-JOIN-002 | la 5:06 17 octombrie 2041 | 2041-10-17 05:06:00 |
      | EL-RO-JOIN-003 | 17 octombrie 2041 17:06:07 | 2041-10-17 17:06:07 |
      | EL-RO-JOIN-004 | joi, 17 octombrie 2041 17:06 | 2041-10-17 17:06:00 |
      | EL-RO-JOIN-007 | ieri miezul nopții | 2041-10-16 00:00:00 |
      | EL-RO-JOIN-008 | 17 octombrie 2041 la 5:06 EST | 2041-10-17 05:06:00 |
      | EL-RO-JOIN-009 | joi oct 17 17:06:07 UTC 2041 | 2041-10-17 17:06:07 |
      | EL-RO-JOIN-010 | 2041-10-17T17:06:07 | 2041-10-17 17:06:07 |
      | EL-RO-JOIN-011 | 17/10/2041 17:06 | 2041-10-17 17:06:00 |
      | EL-RO-JOIN-012 | 17.10.2041 | 2041-10-17 00:00:00 |
      | EL-RO-JOIN-013 | 17.10.2041 17:06 | 2041-10-17 17:06:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-RO-JOIN Romanian dates and relative days joined with a time - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-RO-JOIN-005 | mâine la 5:06 |
      | EL-RO-JOIN-006 | mâine amiază |

  Scenario Outline: EL-RO-DUR Romanian durations in every unit, singular and plural, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EL-RO-DUR-001 | 2 ani | 2:0:0:0:0:0:0 | standard |
      | EL-RO-DUR-002 | 3 luni | 0:3:0:0:0:0:0 | standard |
      | EL-RO-DUR-004 | 5 zile | 0:0:0:5:0:0:0 | standard |
      | EL-RO-DUR-005 | 6 ore | 0:0:0:0:6:0:0 | standard |
      | EL-RO-DUR-006 | 7 minute | 0:0:0:0:0:7:0 | standard |
      | EL-RO-DUR-007 | 8 secunde | 0:0:0:0:0:0:8 | standard |
      | EL-RO-DUR-008 | 1 an | 1:0:0:0:0:0:0 | standard |
      | EL-RO-DUR-009 | 1 lună | 0:1:0:0:0:0:0 | standard |
      | EL-RO-DUR-011 | 1 zi | 0:0:0:1:0:0:0 | standard |
      | EL-RO-DUR-012 | 1 oră | 0:0:0:0:1:0:0 | standard |
      | EL-RO-DUR-016 | 2 zile 3 ore | 0:0:0:2:3:0:0 | standard |
      | EL-RO-DUR-017 | 5 zile lucrătoare | 0:0:0:5:0:0:0 | business |
      | EL-RO-DUR-020 | 5 ZILE | 0:0:0:5:0:0:0 | standard |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-RO-DUR Romanian durations in every unit, singular and plural - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-RO-DUR-003 | 4 săptămâni |
      | EL-RO-DUR-010 | 1 săptămână |
      | EL-RO-DUR-013 | 1 minut |
      | EL-RO-DUR-014 | 1 secundă |
      | EL-RO-DUR-015 | 2 zile și 3 ore |
      | EL-RO-DUR-018 | acum 3 zile |
      | EL-RO-DUR-019 | peste 3 zile |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-RO-REP Romanian repetitions - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | text | from | to |
      | EL-RO-REP-001 | în fiecare zi | 2041-10-30 | 2041-11-02 |
      | EL-RO-REP-003 | la fiecare 3 zile | 2041-10-28 | 2041-11-05 |
      | EL-RO-REP-004 | o dată la 3 zile | 2041-10-28 | 2041-11-05 |

  Scenario Outline: EL-RO-REP Romanian repetitions, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | text | from | to | dates |
      | EL-RO-REP-002 | fiecare zi | 2041-10-30 | 2041-11-02 | 2041-10-30, 2041-10-31, 2041-11-01, 2041-11-02 |
      | EL-RO-REP-005 | ultima zi din fiecare lună | 2041-01-01 | 2041-04-30 | 2041-01-31, 2041-02-28, 2041-03-31, 2041-04-30 |

  Scenario Outline: EL-RO-OUT Romanian names and ordinals in written dates, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Romanian"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EL-RO-OUT-001 | 2041-01-01 | %A %e %B | marți {U+0020}1 ianuarie |
      | EL-RO-OUT-002 | 2041-01-01 | %a %b | mar ian |
      | EL-RO-OUT-003 | 2041-02-04 | %A %e %B | luni {U+0020}4 februarie |
      | EL-RO-OUT-004 | 2041-02-04 | %a %b | lun feb |
      | EL-RO-OUT-005 | 2041-03-07 | %A %e %B | joi {U+0020}7 martie |
      | EL-RO-OUT-006 | 2041-03-07 | %a %b | joi mart |
      | EL-RO-OUT-007 | 2041-04-10 | %A %e %B | miercuri 10 aprilie |
      | EL-RO-OUT-008 | 2041-04-10 | %a %b | mie apr |
      | EL-RO-OUT-009 | 2041-05-13 | %A %e %B | luni 13 mai |
      | EL-RO-OUT-010 | 2041-05-13 | %a %b | lun mai |
      | EL-RO-OUT-011 | 2041-06-16 | %A %e %B | duminică 16 iunie |
      | EL-RO-OUT-012 | 2041-06-16 | %a %b | dum iun |
      | EL-RO-OUT-013 | 2041-07-19 | %A %e %B | vineri 19 iulie |
      | EL-RO-OUT-014 | 2041-07-19 | %a %b | vin iul |
      | EL-RO-OUT-015 | 2041-08-22 | %A %e %B | joi 22 august |
      | EL-RO-OUT-016 | 2041-08-22 | %a %b | joi aug |
      | EL-RO-OUT-017 | 2041-09-25 | %A %e %B | miercuri 25 septembrie |
      | EL-RO-OUT-018 | 2041-09-25 | %a %b | mie sept |
      | EL-RO-OUT-019 | 2041-10-28 | %A %e %B | luni 28 octombrie |
      | EL-RO-OUT-020 | 2041-10-28 | %a %b | lun oct |
      | EL-RO-OUT-021 | 2041-11-28 | %A %e %B | joi 28 noiembrie |
      | EL-RO-OUT-022 | 2041-11-28 | %a %b | joi nov |
      | EL-RO-OUT-023 | 2041-12-28 | %A %e %B | sâmbătă 28 decembrie |
      | EL-RO-OUT-024 | 2041-12-28 | %a %b | sâm dec |
      | EL-RO-OUT-025 | 2041-10-01 | %E | a 1-a |
      | EL-RO-OUT-026 | 2041-10-03 | %E | a 3-a |
      | EL-RO-OUT-027 | 2041-10-21 | %E | a 21-a |
      | EL-RO-OUT-028 | 2041-10-22 | %E | a 22-a |
      | EL-RO-OUT-029 | 2041-10-23 | %E | a 23-a |
      | EL-RO-OUT-030 | 2041-10-31 | %E | a 31-a |
