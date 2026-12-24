@edge-language @portable @reference-observed
Feature: Turkish text a native speaker would write
  The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.
  The wording comes from general knowledge of the language, not from the library.
  Scenarios tagged wording-not-understood keep the refusal of usual wording.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EL-TR-DATE Turkish dates: every month, short names, accents and impossible days, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-TR-DATE-001 | 31 Ocak 2041 | 2041-01-31 00:00:00 |
      | EL-TR-DATE-002 | 31 Oca 2041 | 2041-01-31 00:00:00 |
      | EL-TR-DATE-003 | 28 Şubat 2041 | 2041-02-28 00:00:00 |
      | EL-TR-DATE-004 | 28 Şub 2041 | 2041-02-28 00:00:00 |
      | EL-TR-DATE-005 | 28 ŞUBAT 2041 | 2041-02-28 00:00:00 |
      | EL-TR-DATE-006 | 28 Subat 2041 | 2041-02-28 00:00:00 |
      | EL-TR-DATE-008 | 31 Mart 2041 | 2041-03-31 00:00:00 |
      | EL-TR-DATE-009 | 31 Mar 2041 | 2041-03-31 00:00:00 |
      | EL-TR-DATE-010 | 30 Nisan 2041 | 2041-04-30 00:00:00 |
      | EL-TR-DATE-011 | 30 Nis 2041 | 2041-04-30 00:00:00 |
      | EL-TR-DATE-012 | 31 Mayıs 2041 | 2041-05-31 00:00:00 |
      | EL-TR-DATE-013 | 31 May 2041 | 2041-05-31 00:00:00 |
      | EL-TR-DATE-014 | 31 Mayis 2041 | 2041-05-31 00:00:00 |
      | EL-TR-DATE-015 | 30 Haziran 2041 | 2041-06-30 00:00:00 |
      | EL-TR-DATE-016 | 30 Haz 2041 | 2041-06-30 00:00:00 |
      | EL-TR-DATE-017 | 31 Temmuz 2041 | 2041-07-31 00:00:00 |
      | EL-TR-DATE-018 | 31 Tem 2041 | 2041-07-31 00:00:00 |
      | EL-TR-DATE-019 | 31 Ağustos 2041 | 2041-08-31 00:00:00 |
      | EL-TR-DATE-020 | 31 Ağu 2041 | 2041-08-31 00:00:00 |
      | EL-TR-DATE-021 | 31 Agustos 2041 | 2041-08-31 00:00:00 |
      | EL-TR-DATE-023 | 30 Eylül 2041 | 2041-09-30 00:00:00 |
      | EL-TR-DATE-024 | 30 Eyl 2041 | 2041-09-30 00:00:00 |
      | EL-TR-DATE-025 | 30 Eylul 2041 | 2041-09-30 00:00:00 |
      | EL-TR-DATE-027 | 31 Ekim 2041 | 2041-10-31 00:00:00 |
      | EL-TR-DATE-028 | 31 Eki 2041 | 2041-10-31 00:00:00 |
      | EL-TR-DATE-029 | 31 EKIM 2041 | 2041-10-31 00:00:00 |
      | EL-TR-DATE-030 | 30 Kasım 2041 | 2041-11-30 00:00:00 |
      | EL-TR-DATE-031 | 30 Kas 2041 | 2041-11-30 00:00:00 |
      | EL-TR-DATE-032 | 30 Kasim 2041 | 2041-11-30 00:00:00 |
      | EL-TR-DATE-033 | 31 Aralık 2041 | 2041-12-31 00:00:00 |
      | EL-TR-DATE-034 | 31 Ara 2041 | 2041-12-31 00:00:00 |
      | EL-TR-DATE-035 | 31 Aralik 2041 | 2041-12-31 00:00:00 |
      | EL-TR-DATE-039 | 1. Ekim 2041 | 2041-10-01 00:00:00 |
      | EL-TR-DATE-040 | 2. Ekim 2041 | 2041-10-02 00:00:00 |
      | EL-TR-DATE-041 | 3. Ekim 2041 | 2041-10-03 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-TR-DATE Turkish dates: every month, short names, accents and impossible days - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-TR-DATE-007 | 28 S{U+0327}ubat 2041 |
      | EL-TR-DATE-022 | 31 Ag{U+0306}ustos 2041 |
      | EL-TR-DATE-026 | 30 Eylu{U+0308}l 2041 |

  Scenario Outline: EL-TR-DATE Turkish dates: every month, short names, accents and impossible days (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-TR-DATE-036 | 29 Şubat 2041 |
      | EL-TR-DATE-037 | 31 Nisan 2041 |
      | EL-TR-DATE-038 | 32 Ekim 2041 |

  Scenario Outline: EL-TR-DAY Turkish weekdays: agreement with the date, short names and counted weekdays, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-TR-DAY-001 | 14 Ekim 2041 Pazartesi | 2041-10-14 00:00:00 |
      | EL-TR-DAY-002 | Pzt 14 Ekim 2041 | 2041-10-14 00:00:00 |
      | EL-TR-DAY-003 | Pazartesi | 2041-10-14 00:00:00 |
      | EL-TR-DAY-004 | 15 Ekim 2041 Salı | 2041-10-15 00:00:00 |
      | EL-TR-DAY-005 | Sal 15 Ekim 2041 | 2041-10-15 00:00:00 |
      | EL-TR-DAY-006 | Salı | 2041-10-15 00:00:00 |
      | EL-TR-DAY-007 | Sali 15 Ekim 2041 | 2041-10-15 00:00:00 |
      | EL-TR-DAY-008 | 16 Ekim 2041 Çarşamba | 2041-10-16 00:00:00 |
      | EL-TR-DAY-009 | Çar 16 Ekim 2041 | 2041-10-16 00:00:00 |
      | EL-TR-DAY-011 | Çarşamba | 2041-10-16 00:00:00 |
      | EL-TR-DAY-012 | Carsamba 16 Ekim 2041 | 2041-10-16 00:00:00 |
      | EL-TR-DAY-013 | 17 Ekim 2041 Perşembe | 2041-10-17 00:00:00 |
      | EL-TR-DAY-014 | Per 17 Ekim 2041 | 2041-10-17 00:00:00 |
      | EL-TR-DAY-015 | Perşembe | 2041-10-17 00:00:00 |
      | EL-TR-DAY-016 | Persembe 17 Ekim 2041 | 2041-10-17 00:00:00 |
      | EL-TR-DAY-017 | 18 Ekim 2041 Cuma | 2041-10-18 00:00:00 |
      | EL-TR-DAY-018 | Cum 18 Ekim 2041 | 2041-10-18 00:00:00 |
      | EL-TR-DAY-019 | Cuma | 2041-10-18 00:00:00 |
      | EL-TR-DAY-020 | 19 Ekim 2041 Cumartesi | 2041-10-19 00:00:00 |
      | EL-TR-DAY-021 | Cmt 19 Ekim 2041 | 2041-10-19 00:00:00 |
      | EL-TR-DAY-022 | Cumartesi | 2041-10-19 00:00:00 |
      | EL-TR-DAY-023 | 20 Ekim 2041 Pazar | 2041-10-20 00:00:00 |
      | EL-TR-DAY-024 | Paz 20 Ekim 2041 | 2041-10-20 00:00:00 |
      | EL-TR-DAY-026 | Pazar | 2041-10-20 00:00:00 |
      | EL-TR-DAY-029 | son pazartesi Ekim 2041 | 2041-10-28 00:00:00 |

  Scenario Outline: EL-TR-DAY Turkish weekdays: agreement with the date, short names and counted weekdays (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-TR-DAY-010 | 16 Ekim 2041 Cumartesi |
      | EL-TR-DAY-025 | 20 Ekim 2041 Çarşamba |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-TR-DAY Turkish weekdays: agreement with the date, short names and counted weekdays - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-TR-DAY-027 | Ekim 2041'in ilk pazartesisi |
      | EL-TR-DAY-028 | ilk pazartesi Ekim 2041 |

  Scenario Outline: EL-TR-REL Turkish relative days, offsets, next and last, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-TR-REL-001 | bugün | 2041-10-17 00:00:00 |
      | EL-TR-REL-002 | Bugün | 2041-10-17 00:00:00 |
      | EL-TR-REL-003 | bugun | 2041-10-17 00:00:00 |
      | EL-TR-REL-004 | yarın | 2041-10-18 00:00:00 |
      | EL-TR-REL-005 | Yarın | 2041-10-18 00:00:00 |
      | EL-TR-REL-006 | yarin | 2041-10-18 00:00:00 |
      | EL-TR-REL-007 | dün | 2041-10-16 00:00:00 |
      | EL-TR-REL-008 | Dün | 2041-10-16 00:00:00 |
      | EL-TR-REL-009 | dun | 2041-10-16 00:00:00 |
      | EL-TR-REL-014 | şimdi | 2041-10-17 09:00:00 |
      | EL-TR-REL-020 | 2 hafta sonra | 2041-10-31 09:00:00 |
      | EL-TR-REL-022 | 5 saat sonra | 2041-10-17 14:00:00 |
      | EL-TR-REL-023 | 6 ay sonra | 2042-04-17 09:00:00 |
      | EL-TR-REL-026 | gelecek pazartesi | 2041-10-21 00:00:00 |
      | EL-TR-REL-029 | gelecek hafta | 2041-10-24 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-TR-REL Turkish relative days, offsets, next and last - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-TR-REL-010 | öbür gün |
      | EL-TR-REL-011 | yarından sonra |
      | EL-TR-REL-012 | evvelsi gün |
      | EL-TR-REL-013 | önceki gün |
      | EL-TR-REL-015 | şu an |
      | EL-TR-REL-016 | 3 gün sonra |
      | EL-TR-REL-017 | üç gün sonra |
      | EL-TR-REL-018 | 3 gün önce |
      | EL-TR-REL-019 | üç gün önce |
      | EL-TR-REL-021 | 5 saat önce |
      | EL-TR-REL-024 | 1 yıl önce |
      | EL-TR-REL-025 | bir yıl önce |
      | EL-TR-REL-027 | önümüzdeki pazartesi |
      | EL-TR-REL-028 | geçen pazartesi |
      | EL-TR-REL-030 | haftaya |
      | EL-TR-REL-031 | geçen ay |
      | EL-TR-REL-032 | gelecek yıl |
      | EL-TR-REL-033 | seneye |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-TR-TIME Turkish times of day - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-TR-TIME-001 | öğle | 2041-10-17 01:02:03 |
      | EL-TR-TIME-007 | sabah 5:06 | 2041-10-17 01:02:03 |
      | EL-TR-TIME-008 | akşam 5:06 | 2041-10-17 01:02:03 |
      | EL-TR-TIME-009 | öğleden sonra 5:06 | 2041-10-17 01:02:03 |

  Scenario Outline: EL-TR-TIME Turkish times of day, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EL-TR-TIME-002 | öğlen | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-TR-TIME-003 | gece yarısı | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-TR-TIME-004 | saat 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-TR-TIME-005 | saat 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-TR-TIME-012 | 17:06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-TR-TIME-015 | 24:00 | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |

  Scenario Outline: EL-TR-TIME Turkish times of day (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-TR-TIME-006 | saat 25:00 | 2041-10-17 01:02:03 |
      | EL-TR-TIME-013 | 5:06 pm | 2041-10-17 01:02:03 |
      | EL-TR-TIME-014 | 5:06 am | 2041-10-17 01:02:03 |

  @suspected-bug
  Scenario Outline: EL-TR-TIME Turkish times of day - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result | note |
      | EL-TR-TIME-010 | 17.06 | 2041-10-17 01:02:03 | 2041-10-17 17:03:36 | the period is read as a decimal mark, so 6 minutes become 3 minutes 36 seconds; expected 2041-10-17 17:06:00 |
      | EL-TR-TIME-011 | saat 17.06 | 2041-10-17 01:02:03 | 2041-10-17 17:03:36 | the period is read as a decimal mark, so 6 minutes become 3 minutes 36 seconds; expected 2041-10-17 17:06:00 |

  Scenario Outline: EL-TR-JOIN Turkish dates and relative days joined with a time, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-TR-JOIN-001 | 17 Ekim 2041 saat 5:06 | 2041-10-17 05:06:00 |
      | EL-TR-JOIN-002 | saat 5:06 17 Ekim 2041 | 2041-10-17 05:06:00 |
      | EL-TR-JOIN-003 | 17 Ekim 2041 17:06:07 | 2041-10-17 17:06:07 |
      | EL-TR-JOIN-004 | 17 Ekim 2041 Perşembe 17:06 | 2041-10-17 17:06:00 |
      | EL-TR-JOIN-005 | yarın saat 5:06 | 2041-10-18 05:06:00 |
      | EL-TR-JOIN-007 | dün gece yarısı | 2041-10-16 00:00:00 |
      | EL-TR-JOIN-008 | 17 Ekim 2041 saat 5:06 EST | 2041-10-17 05:06:00 |
      | EL-TR-JOIN-009 | Per Eki 17 17:06:07 UTC 2041 | 2041-10-17 17:06:07 |
      | EL-TR-JOIN-010 | 2041-10-17T17:06:07 | 2041-10-17 17:06:07 |
      | EL-TR-JOIN-011 | 17/10/2041 17:06 | 2041-10-17 17:06:00 |
      | EL-TR-JOIN-012 | 17.10.2041 | 2041-10-17 00:00:00 |
      | EL-TR-JOIN-013 | 17.10.2041 17:06 | 2041-10-17 17:06:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-TR-JOIN Turkish dates and relative days joined with a time - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-TR-JOIN-006 | yarın öğle |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-TR-DUR Turkish durations in every unit, singular and plural - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-TR-DUR-001 | 2 yıl |
      | EL-TR-DUR-004 | 5 gün |
      | EL-TR-DUR-008 | 1 yıl |
      | EL-TR-DUR-011 | 1 gün |
      | EL-TR-DUR-015 | 2 gün ve 3 saat |
      | EL-TR-DUR-016 | 2 gün 3 saat |
      | EL-TR-DUR-017 | 5 iş günü |
      | EL-TR-DUR-018 | 3 gün önce |
      | EL-TR-DUR-019 | 3 gün sonra |
      | EL-TR-DUR-020 | 5 GÜN |

  Scenario Outline: EL-TR-DUR Turkish durations in every unit, singular and plural, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EL-TR-DUR-002 | 3 ay | 0:3:0:0:0:0:0 | standard |
      | EL-TR-DUR-003 | 4 hafta | 0:0:4:0:0:0:0 | standard |
      | EL-TR-DUR-005 | 6 saat | 0:0:0:0:6:0:0 | standard |
      | EL-TR-DUR-006 | 7 dakika | 0:0:0:0:0:7:0 | standard |
      | EL-TR-DUR-007 | 8 saniye | 0:0:0:0:0:0:8 | standard |
      | EL-TR-DUR-009 | 1 ay | 0:1:0:0:0:0:0 | standard |
      | EL-TR-DUR-010 | 1 hafta | 0:0:1:0:0:0:0 | standard |
      | EL-TR-DUR-012 | 1 saat | 0:0:0:0:1:0:0 | standard |
      | EL-TR-DUR-013 | 1 dakika | 0:0:0:0:0:1:0 | standard |
      | EL-TR-DUR-014 | 1 saniye | 0:0:0:0:0:0:1 | standard |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-TR-REP Turkish repetitions - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | text | from | to |
      | EL-TR-REP-001 | her gün | 2041-10-30 | 2041-11-02 |
      | EL-TR-REP-002 | her 3 günde bir | 2041-10-28 | 2041-11-05 |
      | EL-TR-REP-003 | 3 günde bir | 2041-10-28 | 2041-11-05 |
      | EL-TR-REP-004 | her ayın son günü | 2041-01-01 | 2041-04-30 |

  Scenario Outline: EL-TR-OUT Turkish names and ordinals in written dates, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EL-TR-OUT-001 | 2041-01-01 | %A %e %B | salı {U+0020}1 ocak |
      | EL-TR-OUT-002 | 2041-01-01 | %a %b | sal oca |
      | EL-TR-OUT-003 | 2041-02-04 | %A %e %B | pazartesi {U+0020}4 şubat |
      | EL-TR-OUT-004 | 2041-02-04 | %a %b | pzt şub |
      | EL-TR-OUT-005 | 2041-03-07 | %A %e %B | perşembe {U+0020}7 mart |
      | EL-TR-OUT-006 | 2041-03-07 | %a %b | per mar |
      | EL-TR-OUT-007 | 2041-04-10 | %A %e %B | çarşamba 10 nisan |
      | EL-TR-OUT-008 | 2041-04-10 | %a %b | çar nis |
      | EL-TR-OUT-009 | 2041-05-13 | %A %e %B | pazartesi 13 mayıs |
      | EL-TR-OUT-010 | 2041-05-13 | %a %b | pzt may |
      | EL-TR-OUT-011 | 2041-06-16 | %A %e %B | pazar 16 haziran |
      | EL-TR-OUT-012 | 2041-06-16 | %a %b | paz haz |
      | EL-TR-OUT-013 | 2041-07-19 | %A %e %B | cuma 19 temmuz |
      | EL-TR-OUT-014 | 2041-07-19 | %a %b | cum tem |
      | EL-TR-OUT-015 | 2041-08-22 | %A %e %B | perşembe 22 ağustos |
      | EL-TR-OUT-016 | 2041-08-22 | %a %b | per ağu |
      | EL-TR-OUT-017 | 2041-09-25 | %A %e %B | çarşamba 25 eylül |
      | EL-TR-OUT-018 | 2041-09-25 | %a %b | çar eyl |
      | EL-TR-OUT-019 | 2041-10-28 | %A %e %B | pazartesi 28 ekim |
      | EL-TR-OUT-020 | 2041-10-28 | %a %b | pzt eki |
      | EL-TR-OUT-021 | 2041-11-28 | %A %e %B | perşembe 28 kasım |
      | EL-TR-OUT-022 | 2041-11-28 | %a %b | per kas |
      | EL-TR-OUT-023 | 2041-12-28 | %A %e %B | cumartesi 28 aralık |
      | EL-TR-OUT-024 | 2041-12-28 | %a %b | cts ara |

  @suspected-bug
  Scenario Outline: EL-TR-OUT Turkish names and ordinals in written dates - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Turkish"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written | note |
      | EL-TR-OUT-025 | 2041-10-01 | %E | bir | a cardinal number word is written instead of an ordinal |
      | EL-TR-OUT-026 | 2041-10-03 | %E | üç | a cardinal number word is written instead of an ordinal |
      | EL-TR-OUT-027 | 2041-10-21 | %E | yirmi bir | a cardinal number word is written instead of an ordinal |
      | EL-TR-OUT-028 | 2041-10-22 | %E | yirmi iki | a cardinal number word is written instead of an ordinal |
      | EL-TR-OUT-029 | 2041-10-23 | %E | yirmi üç | a cardinal number word is written instead of an ordinal |
      | EL-TR-OUT-030 | 2041-10-31 | %E | otuz bir | a cardinal number word is written instead of an ordinal |
