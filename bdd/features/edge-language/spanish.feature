@edge-language @portable @reference-observed
Feature: Spanish text a native speaker would write
  The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.
  The wording comes from general knowledge of the language, not from the library.
  Scenarios tagged wording-not-understood keep the refusal of usual wording.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EL-ES-DATE Spanish dates: every month, short names, accents and impossible days, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-ES-DATE-001 | 31 de enero de 2041 | 2041-01-31 00:00:00 |
      | EL-ES-DATE-002 | 31 ene 2041 | 2041-01-31 00:00:00 |
      | EL-ES-DATE-003 | 28 de febrero de 2041 | 2041-02-28 00:00:00 |
      | EL-ES-DATE-004 | 28 feb 2041 | 2041-02-28 00:00:00 |
      | EL-ES-DATE-005 | 28 FEBRERO 2041 | 2041-02-28 00:00:00 |
      | EL-ES-DATE-006 | 31 de marzo de 2041 | 2041-03-31 00:00:00 |
      | EL-ES-DATE-008 | 30 de abril de 2041 | 2041-04-30 00:00:00 |
      | EL-ES-DATE-009 | 30 abr 2041 | 2041-04-30 00:00:00 |
      | EL-ES-DATE-010 | 31 de mayo de 2041 | 2041-05-31 00:00:00 |
      | EL-ES-DATE-011 | 31 may 2041 | 2041-05-31 00:00:00 |
      | EL-ES-DATE-012 | 30 de junio de 2041 | 2041-06-30 00:00:00 |
      | EL-ES-DATE-013 | 30 jun 2041 | 2041-06-30 00:00:00 |
      | EL-ES-DATE-014 | 31 de julio de 2041 | 2041-07-31 00:00:00 |
      | EL-ES-DATE-015 | 31 jul 2041 | 2041-07-31 00:00:00 |
      | EL-ES-DATE-016 | 31 de agosto de 2041 | 2041-08-31 00:00:00 |
      | EL-ES-DATE-017 | 31 ago 2041 | 2041-08-31 00:00:00 |
      | EL-ES-DATE-018 | 30 de septiembre de 2041 | 2041-09-30 00:00:00 |
      | EL-ES-DATE-019 | 30 sep 2041 | 2041-09-30 00:00:00 |
      | EL-ES-DATE-020 | 31 de octubre de 2041 | 2041-10-31 00:00:00 |
      | EL-ES-DATE-021 | 31 oct 2041 | 2041-10-31 00:00:00 |
      | EL-ES-DATE-022 | 31 OCTUBRE 2041 | 2041-10-31 00:00:00 |
      | EL-ES-DATE-023 | 30 de noviembre de 2041 | 2041-11-30 00:00:00 |
      | EL-ES-DATE-024 | 30 nov 2041 | 2041-11-30 00:00:00 |
      | EL-ES-DATE-025 | 31 de diciembre de 2041 | 2041-12-31 00:00:00 |
      | EL-ES-DATE-026 | 31 dic 2041 | 2041-12-31 00:00:00 |
      | EL-ES-DATE-031 | 2 de octubre de 2041 | 2041-10-02 00:00:00 |
      | EL-ES-DATE-032 | 3 de octubre de 2041 | 2041-10-03 00:00:00 |

  @suspected-bug
  Scenario Outline: EL-ES-DATE Spanish dates: every month, short names, accents and impossible days - suspected defects (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EL-ES-DATE-007 | 31 mar 2041 | the short month name is taken as the weekday; expected 2041-03-31 00:00:00 |

  Scenario Outline: EL-ES-DATE Spanish dates: every month, short names, accents and impossible days (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-ES-DATE-027 | 29 de febrero de 2041 |
      | EL-ES-DATE-028 | 31 de abril de 2041 |
      | EL-ES-DATE-029 | 32 de octubre de 2041 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-ES-DATE Spanish dates: every month, short names, accents and impossible days - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-ES-DATE-030 | 1º de octubre de 2041 |

  Scenario Outline: EL-ES-DAY Spanish weekdays: agreement with the date, short names and counted weekdays, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-ES-DAY-001 | lunes, 14 de octubre de 2041 | 2041-10-14 00:00:00 |
      | EL-ES-DAY-002 | lun 14 octubre 2041 | 2041-10-14 00:00:00 |
      | EL-ES-DAY-003 | lunes | 2041-10-14 00:00:00 |
      | EL-ES-DAY-004 | martes, 15 de octubre de 2041 | 2041-10-15 00:00:00 |
      | EL-ES-DAY-005 | mar 15 octubre 2041 | 2041-10-15 00:00:00 |
      | EL-ES-DAY-006 | martes | 2041-10-15 00:00:00 |
      | EL-ES-DAY-007 | miércoles, 16 de octubre de 2041 | 2041-10-16 00:00:00 |
      | EL-ES-DAY-008 | mié 16 octubre 2041 | 2041-10-16 00:00:00 |
      | EL-ES-DAY-010 | miércoles | 2041-10-16 00:00:00 |
      | EL-ES-DAY-011 | miercoles 16 octubre 2041 | 2041-10-16 00:00:00 |
      | EL-ES-DAY-012 | jueves, 17 de octubre de 2041 | 2041-10-17 00:00:00 |
      | EL-ES-DAY-013 | jue 17 octubre 2041 | 2041-10-17 00:00:00 |
      | EL-ES-DAY-014 | jueves | 2041-10-17 00:00:00 |
      | EL-ES-DAY-015 | viernes, 18 de octubre de 2041 | 2041-10-18 00:00:00 |
      | EL-ES-DAY-016 | vie 18 octubre 2041 | 2041-10-18 00:00:00 |
      | EL-ES-DAY-017 | viernes | 2041-10-18 00:00:00 |
      | EL-ES-DAY-018 | sábado, 19 de octubre de 2041 | 2041-10-19 00:00:00 |
      | EL-ES-DAY-019 | sáb 19 octubre 2041 | 2041-10-19 00:00:00 |
      | EL-ES-DAY-020 | sábado | 2041-10-19 00:00:00 |
      | EL-ES-DAY-021 | sabado 19 octubre 2041 | 2041-10-19 00:00:00 |
      | EL-ES-DAY-022 | domingo, 20 de octubre de 2041 | 2041-10-20 00:00:00 |
      | EL-ES-DAY-023 | dom 20 octubre 2041 | 2041-10-20 00:00:00 |
      | EL-ES-DAY-025 | domingo | 2041-10-20 00:00:00 |
      | EL-ES-DAY-027 | último lunes de octubre de 2041 | 2041-10-28 00:00:00 |

  Scenario Outline: EL-ES-DAY Spanish weekdays: agreement with the date, short names and counted weekdays (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-ES-DAY-009 | sábado, 16 de octubre de 2041 |
      | EL-ES-DAY-024 | miércoles, 20 de octubre de 2041 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-ES-DAY Spanish weekdays: agreement with the date, short names and counted weekdays - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-ES-DAY-026 | primer lunes de octubre de 2041 |

  Scenario Outline: EL-ES-REL Spanish relative days, offsets, next and last, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-ES-REL-001 | hoy | 2041-10-17 00:00:00 |
      | EL-ES-REL-002 | Hoy | 2041-10-17 00:00:00 |
      | EL-ES-REL-003 | HOY | 2041-10-17 00:00:00 |
      | EL-ES-REL-004 | mañana | 2041-10-18 00:00:00 |
      | EL-ES-REL-005 | Mañana | 2041-10-18 00:00:00 |
      | EL-ES-REL-006 | MAÑANA | 2041-10-18 00:00:00 |
      | EL-ES-REL-007 | manana | 2041-10-18 00:00:00 |
      | EL-ES-REL-008 | ayer | 2041-10-16 00:00:00 |
      | EL-ES-REL-009 | Ayer | 2041-10-16 00:00:00 |
      | EL-ES-REL-010 | AYER | 2041-10-16 00:00:00 |
      | EL-ES-REL-014 | ahora | 2041-10-17 09:00:00 |
      | EL-ES-REL-015 | en 3 días | 2041-10-20 09:00:00 |
      | EL-ES-REL-017 | hace 3 días | 2041-10-14 09:00:00 |
      | EL-ES-REL-018 | hace tres días | 2041-10-14 09:00:00 |
      | EL-ES-REL-019 | en 2 semanas | 2041-10-31 09:00:00 |
      | EL-ES-REL-021 | hace 5 horas | 2041-10-17 04:00:00 |
      | EL-ES-REL-022 | en 5 horas | 2041-10-17 14:00:00 |
      | EL-ES-REL-023 | en 6 meses | 2042-04-17 09:00:00 |
      | EL-ES-REL-024 | hace 1 año | 2040-10-17 09:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-ES-REL Spanish relative days, offsets, next and last - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-ES-REL-011 | pasado mañana |
      | EL-ES-REL-012 | anteayer |
      | EL-ES-REL-013 | antes de ayer |
      | EL-ES-REL-016 | dentro de 3 días |
      | EL-ES-REL-020 | dentro de 2 semanas |
      | EL-ES-REL-025 | hace un año |
      | EL-ES-REL-026 | próximo lunes |
      | EL-ES-REL-027 | el próximo lunes |
      | EL-ES-REL-028 | lunes próximo |
      | EL-ES-REL-029 | lunes pasado |
      | EL-ES-REL-030 | el lunes pasado |
      | EL-ES-REL-032 | próxima semana |
      | EL-ES-REL-033 | la próxima semana |
      | EL-ES-REL-034 | mes pasado |
      | EL-ES-REL-035 | el mes pasado |
      | EL-ES-REL-036 | próximo año |
      | EL-ES-REL-037 | el próximo año |

  @suspected-bug
  Scenario Outline: EL-ES-REL Spanish relative days, offsets, next and last - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EL-ES-REL-031 | último lunes | 2041-12-30 00:00:00 | read as the last such weekday of the year; expected 2041-10-14 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-ES-TIME Spanish times of day - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-ES-TIME-001 | mediodía | 2041-10-17 01:02:03 |
      | EL-ES-TIME-002 | al mediodía | 2041-10-17 01:02:03 |
      | EL-ES-TIME-005 | a las 5:06 | 2041-10-17 01:02:03 |
      | EL-ES-TIME-006 | a las 23:59:59 | 2041-10-17 01:02:03 |
      | EL-ES-TIME-008 | 5:06 de la mañana | 2041-10-17 01:02:03 |
      | EL-ES-TIME-009 | 5:06 de la tarde | 2041-10-17 01:02:03 |
      | EL-ES-TIME-011 | 17h06 | 2041-10-17 01:02:03 |

  Scenario Outline: EL-ES-TIME Spanish times of day, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EL-ES-TIME-003 | medianoche | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-ES-TIME-004 | a medianoche | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-ES-TIME-012 | 17:06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-ES-TIME-013 | 5:06 pm | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-ES-TIME-014 | 5:06 am | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-ES-TIME-015 | 24:00 | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |

  Scenario Outline: EL-ES-TIME Spanish times of day (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-ES-TIME-007 | a las 25:00 | 2041-10-17 01:02:03 |

  @suspected-bug
  Scenario Outline: EL-ES-TIME Spanish times of day - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result | note |
      | EL-ES-TIME-010 | 17.06 | 2041-10-17 01:02:03 | 2041-10-17 17:03:36 | the period is read as a decimal mark, so 6 minutes become 3 minutes 36 seconds; expected 2041-10-17 17:06:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-ES-JOIN Spanish dates and relative days joined with a time - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-ES-JOIN-001 | 17 de octubre de 2041 a las 5:06 |
      | EL-ES-JOIN-002 | a las 5:06 17 de octubre de 2041 |
      | EL-ES-JOIN-005 | mañana a las 5:06 |
      | EL-ES-JOIN-006 | mañana mediodía |
      | EL-ES-JOIN-008 | 17 de octubre de 2041 a las 5:06 EST |

  Scenario Outline: EL-ES-JOIN Spanish dates and relative days joined with a time, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-ES-JOIN-003 | 17 de octubre de 2041 17:06:07 | 2041-10-17 17:06:07 |
      | EL-ES-JOIN-004 | jueves, 17 de octubre de 2041 17:06 | 2041-10-17 17:06:00 |
      | EL-ES-JOIN-007 | ayer medianoche | 2041-10-16 00:00:00 |
      | EL-ES-JOIN-009 | jue oct 17 17:06:07 UTC 2041 | 2041-10-17 17:06:07 |
      | EL-ES-JOIN-010 | 2041-10-17T17:06:07 | 2041-10-17 17:06:07 |
      | EL-ES-JOIN-011 | 17/10/2041 17:06 | 2041-10-17 17:06:00 |
      | EL-ES-JOIN-012 | 17.10.2041 | 2041-10-17 00:00:00 |
      | EL-ES-JOIN-013 | 17.10.2041 17:06 | 2041-10-17 17:06:00 |

  Scenario Outline: EL-ES-DUR Spanish durations in every unit, singular and plural, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EL-ES-DUR-001 | 2 años | 2:0:0:0:0:0:0 | standard |
      | EL-ES-DUR-002 | 3 meses | 0:3:0:0:0:0:0 | standard |
      | EL-ES-DUR-003 | 4 semanas | 0:0:4:0:0:0:0 | standard |
      | EL-ES-DUR-004 | 5 días | 0:0:0:5:0:0:0 | standard |
      | EL-ES-DUR-005 | 6 horas | 0:0:0:0:6:0:0 | standard |
      | EL-ES-DUR-006 | 7 minutos | 0:0:0:0:0:7:0 | standard |
      | EL-ES-DUR-007 | 8 segundos | 0:0:0:0:0:0:8 | standard |
      | EL-ES-DUR-008 | 1 año | 1:0:0:0:0:0:0 | standard |
      | EL-ES-DUR-009 | 1 mes | 0:1:0:0:0:0:0 | standard |
      | EL-ES-DUR-010 | 1 semana | 0:0:1:0:0:0:0 | standard |
      | EL-ES-DUR-012 | 1 hora | 0:0:0:0:1:0:0 | standard |
      | EL-ES-DUR-013 | 1 minuto | 0:0:0:0:0:1:0 | standard |
      | EL-ES-DUR-014 | 1 segundo | 0:0:0:0:0:0:1 | standard |
      | EL-ES-DUR-016 | 2 días 3 horas | 0:0:0:2:3:0:0 | standard |
      | EL-ES-DUR-019 | hace 3 días | 0:0:0:-3:0:0:0 | standard |
      | EL-ES-DUR-020 | en 3 días | 0:0:0:3:0:0:0 | standard |
      | EL-ES-DUR-021 | 5 DÍAS | 0:0:0:5:0:0:0 | standard |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-ES-DUR Spanish durations in every unit, singular and plural - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-ES-DUR-011 | 1 día |
      | EL-ES-DUR-015 | 2 días y 3 horas |
      | EL-ES-DUR-017 | 5 días laborables |
      | EL-ES-DUR-018 | 5 días hábiles |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-ES-REP Spanish repetitions - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | text | from | to |
      | EL-ES-REP-001 | cada día | 2041-10-30 | 2041-11-02 |
      | EL-ES-REP-002 | todos los días | 2041-10-30 | 2041-11-02 |
      | EL-ES-REP-005 | último día de cada mes | 2041-01-01 | 2041-04-30 |

  Scenario Outline: EL-ES-REP Spanish repetitions, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | text | from | to | dates |
      | EL-ES-REP-003 | cada 3 días | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |
      | EL-ES-REP-004 | cada tres días | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |

  Scenario Outline: EL-ES-OUT Spanish names and ordinals in written dates, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Spanish"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EL-ES-OUT-001 | 2041-01-01 | %A %e %B | Martes {U+0020}1 Enero |
      | EL-ES-OUT-002 | 2041-01-01 | %a %b | Mar Ene |
      | EL-ES-OUT-003 | 2041-02-04 | %A %e %B | Lunes {U+0020}4 Febrero |
      | EL-ES-OUT-004 | 2041-02-04 | %a %b | Lun Feb |
      | EL-ES-OUT-005 | 2041-03-07 | %A %e %B | Jueves {U+0020}7 Marzo |
      | EL-ES-OUT-006 | 2041-03-07 | %a %b | Jue Mar |
      | EL-ES-OUT-007 | 2041-04-10 | %A %e %B | Miércoles 10 Abril |
      | EL-ES-OUT-008 | 2041-04-10 | %a %b | Mié Abr |
      | EL-ES-OUT-009 | 2041-05-13 | %A %e %B | Lunes 13 Mayo |
      | EL-ES-OUT-010 | 2041-05-13 | %a %b | Lun May |
      | EL-ES-OUT-011 | 2041-06-16 | %A %e %B | Domingo 16 Junio |
      | EL-ES-OUT-012 | 2041-06-16 | %a %b | Dom Jun |
      | EL-ES-OUT-013 | 2041-07-19 | %A %e %B | Viernes 19 Julio |
      | EL-ES-OUT-014 | 2041-07-19 | %a %b | Vie Jul |
      | EL-ES-OUT-015 | 2041-08-22 | %A %e %B | Jueves 22 Agosto |
      | EL-ES-OUT-016 | 2041-08-22 | %a %b | Jue Ago |
      | EL-ES-OUT-017 | 2041-09-25 | %A %e %B | Miércoles 25 Septiembre |
      | EL-ES-OUT-018 | 2041-09-25 | %a %b | Mié Sep |
      | EL-ES-OUT-019 | 2041-10-28 | %A %e %B | Lunes 28 Octubre |
      | EL-ES-OUT-020 | 2041-10-28 | %a %b | Lun Oct |
      | EL-ES-OUT-021 | 2041-11-28 | %A %e %B | Jueves 28 Noviembre |
      | EL-ES-OUT-022 | 2041-11-28 | %a %b | Jue Nov |
      | EL-ES-OUT-023 | 2041-12-28 | %A %e %B | Sábado 28 Diciembre |
      | EL-ES-OUT-024 | 2041-12-28 | %a %b | Sáb Dic |
      | EL-ES-OUT-025 | 2041-10-01 | %E | 1o |
      | EL-ES-OUT-026 | 2041-10-03 | %E | 3o |
      | EL-ES-OUT-027 | 2041-10-21 | %E | 21o |
      | EL-ES-OUT-028 | 2041-10-22 | %E | 22o |
      | EL-ES-OUT-029 | 2041-10-23 | %E | 23o |
      | EL-ES-OUT-030 | 2041-10-31 | %E | 31o |
