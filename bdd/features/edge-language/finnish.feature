@edge-language @portable @reference-observed
Feature: Finnish text a native speaker would write
  The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.
  The wording comes from general knowledge of the language, not from the library.
  Scenarios tagged wording-not-understood keep the refusal of usual wording.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EL-FI-DATE Finnish dates: every month, short names, accents and impossible days, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-FI-DATE-001 | 31. tammikuuta 2041 | 2041-01-31 00:00:00 |
      | EL-FI-DATE-002 | 31 tammi 2041 | 2041-01-31 00:00:00 |
      | EL-FI-DATE-003 | 28. helmikuuta 2041 | 2041-02-28 00:00:00 |
      | EL-FI-DATE-004 | 28 helmi 2041 | 2041-02-28 00:00:00 |
      | EL-FI-DATE-005 | 28 HELMIKUUTA 2041 | 2041-02-28 00:00:00 |
      | EL-FI-DATE-006 | 31. maaliskuuta 2041 | 2041-03-31 00:00:00 |
      | EL-FI-DATE-007 | 31 maalis 2041 | 2041-03-31 00:00:00 |
      | EL-FI-DATE-008 | 30. huhtikuuta 2041 | 2041-04-30 00:00:00 |
      | EL-FI-DATE-009 | 30 huhti 2041 | 2041-04-30 00:00:00 |
      | EL-FI-DATE-010 | 31. toukokuuta 2041 | 2041-05-31 00:00:00 |
      | EL-FI-DATE-011 | 31 touko 2041 | 2041-05-31 00:00:00 |
      | EL-FI-DATE-013 | 30 kesä 2041 | 2041-06-30 00:00:00 |
      | EL-FI-DATE-014 | 30 kesakuuta 2041 | 2041-06-30 00:00:00 |
      | EL-FI-DATE-017 | 31 heinä 2041 | 2041-07-31 00:00:00 |
      | EL-FI-DATE-018 | 31 heinakuuta 2041 | 2041-07-31 00:00:00 |
      | EL-FI-DATE-020 | 31. elokuuta 2041 | 2041-08-31 00:00:00 |
      | EL-FI-DATE-021 | 31 elo 2041 | 2041-08-31 00:00:00 |
      | EL-FI-DATE-022 | 30. syyskuuta 2041 | 2041-09-30 00:00:00 |
      | EL-FI-DATE-023 | 30 syys 2041 | 2041-09-30 00:00:00 |
      | EL-FI-DATE-024 | 31. lokakuuta 2041 | 2041-10-31 00:00:00 |
      | EL-FI-DATE-025 | 31 loka 2041 | 2041-10-31 00:00:00 |
      | EL-FI-DATE-026 | 31 LOKAKUUTA 2041 | 2041-10-31 00:00:00 |
      | EL-FI-DATE-027 | 30. marraskuuta 2041 | 2041-11-30 00:00:00 |
      | EL-FI-DATE-028 | 30 marras 2041 | 2041-11-30 00:00:00 |
      | EL-FI-DATE-029 | 31. joulukuuta 2041 | 2041-12-31 00:00:00 |
      | EL-FI-DATE-030 | 31 joulu 2041 | 2041-12-31 00:00:00 |

  @suspected-bug
  Scenario Outline: EL-FI-DATE Finnish dates: every month, short names, accents and impossible days - suspected defects (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EL-FI-DATE-012 | 30. kesäkuuta 2041 | the day number with its period is read as an hour and the year as a day; expected 2041-06-30 00:00:00 |
      | EL-FI-DATE-016 | 31. heinäkuuta 2041 | the day number with its period is read as an hour and the year as a day; expected 2041-07-31 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-FI-DATE Finnish dates: every month, short names, accents and impossible days - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-FI-DATE-015 | 30 kesa{U+0308}kuuta 2041 |
      | EL-FI-DATE-019 | 31 heina{U+0308}kuuta 2041 |

  Scenario Outline: EL-FI-DATE Finnish dates: every month, short names, accents and impossible days (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-FI-DATE-031 | 29. helmikuuta 2041 |
      | EL-FI-DATE-032 | 31. huhtikuuta 2041 |
      | EL-FI-DATE-033 | 32. lokakuuta 2041 |

  @suspected-bug
  Scenario Outline: EL-FI-DATE Finnish dates: every month, short names, accents and impossible days - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EL-FI-DATE-034 | 1. lokakuuta 2041 | 2041-10-20 01:00:00 | the day number with its period is read as an hour and the year as a day; expected 2041-10-01 00:00:00 |
      | EL-FI-DATE-035 | 2. lokakuuta 2041 | 2041-10-20 02:00:00 | the day number with its period is read as an hour and the year as a day; expected 2041-10-02 00:00:00 |
      | EL-FI-DATE-036 | 3. lokakuuta 2041 | 2041-10-20 03:00:00 | the day number with its period is read as an hour and the year as a day; expected 2041-10-03 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-FI-DAY Finnish weekdays: agreement with the date, short names and counted weekdays - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-FI-DAY-001 | maanantai 14. lokakuuta 2041 |
      | EL-FI-DAY-004 | tiistai 15. lokakuuta 2041 |
      | EL-FI-DAY-007 | keskiviikko 16. lokakuuta 2041 |
      | EL-FI-DAY-011 | torstai 17. lokakuuta 2041 |
      | EL-FI-DAY-014 | perjantai 18. lokakuuta 2041 |
      | EL-FI-DAY-017 | lauantai 19. lokakuuta 2041 |
      | EL-FI-DAY-024 | lokakuun 2041 ensimmäinen maanantai |
      | EL-FI-DAY-025 | ensimmäinen maanantai lokakuussa 2041 |
      | EL-FI-DAY-026 | viimeinen maanantai lokakuussa 2041 |

  Scenario Outline: EL-FI-DAY Finnish weekdays: agreement with the date, short names and counted weekdays, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-FI-DAY-002 | ma 14 lokakuuta 2041 | 2041-10-14 00:00:00 |
      | EL-FI-DAY-003 | maanantai | 2041-10-14 00:00:00 |
      | EL-FI-DAY-005 | ti 15 lokakuuta 2041 | 2041-10-15 00:00:00 |
      | EL-FI-DAY-006 | tiistai | 2041-10-15 00:00:00 |
      | EL-FI-DAY-008 | ke 16 lokakuuta 2041 | 2041-10-16 00:00:00 |
      | EL-FI-DAY-010 | keskiviikko | 2041-10-16 00:00:00 |
      | EL-FI-DAY-012 | to 17 lokakuuta 2041 | 2041-10-17 00:00:00 |
      | EL-FI-DAY-013 | torstai | 2041-10-17 00:00:00 |
      | EL-FI-DAY-015 | pe 18 lokakuuta 2041 | 2041-10-18 00:00:00 |
      | EL-FI-DAY-016 | perjantai | 2041-10-18 00:00:00 |
      | EL-FI-DAY-018 | la 19 lokakuuta 2041 | 2041-10-19 00:00:00 |
      | EL-FI-DAY-019 | lauantai | 2041-10-19 00:00:00 |
      | EL-FI-DAY-021 | su 20 lokakuuta 2041 | 2041-10-20 00:00:00 |
      | EL-FI-DAY-023 | sunnuntai | 2041-10-20 00:00:00 |

  Scenario Outline: EL-FI-DAY Finnish weekdays: agreement with the date, short names and counted weekdays (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-FI-DAY-009 | lauantai 16. lokakuuta 2041 |
      | EL-FI-DAY-022 | keskiviikko 20. lokakuuta 2041 |

  @suspected-bug
  Scenario Outline: EL-FI-DAY Finnish weekdays: agreement with the date, short names and counted weekdays - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EL-FI-DAY-020 | sunnuntai 20. lokakuuta 2041 | 2041-10-20 20:00:00 | the day number with its period is read as an hour and the year as a day; expected 2041-10-20 00:00:00 |

  Scenario Outline: EL-FI-REL Finnish relative days, offsets, next and last, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-FI-REL-001 | tänään | 2041-10-17 00:00:00 |
      | EL-FI-REL-002 | Tänään | 2041-10-17 00:00:00 |
      | EL-FI-REL-003 | TÄNÄÄN | 2041-10-17 00:00:00 |
      | EL-FI-REL-004 | tanaan | 2041-10-17 00:00:00 |
      | EL-FI-REL-005 | huomenna | 2041-10-18 00:00:00 |
      | EL-FI-REL-006 | Huomenna | 2041-10-18 00:00:00 |
      | EL-FI-REL-007 | HUOMENNA | 2041-10-18 00:00:00 |
      | EL-FI-REL-011 | ylihuomenna | 2041-10-19 00:00:00 |
      | EL-FI-REL-012 | toissapäivänä | 2041-10-15 00:00:00 |
      | EL-FI-REL-013 | nyt | 2041-10-17 09:00:00 |
      | EL-FI-REL-016 | 3 päivää sitten | 2041-10-14 09:00:00 |
      | EL-FI-REL-017 | kolme päivää sitten | 2041-10-14 09:00:00 |
      | EL-FI-REL-019 | 5 tuntia sitten | 2041-10-17 04:00:00 |
      | EL-FI-REL-022 | 1 vuosi sitten | 2040-10-17 09:00:00 |
      | EL-FI-REL-023 | ensi maanantaina | 2041-10-21 00:00:00 |
      | EL-FI-REL-025 | viime maanantaina | 2041-10-14 00:00:00 |
      | EL-FI-REL-026 | viime maanantai | 2041-10-14 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-FI-REL Finnish relative days, offsets, next and last - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-FI-REL-008 | eilen |
      | EL-FI-REL-009 | Eilen |
      | EL-FI-REL-010 | EILEN |
      | EL-FI-REL-014 | 3 päivän kuluttua |
      | EL-FI-REL-015 | kolmen päivän päästä |
      | EL-FI-REL-018 | 2 viikon kuluttua |
      | EL-FI-REL-020 | 5 tunnin kuluttua |
      | EL-FI-REL-021 | 6 kuukauden kuluttua |
      | EL-FI-REL-024 | seuraava maanantai |
      | EL-FI-REL-027 | ensi viikolla |
      | EL-FI-REL-028 | viime kuussa |
      | EL-FI-REL-029 | ensi vuonna |

  Scenario Outline: EL-FI-TIME Finnish times of day, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EL-FI-TIME-001 | keskipäivä | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-FI-TIME-002 | keskipäivällä | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-FI-TIME-003 | keskiyö | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-FI-TIME-004 | keskiyöllä | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-FI-TIME-008 | kello 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-FI-TIME-009 | kello 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-FI-TIME-015 | 17:06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-FI-TIME-016 | 5:06 pm | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-FI-TIME-017 | 5:06 am | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-FI-TIME-018 | 24:00 | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-FI-TIME Finnish times of day - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-FI-TIME-005 | klo 5:06 | 2041-10-17 01:02:03 |
      | EL-FI-TIME-006 | klo 23:59:59 | 2041-10-17 01:02:03 |
      | EL-FI-TIME-011 | 5:06 ap | 2041-10-17 01:02:03 |
      | EL-FI-TIME-012 | 5:06 ip | 2041-10-17 01:02:03 |
      | EL-FI-TIME-013 | klo 17.06 | 2041-10-17 01:02:03 |

  Scenario Outline: EL-FI-TIME Finnish times of day (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-FI-TIME-007 | klo 25:00 | 2041-10-17 01:02:03 |
      | EL-FI-TIME-010 | kello 25:00 | 2041-10-17 01:02:03 |

  @suspected-bug
  Scenario Outline: EL-FI-TIME Finnish times of day - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result | note |
      | EL-FI-TIME-014 | 17.06 | 2041-10-17 01:02:03 | 2041-10-17 17:03:36 | the period is read as a decimal mark, so 6 minutes become 3 minutes 36 seconds; expected 2041-10-17 17:06:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-FI-JOIN Finnish dates and relative days joined with a time - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-FI-JOIN-001 | 17. lokakuuta 2041 klo 5:06 |
      | EL-FI-JOIN-002 | klo 5:06 17. lokakuuta 2041 |
      | EL-FI-JOIN-004 | torstai 17. lokakuuta 2041 17:06 |
      | EL-FI-JOIN-005 | huomenna klo 5:06 |
      | EL-FI-JOIN-007 | eilen keskiyö |
      | EL-FI-JOIN-008 | 17. lokakuuta 2041 klo 5:06 EST |
      | EL-FI-JOIN-013 | 17.10.2041 17:06 |

  @suspected-bug
  Scenario Outline: EL-FI-JOIN Finnish dates and relative days joined with a time - suspected defects (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EL-FI-JOIN-003 | 17. lokakuuta 2041 17:06:07 | the day number with its period is read as an hour and the year as a day; expected 2041-10-17 17:06:07 |

  Scenario Outline: EL-FI-JOIN Finnish dates and relative days joined with a time, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-FI-JOIN-006 | huomenna keskipäivä | 2041-10-18 12:00:00 |
      | EL-FI-JOIN-009 | to loka 17 17:06:07 UTC 2041 | 2041-10-17 17:06:07 |
      | EL-FI-JOIN-010 | 2041-10-17T17:06:07 | 2041-10-17 17:06:07 |
      | EL-FI-JOIN-011 | 17/10/2041 17:06 | 2041-10-17 17:06:00 |

  @suspected-bug
  Scenario Outline: EL-FI-JOIN Finnish dates and relative days joined with a time - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EL-FI-JOIN-012 | 17.10.2041 | 2041-10-17 17:10:12 | the usual numeric date is read as a clock time; expected 2041-10-17 00:00:00 |

  Scenario Outline: EL-FI-DUR Finnish durations in every unit, singular and plural, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EL-FI-DUR-001 | 2 vuotta | 2:0:0:0:0:0:0 | standard |
      | EL-FI-DUR-002 | 3 kuukautta | 0:3:0:0:0:0:0 | standard |
      | EL-FI-DUR-003 | 4 viikkoa | 0:0:4:0:0:0:0 | standard |
      | EL-FI-DUR-004 | 5 päivää | 0:0:0:5:0:0:0 | standard |
      | EL-FI-DUR-005 | 6 tuntia | 0:0:0:0:6:0:0 | standard |
      | EL-FI-DUR-006 | 7 minuuttia | 0:0:0:0:0:7:0 | standard |
      | EL-FI-DUR-007 | 8 sekuntia | 0:0:0:0:0:0:8 | standard |
      | EL-FI-DUR-008 | 1 vuosi | 1:0:0:0:0:0:0 | standard |
      | EL-FI-DUR-009 | 1 kuukausi | 0:1:0:0:0:0:0 | standard |
      | EL-FI-DUR-010 | 1 viikko | 0:0:1:0:0:0:0 | standard |
      | EL-FI-DUR-011 | 1 päivä | 0:0:0:1:0:0:0 | standard |
      | EL-FI-DUR-012 | 1 tunti | 0:0:0:0:1:0:0 | standard |
      | EL-FI-DUR-013 | 1 minuutti | 0:0:0:0:0:1:0 | standard |
      | EL-FI-DUR-014 | 1 sekunti | 0:0:0:0:0:0:1 | standard |
      | EL-FI-DUR-016 | 2 päivää 3 tuntia | 0:0:0:2:3:0:0 | standard |
      | EL-FI-DUR-019 | 3 päivää sitten | 0:0:0:-3:0:0:0 | standard |
      | EL-FI-DUR-021 | 5 PÄIVÄÄ | 0:0:0:5:0:0:0 | standard |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-FI-DUR Finnish durations in every unit, singular and plural - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-FI-DUR-015 | 2 päivää ja 3 tuntia |
      | EL-FI-DUR-017 | 5 työpäivää |
      | EL-FI-DUR-018 | 5 arkipäivää |
      | EL-FI-DUR-020 | 3 päivän kuluttua |

  Scenario Outline: EL-FI-REP Finnish repetitions, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | text | from | to | dates |
      | EL-FI-REP-001 | joka päivä | 2041-10-30 | 2041-11-02 | 2041-10-30, 2041-10-31, 2041-11-01, 2041-11-02 |
      | EL-FI-REP-002 | joka 3. päivä | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |
      | EL-FI-REP-003 | joka kolmas päivä | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-FI-REP Finnish repetitions - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | text | from | to |
      | EL-FI-REP-004 | joka kuukauden viimeinen päivä | 2041-01-01 | 2041-04-30 |

  Scenario Outline: EL-FI-OUT Finnish names and ordinals in written dates, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Finnish"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EL-FI-OUT-001 | 2041-01-01 | %A %e %B | tiistai {U+0020}1 tammikuu |
      | EL-FI-OUT-002 | 2041-01-01 | %a %b | ti tammi |
      | EL-FI-OUT-003 | 2041-02-04 | %A %e %B | maanantai {U+0020}4 helmikuu |
      | EL-FI-OUT-004 | 2041-02-04 | %a %b | ma helmi |
      | EL-FI-OUT-005 | 2041-03-07 | %A %e %B | torstai {U+0020}7 maaliskuu |
      | EL-FI-OUT-006 | 2041-03-07 | %a %b | to maalis |
      | EL-FI-OUT-007 | 2041-04-10 | %A %e %B | keskiviikko 10 huhtikuu |
      | EL-FI-OUT-008 | 2041-04-10 | %a %b | ke huhti |
      | EL-FI-OUT-009 | 2041-05-13 | %A %e %B | maanantai 13 toukokuu |
      | EL-FI-OUT-010 | 2041-05-13 | %a %b | ma touko |
      | EL-FI-OUT-011 | 2041-06-16 | %A %e %B | sunnuntai 16 kesäkuu |
      | EL-FI-OUT-012 | 2041-06-16 | %a %b | su kesa |
      | EL-FI-OUT-013 | 2041-07-19 | %A %e %B | perjantai 19 heinäkuu |
      | EL-FI-OUT-014 | 2041-07-19 | %a %b | pe heina |
      | EL-FI-OUT-015 | 2041-08-22 | %A %e %B | torstai 22 elokuu |
      | EL-FI-OUT-016 | 2041-08-22 | %a %b | to elo |
      | EL-FI-OUT-017 | 2041-09-25 | %A %e %B | keskiviikko 25 syyskuu |
      | EL-FI-OUT-018 | 2041-09-25 | %a %b | ke syys |
      | EL-FI-OUT-019 | 2041-10-28 | %A %e %B | maanantai 28 lokakuu |
      | EL-FI-OUT-020 | 2041-10-28 | %a %b | ma loka |
      | EL-FI-OUT-021 | 2041-11-28 | %A %e %B | torstai 28 marraskuu |
      | EL-FI-OUT-022 | 2041-11-28 | %a %b | to marras |
      | EL-FI-OUT-023 | 2041-12-28 | %A %e %B | lauantai 28 joulukuu |
      | EL-FI-OUT-024 | 2041-12-28 | %a %b | la joulu |
      | EL-FI-OUT-025 | 2041-10-01 | %E | 1. |
      | EL-FI-OUT-026 | 2041-10-03 | %E | 3. |
      | EL-FI-OUT-027 | 2041-10-21 | %E | 21. |
      | EL-FI-OUT-028 | 2041-10-22 | %E | 22. |
      | EL-FI-OUT-029 | 2041-10-23 | %E | 23. |
      | EL-FI-OUT-030 | 2041-10-31 | %E | 31. |
