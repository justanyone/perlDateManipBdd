@edge-language @portable @reference-observed
Feature: Catalan text a native speaker would write
  The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.
  The wording comes from general knowledge of the language, not from the library.
  Scenarios tagged wording-not-understood keep the refusal of usual wording.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EL-CA-DATE Catalan dates: every month, short names, accents and impossible days, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-CA-DATE-001 | 31 de gener de 2041 | 2041-01-31 00:00:00 |
      | EL-CA-DATE-002 | 31 gen 2041 | 2041-01-31 00:00:00 |
      | EL-CA-DATE-003 | 28 de febrer de 2041 | 2041-02-28 00:00:00 |
      | EL-CA-DATE-004 | 28 febr 2041 | 2041-02-28 00:00:00 |
      | EL-CA-DATE-005 | 28 FEBRER 2041 | 2041-02-28 00:00:00 |
      | EL-CA-DATE-006 | 31 de març de 2041 | 2041-03-31 00:00:00 |
      | EL-CA-DATE-007 | 31 marc 2041 | 2041-03-31 00:00:00 |
      | EL-CA-DATE-009 | 30 de abril de 2041 | 2041-04-30 00:00:00 |
      | EL-CA-DATE-010 | 30 abr 2041 | 2041-04-30 00:00:00 |
      | EL-CA-DATE-011 | 31 de maig de 2041 | 2041-05-31 00:00:00 |
      | EL-CA-DATE-012 | 30 de juny de 2041 | 2041-06-30 00:00:00 |
      | EL-CA-DATE-013 | 31 de juliol de 2041 | 2041-07-31 00:00:00 |
      | EL-CA-DATE-014 | 31 jul 2041 | 2041-07-31 00:00:00 |
      | EL-CA-DATE-015 | 31 de agost de 2041 | 2041-08-31 00:00:00 |
      | EL-CA-DATE-016 | 31 ag 2041 | 2041-08-31 00:00:00 |
      | EL-CA-DATE-017 | 30 de setembre de 2041 | 2041-09-30 00:00:00 |
      | EL-CA-DATE-018 | 30 set 2041 | 2041-09-30 00:00:00 |
      | EL-CA-DATE-019 | 31 de octubre de 2041 | 2041-10-31 00:00:00 |
      | EL-CA-DATE-020 | 31 oct 2041 | 2041-10-31 00:00:00 |
      | EL-CA-DATE-021 | 31 OCTUBRE 2041 | 2041-10-31 00:00:00 |
      | EL-CA-DATE-022 | 30 de novembre de 2041 | 2041-11-30 00:00:00 |
      | EL-CA-DATE-023 | 30 nov 2041 | 2041-11-30 00:00:00 |
      | EL-CA-DATE-024 | 31 de desembre de 2041 | 2041-12-31 00:00:00 |
      | EL-CA-DATE-025 | 31 des 2041 | 2041-12-31 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-CA-DATE Catalan dates: every month, short names, accents and impossible days - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-CA-DATE-008 | 31 marc{U+0327} 2041 |
      | EL-CA-DATE-029 | 1r d'octubre de 2041 |
      | EL-CA-DATE-030 | 2n d'octubre de 2041 |
      | EL-CA-DATE-031 | 3r d'octubre de 2041 |

  Scenario Outline: EL-CA-DATE Catalan dates: every month, short names, accents and impossible days (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-CA-DATE-026 | 29 de febrer de 2041 |
      | EL-CA-DATE-027 | 31 de abril de 2041 |
      | EL-CA-DATE-028 | 32 de octubre de 2041 |

  Scenario Outline: EL-CA-DAY Catalan weekdays: agreement with the date, short names and counted weekdays, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-CA-DAY-001 | dilluns, 14 de octubre de 2041 | 2041-10-14 00:00:00 |
      | EL-CA-DAY-002 | dl 14 octubre 2041 | 2041-10-14 00:00:00 |
      | EL-CA-DAY-003 | dilluns | 2041-10-14 00:00:00 |
      | EL-CA-DAY-004 | dimarts, 15 de octubre de 2041 | 2041-10-15 00:00:00 |
      | EL-CA-DAY-005 | dt 15 octubre 2041 | 2041-10-15 00:00:00 |
      | EL-CA-DAY-006 | dimarts | 2041-10-15 00:00:00 |
      | EL-CA-DAY-007 | dimecres, 16 de octubre de 2041 | 2041-10-16 00:00:00 |
      | EL-CA-DAY-008 | dc 16 octubre 2041 | 2041-10-16 00:00:00 |
      | EL-CA-DAY-010 | dimecres | 2041-10-16 00:00:00 |
      | EL-CA-DAY-011 | dijous, 17 de octubre de 2041 | 2041-10-17 00:00:00 |
      | EL-CA-DAY-012 | dj 17 octubre 2041 | 2041-10-17 00:00:00 |
      | EL-CA-DAY-013 | dijous | 2041-10-17 00:00:00 |
      | EL-CA-DAY-014 | divendres, 18 de octubre de 2041 | 2041-10-18 00:00:00 |
      | EL-CA-DAY-015 | dv 18 octubre 2041 | 2041-10-18 00:00:00 |
      | EL-CA-DAY-016 | divendres | 2041-10-18 00:00:00 |
      | EL-CA-DAY-017 | dissabte, 19 de octubre de 2041 | 2041-10-19 00:00:00 |
      | EL-CA-DAY-018 | ds 19 octubre 2041 | 2041-10-19 00:00:00 |
      | EL-CA-DAY-019 | dissabte | 2041-10-19 00:00:00 |
      | EL-CA-DAY-020 | diumenge, 20 de octubre de 2041 | 2041-10-20 00:00:00 |
      | EL-CA-DAY-021 | dg 20 octubre 2041 | 2041-10-20 00:00:00 |
      | EL-CA-DAY-023 | diumenge | 2041-10-20 00:00:00 |

  Scenario Outline: EL-CA-DAY Catalan weekdays: agreement with the date, short names and counted weekdays (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-CA-DAY-009 | dissabte, 16 de octubre de 2041 |
      | EL-CA-DAY-022 | dimecres, 20 de octubre de 2041 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-CA-DAY Catalan weekdays: agreement with the date, short names and counted weekdays - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-CA-DAY-024 | primer dilluns d'octubre de 2041 |
      | EL-CA-DAY-025 | últim dilluns d'octubre de 2041 |

  @suspected-bug
  Scenario Outline: EL-CA-REL Catalan relative days, offsets, next and last - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EL-CA-REL-001 | avui | 2041-10-17 09:00:00 | today keeps the present time of day, unlike in every other language; expected 2041-10-17 00:00:00 |
      | EL-CA-REL-002 | Avui | 2041-10-17 09:00:00 | today keeps the present time of day, unlike in every other language; expected 2041-10-17 00:00:00 |
      | EL-CA-REL-003 | AVUI | 2041-10-17 09:00:00 | today keeps the present time of day, unlike in every other language; expected 2041-10-17 00:00:00 |

  Scenario Outline: EL-CA-REL Catalan relative days, offsets, next and last, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-CA-REL-004 | demà | 2041-10-18 00:00:00 |
      | EL-CA-REL-005 | Demà | 2041-10-18 00:00:00 |
      | EL-CA-REL-006 | DEMÀ | 2041-10-18 00:00:00 |
      | EL-CA-REL-007 | dema | 2041-10-18 00:00:00 |
      | EL-CA-REL-008 | ahir | 2041-10-16 00:00:00 |
      | EL-CA-REL-009 | Ahir | 2041-10-16 00:00:00 |
      | EL-CA-REL-010 | AHIR | 2041-10-16 00:00:00 |
      | EL-CA-REL-011 | demà passat | 2041-10-19 00:00:00 |
      | EL-CA-REL-013 | ara | 2041-10-17 09:00:00 |
      | EL-CA-REL-014 | d'aquí a 3 dies | 2041-10-20 09:00:00 |
      | EL-CA-REL-016 | fa 3 dies | 2041-10-14 09:00:00 |
      | EL-CA-REL-017 | fa tres dies | 2041-10-14 09:00:00 |
      | EL-CA-REL-018 | d'aquí a 2 setmanes | 2041-10-31 09:00:00 |
      | EL-CA-REL-020 | fa 5 hores | 2041-10-17 04:00:00 |
      | EL-CA-REL-021 | d'aquí a 5 hores | 2041-10-17 14:00:00 |
      | EL-CA-REL-024 | fa 1 any | 2040-10-17 09:00:00 |
      | EL-CA-REL-026 | proper dilluns | 2041-10-21 00:00:00 |
      | EL-CA-REL-027 | dilluns passat | 2041-10-14 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-CA-REL Catalan relative days, offsets, next and last - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-CA-REL-012 | abans-d'ahir |
      | EL-CA-REL-015 | en 3 dies |
      | EL-CA-REL-019 | en 2 setmanes |
      | EL-CA-REL-022 | en 5 hores |
      | EL-CA-REL-023 | d'aquí a 6 mesos |
      | EL-CA-REL-025 | dilluns vinent |
      | EL-CA-REL-028 | la setmana vinent |
      | EL-CA-REL-029 | setmana vinent |
      | EL-CA-REL-030 | el mes passat |
      | EL-CA-REL-031 | mes passat |
      | EL-CA-REL-032 | l'any vinent |
      | EL-CA-REL-033 | any vinent |

  Scenario Outline: EL-CA-TIME Catalan times of day, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EL-CA-TIME-001 | migdia | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-CA-TIME-002 | al migdia | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-CA-TIME-003 | mitjanit | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-CA-TIME-004 | a mitjanit | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-CA-TIME-005 | a les 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-CA-TIME-006 | a les 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-CA-TIME-009 | 5:06 de la tarda | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-CA-TIME-012 | 17:06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-CA-TIME-013 | 5:06 pm | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-CA-TIME-014 | 5:06 am | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-CA-TIME-015 | 24:00 | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |

  Scenario Outline: EL-CA-TIME Catalan times of day (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-CA-TIME-007 | a les 25:00 | 2041-10-17 01:02:03 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-CA-TIME Catalan times of day - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-CA-TIME-008 | 5:06 del matí | 2041-10-17 01:02:03 |
      | EL-CA-TIME-010 | 17h06 | 2041-10-17 01:02:03 |

  @suspected-bug
  Scenario Outline: EL-CA-TIME Catalan times of day - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result | note |
      | EL-CA-TIME-011 | 17.06 | 2041-10-17 01:02:03 | 2041-10-17 17:03:36 | the period is read as a decimal mark, so 6 minutes become 3 minutes 36 seconds; expected 2041-10-17 17:06:00 |

  Scenario Outline: EL-CA-JOIN Catalan dates and relative days joined with a time, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-CA-JOIN-001 | 17 de octubre de 2041 a les 5:06 | 2041-10-17 05:06:00 |
      | EL-CA-JOIN-002 | a les 5:06 17 de octubre de 2041 | 2041-10-17 05:06:00 |
      | EL-CA-JOIN-003 | 17 de octubre de 2041 17:06:07 | 2041-10-17 17:06:07 |
      | EL-CA-JOIN-004 | dijous, 17 de octubre de 2041 17:06 | 2041-10-17 17:06:00 |
      | EL-CA-JOIN-005 | demà a les 5:06 | 2041-10-18 05:06:00 |
      | EL-CA-JOIN-006 | demà migdia | 2041-10-18 12:00:00 |
      | EL-CA-JOIN-007 | ahir mitjanit | 2041-10-16 00:00:00 |
      | EL-CA-JOIN-008 | 17 de octubre de 2041 a les 5:06 EST | 2041-10-17 05:06:00 |
      | EL-CA-JOIN-009 | dj oct 17 17:06:07 UTC 2041 | 2041-10-17 17:06:07 |
      | EL-CA-JOIN-010 | 2041-10-17T17:06:07 | 2041-10-17 17:06:07 |
      | EL-CA-JOIN-011 | 17/10/2041 17:06 | 2041-10-17 17:06:00 |
      | EL-CA-JOIN-012 | 17.10.2041 | 2041-10-17 00:00:00 |
      | EL-CA-JOIN-013 | 17.10.2041 17:06 | 2041-10-17 17:06:00 |

  Scenario Outline: EL-CA-DUR Catalan durations in every unit, singular and plural, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EL-CA-DUR-001 | 2 anys | 2:0:0:0:0:0:0 | standard |
      | EL-CA-DUR-003 | 4 setmanes | 0:0:4:0:0:0:0 | standard |
      | EL-CA-DUR-004 | 5 dies | 0:0:0:5:0:0:0 | standard |
      | EL-CA-DUR-005 | 6 hores | 0:0:0:0:6:0:0 | standard |
      | EL-CA-DUR-006 | 7 minuts | 0:0:0:0:0:7:0 | standard |
      | EL-CA-DUR-007 | 8 segons | 0:0:0:0:0:0:8 | standard |
      | EL-CA-DUR-008 | 1 any | 1:0:0:0:0:0:0 | standard |
      | EL-CA-DUR-009 | 1 mes | 0:1:0:0:0:0:0 | standard |
      | EL-CA-DUR-010 | 1 setmana | 0:0:1:0:0:0:0 | standard |
      | EL-CA-DUR-011 | 1 dia | 0:0:0:1:0:0:0 | standard |
      | EL-CA-DUR-012 | 1 hora | 0:0:0:0:1:0:0 | standard |
      | EL-CA-DUR-013 | 1 minut | 0:0:0:0:0:1:0 | standard |
      | EL-CA-DUR-014 | 1 segon | 0:0:0:0:0:0:1 | standard |
      | EL-CA-DUR-016 | 2 dies 3 hores | 0:0:0:2:3:0:0 | standard |
      | EL-CA-DUR-018 | fa 3 dies | 0:0:0:-3:0:0:0 | standard |
      | EL-CA-DUR-019 | d'aquí a 3 dies | 0:0:0:3:0:0:0 | standard |
      | EL-CA-DUR-020 | 5 DIES | 0:0:0:5:0:0:0 | standard |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-CA-DUR Catalan durations in every unit, singular and plural - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-CA-DUR-002 | 3 mesos |
      | EL-CA-DUR-015 | 2 dies i 3 hores |
      | EL-CA-DUR-017 | 5 dies laborables |

  Scenario Outline: EL-CA-REP Catalan repetitions, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | text | from | to | dates |
      | EL-CA-REP-001 | cada dia | 2041-10-30 | 2041-11-02 | 2041-10-30, 2041-10-31, 2041-11-01, 2041-11-02 |
      | EL-CA-REP-002 | cada 3 dies | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |
      | EL-CA-REP-003 | cada tercer dia | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |
      | EL-CA-REP-004 | últim dia de cada mes | 2041-01-01 | 2041-04-30 | 2041-01-31, 2041-02-28, 2041-03-31, 2041-04-30 |

  Scenario Outline: EL-CA-OUT Catalan names and ordinals in written dates, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Catalan"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EL-CA-OUT-001 | 2041-01-01 | %A %e %B | Dimarts {U+0020}1 Gener |
      | EL-CA-OUT-002 | 2041-01-01 | %a %b | Dmt Gen |
      | EL-CA-OUT-003 | 2041-02-04 | %A %e %B | Dilluns {U+0020}4 Febrer |
      | EL-CA-OUT-004 | 2041-02-04 | %a %b | Dll Feb |
      | EL-CA-OUT-005 | 2041-03-07 | %A %e %B | Dijous {U+0020}7 Març |
      | EL-CA-OUT-006 | 2041-03-07 | %a %b | Dij Mar |
      | EL-CA-OUT-007 | 2041-04-10 | %A %e %B | Dimecres 10 Abril |
      | EL-CA-OUT-008 | 2041-04-10 | %a %b | Dmc Abr |
      | EL-CA-OUT-009 | 2041-05-13 | %A %e %B | Dilluns 13 Maig |
      | EL-CA-OUT-010 | 2041-05-13 | %a %b | Dll Mai |
      | EL-CA-OUT-011 | 2041-06-16 | %A %e %B | Diumenge 16 Juny |
      | EL-CA-OUT-012 | 2041-06-16 | %a %b | Diu Jun |
      | EL-CA-OUT-013 | 2041-07-19 | %A %e %B | Divendres 19 Juliol |
      | EL-CA-OUT-014 | 2041-07-19 | %a %b | Div Jul |
      | EL-CA-OUT-015 | 2041-08-22 | %A %e %B | Dijous 22 Agost |
      | EL-CA-OUT-016 | 2041-08-22 | %a %b | Dij Ago |
      | EL-CA-OUT-017 | 2041-09-25 | %A %e %B | Dimecres 25 Setembre |
      | EL-CA-OUT-018 | 2041-09-25 | %a %b | Dmc Set |
      | EL-CA-OUT-019 | 2041-10-28 | %A %e %B | Dilluns 28 Octubre |
      | EL-CA-OUT-020 | 2041-10-28 | %a %b | Dll Oct |
      | EL-CA-OUT-021 | 2041-11-28 | %A %e %B | Dijous 28 Novembre |
      | EL-CA-OUT-022 | 2041-11-28 | %a %b | Dij Nov |
      | EL-CA-OUT-023 | 2041-12-28 | %A %e %B | Dissabte 28 Desembre |
      | EL-CA-OUT-024 | 2041-12-28 | %a %b | Dis Des |
      | EL-CA-OUT-025 | 2041-10-01 | %E | 1er |
      | EL-CA-OUT-026 | 2041-10-03 | %E | 3r |
      | EL-CA-OUT-027 | 2041-10-21 | %E | 21è |
      | EL-CA-OUT-028 | 2041-10-22 | %E | 22è |
      | EL-CA-OUT-029 | 2041-10-23 | %E | 23è |
      | EL-CA-OUT-030 | 2041-10-31 | %E | 31è |
