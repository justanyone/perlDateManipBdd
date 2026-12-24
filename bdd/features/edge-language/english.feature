@edge-language @portable @reference-observed
Feature: English text a native speaker would write
  The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.
  The wording comes from general knowledge of the language, not from the library.
  Scenarios tagged wording-not-understood keep the refusal of usual wording.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EL-EN-DATE English dates: every month, short names, accents and impossible days, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "English"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-EN-DATE-001 | 31 January 2041 | 2041-01-31 00:00:00 |
      | EL-EN-DATE-002 | 31 Jan 2041 | 2041-01-31 00:00:00 |
      | EL-EN-DATE-003 | 28 February 2041 | 2041-02-28 00:00:00 |
      | EL-EN-DATE-004 | 28 Feb 2041 | 2041-02-28 00:00:00 |
      | EL-EN-DATE-005 | 28 FEBRUARY 2041 | 2041-02-28 00:00:00 |
      | EL-EN-DATE-006 | 31 March 2041 | 2041-03-31 00:00:00 |
      | EL-EN-DATE-007 | 31 Mar 2041 | 2041-03-31 00:00:00 |
      | EL-EN-DATE-008 | 30 April 2041 | 2041-04-30 00:00:00 |
      | EL-EN-DATE-009 | 30 Apr 2041 | 2041-04-30 00:00:00 |
      | EL-EN-DATE-010 | 31 May 2041 | 2041-05-31 00:00:00 |
      | EL-EN-DATE-011 | 30 June 2041 | 2041-06-30 00:00:00 |
      | EL-EN-DATE-012 | 30 Jun 2041 | 2041-06-30 00:00:00 |
      | EL-EN-DATE-013 | 31 July 2041 | 2041-07-31 00:00:00 |
      | EL-EN-DATE-014 | 31 Jul 2041 | 2041-07-31 00:00:00 |
      | EL-EN-DATE-015 | 31 August 2041 | 2041-08-31 00:00:00 |
      | EL-EN-DATE-016 | 31 Aug 2041 | 2041-08-31 00:00:00 |
      | EL-EN-DATE-017 | 30 September 2041 | 2041-09-30 00:00:00 |
      | EL-EN-DATE-018 | 30 Sep 2041 | 2041-09-30 00:00:00 |
      | EL-EN-DATE-019 | 31 October 2041 | 2041-10-31 00:00:00 |
      | EL-EN-DATE-020 | 31 Oct 2041 | 2041-10-31 00:00:00 |
      | EL-EN-DATE-021 | 31 OCTOBER 2041 | 2041-10-31 00:00:00 |
      | EL-EN-DATE-022 | 30 November 2041 | 2041-11-30 00:00:00 |
      | EL-EN-DATE-023 | 30 Nov 2041 | 2041-11-30 00:00:00 |
      | EL-EN-DATE-024 | 31 December 2041 | 2041-12-31 00:00:00 |
      | EL-EN-DATE-025 | 31 Dec 2041 | 2041-12-31 00:00:00 |
      | EL-EN-DATE-029 | 1st October 2041 | 2041-10-01 00:00:00 |
      | EL-EN-DATE-030 | 2nd October 2041 | 2041-10-02 00:00:00 |
      | EL-EN-DATE-031 | 3rd October 2041 | 2041-10-03 00:00:00 |

  Scenario Outline: EL-EN-DATE English dates: every month, short names, accents and impossible days (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "English"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-EN-DATE-026 | 29 February 2041 |
      | EL-EN-DATE-027 | 31 April 2041 |
      | EL-EN-DATE-028 | 32 October 2041 |

  Scenario Outline: EL-EN-DAY English weekdays: agreement with the date, short names and counted weekdays, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "English"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-EN-DAY-001 | Monday 14 October 2041 | 2041-10-14 00:00:00 |
      | EL-EN-DAY-002 | Mon 14 October 2041 | 2041-10-14 00:00:00 |
      | EL-EN-DAY-003 | Monday | 2041-10-14 00:00:00 |
      | EL-EN-DAY-004 | Tuesday 15 October 2041 | 2041-10-15 00:00:00 |
      | EL-EN-DAY-005 | Tue 15 October 2041 | 2041-10-15 00:00:00 |
      | EL-EN-DAY-006 | Tuesday | 2041-10-15 00:00:00 |
      | EL-EN-DAY-007 | Wednesday 16 October 2041 | 2041-10-16 00:00:00 |
      | EL-EN-DAY-008 | Wed 16 October 2041 | 2041-10-16 00:00:00 |
      | EL-EN-DAY-010 | Wednesday | 2041-10-16 00:00:00 |
      | EL-EN-DAY-011 | Thursday 17 October 2041 | 2041-10-17 00:00:00 |
      | EL-EN-DAY-012 | Thu 17 October 2041 | 2041-10-17 00:00:00 |
      | EL-EN-DAY-013 | Thursday | 2041-10-17 00:00:00 |
      | EL-EN-DAY-014 | Friday 18 October 2041 | 2041-10-18 00:00:00 |
      | EL-EN-DAY-015 | Fri 18 October 2041 | 2041-10-18 00:00:00 |
      | EL-EN-DAY-016 | Friday | 2041-10-18 00:00:00 |
      | EL-EN-DAY-017 | Saturday 19 October 2041 | 2041-10-19 00:00:00 |
      | EL-EN-DAY-018 | Sat 19 October 2041 | 2041-10-19 00:00:00 |
      | EL-EN-DAY-019 | Saturday | 2041-10-19 00:00:00 |
      | EL-EN-DAY-020 | Sunday 20 October 2041 | 2041-10-20 00:00:00 |
      | EL-EN-DAY-021 | Sun 20 October 2041 | 2041-10-20 00:00:00 |
      | EL-EN-DAY-023 | Sunday | 2041-10-20 00:00:00 |
      | EL-EN-DAY-024 | first Monday of October 2041 | 2041-10-07 00:00:00 |
      | EL-EN-DAY-025 | last Monday of October 2041 | 2041-10-28 00:00:00 |

  Scenario Outline: EL-EN-DAY English weekdays: agreement with the date, short names and counted weekdays (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "English"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-EN-DAY-009 | Saturday 16 October 2041 |
      | EL-EN-DAY-022 | Wednesday 20 October 2041 |

  Scenario Outline: EL-EN-REL English relative days, offsets, next and last, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "English"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-EN-REL-001 | today | 2041-10-17 00:00:00 |
      | EL-EN-REL-002 | Today | 2041-10-17 00:00:00 |
      | EL-EN-REL-003 | TODAY | 2041-10-17 00:00:00 |
      | EL-EN-REL-004 | tomorrow | 2041-10-18 00:00:00 |
      | EL-EN-REL-005 | Tomorrow | 2041-10-18 00:00:00 |
      | EL-EN-REL-006 | TOMORROW | 2041-10-18 00:00:00 |
      | EL-EN-REL-007 | yesterday | 2041-10-16 00:00:00 |
      | EL-EN-REL-008 | Yesterday | 2041-10-16 00:00:00 |
      | EL-EN-REL-009 | YESTERDAY | 2041-10-16 00:00:00 |
      | EL-EN-REL-012 | now | 2041-10-17 09:00:00 |
      | EL-EN-REL-013 | in 3 days | 2041-10-20 09:00:00 |
      | EL-EN-REL-014 | in three days | 2041-10-20 09:00:00 |
      | EL-EN-REL-015 | 3 days ago | 2041-10-14 09:00:00 |
      | EL-EN-REL-016 | three days ago | 2041-10-14 09:00:00 |
      | EL-EN-REL-017 | in 2 weeks | 2041-10-31 09:00:00 |
      | EL-EN-REL-018 | 5 hours ago | 2041-10-17 04:00:00 |
      | EL-EN-REL-019 | in 5 hours | 2041-10-17 14:00:00 |
      | EL-EN-REL-020 | in 6 months | 2042-04-17 09:00:00 |
      | EL-EN-REL-021 | 1 year ago | 2040-10-17 09:00:00 |
      | EL-EN-REL-023 | next Monday | 2041-10-21 00:00:00 |
      | EL-EN-REL-024 | last Monday | 2041-10-14 00:00:00 |
      | EL-EN-REL-025 | next week | 2041-10-24 00:00:00 |
      | EL-EN-REL-026 | last month | 2041-09-17 00:00:00 |
      | EL-EN-REL-027 | next year | 2042-10-17 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-EN-REL English relative days, offsets, next and last - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "English"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-EN-REL-010 | day after tomorrow |
      | EL-EN-REL-011 | day before yesterday |
      | EL-EN-REL-022 | a year ago |

  Scenario Outline: EL-EN-TIME English times of day, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "English"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EL-EN-TIME-001 | noon | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-EN-TIME-002 | at noon | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-EN-TIME-003 | midnight | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-EN-TIME-004 | at midnight | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-EN-TIME-005 | at 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-EN-TIME-006 | at 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-EN-TIME-009 | 5:06 am | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-EN-TIME-011 | 5:06 pm | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-EN-TIME-013 | 17:06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-EN-TIME-014 | 24:00 | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |

  Scenario Outline: EL-EN-TIME English times of day (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "English"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-EN-TIME-007 | at 25:00 | 2041-10-17 01:02:03 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-EN-TIME English times of day - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "English"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-EN-TIME-008 | 5:06 in the morning | 2041-10-17 01:02:03 |
      | EL-EN-TIME-010 | 5:06 in the afternoon | 2041-10-17 01:02:03 |

  @suspected-bug
  Scenario Outline: EL-EN-TIME English times of day - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "English"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result | note |
      | EL-EN-TIME-012 | 17.06 | 2041-10-17 01:02:03 | 2041-10-17 17:03:36 | the period is read as a decimal mark, so 6 minutes become 3 minutes 36 seconds; expected 2041-10-17 17:06:00 |

  Scenario Outline: EL-EN-JOIN English dates and relative days joined with a time, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "English"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-EN-JOIN-001 | 17 October 2041 at 5:06 | 2041-10-17 05:06:00 |
      | EL-EN-JOIN-002 | at 5:06 17 October 2041 | 2041-10-17 05:06:00 |
      | EL-EN-JOIN-003 | 17 October 2041 17:06:07 | 2041-10-17 17:06:07 |
      | EL-EN-JOIN-004 | Thursday 17 October 2041 17:06 | 2041-10-17 17:06:00 |
      | EL-EN-JOIN-005 | tomorrow at 5:06 | 2041-10-18 05:06:00 |
      | EL-EN-JOIN-006 | tomorrow noon | 2041-10-18 12:00:00 |
      | EL-EN-JOIN-007 | yesterday midnight | 2041-10-16 00:00:00 |
      | EL-EN-JOIN-008 | 17 October 2041 at 5:06 EST | 2041-10-17 05:06:00 |
      | EL-EN-JOIN-009 | Thu Oct 17 17:06:07 UTC 2041 | 2041-10-17 17:06:07 |
      | EL-EN-JOIN-010 | 2041-10-17T17:06:07 | 2041-10-17 17:06:07 |
      | EL-EN-JOIN-011 | 17/10/2041 17:06 | 2041-10-17 17:06:00 |
      | EL-EN-JOIN-012 | 17.10.2041 | 2041-10-17 00:00:00 |
      | EL-EN-JOIN-013 | 17.10.2041 17:06 | 2041-10-17 17:06:00 |

  Scenario Outline: EL-EN-DUR English durations in every unit, singular and plural, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "English"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EL-EN-DUR-001 | 2 years | 2:0:0:0:0:0:0 | standard |
      | EL-EN-DUR-002 | 3 months | 0:3:0:0:0:0:0 | standard |
      | EL-EN-DUR-003 | 4 weeks | 0:0:4:0:0:0:0 | standard |
      | EL-EN-DUR-004 | 5 days | 0:0:0:5:0:0:0 | standard |
      | EL-EN-DUR-005 | 6 hours | 0:0:0:0:6:0:0 | standard |
      | EL-EN-DUR-006 | 7 minutes | 0:0:0:0:0:7:0 | standard |
      | EL-EN-DUR-007 | 8 seconds | 0:0:0:0:0:0:8 | standard |
      | EL-EN-DUR-008 | 1 year | 1:0:0:0:0:0:0 | standard |
      | EL-EN-DUR-009 | 1 month | 0:1:0:0:0:0:0 | standard |
      | EL-EN-DUR-010 | 1 week | 0:0:1:0:0:0:0 | standard |
      | EL-EN-DUR-011 | 1 day | 0:0:0:1:0:0:0 | standard |
      | EL-EN-DUR-012 | 1 hour | 0:0:0:0:1:0:0 | standard |
      | EL-EN-DUR-013 | 1 minute | 0:0:0:0:0:1:0 | standard |
      | EL-EN-DUR-014 | 1 second | 0:0:0:0:0:0:1 | standard |
      | EL-EN-DUR-016 | 2 days 3 hours | 0:0:0:2:3:0:0 | standard |
      | EL-EN-DUR-017 | 5 business days | 0:0:0:5:0:0:0 | business |
      | EL-EN-DUR-018 | 3 days ago | 0:0:0:-3:0:0:0 | standard |
      | EL-EN-DUR-019 | in 3 days | 0:0:0:3:0:0:0 | standard |
      | EL-EN-DUR-020 | 5 DAYS | 0:0:0:5:0:0:0 | standard |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-EN-DUR English durations in every unit, singular and plural - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "English"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-EN-DUR-015 | 2 days and 3 hours |

  Scenario Outline: EL-EN-REP English repetitions, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "English"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | text | from | to | dates |
      | EL-EN-REP-001 | every day | 2041-10-30 | 2041-11-02 | 2041-10-30, 2041-10-31, 2041-11-01, 2041-11-02 |
      | EL-EN-REP-002 | every 3 days | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |
      | EL-EN-REP-003 | every third day | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |
      | EL-EN-REP-004 | last day of every month | 2041-01-01 | 2041-04-30 | 2041-01-31, 2041-02-28, 2041-03-31, 2041-04-30 |

  Scenario Outline: EL-EN-OUT English names and ordinals in written dates, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "English"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EL-EN-OUT-001 | 2041-01-01 | %A %e %B | Tuesday {U+0020}1 January |
      | EL-EN-OUT-002 | 2041-01-01 | %a %b | Tue Jan |
      | EL-EN-OUT-003 | 2041-02-04 | %A %e %B | Monday {U+0020}4 February |
      | EL-EN-OUT-004 | 2041-02-04 | %a %b | Mon Feb |
      | EL-EN-OUT-005 | 2041-03-07 | %A %e %B | Thursday {U+0020}7 March |
      | EL-EN-OUT-006 | 2041-03-07 | %a %b | Thu Mar |
      | EL-EN-OUT-007 | 2041-04-10 | %A %e %B | Wednesday 10 April |
      | EL-EN-OUT-008 | 2041-04-10 | %a %b | Wed Apr |
      | EL-EN-OUT-009 | 2041-05-13 | %A %e %B | Monday 13 May |
      | EL-EN-OUT-010 | 2041-05-13 | %a %b | Mon May |
      | EL-EN-OUT-011 | 2041-06-16 | %A %e %B | Sunday 16 June |
      | EL-EN-OUT-012 | 2041-06-16 | %a %b | Sun Jun |
      | EL-EN-OUT-013 | 2041-07-19 | %A %e %B | Friday 19 July |
      | EL-EN-OUT-014 | 2041-07-19 | %a %b | Fri Jul |
      | EL-EN-OUT-015 | 2041-08-22 | %A %e %B | Thursday 22 August |
      | EL-EN-OUT-016 | 2041-08-22 | %a %b | Thu Aug |
      | EL-EN-OUT-017 | 2041-09-25 | %A %e %B | Wednesday 25 September |
      | EL-EN-OUT-018 | 2041-09-25 | %a %b | Wed Sep |
      | EL-EN-OUT-019 | 2041-10-28 | %A %e %B | Monday 28 October |
      | EL-EN-OUT-020 | 2041-10-28 | %a %b | Mon Oct |
      | EL-EN-OUT-021 | 2041-11-28 | %A %e %B | Thursday 28 November |
      | EL-EN-OUT-022 | 2041-11-28 | %a %b | Thu Nov |
      | EL-EN-OUT-023 | 2041-12-28 | %A %e %B | Saturday 28 December |
      | EL-EN-OUT-024 | 2041-12-28 | %a %b | Sat Dec |
      | EL-EN-OUT-025 | 2041-10-01 | %E | 1st |
      | EL-EN-OUT-026 | 2041-10-03 | %E | 3rd |
      | EL-EN-OUT-027 | 2041-10-21 | %E | 21st |
      | EL-EN-OUT-028 | 2041-10-22 | %E | 22nd |
      | EL-EN-OUT-029 | 2041-10-23 | %E | 23rd |
      | EL-EN-OUT-030 | 2041-10-31 | %E | 31st |
