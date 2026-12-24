@edge-language @portable @reference-observed
Feature: Polish text a native speaker would write
  The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.
  The wording comes from general knowledge of the language, not from the library.
  Scenarios tagged wording-not-understood keep the refusal of usual wording.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EL-PL-DATE Polish dates: every month, short names, accents and impossible days, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-PL-DATE-001 | 31 stycznia 2041 | 2041-01-31 00:00:00 |
      | EL-PL-DATE-002 | 31 sty 2041 | 2041-01-31 00:00:00 |
      | EL-PL-DATE-003 | 28 lutego 2041 | 2041-02-28 00:00:00 |
      | EL-PL-DATE-004 | 28 lut 2041 | 2041-02-28 00:00:00 |
      | EL-PL-DATE-005 | 28 LUTEGO 2041 | 2041-02-28 00:00:00 |
      | EL-PL-DATE-006 | 31 marca 2041 | 2041-03-31 00:00:00 |
      | EL-PL-DATE-007 | 31 mar 2041 | 2041-03-31 00:00:00 |
      | EL-PL-DATE-008 | 30 kwietnia 2041 | 2041-04-30 00:00:00 |
      | EL-PL-DATE-009 | 30 kwi 2041 | 2041-04-30 00:00:00 |
      | EL-PL-DATE-010 | 31 maja 2041 | 2041-05-31 00:00:00 |
      | EL-PL-DATE-011 | 31 maj 2041 | 2041-05-31 00:00:00 |
      | EL-PL-DATE-012 | 30 czerwca 2041 | 2041-06-30 00:00:00 |
      | EL-PL-DATE-013 | 30 cze 2041 | 2041-06-30 00:00:00 |
      | EL-PL-DATE-014 | 31 lipca 2041 | 2041-07-31 00:00:00 |
      | EL-PL-DATE-015 | 31 lip 2041 | 2041-07-31 00:00:00 |
      | EL-PL-DATE-016 | 31 sierpnia 2041 | 2041-08-31 00:00:00 |
      | EL-PL-DATE-017 | 31 sie 2041 | 2041-08-31 00:00:00 |
      | EL-PL-DATE-018 | 30 września 2041 | 2041-09-30 00:00:00 |
      | EL-PL-DATE-019 | 30 wrz 2041 | 2041-09-30 00:00:00 |
      | EL-PL-DATE-020 | 30 wrzesnia 2041 | 2041-09-30 00:00:00 |
      | EL-PL-DATE-022 | 31 października 2041 | 2041-10-31 00:00:00 |
      | EL-PL-DATE-023 | 31 paź 2041 | 2041-10-31 00:00:00 |
      | EL-PL-DATE-024 | 31 PAŹDZIERNIKA 2041 | 2041-10-31 00:00:00 |
      | EL-PL-DATE-025 | 31 pazdziernika 2041 | 2041-10-31 00:00:00 |
      | EL-PL-DATE-027 | 30 listopada 2041 | 2041-11-30 00:00:00 |
      | EL-PL-DATE-028 | 30 lis 2041 | 2041-11-30 00:00:00 |
      | EL-PL-DATE-029 | 31 grudnia 2041 | 2041-12-31 00:00:00 |
      | EL-PL-DATE-030 | 31 gru 2041 | 2041-12-31 00:00:00 |
      | EL-PL-DATE-034 | 1 października 2041 | 2041-10-01 00:00:00 |
      | EL-PL-DATE-035 | 2 października 2041 | 2041-10-02 00:00:00 |
      | EL-PL-DATE-036 | 3 października 2041 | 2041-10-03 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-PL-DATE Polish dates: every month, short names, accents and impossible days - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-PL-DATE-021 | 30 wrzes{U+0301}nia 2041 |
      | EL-PL-DATE-026 | 31 paz{U+0301}dziernika 2041 |

  Scenario Outline: EL-PL-DATE Polish dates: every month, short names, accents and impossible days (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-PL-DATE-031 | 29 lutego 2041 |
      | EL-PL-DATE-032 | 31 kwietnia 2041 |
      | EL-PL-DATE-033 | 32 października 2041 |

  Scenario Outline: EL-PL-DAY Polish weekdays: agreement with the date, short names and counted weekdays, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-PL-DAY-001 | poniedziałek, 14 października 2041 | 2041-10-14 00:00:00 |
      | EL-PL-DAY-002 | pon 14 października 2041 | 2041-10-14 00:00:00 |
      | EL-PL-DAY-003 | poniedziałek | 2041-10-14 00:00:00 |
      | EL-PL-DAY-004 | poniedzialek 14 października 2041 | 2041-10-14 00:00:00 |
      | EL-PL-DAY-005 | wtorek, 15 października 2041 | 2041-10-15 00:00:00 |
      | EL-PL-DAY-006 | wt 15 października 2041 | 2041-10-15 00:00:00 |
      | EL-PL-DAY-007 | wtorek | 2041-10-15 00:00:00 |
      | EL-PL-DAY-008 | środa, 16 października 2041 | 2041-10-16 00:00:00 |
      | EL-PL-DAY-009 | śr 16 października 2041 | 2041-10-16 00:00:00 |
      | EL-PL-DAY-011 | środa | 2041-10-16 00:00:00 |
      | EL-PL-DAY-012 | sroda 16 października 2041 | 2041-10-16 00:00:00 |
      | EL-PL-DAY-013 | czwartek, 17 października 2041 | 2041-10-17 00:00:00 |
      | EL-PL-DAY-014 | czw 17 października 2041 | 2041-10-17 00:00:00 |
      | EL-PL-DAY-015 | czwartek | 2041-10-17 00:00:00 |
      | EL-PL-DAY-016 | piątek, 18 października 2041 | 2041-10-18 00:00:00 |
      | EL-PL-DAY-018 | piątek | 2041-10-18 00:00:00 |
      | EL-PL-DAY-019 | piatek 18 października 2041 | 2041-10-18 00:00:00 |
      | EL-PL-DAY-020 | sobota, 19 października 2041 | 2041-10-19 00:00:00 |
      | EL-PL-DAY-021 | sob 19 października 2041 | 2041-10-19 00:00:00 |
      | EL-PL-DAY-022 | sobota | 2041-10-19 00:00:00 |
      | EL-PL-DAY-023 | niedziela, 20 października 2041 | 2041-10-20 00:00:00 |
      | EL-PL-DAY-024 | ndz 20 października 2041 | 2041-10-20 00:00:00 |
      | EL-PL-DAY-026 | niedziela | 2041-10-20 00:00:00 |
      | EL-PL-DAY-028 | ostatni poniedziałek października 2041 | 2041-10-28 00:00:00 |

  Scenario Outline: EL-PL-DAY Polish weekdays: agreement with the date, short names and counted weekdays (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-PL-DAY-010 | sobota, 16 października 2041 |
      | EL-PL-DAY-025 | środa, 20 października 2041 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-PL-DAY Polish weekdays: agreement with the date, short names and counted weekdays - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-PL-DAY-017 | pt 18 października 2041 |
      | EL-PL-DAY-027 | pierwszy poniedziałek października 2041 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-PL-REL Polish relative days, offsets, next and last - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-PL-REL-001 | dzisiaj |
      | EL-PL-REL-002 | dziś |
      | EL-PL-REL-003 | Dzisiaj |
      | EL-PL-REL-004 | DZISIAJ |
      | EL-PL-REL-011 | pojutrze |
      | EL-PL-REL-012 | przedwczoraj |
      | EL-PL-REL-018 | za 2 tygodnie |
      | EL-PL-REL-019 | 5 godzin temu |
      | EL-PL-REL-020 | za 5 godzin |
      | EL-PL-REL-023 | rok temu |
      | EL-PL-REL-033 | w przyszłym roku |

  Scenario Outline: EL-PL-REL Polish relative days, offsets, next and last, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-PL-REL-005 | jutro | 2041-10-18 00:00:00 |
      | EL-PL-REL-006 | Jutro | 2041-10-18 00:00:00 |
      | EL-PL-REL-007 | JUTRO | 2041-10-18 00:00:00 |
      | EL-PL-REL-008 | wczoraj | 2041-10-16 00:00:00 |
      | EL-PL-REL-009 | Wczoraj | 2041-10-16 00:00:00 |
      | EL-PL-REL-010 | WCZORAJ | 2041-10-16 00:00:00 |
      | EL-PL-REL-013 | teraz | 2041-10-17 09:00:00 |
      | EL-PL-REL-014 | za 3 dni | 2041-10-20 09:00:00 |
      | EL-PL-REL-015 | za trzy dni | 2041-10-20 09:00:00 |
      | EL-PL-REL-016 | 3 dni temu | 2041-10-14 09:00:00 |
      | EL-PL-REL-017 | trzy dni temu | 2041-10-14 09:00:00 |
      | EL-PL-REL-021 | za 6 miesięcy | 2042-04-17 09:00:00 |
      | EL-PL-REL-024 | następny poniedziałek | 2041-10-21 00:00:00 |
      | EL-PL-REL-025 | w następny poniedziałek | 2041-10-21 00:00:00 |
      | EL-PL-REL-026 | w przyszły poniedziałek | 2041-10-21 00:00:00 |
      | EL-PL-REL-027 | zeszły poniedziałek | 2041-10-14 00:00:00 |
      | EL-PL-REL-028 | w zeszły poniedziałek | 2041-10-14 00:00:00 |
      | EL-PL-REL-030 | w przyszłym tygodniu | 2041-10-24 00:00:00 |
      | EL-PL-REL-031 | następny tydzień | 2041-10-24 00:00:00 |
      | EL-PL-REL-032 | w zeszłym miesiącu | 2041-09-17 00:00:00 |

  @suspected-bug
  Scenario Outline: EL-PL-REL Polish relative days, offsets, next and last - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EL-PL-REL-022 | 1 rok temu | 2041-10-17 08:59:59 | one year ago is read as one second ago; expected 2040-10-17 09:00:00 |
      | EL-PL-REL-029 | ostatni poniedziałek | 2041-12-30 00:00:00 | read as the last such weekday of the year; expected 2041-10-14 00:00:00 |

  Scenario Outline: EL-PL-TIME Polish times of day, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EL-PL-TIME-001 | południe | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-PL-TIME-003 | północ | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-PL-TIME-005 | o 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-PL-TIME-006 | o 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-PL-TIME-018 | 17:06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-PL-TIME-019 | 5:06 pm | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-PL-TIME-020 | 5:06 am | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-PL-TIME-021 | 24:00 | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-PL-TIME Polish times of day - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-PL-TIME-002 | w południe | 2041-10-17 01:02:03 |
      | EL-PL-TIME-004 | o północy | 2041-10-17 01:02:03 |
      | EL-PL-TIME-008 | o godzinie 5:06 | 2041-10-17 01:02:03 |
      | EL-PL-TIME-009 | o godzinie 23:59:59 | 2041-10-17 01:02:03 |
      | EL-PL-TIME-011 | godz. 5:06 | 2041-10-17 01:02:03 |
      | EL-PL-TIME-012 | godz. 23:59:59 | 2041-10-17 01:02:03 |
      | EL-PL-TIME-014 | 5:06 rano | 2041-10-17 01:02:03 |
      | EL-PL-TIME-015 | 5:06 po południu | 2041-10-17 01:02:03 |
      | EL-PL-TIME-017 | godz. 17.06 | 2041-10-17 01:02:03 |

  Scenario Outline: EL-PL-TIME Polish times of day (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-PL-TIME-007 | o 25:00 | 2041-10-17 01:02:03 |
      | EL-PL-TIME-010 | o godzinie 25:00 | 2041-10-17 01:02:03 |
      | EL-PL-TIME-013 | godz. 25:00 | 2041-10-17 01:02:03 |

  @suspected-bug
  Scenario Outline: EL-PL-TIME Polish times of day - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result | note |
      | EL-PL-TIME-016 | 17.06 | 2041-10-17 01:02:03 | 2041-10-17 17:03:36 | the period is read as a decimal mark, so 6 minutes become 3 minutes 36 seconds; expected 2041-10-17 17:06:00 |

  Scenario Outline: EL-PL-JOIN Polish dates and relative days joined with a time, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-PL-JOIN-001 | 17 października 2041 o 5:06 | 2041-10-17 05:06:00 |
      | EL-PL-JOIN-002 | o 5:06 17 października 2041 | 2041-10-17 05:06:00 |
      | EL-PL-JOIN-003 | 17 października 2041 17:06:07 | 2041-10-17 17:06:07 |
      | EL-PL-JOIN-004 | czwartek, 17 października 2041 17:06 | 2041-10-17 17:06:00 |
      | EL-PL-JOIN-005 | jutro o 5:06 | 2041-10-18 05:06:00 |
      | EL-PL-JOIN-006 | jutro południe | 2041-10-18 12:00:00 |
      | EL-PL-JOIN-007 | wczoraj północ | 2041-10-16 00:00:00 |
      | EL-PL-JOIN-008 | 17 października 2041 o 5:06 EST | 2041-10-17 05:06:00 |
      | EL-PL-JOIN-009 | czw paź 17 17:06:07 UTC 2041 | 2041-10-17 17:06:07 |
      | EL-PL-JOIN-010 | 2041-10-17T17:06:07 | 2041-10-17 17:06:07 |
      | EL-PL-JOIN-011 | 17/10/2041 17:06 | 2041-10-17 17:06:00 |
      | EL-PL-JOIN-012 | 17.10.2041 | 2041-10-17 00:00:00 |
      | EL-PL-JOIN-013 | 17.10.2041 17:06 | 2041-10-17 17:06:00 |

  Scenario Outline: EL-PL-DUR Polish durations in every unit, singular and plural, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EL-PL-DUR-001 | 2 lata | 2:0:0:0:0:0:0 | standard |
      | EL-PL-DUR-004 | 5 dni | 0:0:0:5:0:0:0 | standard |
      | EL-PL-DUR-006 | 7 minut | 0:0:0:0:0:7:0 | standard |
      | EL-PL-DUR-007 | 8 sekund | 0:0:0:0:0:0:8 | standard |
      | EL-PL-DUR-008 | 1 rok | 1:0:0:0:0:0:0 | standard |
      | EL-PL-DUR-009 | 1 miesiąc | 0:1:0:0:0:0:0 | standard |
      | EL-PL-DUR-010 | 1 tydzień | 0:0:1:0:0:0:0 | standard |
      | EL-PL-DUR-011 | 1 dzień | 0:0:0:1:0:0:0 | standard |
      | EL-PL-DUR-012 | 1 godzina | 0:0:0:0:1:0:0 | standard |
      | EL-PL-DUR-016 | 2 dni 3 godziny | 0:0:0:2:3:0:0 | standard |
      | EL-PL-DUR-018 | 3 dni temu | 0:0:0:-3:0:0:0 | standard |
      | EL-PL-DUR-019 | za 3 dni | 0:0:0:3:0:0:0 | standard |
      | EL-PL-DUR-020 | 5 DNI | 0:0:0:5:0:0:0 | standard |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-PL-DUR Polish durations in every unit, singular and plural - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-PL-DUR-002 | 3 miesiące |
      | EL-PL-DUR-003 | 4 tygodnie |
      | EL-PL-DUR-005 | 6 godzin |
      | EL-PL-DUR-013 | 1 minuta |
      | EL-PL-DUR-014 | 1 sekunda |
      | EL-PL-DUR-015 | 2 dni i 3 godziny |
      | EL-PL-DUR-017 | 5 dni roboczych |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-PL-REP Polish repetitions - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | text | from | to |
      | EL-PL-REP-001 | codziennie | 2041-10-30 | 2041-11-02 |
      | EL-PL-REP-002 | każdego dnia | 2041-10-30 | 2041-11-02 |
      | EL-PL-REP-003 | co dzień | 2041-10-30 | 2041-11-02 |
      | EL-PL-REP-004 | co 3 dni | 2041-10-28 | 2041-11-05 |
      | EL-PL-REP-005 | co trzeci dzień | 2041-10-28 | 2041-11-05 |
      | EL-PL-REP-006 | ostatni dzień każdego miesiąca | 2041-01-01 | 2041-04-30 |

  Scenario Outline: EL-PL-OUT Polish names and ordinals in written dates, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EL-PL-OUT-001 | 2041-01-01 | %A %e %B | wtorek {U+0020}1 stycznia |
      | EL-PL-OUT-002 | 2041-01-01 | %a %b | wt sty |
      | EL-PL-OUT-004 | 2041-02-04 | %a %b | po lut |
      | EL-PL-OUT-005 | 2041-03-07 | %A %e %B | czwartek {U+0020}7 marca |
      | EL-PL-OUT-006 | 2041-03-07 | %a %b | cz mar |
      | EL-PL-OUT-007 | 2041-04-10 | %A %e %B | środa 10 kwietnia |
      | EL-PL-OUT-008 | 2041-04-10 | %a %b | śr kwi |
      | EL-PL-OUT-009 | 2041-05-13 | %A %e %B | poniedziałek 13 maja |
      | EL-PL-OUT-010 | 2041-05-13 | %a %b | po maj |
      | EL-PL-OUT-011 | 2041-06-16 | %A %e %B | niedziela 16 czerwca |
      | EL-PL-OUT-012 | 2041-06-16 | %a %b | ni cze |
      | EL-PL-OUT-013 | 2041-07-19 | %A %e %B | piątek 19 lipca |
      | EL-PL-OUT-014 | 2041-07-19 | %a %b | pi lip |
      | EL-PL-OUT-015 | 2041-08-22 | %A %e %B | czwartek 22 sierpnia |
      | EL-PL-OUT-016 | 2041-08-22 | %a %b | cz sie |
      | EL-PL-OUT-017 | 2041-09-25 | %A %e %B | środa 25 września |
      | EL-PL-OUT-018 | 2041-09-25 | %a %b | śr wrz |
      | EL-PL-OUT-019 | 2041-10-28 | %A %e %B | poniedziałek 28 października |
      | EL-PL-OUT-020 | 2041-10-28 | %a %b | po paź |
      | EL-PL-OUT-021 | 2041-11-28 | %A %e %B | czwartek 28 listopada |
      | EL-PL-OUT-022 | 2041-11-28 | %a %b | cz lis |
      | EL-PL-OUT-023 | 2041-12-28 | %A %e %B | sobota 28 grudnia |
      | EL-PL-OUT-024 | 2041-12-28 | %a %b | so gru |
      | EL-PL-OUT-025 | 2041-10-01 | %E | 1. |
      | EL-PL-OUT-026 | 2041-10-03 | %E | 3. |
      | EL-PL-OUT-027 | 2041-10-21 | %E | 21. |
      | EL-PL-OUT-028 | 2041-10-22 | %E | 22. |
      | EL-PL-OUT-029 | 2041-10-23 | %E | 23. |
      | EL-PL-OUT-030 | 2041-10-31 | %E | 31. |

  @suspected-bug
  Scenario Outline: EL-PL-OUT Polish names and ordinals in written dates - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Polish"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written | note |
      | EL-PL-OUT-003 | 2041-02-04 | %A %e %B | poniedziałek {U+0020}4 luty | February alone is written in the nominative, the other months in the genitive; expected poniedziałek {U+0020}4 lutego |
