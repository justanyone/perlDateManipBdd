@edge-language @portable @reference-observed
Feature: Russian text a native speaker would write
  The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.
  The wording comes from general knowledge of the language, not from the library.
  Scenarios tagged wording-not-understood keep the refusal of usual wording.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EL-RU-DATE Russian dates: every month, short names, accents and impossible days, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-RU-DATE-001 | 31 января 2041 | 2041-01-31 00:00:00 |
      | EL-RU-DATE-002 | 31 янв 2041 | 2041-01-31 00:00:00 |
      | EL-RU-DATE-003 | 28 февраля 2041 г. | 2041-02-28 00:00:00 |
      | EL-RU-DATE-004 | 28 фев 2041 | 2041-02-28 00:00:00 |
      | EL-RU-DATE-005 | 28 ФЕВРАЛЯ 2041 | 2041-02-28 00:00:00 |
      | EL-RU-DATE-007 | 31 мар 2041 | 2041-03-31 00:00:00 |
      | EL-RU-DATE-008 | 30 апреля 2041 | 2041-04-30 00:00:00 |
      | EL-RU-DATE-009 | 30 апр 2041 | 2041-04-30 00:00:00 |
      | EL-RU-DATE-010 | 31 мая 2041 г. | 2041-05-31 00:00:00 |
      | EL-RU-DATE-012 | 30 июн 2041 | 2041-06-30 00:00:00 |
      | EL-RU-DATE-013 | 31 июля 2041 | 2041-07-31 00:00:00 |
      | EL-RU-DATE-014 | 31 июл 2041 | 2041-07-31 00:00:00 |
      | EL-RU-DATE-015 | 31 августа 2041 г. | 2041-08-31 00:00:00 |
      | EL-RU-DATE-016 | 31 авг 2041 | 2041-08-31 00:00:00 |
      | EL-RU-DATE-018 | 30 сен 2041 | 2041-09-30 00:00:00 |
      | EL-RU-DATE-019 | 31 октября 2041 | 2041-10-31 00:00:00 |
      | EL-RU-DATE-020 | 31 окт 2041 | 2041-10-31 00:00:00 |
      | EL-RU-DATE-021 | 31 ОКТЯБРЯ 2041 | 2041-10-31 00:00:00 |
      | EL-RU-DATE-022 | 30 ноября 2041 г. | 2041-11-30 00:00:00 |
      | EL-RU-DATE-023 | 30 ноя 2041 | 2041-11-30 00:00:00 |
      | EL-RU-DATE-025 | 31 дек 2041 | 2041-12-31 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-RU-DATE Russian dates: every month, short names, accents and impossible days - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-RU-DATE-006 | 31 марта 2041 года |
      | EL-RU-DATE-011 | 30 июня 2041 года |
      | EL-RU-DATE-017 | 30 сентября 2041 года |
      | EL-RU-DATE-024 | 31 декабря 2041 года |
      | EL-RU-DATE-029 | 1-е октября 2041 |
      | EL-RU-DATE-030 | 2-е октября 2041 |
      | EL-RU-DATE-031 | 3-е октября 2041 |

  Scenario Outline: EL-RU-DATE Russian dates: every month, short names, accents and impossible days (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-RU-DATE-026 | 29 февраля 2041 |
      | EL-RU-DATE-027 | 31 апреля 2041 |
      | EL-RU-DATE-028 | 32 октября 2041 |

  Scenario Outline: EL-RU-DAY Russian weekdays: agreement with the date, short names and counted weekdays, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-RU-DAY-001 | понедельник, 14 октября 2041 | 2041-10-14 00:00:00 |
      | EL-RU-DAY-002 | пн 14 октября 2041 | 2041-10-14 00:00:00 |
      | EL-RU-DAY-003 | понедельник | 2041-10-14 00:00:00 |
      | EL-RU-DAY-004 | вторник, 15 октября 2041 г. | 2041-10-15 00:00:00 |
      | EL-RU-DAY-005 | вт 15 октября 2041 | 2041-10-15 00:00:00 |
      | EL-RU-DAY-006 | вторник | 2041-10-15 00:00:00 |
      | EL-RU-DAY-007 | среда, 16 октября 2041 | 2041-10-16 00:00:00 |
      | EL-RU-DAY-008 | ср 16 октября 2041 | 2041-10-16 00:00:00 |
      | EL-RU-DAY-010 | среда | 2041-10-16 00:00:00 |
      | EL-RU-DAY-011 | четверг, 17 октября 2041 г. | 2041-10-17 00:00:00 |
      | EL-RU-DAY-012 | чт 17 октября 2041 | 2041-10-17 00:00:00 |
      | EL-RU-DAY-013 | четверг | 2041-10-17 00:00:00 |
      | EL-RU-DAY-014 | пятница, 18 октября 2041 | 2041-10-18 00:00:00 |
      | EL-RU-DAY-015 | пт 18 октября 2041 | 2041-10-18 00:00:00 |
      | EL-RU-DAY-016 | пятница | 2041-10-18 00:00:00 |
      | EL-RU-DAY-017 | суббота, 19 октября 2041 г. | 2041-10-19 00:00:00 |
      | EL-RU-DAY-018 | сб 19 октября 2041 | 2041-10-19 00:00:00 |
      | EL-RU-DAY-019 | суббота | 2041-10-19 00:00:00 |
      | EL-RU-DAY-020 | воскресенье, 20 октября 2041 | 2041-10-20 00:00:00 |
      | EL-RU-DAY-021 | вс 20 октября 2041 | 2041-10-20 00:00:00 |
      | EL-RU-DAY-023 | воскресенье | 2041-10-20 00:00:00 |
      | EL-RU-DAY-025 | последний понедельник октября 2041 | 2041-10-28 00:00:00 |

  Scenario Outline: EL-RU-DAY Russian weekdays: agreement with the date, short names and counted weekdays (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-RU-DAY-009 | суббота, 16 октября 2041 |
      | EL-RU-DAY-022 | среда, 20 октября 2041 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-RU-DAY Russian weekdays: agreement with the date, short names and counted weekdays - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-RU-DAY-024 | первый понедельник октября 2041 |

  Scenario Outline: EL-RU-REL Russian relative days, offsets, next and last, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-RU-REL-001 | сегодня | 2041-10-17 00:00:00 |
      | EL-RU-REL-002 | Сегодня | 2041-10-17 00:00:00 |
      | EL-RU-REL-003 | СЕГОДНЯ | 2041-10-17 00:00:00 |
      | EL-RU-REL-004 | завтра | 2041-10-18 00:00:00 |
      | EL-RU-REL-005 | Завтра | 2041-10-18 00:00:00 |
      | EL-RU-REL-006 | ЗАВТРА | 2041-10-18 00:00:00 |
      | EL-RU-REL-007 | вчера | 2041-10-16 00:00:00 |
      | EL-RU-REL-008 | Вчера | 2041-10-16 00:00:00 |
      | EL-RU-REL-009 | ВЧЕРА | 2041-10-16 00:00:00 |
      | EL-RU-REL-010 | послезавтра | 2041-10-19 00:00:00 |
      | EL-RU-REL-011 | позавчера | 2041-10-15 00:00:00 |
      | EL-RU-REL-012 | сейчас | 2041-10-17 09:00:00 |
      | EL-RU-REL-023 | следующий понедельник | 2041-10-21 00:00:00 |
      | EL-RU-REL-032 | следующий год | 2042-10-17 00:00:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-RU-REL Russian relative days, offsets, next and last - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-RU-REL-013 | через 3 дня |
      | EL-RU-REL-014 | через три дня |
      | EL-RU-REL-015 | 3 дня назад |
      | EL-RU-REL-016 | три дня назад |
      | EL-RU-REL-017 | через 2 недели |
      | EL-RU-REL-018 | 5 часов назад |
      | EL-RU-REL-019 | через 5 часов |
      | EL-RU-REL-020 | через 6 месяцев |
      | EL-RU-REL-021 | 1 год назад |
      | EL-RU-REL-022 | год назад |
      | EL-RU-REL-024 | в следующий понедельник |
      | EL-RU-REL-025 | прошлый понедельник |
      | EL-RU-REL-026 | в прошлый понедельник |
      | EL-RU-REL-027 | на следующей неделе |
      | EL-RU-REL-028 | следующая неделя |
      | EL-RU-REL-029 | в прошлом месяце |
      | EL-RU-REL-030 | прошлый месяц |
      | EL-RU-REL-031 | в следующем году |

  Scenario Outline: EL-RU-TIME Russian times of day, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EL-RU-TIME-001 | полдень | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-RU-TIME-002 | в полдень | 2041-10-17 01:02:03 | 2041-10-17 12:00:00 |
      | EL-RU-TIME-003 | полночь | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-RU-TIME-004 | в полночь | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |
      | EL-RU-TIME-005 | в 5:06 | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-RU-TIME-006 | в 23:59:59 | 2041-10-17 01:02:03 | 2041-10-17 23:59:59 |
      | EL-RU-TIME-008 | 5:06 утра | 2041-10-17 01:02:03 | 2041-10-17 05:06:00 |
      | EL-RU-TIME-009 | 5:06 вечера | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-RU-TIME-010 | 5:06 дня | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-RU-TIME-013 | 17:06 | 2041-10-17 01:02:03 | 2041-10-17 17:06:00 |
      | EL-RU-TIME-016 | 24:00 | 2041-10-17 01:02:03 | 2041-10-17 00:00:00 |

  Scenario Outline: EL-RU-TIME Russian times of day (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-RU-TIME-007 | в 25:00 | 2041-10-17 01:02:03 |
      | EL-RU-TIME-014 | 5:06 pm | 2041-10-17 01:02:03 |
      | EL-RU-TIME-015 | 5:06 am | 2041-10-17 01:02:03 |

  @suspected-bug
  Scenario Outline: EL-RU-TIME Russian times of day - suspected defects, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result | note |
      | EL-RU-TIME-011 | 17.06 | 2041-10-17 01:02:03 | 2041-10-17 17:03:36 | the period is read as a decimal mark, so 6 minutes become 3 minutes 36 seconds; expected 2041-10-17 17:06:00 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-RU-TIME Russian times of day - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EL-RU-TIME-012 | в 17 часов | 2041-10-17 01:02:03 |

  Scenario Outline: EL-RU-JOIN Russian dates and relative days joined with a time, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EL-RU-JOIN-001 | 17 октября 2041 в 5:06 | 2041-10-17 05:06:00 |
      | EL-RU-JOIN-002 | в 5:06 17 октября 2041 | 2041-10-17 05:06:00 |
      | EL-RU-JOIN-003 | 17 октября 2041 17:06:07 | 2041-10-17 17:06:07 |
      | EL-RU-JOIN-004 | четверг, 17 октября 2041 17:06 | 2041-10-17 17:06:00 |
      | EL-RU-JOIN-005 | завтра в 5:06 | 2041-10-18 05:06:00 |
      | EL-RU-JOIN-006 | завтра полдень | 2041-10-18 12:00:00 |
      | EL-RU-JOIN-007 | вчера полночь | 2041-10-16 00:00:00 |
      | EL-RU-JOIN-008 | 17 октября 2041 в 5:06 EST | 2041-10-17 05:06:00 |
      | EL-RU-JOIN-009 | чт окт 17 17:06:07 UTC 2041 | 2041-10-17 17:06:07 |
      | EL-RU-JOIN-010 | 2041-10-17T17:06:07 | 2041-10-17 17:06:07 |
      | EL-RU-JOIN-011 | 17/10/2041 17:06 | 2041-10-17 17:06:00 |
      | EL-RU-JOIN-012 | 17.10.2041 | 2041-10-17 00:00:00 |
      | EL-RU-JOIN-013 | 17.10.2041 17:06 | 2041-10-17 17:06:00 |

  Scenario Outline: EL-RU-DUR Russian durations in every unit, singular and plural, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EL-RU-DUR-001 | 2 года | 2:0:0:0:0:0:0 | standard |
      | EL-RU-DUR-003 | 4 недели | 0:0:4:0:0:0:0 | standard |
      | EL-RU-DUR-004 | 5 дней | 0:0:0:5:0:0:0 | standard |
      | EL-RU-DUR-005 | 6 часов | 0:0:0:0:6:0:0 | standard |
      | EL-RU-DUR-006 | 7 минут | 0:0:0:0:0:7:0 | standard |
      | EL-RU-DUR-007 | 8 секунд | 0:0:0:0:0:0:8 | standard |
      | EL-RU-DUR-008 | 1 год | 1:0:0:0:0:0:0 | standard |
      | EL-RU-DUR-009 | 1 месяц | 0:1:0:0:0:0:0 | standard |
      | EL-RU-DUR-010 | 1 неделя | 0:0:1:0:0:0:0 | standard |
      | EL-RU-DUR-011 | 1 день | 0:0:0:1:0:0:0 | standard |
      | EL-RU-DUR-012 | 1 час | 0:0:0:0:1:0:0 | standard |
      | EL-RU-DUR-013 | 1 минута | 0:0:0:0:0:1:0 | standard |
      | EL-RU-DUR-014 | 1 секунда | 0:0:0:0:0:0:1 | standard |
      | EL-RU-DUR-016 | 2 дня 3 часа | 0:0:0:2:3:0:0 | standard |
      | EL-RU-DUR-017 | 5 рабочих дней | 0:0:0:5:0:0:0 | business |
      | EL-RU-DUR-020 | 5 ДНЕЙ | 0:0:0:5:0:0:0 | standard |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-RU-DUR Russian durations in every unit, singular and plural - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EL-RU-DUR-002 | 3 месяца |
      | EL-RU-DUR-015 | 2 дня и 3 часа |
      | EL-RU-DUR-018 | 3 дня назад |
      | EL-RU-DUR-019 | через 3 дня |

  Scenario Outline: EL-RU-REP Russian repetitions, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | text | from | to | dates |
      | EL-RU-REP-001 | каждый день | 2041-10-30 | 2041-11-02 | 2041-10-30, 2041-10-31, 2041-11-01, 2041-11-02 |
      | EL-RU-REP-004 | каждый третий день | 2041-10-28 | 2041-11-05 | 2041-10-28, 2041-10-31, 2041-11-03 |

  @observed-compatibility @wording-not-understood
  Scenario Outline: EL-RU-REP Russian repetitions - usual wording that is not understood (refused), case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    And the setting "DateFormat" is "non-US"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | text | from | to |
      | EL-RU-REP-002 | ежедневно | 2041-10-30 | 2041-11-02 |
      | EL-RU-REP-003 | каждые 3 дня | 2041-10-28 | 2041-11-05 |
      | EL-RU-REP-005 | последний день каждого месяца | 2041-01-01 | 2041-04-30 |

  Scenario Outline: EL-RU-OUT Russian names and ordinals in written dates, case <case>
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"
    And the setting "Language" is "Russian"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EL-RU-OUT-001 | 2041-01-01 | %A %e %B | вторник {U+0020}1 января |
      | EL-RU-OUT-002 | 2041-01-01 | %a %b | втр янв |
      | EL-RU-OUT-003 | 2041-02-04 | %A %e %B | понедельник {U+0020}4 февраля |
      | EL-RU-OUT-004 | 2041-02-04 | %a %b | пнд фев |
      | EL-RU-OUT-005 | 2041-03-07 | %A %e %B | четверг {U+0020}7 марта |
      | EL-RU-OUT-006 | 2041-03-07 | %a %b | чтв мрт |
      | EL-RU-OUT-007 | 2041-04-10 | %A %e %B | среда 10 апреля |
      | EL-RU-OUT-008 | 2041-04-10 | %a %b | срд апр |
      | EL-RU-OUT-009 | 2041-05-13 | %A %e %B | понедельник 13 мая |
      | EL-RU-OUT-010 | 2041-05-13 | %a %b | пнд май |
      | EL-RU-OUT-011 | 2041-06-16 | %A %e %B | воскресенье 16 июня |
      | EL-RU-OUT-012 | 2041-06-16 | %a %b | вск июн |
      | EL-RU-OUT-013 | 2041-07-19 | %A %e %B | пятница 19 июля |
      | EL-RU-OUT-014 | 2041-07-19 | %a %b | птн июл |
      | EL-RU-OUT-015 | 2041-08-22 | %A %e %B | четверг 22 августа |
      | EL-RU-OUT-016 | 2041-08-22 | %a %b | чтв авг |
      | EL-RU-OUT-017 | 2041-09-25 | %A %e %B | среда 25 сентября |
      | EL-RU-OUT-018 | 2041-09-25 | %a %b | срд снт |
      | EL-RU-OUT-019 | 2041-10-28 | %A %e %B | понедельник 28 октября |
      | EL-RU-OUT-020 | 2041-10-28 | %a %b | пнд окт |
      | EL-RU-OUT-021 | 2041-11-28 | %A %e %B | четверг 28 ноября |
      | EL-RU-OUT-022 | 2041-11-28 | %a %b | чтв нояб |
      | EL-RU-OUT-023 | 2041-12-28 | %A %e %B | суббота 28 декабря |
      | EL-RU-OUT-024 | 2041-12-28 | %a %b | суб дек |
      | EL-RU-OUT-025 | 2041-10-01 | %E | 1 |
      | EL-RU-OUT-026 | 2041-10-03 | %E | 3 |
      | EL-RU-OUT-027 | 2041-10-21 | %E | 21 |
      | EL-RU-OUT-028 | 2041-10-22 | %E | 22 |
      | EL-RU-OUT-029 | 2041-10-23 | %E | 23 |
      | EL-RU-OUT-030 | 2041-10-31 | %E | 31 |
