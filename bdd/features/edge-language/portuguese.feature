@edge-language @portable @reference-observed
Feature: Portuguese text a native speaker would write
  The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.
  The wording comes from general knowledge of the language, not from the library.
  Scenarios tagged wording-not-understood keep the refusal of usual wording.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-PT-DATE Portuguese dates: every month, short names, accents and impossible days - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-PT-DATE-001 | 31 de janeiro de 2041 |
      | EL-PT-DATE-003 | 28 de fevereiro de 2041 |
      | EL-PT-DATE-006 | 31 de março de 2041 |
      | EL-PT-DATE-009 | 31 marc{U+0327}o 2041 |
      | EL-PT-DATE-010 | 30 de abril de 2041 |
      | EL-PT-DATE-012 | 31 de maio de 2041 |
      | EL-PT-DATE-014 | 30 de junho de 2041 |
      | EL-PT-DATE-016 | 31 de julho de 2041 |
      | EL-PT-DATE-018 | 31 de agosto de 2041 |
      | EL-PT-DATE-020 | 30 de setembro de 2041 |
      | EL-PT-DATE-022 | 31 de outubro de 2041 |
      | EL-PT-DATE-025 | 30 de novembro de 2041 |
      | EL-PT-DATE-027 | 31 de dezembro de 2041 |
      | EL-PT-DATE-032 | 1º de outubro de 2041 |
      | EL-PT-DATE-033 | 2 de outubro de 2041 |
      | EL-PT-DATE-034 | 3 de outubro de 2041 |

  Scenario Outline: EL-PT-DATE Portuguese dates: every month, short names, accents and impossible days, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-PT-DATE-002 | 31 jan 2041 | 2041-01-31 00:00:00 |
      | EL-PT-DATE-004 | 28 fev 2041 | 2041-02-28 00:00:00 |
      | EL-PT-DATE-005 | 28 FEVEREIRO 2041 | 2041-02-28 00:00:00 |
      | EL-PT-DATE-007 | 31 mar 2041 | 2041-03-31 00:00:00 |
      | EL-PT-DATE-008 | 31 marco 2041 | 2041-03-31 00:00:00 |
      | EL-PT-DATE-011 | 30 abr 2041 | 2041-04-30 00:00:00 |
      | EL-PT-DATE-013 | 31 mai 2041 | 2041-05-31 00:00:00 |
      | EL-PT-DATE-015 | 30 jun 2041 | 2041-06-30 00:00:00 |
      | EL-PT-DATE-017 | 31 jul 2041 | 2041-07-31 00:00:00 |
      | EL-PT-DATE-019 | 31 ago 2041 | 2041-08-31 00:00:00 |
      | EL-PT-DATE-021 | 30 set 2041 | 2041-09-30 00:00:00 |
      | EL-PT-DATE-023 | 31 out 2041 | 2041-10-31 00:00:00 |
      | EL-PT-DATE-024 | 31 OUTUBRO 2041 | 2041-10-31 00:00:00 |
      | EL-PT-DATE-026 | 30 nov 2041 | 2041-11-30 00:00:00 |
      | EL-PT-DATE-028 | 31 dez 2041 | 2041-12-31 00:00:00 |

  Scenario Outline: EL-PT-DATE Portuguese dates: every month, short names, accents and impossible days (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-PT-DATE-029 | 29 de fevereiro de 2041 |
      | EL-PT-DATE-030 | 31 de abril de 2041 |
      | EL-PT-DATE-031 | 32 de outubro de 2041 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-PT-DAY Portuguese weekdays: agreement with the date, short names and counted weekdays - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-PT-DAY-001 | segunda-feira, 14 de outubro de 2041 |
      | EL-PT-DAY-004 | terça-feira, 15 de outubro de 2041 |
      | EL-PT-DAY-008 | quarta-feira, 16 de outubro de 2041 |
      | EL-PT-DAY-012 | quinta-feira, 17 de outubro de 2041 |
      | EL-PT-DAY-015 | sexta-feira, 18 de outubro de 2041 |
      | EL-PT-DAY-018 | sábado, 19 de outubro de 2041 |
      | EL-PT-DAY-022 | domingo, 20 de outubro de 2041 |
      | EL-PT-DAY-026 | primeira segunda-feira de outubro de 2041 |
      | EL-PT-DAY-027 | última segunda-feira de outubro de 2041 |

  Scenario Outline: EL-PT-DAY Portuguese weekdays: agreement with the date, short names and counted weekdays, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-PT-DAY-002 | seg 14 outubro 2041 | 2041-10-14 00:00:00 |
      | EL-PT-DAY-003 | segunda-feira | 2041-10-14 00:00:00 |
      | EL-PT-DAY-005 | ter 15 outubro 2041 | 2041-10-15 00:00:00 |
      | EL-PT-DAY-006 | terça-feira | 2041-10-15 00:00:00 |
      | EL-PT-DAY-007 | terca-feira 15 outubro 2041 | 2041-10-15 00:00:00 |
      | EL-PT-DAY-009 | qua 16 outubro 2041 | 2041-10-16 00:00:00 |
      | EL-PT-DAY-011 | quarta-feira | 2041-10-16 00:00:00 |
      | EL-PT-DAY-013 | qui 17 outubro 2041 | 2041-10-17 00:00:00 |
      | EL-PT-DAY-014 | quinta-feira | 2041-10-17 00:00:00 |
      | EL-PT-DAY-016 | sex 18 outubro 2041 | 2041-10-18 00:00:00 |
      | EL-PT-DAY-017 | sexta-feira | 2041-10-18 00:00:00 |
      | EL-PT-DAY-019 | sáb 19 outubro 2041 | 2041-10-19 00:00:00 |
      | EL-PT-DAY-020 | sábado | 2041-10-19 00:00:00 |
      | EL-PT-DAY-021 | sabado 19 outubro 2041 | 2041-10-19 00:00:00 |
      | EL-PT-DAY-023 | dom 20 outubro 2041 | 2041-10-20 00:00:00 |
      | EL-PT-DAY-025 | domingo | 2041-10-20 00:00:00 |

  Scenario Outline: EL-PT-DAY Portuguese weekdays: agreement with the date, short names and counted weekdays (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-PT-DAY-010 | sábado, 16 de outubro de 2041 |
      | EL-PT-DAY-024 | quarta-feira, 20 de outubro de 2041 |

  Scenario Outline: EL-PT-REL Portuguese relative days, offsets, next and last, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-PT-REL-001 | hoje | 2041-10-17 00:00:00 |
      | EL-PT-REL-002 | Hoje | 2041-10-17 00:00:00 |
      | EL-PT-REL-003 | HOJE | 2041-10-17 00:00:00 |
      | EL-PT-REL-004 | amanhã | 2041-10-18 00:00:00 |
      | EL-PT-REL-005 | Amanhã | 2041-10-18 00:00:00 |
      | EL-PT-REL-006 | AMANHÃ | 2041-10-18 00:00:00 |
      | EL-PT-REL-007 | amanha | 2041-10-18 00:00:00 |
      | EL-PT-REL-008 | ontem | 2041-10-16 00:00:00 |
      | EL-PT-REL-009 | Ontem | 2041-10-16 00:00:00 |
      | EL-PT-REL-010 | ONTEM | 2041-10-16 00:00:00 |
      | EL-PT-REL-013 | agora | 2041-10-17 09:00:00 |
      | EL-PT-REL-014 | em 3 dias | 2041-10-20 09:00:00 |
      | EL-PT-REL-018 | em 2 semanas | 2041-10-31 09:00:00 |
      | EL-PT-REL-022 | em 5 horas | 2041-10-17 14:00:00 |
      | EL-PT-REL-023 | em 6 meses | 2042-04-17 09:00:00 |
      | EL-PT-REL-026 | próxima segunda-feira | 2041-10-21 00:00:00 |
      | EL-PT-REL-027 | próxima segunda | 2041-10-21 00:00:00 |
      | EL-PT-REL-028 | última segunda-feira | 2041-10-14 00:00:00 |
      | EL-PT-REL-030 | próxima semana | 2041-10-24 00:00:00 |
      | EL-PT-REL-033 | último mês | 2041-09-17 00:00:00 |
      | EL-PT-REL-034 | próximo ano | 2042-10-17 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-PT-REL Portuguese relative days, offsets, next and last - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-PT-REL-011 | depois de amanhã |
      | EL-PT-REL-012 | anteontem |
      | EL-PT-REL-015 | daqui a 3 dias |
      | EL-PT-REL-016 | há 3 dias |
      | EL-PT-REL-017 | 3 dias atrás |
      | EL-PT-REL-019 | daqui a 2 semanas |
      | EL-PT-REL-020 | há 5 horas |
      | EL-PT-REL-021 | 5 horas atrás |
      | EL-PT-REL-024 | há 1 ano |
      | EL-PT-REL-025 | 1 ano atrás |
      | EL-PT-REL-029 | segunda-feira passada |
      | EL-PT-REL-031 | semana que vem |
      | EL-PT-REL-032 | mês passado |
      | EL-PT-REL-035 | ano que vem |

  Scenario Outline: EL-PT-TIME Portuguese times of day, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EL-PT-TIME-001 | meio-dia | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-PT-TIME-003 | meia-noite | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-PT-TIME-005 | às 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-PT-TIME-006 | às 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-PT-TIME-012 | 17:06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-PT-TIME-013 | 5:06 pm | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-PT-TIME-014 | 5:06 am | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-PT-TIME-015 | 24:00 | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-PT-TIME Portuguese times of day - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-PT-TIME-002 | ao meio-dia | 2041-10-17 01:02:03 |
      | EL-PT-TIME-004 | à meia-noite | 2041-10-17 01:02:03 |
      | EL-PT-TIME-008 | 5:06 da manhã | 2041-10-17 01:02:03 |
      | EL-PT-TIME-009 | 5:06 da tarde | 2041-10-17 01:02:03 |
      | EL-PT-TIME-010 | 17h06 | 2041-10-17 01:02:03 |
      | EL-PT-TIME-011 | 17h | 2041-10-17 01:02:03 |

  Scenario Outline: EL-PT-TIME Portuguese times of day (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-PT-TIME-007 | às 25:00 | 2041-10-17 01:02:03 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-PT-JOIN Portuguese dates and relative days joined with a time - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-PT-JOIN-001 | 17 de outubro de 2041 às 5:06 |
      | EL-PT-JOIN-002 | às 5:06 17 de outubro de 2041 |
      | EL-PT-JOIN-003 | 17 de outubro de 2041 17:06:07 |
      | EL-PT-JOIN-004 | quinta-feira, 17 de outubro de 2041 17:06 |
      | EL-PT-JOIN-008 | 17 de outubro de 2041 às 5:06 EST |

  Scenario Outline: EL-PT-JOIN Portuguese dates and relative days joined with a time, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-PT-JOIN-005 | amanhã às 5:06 | 2041-10-18 05:06:00 |
      | EL-PT-JOIN-006 | amanhã meio-dia | 2041-10-18 12:00:00 |
      | EL-PT-JOIN-007 | ontem meia-noite | 2041-10-16 00:00:00 |
      | EL-PT-JOIN-009 | qui out 17 17:06:07 UTC 2041 | 2041-10-17 17:06:07 |
      | EL-PT-JOIN-010 | 2041-10-17T17:06:07 | 2041-10-17 17:06:07 |
      | EL-PT-JOIN-011 | 17/10/2041 17:06 | 2041-10-17 17:06:00 |
      | EL-PT-JOIN-012 | 17.10.2041 | 2041-10-17 00:00:00 |
      | EL-PT-JOIN-013 | 17.10.2041 17:06 | 2041-10-17 17:06:00 |

  Scenario Outline: EL-PT-DUR Portuguese durations in every unit, singular and plural, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EL-PT-DUR-001 | 2 anos | 2:0:0:0:0:0:0 | standard |
      | EL-PT-DUR-002 | 3 meses | 0:3:0:0:0:0:0 | standard |
      | EL-PT-DUR-003 | 4 semanas | 0:0:4:0:0:0:0 | standard |
      | EL-PT-DUR-004 | 5 dias | 0:0:0:5:0:0:0 | standard |
      | EL-PT-DUR-005 | 6 horas | 0:0:0:0:6:0:0 | standard |
      | EL-PT-DUR-006 | 7 minutos | 0:0:0:0:0:7:0 | standard |
      | EL-PT-DUR-007 | 8 segundos | 0:0:0:0:0:0:8 | standard |
      | EL-PT-DUR-008 | 1 ano | 1:0:0:0:0:0:0 | standard |
      | EL-PT-DUR-009 | 1 mês | 0:1:0:0:0:0:0 | standard |
      | EL-PT-DUR-010 | 1 semana | 0:0:1:0:0:0:0 | standard |
      | EL-PT-DUR-011 | 1 dia | 0:0:0:1:0:0:0 | standard |
      | EL-PT-DUR-012 | 1 hora | 0:0:0:0:1:0:0 | standard |
      | EL-PT-DUR-013 | 1 minuto | 0:0:0:0:0:1:0 | standard |
      | EL-PT-DUR-014 | 1 segundo | 0:0:0:0:0:0:1 | standard |
      | EL-PT-DUR-016 | 2 dias 3 horas | 0:0:0:2:3:0:0 | standard |
      | EL-PT-DUR-019 | em 3 dias | 0:0:0:3:0:0:0 | standard |
      | EL-PT-DUR-020 | 5 DIAS | 0:0:0:5:0:0:0 | standard |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-PT-DUR Portuguese durations in every unit, singular and plural - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-PT-DUR-015 | 2 dias e 3 horas |
      | EL-PT-DUR-017 | 5 dias úteis |
      | EL-PT-DUR-018 | há 3 dias |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-PT-REP Portuguese repetitions - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | text | from | to |
      | EL-PT-REP-001 | todos os dias | 2041-10-30 | 2041-11-02 |
      | EL-PT-REP-003 | a cada 3 dias | 2041-10-28 | 2041-11-05 |
      | EL-PT-REP-005 | último dia de cada mês | 2041-01-01 | 2041-04-30 |

  Scenario Outline: EL-PT-REP Portuguese repetitions, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | text | from | to | dates |
      | EL-PT-REP-002 | cada dia | 2041-10-30 | 2041-11-02 | 2041-10-30, 2041-10-31, 2041-11-01, 2041-11-02 |
      | EL-PT-REP-004 | cada 3 dias | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |

  @observed-compatibility
  Scenario Outline: EL-PT-OUT Portuguese names and ordinals in written dates - readings that differ from plain expectation, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written | note |
      | EL-PT-OUT-001 | 2041-01-01 | %A %e %B | terça {U+0020}1 Janeiro | the short everyday weekday name is written |
      | EL-PT-OUT-003 | 2041-02-04 | %A %e %B | segunda {U+0020}4 Fevereiro | the short everyday weekday name is written |
      | EL-PT-OUT-005 | 2041-03-07 | %A %e %B | quinta {U+0020}7 Março | the short everyday weekday name is written |
      | EL-PT-OUT-007 | 2041-04-10 | %A %e %B | quarta 10 Abril | the short everyday weekday name is written |
      | EL-PT-OUT-009 | 2041-05-13 | %A %e %B | segunda 13 Maio | the short everyday weekday name is written |
      | EL-PT-OUT-013 | 2041-07-19 | %A %e %B | sexta 19 Julho | the short everyday weekday name is written |
      | EL-PT-OUT-015 | 2041-08-22 | %A %e %B | quinta 22 Agosto | the short everyday weekday name is written |
      | EL-PT-OUT-017 | 2041-09-25 | %A %e %B | quarta 25 Setembro | the short everyday weekday name is written |
      | EL-PT-OUT-019 | 2041-10-28 | %A %e %B | segunda 28 Outubro | the short everyday weekday name is written |
      | EL-PT-OUT-021 | 2041-11-28 | %A %e %B | quinta 28 Novembro | the short everyday weekday name is written |

  Scenario Outline: EL-PT-OUT Portuguese names and ordinals in written dates, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Portuguese"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EL-PT-OUT-002 | 2041-01-01 | %a %b | ter Jan |
      | EL-PT-OUT-004 | 2041-02-04 | %a %b | seg Fev |
      | EL-PT-OUT-006 | 2041-03-07 | %a %b | qui Mar |
      | EL-PT-OUT-008 | 2041-04-10 | %a %b | qua Abr |
      | EL-PT-OUT-010 | 2041-05-13 | %a %b | seg Mai |
      | EL-PT-OUT-011 | 2041-06-16 | %A %e %B | domingo 16 Junho |
      | EL-PT-OUT-012 | 2041-06-16 | %a %b | dom Jun |
      | EL-PT-OUT-014 | 2041-07-19 | %a %b | sex Jul |
      | EL-PT-OUT-016 | 2041-08-22 | %a %b | qui Ago |
      | EL-PT-OUT-018 | 2041-09-25 | %a %b | qua Set |
      | EL-PT-OUT-020 | 2041-10-28 | %a %b | seg Out |
      | EL-PT-OUT-022 | 2041-11-28 | %a %b | qui Nov |
      | EL-PT-OUT-023 | 2041-12-28 | %A %e %B | sábado 28 Dezembro |
      | EL-PT-OUT-024 | 2041-12-28 | %a %b | sáb Dez |
      | EL-PT-OUT-025 | 2041-10-01 | %E | 1º |
      | EL-PT-OUT-026 | 2041-10-03 | %E | 3º |
      | EL-PT-OUT-027 | 2041-10-21 | %E | 21º |
      | EL-PT-OUT-028 | 2041-10-22 | %E | 22º |
      | EL-PT-OUT-029 | 2041-10-23 | %E | 23º |
      | EL-PT-OUT-030 | 2041-10-31 | %E | 31º |
