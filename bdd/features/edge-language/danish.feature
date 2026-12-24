@edge-language @portable @reference-observed
Feature: Danish text a native speaker would write
  The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.
  The wording comes from general knowledge of the language, not from the library.
  Scenarios tagged wording-not-understood keep the refusal of usual wording.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EL-DA-DATE Danish dates: every month, short names, accents and impossible days, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-DA-DATE-001 | 31. januar 2041 | 2041-01-31 00:00:00 |
      | EL-DA-DATE-002 | 31 jan 2041 | 2041-01-31 00:00:00 |
      | EL-DA-DATE-003 | 28. februar 2041 | 2041-02-28 00:00:00 |
      | EL-DA-DATE-004 | 28 feb 2041 | 2041-02-28 00:00:00 |
      | EL-DA-DATE-005 | 28 FEBRUAR 2041 | 2041-02-28 00:00:00 |
      | EL-DA-DATE-006 | 31. marts 2041 | 2041-03-31 00:00:00 |
      | EL-DA-DATE-007 | 31 mar 2041 | 2041-03-31 00:00:00 |
      | EL-DA-DATE-008 | 30. april 2041 | 2041-04-30 00:00:00 |
      | EL-DA-DATE-009 | 30 apr 2041 | 2041-04-30 00:00:00 |
      | EL-DA-DATE-010 | 31. maj 2041 | 2041-05-31 00:00:00 |
      | EL-DA-DATE-011 | 30. juni 2041 | 2041-06-30 00:00:00 |
      | EL-DA-DATE-012 | 30 jun 2041 | 2041-06-30 00:00:00 |
      | EL-DA-DATE-013 | 31. juli 2041 | 2041-07-31 00:00:00 |
      | EL-DA-DATE-014 | 31 jul 2041 | 2041-07-31 00:00:00 |
      | EL-DA-DATE-015 | 31. august 2041 | 2041-08-31 00:00:00 |
      | EL-DA-DATE-016 | 31 aug 2041 | 2041-08-31 00:00:00 |
      | EL-DA-DATE-017 | 30. september 2041 | 2041-09-30 00:00:00 |
      | EL-DA-DATE-018 | 30 sep 2041 | 2041-09-30 00:00:00 |
      | EL-DA-DATE-019 | 31. oktober 2041 | 2041-10-31 00:00:00 |
      | EL-DA-DATE-020 | 31 okt 2041 | 2041-10-31 00:00:00 |
      | EL-DA-DATE-021 | 31 OKTOBER 2041 | 2041-10-31 00:00:00 |
      | EL-DA-DATE-022 | 30. november 2041 | 2041-11-30 00:00:00 |
      | EL-DA-DATE-023 | 30 nov 2041 | 2041-11-30 00:00:00 |
      | EL-DA-DATE-024 | 31. december 2041 | 2041-12-31 00:00:00 |
      | EL-DA-DATE-025 | 31 dec 2041 | 2041-12-31 00:00:00 |

  Scenario Outline: EL-DA-DATE Danish dates: every month, short names, accents and impossible days (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-DA-DATE-026 | 29. februar 2041 |
      | EL-DA-DATE-027 | 31. april 2041 |
      | EL-DA-DATE-028 | 32. oktober 2041 |

  @suspected-bug
  Scenario Outline: EL-DA-DATE Danish dates: every month, short names, accents and impossible days - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EL-DA-DATE-029 | 1. oktober 2041 | 2041-10-20 01:00:00 | the day number with its period is read as an hour and the year as a day; expected 2041-10-01 00:00:00 |
      | EL-DA-DATE-030 | 2. oktober 2041 | 2041-10-20 02:00:00 | the day number with its period is read as an hour and the year as a day; expected 2041-10-02 00:00:00 |
      | EL-DA-DATE-031 | 3. oktober 2041 | 2041-10-20 03:00:00 | the day number with its period is read as an hour and the year as a day; expected 2041-10-03 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-DA-DAY Danish weekdays: agreement with the date, short names and counted weekdays - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-DA-DAY-001 | mandag den 14. oktober 2041 |
      | EL-DA-DAY-004 | tirsdag den 15. oktober 2041 |
      | EL-DA-DAY-007 | onsdag den 16. oktober 2041 |
      | EL-DA-DAY-011 | torsdag den 17. oktober 2041 |
      | EL-DA-DAY-014 | fredag den 18. oktober 2041 |
      | EL-DA-DAY-017 | lørdag den 19. oktober 2041 |
      | EL-DA-DAY-021 | søndag den 20. oktober 2041 |
      | EL-DA-DAY-026 | første mandag i oktober 2041 |

  Scenario Outline: EL-DA-DAY Danish weekdays: agreement with the date, short names and counted weekdays, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-DA-DAY-002 | man 14 oktober 2041 | 2041-10-14 00:00:00 |
      | EL-DA-DAY-003 | mandag | 2041-10-14 00:00:00 |
      | EL-DA-DAY-005 | tir 15 oktober 2041 | 2041-10-15 00:00:00 |
      | EL-DA-DAY-006 | tirsdag | 2041-10-15 00:00:00 |
      | EL-DA-DAY-008 | ons 16 oktober 2041 | 2041-10-16 00:00:00 |
      | EL-DA-DAY-010 | onsdag | 2041-10-16 00:00:00 |
      | EL-DA-DAY-012 | tor 17 oktober 2041 | 2041-10-17 00:00:00 |
      | EL-DA-DAY-013 | torsdag | 2041-10-17 00:00:00 |
      | EL-DA-DAY-015 | fre 18 oktober 2041 | 2041-10-18 00:00:00 |
      | EL-DA-DAY-016 | fredag | 2041-10-18 00:00:00 |
      | EL-DA-DAY-018 | lør 19 oktober 2041 | 2041-10-19 00:00:00 |
      | EL-DA-DAY-019 | lørdag | 2041-10-19 00:00:00 |
      | EL-DA-DAY-020 | lordag 19 oktober 2041 | 2041-10-19 00:00:00 |
      | EL-DA-DAY-022 | søn 20 oktober 2041 | 2041-10-20 00:00:00 |
      | EL-DA-DAY-024 | søndag | 2041-10-20 00:00:00 |
      | EL-DA-DAY-025 | sondag 20 oktober 2041 | 2041-10-20 00:00:00 |
      | EL-DA-DAY-027 | sidste mandag i oktober 2041 | 2041-10-28 00:00:00 |

  Scenario Outline: EL-DA-DAY Danish weekdays: agreement with the date, short names and counted weekdays (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-DA-DAY-009 | lørdag den 16. oktober 2041 |
      | EL-DA-DAY-023 | onsdag den 20. oktober 2041 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-DA-REL Danish relative days, offsets, next and last - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-DA-REL-001 | i dag |
      | EL-DA-REL-003 | I dag |
      | EL-DA-REL-004 | I DAG |
      | EL-DA-REL-005 | i morgen |
      | EL-DA-REL-007 | I morgen |
      | EL-DA-REL-008 | I MORGEN |
      | EL-DA-REL-009 | i går |
      | EL-DA-REL-011 | I går |
      | EL-DA-REL-012 | I GÅR |
      | EL-DA-REL-013 | i gar |
      | EL-DA-REL-014 | i overmorgen |
      | EL-DA-REL-015 | overmorgen |
      | EL-DA-REL-016 | i forgårs |
      | EL-DA-REL-017 | forgårs |
      | EL-DA-REL-021 | for 3 dage siden |
      | EL-DA-REL-024 | for 5 timer siden |
      | EL-DA-REL-028 | for 1 år siden |
      | EL-DA-REL-034 | sidste måned |

  Scenario Outline: EL-DA-REL Danish relative days, offsets, next and last, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-DA-REL-002 | idag | 2041-10-17 00:00:00 |
      | EL-DA-REL-006 | imorgen | 2041-10-18 00:00:00 |
      | EL-DA-REL-010 | igår | 2041-10-16 00:00:00 |
      | EL-DA-REL-018 | nu | 2041-10-17 09:00:00 |
      | EL-DA-REL-019 | om 3 dage | 2041-10-20 09:00:00 |
      | EL-DA-REL-020 | om tre dage | 2041-10-20 09:00:00 |
      | EL-DA-REL-022 | 3 dage siden | 2041-10-14 09:00:00 |
      | EL-DA-REL-023 | om 2 uger | 2041-10-31 09:00:00 |
      | EL-DA-REL-025 | 5 timer siden | 2041-10-17 04:00:00 |
      | EL-DA-REL-026 | om 5 timer | 2041-10-17 14:00:00 |
      | EL-DA-REL-027 | om 6 måneder | 2042-04-17 09:00:00 |
      | EL-DA-REL-029 | 1 år siden | 2040-10-17 09:00:00 |
      | EL-DA-REL-030 | næste mandag | 2041-10-21 00:00:00 |
      | EL-DA-REL-032 | forrige mandag | 2041-10-14 00:00:00 |
      | EL-DA-REL-033 | næste uge | 2041-10-24 00:00:00 |
      | EL-DA-REL-035 | forrige måned | 2041-09-17 00:00:00 |
      | EL-DA-REL-036 | næste år | 2042-10-17 00:00:00 |

  @suspected-bug
  Scenario Outline: EL-DA-REL Danish relative days, offsets, next and last - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EL-DA-REL-031 | sidste mandag | 2041-12-30 00:00:00 | read as the last such weekday of the year; expected 2041-10-14 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-DA-TIME Danish times of day - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-DA-TIME-001 | middag | 2041-10-17 01:02:03 |
      | EL-DA-TIME-002 | kl. 12 middag | 2041-10-17 01:02:03 |
      | EL-DA-TIME-004 | ved midnat | 2041-10-17 01:02:03 |
      | EL-DA-TIME-011 | 5:06 om morgenen | 2041-10-17 01:02:03 |
      | EL-DA-TIME-012 | 5:06 om eftermiddagen | 2041-10-17 01:02:03 |

  Scenario Outline: EL-DA-TIME Danish times of day, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EL-DA-TIME-003 | midnat | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-DA-TIME-005 | kl. 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-DA-TIME-006 | kl. 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-DA-TIME-008 | klokken 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-DA-TIME-009 | klokken 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-DA-TIME-013 | kl. 17.06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-DA-TIME-015 | 17:06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-DA-TIME-018 | 24:00 | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |

  Scenario Outline: EL-DA-TIME Danish times of day (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-DA-TIME-007 | kl. 25:00 | 2041-10-17 01:02:03 |
      | EL-DA-TIME-010 | klokken 25:00 | 2041-10-17 01:02:03 |
      | EL-DA-TIME-016 | 5:06 pm | 2041-10-17 01:02:03 |
      | EL-DA-TIME-017 | 5:06 am | 2041-10-17 01:02:03 |

  @suspected-bug
  Scenario Outline: EL-DA-TIME Danish times of day - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result | note |
      | EL-DA-TIME-014 | 17.06 | 2041-10-17 01:02:03 | 2041-10-17 17:03:36 | the period is read as a decimal mark, so 6 minutes become 3 minutes 36 seconds; expected 2041-10-17 17:06:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-DA-JOIN Danish dates and relative days joined with a time - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-DA-JOIN-001 | 17. oktober 2041 kl. 5:06 |
      | EL-DA-JOIN-004 | torsdag den 17. oktober 2041 17:06 |
      | EL-DA-JOIN-005 | i morgen kl. 5:06 |
      | EL-DA-JOIN-006 | i morgen middag |
      | EL-DA-JOIN-007 | i går midnat |
      | EL-DA-JOIN-008 | 17. oktober 2041 kl. 5:06 EST |
      | EL-DA-JOIN-013 | 17.10.2041 17:06 |

  Scenario Outline: EL-DA-JOIN Danish dates and relative days joined with a time, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-DA-JOIN-002 | kl. 5:06 17. oktober 2041 | 2041-10-17 05:06:00 |
      | EL-DA-JOIN-009 | tor okt 17 17:06:07 UTC 2041 | 2041-10-17 17:06:07 |
      | EL-DA-JOIN-010 | 2041-10-17T17:06:07 | 2041-10-17 17:06:07 |
      | EL-DA-JOIN-011 | 17/10/2041 17:06 | 2041-10-17 17:06:00 |

  @suspected-bug
  Scenario Outline: EL-DA-JOIN Danish dates and relative days joined with a time - suspected defects (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EL-DA-JOIN-003 | 17. oktober 2041 17:06:07 | the day number with its period is read as an hour and the year as a day; expected 2041-10-17 17:06:07 |

  @suspected-bug
  Scenario Outline: EL-DA-JOIN Danish dates and relative days joined with a time - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EL-DA-JOIN-012 | 17.10.2041 | 2041-10-17 17:10:12 | the usual numeric date is read as a clock time; expected 2041-10-17 00:00:00 |

  Scenario Outline: EL-DA-DUR Danish durations in every unit, singular and plural, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EL-DA-DUR-001 | 2 år | 2:0:0:0:0:0:0 | standard |
      | EL-DA-DUR-002 | 3 måneder | 0:3:0:0:0:0:0 | standard |
      | EL-DA-DUR-003 | 4 uger | 0:0:4:0:0:0:0 | standard |
      | EL-DA-DUR-004 | 5 dage | 0:0:0:5:0:0:0 | standard |
      | EL-DA-DUR-005 | 6 timer | 0:0:0:0:6:0:0 | standard |
      | EL-DA-DUR-006 | 7 minutter | 0:0:0:0:0:7:0 | standard |
      | EL-DA-DUR-007 | 8 sekunder | 0:0:0:0:0:0:8 | standard |
      | EL-DA-DUR-008 | 1 år | 1:0:0:0:0:0:0 | standard |
      | EL-DA-DUR-009 | 1 måned | 0:1:0:0:0:0:0 | standard |
      | EL-DA-DUR-010 | 1 uge | 0:0:1:0:0:0:0 | standard |
      | EL-DA-DUR-011 | 1 dag | 0:0:0:1:0:0:0 | standard |
      | EL-DA-DUR-012 | 1 time | 0:0:0:0:1:0:0 | standard |
      | EL-DA-DUR-013 | 1 minut | 0:0:0:0:0:1:0 | standard |
      | EL-DA-DUR-014 | 1 sekund | 0:0:0:0:0:0:1 | standard |
      | EL-DA-DUR-016 | 2 dage 3 timer | 0:0:0:2:3:0:0 | standard |
      | EL-DA-DUR-019 | om 3 dage | 0:0:0:3:0:0:0 | standard |
      | EL-DA-DUR-020 | 5 DAGE | 0:0:0:5:0:0:0 | standard |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-DA-DUR Danish durations in every unit, singular and plural - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-DA-DUR-015 | 2 dage og 3 timer |
      | EL-DA-DUR-018 | for 3 dage siden |

  @suspected-bug
  Scenario Outline: EL-DA-DUR Danish durations in every unit, singular and plural - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind | note |
      | EL-DA-DUR-017 | 5 arbejdsdage | 0:0:0:0:0:0:5 | business | five working days are read as five seconds of working time; expected 0:0:0:5:0:0:0 b |

  Scenario Outline: EL-DA-REP Danish repetitions, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | text | from | to | dates |
      | EL-DA-REP-001 | hver dag | 2041-10-30 | 2041-11-02 | 2041-10-30, 2041-10-31, 2041-11-01, 2041-11-02 |
      | EL-DA-REP-002 | hver 3. dag | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-DA-REP Danish repetitions - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | text | from | to |
      | EL-DA-REP-003 | hver tredje dag | 2041-10-28 | 2041-11-05 |
      | EL-DA-REP-004 | sidste dag i hver måned | 2041-01-01 | 2041-04-30 |

  Scenario Outline: EL-DA-OUT Danish names and ordinals in written dates, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Danish"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EL-DA-OUT-001 | 2041-01-01 | %A %e %B | Tirsdag {U+0020}1 Januar |
      | EL-DA-OUT-002 | 2041-01-01 | %a %b | Tir Jan |
      | EL-DA-OUT-003 | 2041-02-04 | %A %e %B | Mandag {U+0020}4 Februar |
      | EL-DA-OUT-004 | 2041-02-04 | %a %b | Man Feb |
      | EL-DA-OUT-005 | 2041-03-07 | %A %e %B | Torsdag {U+0020}7 Marts |
      | EL-DA-OUT-006 | 2041-03-07 | %a %b | Tor Mar |
      | EL-DA-OUT-007 | 2041-04-10 | %A %e %B | Onsdag 10 April |
      | EL-DA-OUT-008 | 2041-04-10 | %a %b | Ons Apr |
      | EL-DA-OUT-009 | 2041-05-13 | %A %e %B | Mandag 13 Maj |
      | EL-DA-OUT-010 | 2041-05-13 | %a %b | Man Maj |
      | EL-DA-OUT-011 | 2041-06-16 | %A %e %B | Søndag 16 Juni |
      | EL-DA-OUT-012 | 2041-06-16 | %a %b | Søn Jun |
      | EL-DA-OUT-013 | 2041-07-19 | %A %e %B | Fredag 19 Juli |
      | EL-DA-OUT-014 | 2041-07-19 | %a %b | Fre Jul |
      | EL-DA-OUT-015 | 2041-08-22 | %A %e %B | Torsdag 22 August |
      | EL-DA-OUT-016 | 2041-08-22 | %a %b | Tor Aug |
      | EL-DA-OUT-017 | 2041-09-25 | %A %e %B | Onsdag 25 September |
      | EL-DA-OUT-018 | 2041-09-25 | %a %b | Ons Sep |
      | EL-DA-OUT-019 | 2041-10-28 | %A %e %B | Mandag 28 Oktober |
      | EL-DA-OUT-020 | 2041-10-28 | %a %b | Man Okt |
      | EL-DA-OUT-021 | 2041-11-28 | %A %e %B | Torsdag 28 November |
      | EL-DA-OUT-022 | 2041-11-28 | %a %b | Tor Nov |
      | EL-DA-OUT-023 | 2041-12-28 | %A %e %B | Lørdag 28 December |
      | EL-DA-OUT-024 | 2041-12-28 | %a %b | Lør Dec |
      | EL-DA-OUT-025 | 2041-10-01 | %E | 1. |
      | EL-DA-OUT-026 | 2041-10-03 | %E | 3. |
      | EL-DA-OUT-027 | 2041-10-21 | %E | 21. |
      | EL-DA-OUT-028 | 2041-10-22 | %E | 22. |
      | EL-DA-OUT-029 | 2041-10-23 | %E | 23. |
      | EL-DA-OUT-030 | 2041-10-31 | %E | 31. |
