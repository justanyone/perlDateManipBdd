@edge-language @portable @reference-observed
Feature: Norwegian text a native speaker would write
  The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.
  The wording comes from general knowledge of the language, not from the library.
  Scenarios tagged wording-not-understood keep the refusal of usual wording.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EL-NO-DATE Norwegian dates: every month, short names, accents and impossible days, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-NO-DATE-001 | 31. januar 2041 | 2041-01-31 00:00:00 |
      | EL-NO-DATE-002 | 31 jan 2041 | 2041-01-31 00:00:00 |
      | EL-NO-DATE-003 | 28. februar 2041 | 2041-02-28 00:00:00 |
      | EL-NO-DATE-004 | 28 feb 2041 | 2041-02-28 00:00:00 |
      | EL-NO-DATE-005 | 28 FEBRUAR 2041 | 2041-02-28 00:00:00 |
      | EL-NO-DATE-006 | 31. mars 2041 | 2041-03-31 00:00:00 |
      | EL-NO-DATE-007 | 31 mar 2041 | 2041-03-31 00:00:00 |
      | EL-NO-DATE-008 | 30. april 2041 | 2041-04-30 00:00:00 |
      | EL-NO-DATE-009 | 30 apr 2041 | 2041-04-30 00:00:00 |
      | EL-NO-DATE-010 | 31. mai 2041 | 2041-05-31 00:00:00 |
      | EL-NO-DATE-011 | 30. juni 2041 | 2041-06-30 00:00:00 |
      | EL-NO-DATE-012 | 30 jun 2041 | 2041-06-30 00:00:00 |
      | EL-NO-DATE-013 | 31. juli 2041 | 2041-07-31 00:00:00 |
      | EL-NO-DATE-014 | 31 jul 2041 | 2041-07-31 00:00:00 |
      | EL-NO-DATE-015 | 31. august 2041 | 2041-08-31 00:00:00 |
      | EL-NO-DATE-016 | 31 aug 2041 | 2041-08-31 00:00:00 |
      | EL-NO-DATE-017 | 30. september 2041 | 2041-09-30 00:00:00 |
      | EL-NO-DATE-018 | 30 sep 2041 | 2041-09-30 00:00:00 |
      | EL-NO-DATE-019 | 31. oktober 2041 | 2041-10-31 00:00:00 |
      | EL-NO-DATE-020 | 31 okt 2041 | 2041-10-31 00:00:00 |
      | EL-NO-DATE-021 | 31 OKTOBER 2041 | 2041-10-31 00:00:00 |
      | EL-NO-DATE-022 | 30. november 2041 | 2041-11-30 00:00:00 |
      | EL-NO-DATE-023 | 30 nov 2041 | 2041-11-30 00:00:00 |
      | EL-NO-DATE-024 | 31. desember 2041 | 2041-12-31 00:00:00 |
      | EL-NO-DATE-025 | 31 des 2041 | 2041-12-31 00:00:00 |
      | EL-NO-DATE-029 | 1. oktober 2041 | 2041-10-01 00:00:00 |
      | EL-NO-DATE-030 | 2. oktober 2041 | 2041-10-02 00:00:00 |
      | EL-NO-DATE-031 | 3. oktober 2041 | 2041-10-03 00:00:00 |

  Scenario Outline: EL-NO-DATE Norwegian dates: every month, short names, accents and impossible days (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-NO-DATE-026 | 29. februar 2041 |
      | EL-NO-DATE-027 | 31. april 2041 |
      | EL-NO-DATE-028 | 32. oktober 2041 |

  Scenario Outline: EL-NO-DAY Norwegian weekdays: agreement with the date, short names and counted weekdays, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-NO-DAY-001 | mandag 14. oktober 2041 | 2041-10-14 00:00:00 |
      | EL-NO-DAY-002 | man 14 oktober 2041 | 2041-10-14 00:00:00 |
      | EL-NO-DAY-003 | mandag | 2041-10-14 00:00:00 |
      | EL-NO-DAY-005 | tir 15 oktober 2041 | 2041-10-15 00:00:00 |
      | EL-NO-DAY-006 | tirsdag | 2041-10-15 00:00:00 |
      | EL-NO-DAY-007 | onsdag 16. oktober 2041 | 2041-10-16 00:00:00 |
      | EL-NO-DAY-008 | ons 16 oktober 2041 | 2041-10-16 00:00:00 |
      | EL-NO-DAY-010 | onsdag | 2041-10-16 00:00:00 |
      | EL-NO-DAY-012 | tor 17 oktober 2041 | 2041-10-17 00:00:00 |
      | EL-NO-DAY-013 | torsdag | 2041-10-17 00:00:00 |
      | EL-NO-DAY-014 | fredag 18. oktober 2041 | 2041-10-18 00:00:00 |
      | EL-NO-DAY-015 | fre 18 oktober 2041 | 2041-10-18 00:00:00 |
      | EL-NO-DAY-016 | fredag | 2041-10-18 00:00:00 |
      | EL-NO-DAY-018 | lør 19 oktober 2041 | 2041-10-19 00:00:00 |
      | EL-NO-DAY-019 | lørdag | 2041-10-19 00:00:00 |
      | EL-NO-DAY-021 | søndag 20. oktober 2041 | 2041-10-20 00:00:00 |
      | EL-NO-DAY-022 | søn 20 oktober 2041 | 2041-10-20 00:00:00 |
      | EL-NO-DAY-024 | søndag | 2041-10-20 00:00:00 |
      | EL-NO-DAY-027 | siste mandag i oktober 2041 | 2041-10-28 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-NO-DAY Norwegian weekdays: agreement with the date, short names and counted weekdays - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-NO-DAY-004 | tirsdag den 15. oktober 2041 |
      | EL-NO-DAY-011 | torsdag den 17. oktober 2041 |
      | EL-NO-DAY-017 | lørdag den 19. oktober 2041 |
      | EL-NO-DAY-020 | lordag 19 oktober 2041 |
      | EL-NO-DAY-025 | sondag 20 oktober 2041 |
      | EL-NO-DAY-026 | første mandag i oktober 2041 |

  Scenario Outline: EL-NO-DAY Norwegian weekdays: agreement with the date, short names and counted weekdays (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-NO-DAY-009 | lørdag 16. oktober 2041 |
      | EL-NO-DAY-023 | onsdag 20. oktober 2041 |

  Scenario Outline: EL-NO-REL Norwegian relative days, offsets, next and last, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-NO-REL-001 | i dag | 2041-10-17 00:00:00 |
      | EL-NO-REL-003 | I dag | 2041-10-17 00:00:00 |
      | EL-NO-REL-004 | I DAG | 2041-10-17 00:00:00 |
      | EL-NO-REL-005 | i morgen | 2041-10-18 00:00:00 |
      | EL-NO-REL-007 | I morgen | 2041-10-18 00:00:00 |
      | EL-NO-REL-008 | I MORGEN | 2041-10-18 00:00:00 |
      | EL-NO-REL-009 | i går | 2041-10-16 00:00:00 |
      | EL-NO-REL-011 | I går | 2041-10-16 00:00:00 |
      | EL-NO-REL-012 | I GÅR | 2041-10-16 00:00:00 |
      | EL-NO-REL-018 | nå | 2041-10-17 09:00:00 |
      | EL-NO-REL-019 | om 3 dager | 2041-10-20 09:00:00 |
      | EL-NO-REL-020 | om tre dager | 2041-10-20 09:00:00 |
      | EL-NO-REL-022 | 3 dager siden | 2041-10-14 09:00:00 |
      | EL-NO-REL-023 | om 2 uker | 2041-10-31 09:00:00 |
      | EL-NO-REL-025 | 5 timer siden | 2041-10-17 04:00:00 |
      | EL-NO-REL-026 | om 5 timer | 2041-10-17 14:00:00 |
      | EL-NO-REL-027 | om 6 måneder | 2042-04-17 09:00:00 |
      | EL-NO-REL-029 | 1 år siden | 2040-10-17 09:00:00 |
      | EL-NO-REL-030 | neste mandag | 2041-10-21 00:00:00 |
      | EL-NO-REL-032 | forrige mandag | 2041-10-14 00:00:00 |
      | EL-NO-REL-033 | neste uke | 2041-10-24 00:00:00 |
      | EL-NO-REL-034 | forrige måned | 2041-09-17 00:00:00 |
      | EL-NO-REL-036 | neste år | 2042-10-17 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-NO-REL Norwegian relative days, offsets, next and last - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-NO-REL-002 | idag |
      | EL-NO-REL-006 | imorgen |
      | EL-NO-REL-010 | igår |
      | EL-NO-REL-013 | i gar |
      | EL-NO-REL-014 | i overmorgen |
      | EL-NO-REL-015 | overmorgen |
      | EL-NO-REL-016 | i forgårs |
      | EL-NO-REL-017 | forgårs |
      | EL-NO-REL-021 | for 3 dager siden |
      | EL-NO-REL-024 | for 5 timer siden |
      | EL-NO-REL-028 | for 1 år siden |
      | EL-NO-REL-031 | sist mandag |
      | EL-NO-REL-035 | sist måned |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-NO-TIME Norwegian times of day - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-NO-TIME-001 | klokken 12 | 2041-10-17 01:02:03 |
      | EL-NO-TIME-002 | middag | 2041-10-17 01:02:03 |
      | EL-NO-TIME-004 | ved midnatt | 2041-10-17 01:02:03 |
      | EL-NO-TIME-011 | 5:06 om morgenen | 2041-10-17 01:02:03 |
      | EL-NO-TIME-012 | 5:06 om ettermiddagen | 2041-10-17 01:02:03 |

  Scenario Outline: EL-NO-TIME Norwegian times of day, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EL-NO-TIME-003 | midnatt | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-NO-TIME-005 | kl. 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-NO-TIME-006 | kl. 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-NO-TIME-008 | klokken 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-NO-TIME-009 | klokken 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-NO-TIME-015 | 17:06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-NO-TIME-018 | 24:00 | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |

  Scenario Outline: EL-NO-TIME Norwegian times of day (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-NO-TIME-007 | kl. 25:00 | 2041-10-17 01:02:03 |
      | EL-NO-TIME-010 | klokken 25:00 | 2041-10-17 01:02:03 |
      | EL-NO-TIME-016 | 5:06 pm | 2041-10-17 01:02:03 |
      | EL-NO-TIME-017 | 5:06 am | 2041-10-17 01:02:03 |

  @suspected-bug
  Scenario Outline: EL-NO-TIME Norwegian times of day - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result | note |
      | EL-NO-TIME-013 | kl. 17.06 | 2041-10-17 01:02:03 | 2041-10-17 17:03:36 | the period is read as a decimal mark, so 6 minutes become 3 minutes 36 seconds; expected 2041-10-17 17:06:00 |
      | EL-NO-TIME-014 | 17.06 | 2041-10-17 01:02:03 | 2041-10-17 17:03:36 | the period is read as a decimal mark, so 6 minutes become 3 minutes 36 seconds; expected 2041-10-17 17:06:00 |

  Scenario Outline: EL-NO-JOIN Norwegian dates and relative days joined with a time, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-NO-JOIN-001 | 17. oktober 2041 kl. 5:06 | 2041-10-17 05:06:00 |
      | EL-NO-JOIN-002 | kl. 5:06 17. oktober 2041 | 2041-10-17 05:06:00 |
      | EL-NO-JOIN-003 | 17. oktober 2041 17:06:07 | 2041-10-17 17:06:07 |
      | EL-NO-JOIN-004 | torsdag 17. oktober 2041 17:06 | 2041-10-17 17:06:00 |
      | EL-NO-JOIN-005 | i morgen kl. 5:06 | 2041-10-18 05:06:00 |
      | EL-NO-JOIN-007 | i går midnatt | 2041-10-16 00:00:00 |
      | EL-NO-JOIN-008 | 17. oktober 2041 kl. 5:06 EST | 2041-10-17 05:06:00 |
      | EL-NO-JOIN-009 | tor okt 17 17:06:07 UTC 2041 | 2041-10-17 17:06:07 |
      | EL-NO-JOIN-010 | 2041-10-17T17:06:07 | 2041-10-17 17:06:07 |
      | EL-NO-JOIN-011 | 17/10/2041 17:06 | 2041-10-17 17:06:00 |
      | EL-NO-JOIN-012 | 17.10.2041 | 2041-10-17 00:00:00 |
      | EL-NO-JOIN-013 | 17.10.2041 17:06 | 2041-10-17 17:06:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-NO-JOIN Norwegian dates and relative days joined with a time - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-NO-JOIN-006 | i morgen klokken 12 |

  Scenario Outline: EL-NO-DUR Norwegian durations in every unit, singular and plural, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EL-NO-DUR-001 | 2 år | 2:0:0:0:0:0:0 | standard |
      | EL-NO-DUR-002 | 3 måneder | 0:3:0:0:0:0:0 | standard |
      | EL-NO-DUR-003 | 4 uker | 0:0:4:0:0:0:0 | standard |
      | EL-NO-DUR-004 | 5 dager | 0:0:0:5:0:0:0 | standard |
      | EL-NO-DUR-005 | 6 timer | 0:0:0:0:6:0:0 | standard |
      | EL-NO-DUR-006 | 7 minutter | 0:0:0:0:0:7:0 | standard |
      | EL-NO-DUR-007 | 8 sekunder | 0:0:0:0:0:0:8 | standard |
      | EL-NO-DUR-008 | 1 år | 1:0:0:0:0:0:0 | standard |
      | EL-NO-DUR-009 | 1 måned | 0:1:0:0:0:0:0 | standard |
      | EL-NO-DUR-010 | 1 uke | 0:0:1:0:0:0:0 | standard |
      | EL-NO-DUR-011 | 1 dag | 0:0:0:1:0:0:0 | standard |
      | EL-NO-DUR-012 | 1 time | 0:0:0:0:1:0:0 | standard |
      | EL-NO-DUR-013 | 1 minutt | 0:0:0:0:0:1:0 | standard |
      | EL-NO-DUR-014 | 1 sekund | 0:0:0:0:0:0:1 | standard |
      | EL-NO-DUR-016 | 2 dager 3 timer | 0:0:0:2:3:0:0 | standard |
      | EL-NO-DUR-020 | om 3 dager | 0:0:0:3:0:0:0 | standard |
      | EL-NO-DUR-021 | 5 DAGER | 0:0:0:5:0:0:0 | standard |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-NO-DUR Norwegian durations in every unit, singular and plural - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-NO-DUR-015 | 2 dager og 3 timer |
      | EL-NO-DUR-017 | 5 virkedager |
      | EL-NO-DUR-019 | for 3 dager siden |

  @suspected-bug
  Scenario Outline: EL-NO-DUR Norwegian durations in every unit, singular and plural - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind | note |
      | EL-NO-DUR-018 | 5 arbeidsdager | 0:0:0:0:0:0:5 | business | five working days are read as five seconds of working time; expected 0:0:0:5:0:0:0 b |

  Scenario Outline: EL-NO-REP Norwegian repetitions, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | text | from | to | dates |
      | EL-NO-REP-001 | hver dag | 2041-10-30 | 2041-11-02 | 2041-10-30, 2041-10-31, 2041-11-01, 2041-11-02 |
      | EL-NO-REP-003 | hver tredje dag | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-NO-REP Norwegian repetitions - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | text | from | to |
      | EL-NO-REP-002 | hver 3. dag | 2041-10-28 | 2041-11-05 |
      | EL-NO-REP-004 | siste dag i hver måned | 2041-01-01 | 2041-04-30 |

  Scenario Outline: EL-NO-OUT Norwegian names and ordinals in written dates, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Norwegian"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EL-NO-OUT-001 | 2041-01-01 | %A %e %B | tirsdag {U+0020}1 januar |
      | EL-NO-OUT-002 | 2041-01-01 | %a %b | tir jan |
      | EL-NO-OUT-003 | 2041-02-04 | %A %e %B | mandag {U+0020}4 februar |
      | EL-NO-OUT-004 | 2041-02-04 | %a %b | man feb |
      | EL-NO-OUT-005 | 2041-03-07 | %A %e %B | torsdag {U+0020}7 mars |
      | EL-NO-OUT-006 | 2041-03-07 | %a %b | tor mar |
      | EL-NO-OUT-007 | 2041-04-10 | %A %e %B | onsdag 10 april |
      | EL-NO-OUT-008 | 2041-04-10 | %a %b | ons apr |
      | EL-NO-OUT-009 | 2041-05-13 | %A %e %B | mandag 13 mai |
      | EL-NO-OUT-010 | 2041-05-13 | %a %b | man mai |
      | EL-NO-OUT-011 | 2041-06-16 | %A %e %B | søndag 16 juni |
      | EL-NO-OUT-012 | 2041-06-16 | %a %b | søn jun |
      | EL-NO-OUT-013 | 2041-07-19 | %A %e %B | fredag 19 juli |
      | EL-NO-OUT-014 | 2041-07-19 | %a %b | fre jul |
      | EL-NO-OUT-015 | 2041-08-22 | %A %e %B | torsdag 22 august |
      | EL-NO-OUT-016 | 2041-08-22 | %a %b | tor aug |
      | EL-NO-OUT-017 | 2041-09-25 | %A %e %B | onsdag 25 september |
      | EL-NO-OUT-018 | 2041-09-25 | %a %b | ons sep |
      | EL-NO-OUT-019 | 2041-10-28 | %A %e %B | mandag 28 oktober |
      | EL-NO-OUT-020 | 2041-10-28 | %a %b | man okt |
      | EL-NO-OUT-021 | 2041-11-28 | %A %e %B | torsdag 28 november |
      | EL-NO-OUT-022 | 2041-11-28 | %a %b | tor nov |
      | EL-NO-OUT-023 | 2041-12-28 | %A %e %B | lørdag 28 desember |
      | EL-NO-OUT-024 | 2041-12-28 | %a %b | lør des |
      | EL-NO-OUT-025 | 2041-10-01 | %E | første |
      | EL-NO-OUT-026 | 2041-10-03 | %E | tredje |
      | EL-NO-OUT-027 | 2041-10-21 | %E | tjueførste |
      | EL-NO-OUT-028 | 2041-10-22 | %E | tjueandre |
      | EL-NO-OUT-029 | 2041-10-23 | %E | tjuetredje |
      | EL-NO-OUT-030 | 2041-10-31 | %E | trettiførste |
