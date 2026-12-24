@parsing @edges
Feature: Boundary, malformed, ambiguous and recovering date text
  Every row starts with a fresh context: reference clock 2040-02-28 10:20:30,
  zone Etc/UTC, month-day numeric order and midnight as the omitted time unless
  the row says otherwise. Several outcomes are surprising reference behavior and
  are tagged observed-compatibility.

  Scenario Outline: Accept boundary text <text> in <profile>
    Given date-parsing profile "<profile>"
    When I interpret the complete text "<text>" as a date
    Then parsing succeeds with local date-time "<result>" in "Etc/UTC"

    Examples:
      | profile | text | result |
      | current-value | 2040-02-29T24:00:00 | 2040-03-01 00:00:00 |
      | current-text | 2040-02-29 24:00:00 | 2040-03-01 00:00:00 |
      | legacy-text | 2040-12-31 24:00:00 | 2041-01-01 00:00:00 |
      | current-value | 2000-02-29 | 2000-02-29 00:00:00 |
      | current-value | 9999-12-31 | 9999-12-31 00:00:00 |
      | legacy-text | 0001-01-01 | 0001-01-01 00:00:00 |
      | current-value | 2040-W53-1 | 2040-12-31 00:00:00 |
      | current-value | 2040-366 | 2040-12-31 00:00:00 |
      | current-value | 2040-02-29 16:05:09.5 | 2040-02-29 16:05:09 |
      | current-value | 2040-02-29 4pm | 2040-02-29 16:00:00 |
      | current-value | 2040-02-29 12 AM | 2040-02-29 00:00:00 |
      | current-value | 2040-02-29 12 PM | 2040-02-29 12:00:00 |
      | current-value | 2040-02-29 at noon | 2040-02-29 12:00:00 |
      | current-value | 20400229160509 | 2040-02-29 16:05:09 |
      | current-value | 2040022916:05:09 | 2040-02-29 16:05:09 |
      | current-value | 20400229T160509,5 | 2040-02-29 16:05:09 |
      | current-value | 2040-02-29T16 | 2040-02-29 16:00:00 |
      | current-value | 16:05 Feb 29 2040 | 2040-02-29 16:05:00 |
      | current-value | 29-Feb-2040 | 2040-02-29 00:00:00 |
      | current-value | Feb.29.2040 | 2040-02-29 00:00:00 |
      | current-value | 2040.02.29 | 2040-02-29 00:00:00 |
      | current-value | 2040 02 29 | 2040-02-29 00:00:00 |
      | current-value | 02-29-2040 | 2040-02-29 00:00:00 |
      | current-value | 2040022 | 2040-01-22 00:00:00 |
      | current-value | today | 2040-02-28 00:00:00 |
      | current-value | tomorrow | 2040-02-29 00:00:00 |
      | current-value | yesterday | 2040-02-27 00:00:00 |
      | legacy-text | tomorrow | 2040-02-29 10:20:30 |
      | current-value | now | 2040-02-28 10:20:30 |
      | current-value | noon today | 2040-02-28 12:00:00 |
      | current-value | midnight | 2040-02-28 00:00:00 |
      | current-value | epoch 0 | 1970-01-01 00:00:00 |
      | current-value | epoch 2214144309 | 2040-02-29 16:05:09 |
      | current-value | last day of February 2040 | 2040-02-29 00:00:00 |
      | current-value | first Sunday of March 2040 | 2040-03-04 00:00:00 |
      | current-value | last Friday of March 2040 | 2040-03-30 00:00:00 |
      | current-value | next Friday | 2040-03-02 00:00:00 |
      | current-value | Friday | 2040-03-02 00:00:00 |
      | current-value | next week | 2040-03-06 00:00:00 |
      | current-value | last month | 2040-01-28 00:00:00 |
      | current-value | Sunday week 10 2040 | 2040-03-11 00:00:00 |
      | current-value | 22nd Sunday | 2040-05-27 00:00:00 |
      | current-value | 2040 Dec 1st | 2040-12-01 00:00:00 |
      | current-value | in 3 weeks | 2040-03-20 10:20:30 |
      | current-value | in 2 hours | 2040-02-28 12:20:30 |
      | current-value | 3 days ago at 12:00 | 2040-02-25 12:00:00 |
      | current-value | in one week | 2040-03-06 10:20:30 |
      | current-value | in 5 business days | 2040-03-06 10:20:30 |
      | legacy-text | in 5 business days | 2040-03-04 10:20:30 |

  @observed-compatibility
  Scenario Outline: Surprising acceptance of <text> in <profile>
    Given date-parsing profile "<profile>"
    When I interpret the complete text "<text>" as a date
    Then parsing succeeds with local date-time "<result>" in "Etc/UTC"

    Examples:
      | profile | text | result |
      | current-value | 1 | 2040-02-28 10:20:31 |
      | current-value | 29 | 2900-01-01 00:00:00 |
      | legacy-text | 29 | 2029-01-01 00:00:00 |
      | current-value | 204002 | 2040-02-28 20:40:02 |
      | legacy-text | 204002 | 2040-02-01 00:00:00 |
      | current-value | 02292040 | 2040-03-25 23:01:10 |
      | legacy-text | 2040-02-29 24:00:01 | 2040-03-01 00:00:00 |
      | legacy-text | 2040-W54-1 | 2040-02-28 00:00:00 |
      | legacy-text | 2039-366 | 2040-02-28 00:00:00 |
      | legacy-text | 2039-000 | 2040-02-28 00:00:00 |
      | legacy-text | 2040-02-29 13 PM | 2040-02-29 13:00:00 |
      | legacy-text | 0000-01-01 | 0000-01-01 00:00:00 |

  Scenario Outline: Reject malformed or impossible text <text> with a reason
    Given date-parsing profile "current-value"
    When I interpret the complete text "<text>" as a date
    Then parsing rejects the text with error "<error>"

    Examples:
      | text | error |
      | x | parse/unrecognized |
      | 2040-02-29 25:00:00 | parse/unrecognized |
      | 2040-02-29 23:60:00 | parse/unrecognized |
      | 2040-02-29 23:59:60 | parse/unrecognized |
      | 2040-02-29 24:00:01 | parse/unrecognized |
      | 2040-02-29 13 PM | parse/unrecognized |
      | 2100-02-29 | parse/invalid-date |
      | 1900-02-29 | parse/invalid-date |
      | 0000-01-01 | parse/invalid-date |
      | 0001-01-01 | parse/invalid-in-zone |
      | 9999-12-31 24:00:00 | parse/invalid-date |
      | 10000-01-01 | parse/unrecognized |
      | 13/02/2040 | parse/invalid-date |
      | 2/29/2039 | parse/invalid-date |
      | February 29 2039 | parse/invalid-date |
      | Thu Feb 29 2040 | parse/wrong-weekday |
      | next week Friday | parse/wrong-weekday |
      | 2040-W54-1 | parse/unrecognized |
      | 2039-366 | parse/invalid-date |
      | 2039-000 | parse/unrecognized |
      | 6th Monday of March 2040 | parse/unrecognized |
      | the 15th | parse/unrecognized |
      | next | parse/unrecognized |
      | last | parse/unrecognized |
      | Feb | parse/unrecognized |
      | 229 2040 | parse/unrecognized |
      | T16:05 | parse/unrecognized |
      | in 100000 years | parse/offset-too-large |
      | in 2 hours at 12:00 | parse/two-times |
      | 2040-02-29 16:05:09 Nowhere/City | parse/unrecognized |
      | 2040-02-29 16:05:09 XYZ | parse/unrecognized |
      | 2040-02-29 16:05:09 +25:00 | parse/unrecognized |

  Scenario: Whitespace-only text is unrecognized rather than empty
    Given date-parsing profile "current-value"
    When I interpret the complete text "{TAB}{TAB}" as a date
    Then parsing rejects the text with error "parse/unrecognized"

  @observed-compatibility
  Scenario: The single digit zero is treated as empty text
    Given date-parsing profile "current-value"
    When I interpret the complete text "0" as a date
    Then parsing rejects the text with error "parse/empty"

  Scenario Outline: Absent text is treated as empty in <profile>
    Given date-parsing profile "<profile>"
    When I interpret an absent text as a date
    Then parsing rejects the text and returns no date value

    Examples:
      | profile |
      | current-value |
      | current-text |
      | legacy-text |

  Scenario Outline: A valid request after the rejected <bad> starts clean in <profile>
    Given date-parsing profile "<profile>"
    When I interpret the complete text "<bad>" as a date
    Then parsing rejects the text and returns no date value
    When I interpret the complete text "2040-02-29" as a date
    Then parsing succeeds with local date-time "2040-02-29 00:00:00" in "Etc/UTC"

    Examples:
      | profile | bad |
      | current-value | 2040-02-30 |
      | current-text | rubbish |
      | legacy-text | 2040-13-01 |

  Scenario Outline: Numeric order <order> reads <text>
    Given date-parsing profile "<profile>"
    And the parsing setting "date_order" is "<order>"
    When I interpret the complete text "<text>" as a date
    Then parsing succeeds with local date-time "<result>" in "Etc/UTC"

    Examples:
      | profile | order | text | result |
      | current-value | month-day | 01/02/2040 | 2040-01-02 00:00:00 |
      | current-value | day-month | 01/02/2040 | 2040-02-01 00:00:00 |
      | legacy-text | day-month | 01/02/2040 | 2040-02-01 00:00:00 |
      | current-text | day-month | 13/02/2040 | 2040-02-13 00:00:00 |
      | current-value | month-day | 02/13/2040 | 2040-02-13 00:00:00 |
      | current-value | month-day | 01/02/03 | 2003-01-02 00:00:00 |
      | current-value | day-month | 01/02/03 | 2003-02-01 00:00:00 |
      | current-value | day-month | 29/02/2040 | 2040-02-29 00:00:00 |

  Scenario: Day-month order rejects a month-first leap date
    Given date-parsing profile "current-value"
    And the parsing setting "date_order" is "day-month"
    When I interpret the complete text "02/13/2040" as a date
    Then parsing rejects the text with error "parse/invalid-date"

  Scenario Outline: Two-digit year policy <policy> reads <text>
    Given date-parsing profile "current-value"
    And the parsing setting "two_digit_year" is "<policy>"
    When I interpret the complete text "<text>" as a date
    Then parsing succeeds with local date-time "<result>" in "Etc/UTC"

    Examples:
      | policy | text | result |
      | 89 | 01/02/40 | 2040-01-02 00:00:00 |
      | 89 | 12/31/99 | 1999-12-31 00:00:00 |
      | 0 | 01/02/39 | 2139-01-02 00:00:00 |
      | 0 | 12/31/99 | 2099-12-31 00:00:00 |
      | 0 | 01/01/00 | 2100-01-01 00:00:00 |
      | 50 | 01/01/00 | 2000-01-01 00:00:00 |
      | 99 | 12/31/99 | 1999-12-31 00:00:00 |
      | c | 12/31/99 | 2099-12-31 00:00:00 |
      | c19 | 01/02/40 | 1940-01-02 00:00:00 |
      | c19 | 01/01/00 | 1900-01-01 00:00:00 |
      | c20 | 12/31/99 | 2099-12-31 00:00:00 |
      | c1950 | 12/31/99 | 1999-12-31 00:00:00 |
      | c1950 | 01/02/39 | 2039-01-02 00:00:00 |
      | c2030 | 01/01/00 | 2100-01-01 00:00:00 |

  Scenario Outline: The default two-digit window reads <text> in <profile>
    Given date-parsing profile "<profile>"
    When I interpret the complete text "<text>" as a date
    Then parsing succeeds with local date-time "<result>" in "Etc/UTC"

    Examples:
      | profile | text | result |
      | current-value | 01/02/50 | 2050-01-02 00:00:00 |
      | current-value | 01/02/51 | 1951-01-02 00:00:00 |
      | current-text | 520101 | 1952-01-01 00:00:00 |
      | legacy-text | 01/02/51 | 1951-01-02 00:00:00 |
      | legacy-text | 520101 | 5201-01-01 00:00:00 |

  Scenario Outline: Local daylight-saving rules apply to <text>
    Given date-parsing profile "current-value"
    And the parsing setting "zone" is "America/New_York"
    When I interpret the complete text "<text>" as a date
    Then parsing succeeds with local date-time "<result>" in "America/New_York"

    Examples:
      | text | result |
      | 2040-03-11 01:59:59 | 2040-03-11 01:59:59 |
      | 2040-03-11 03:00:00 | 2040-03-11 03:00:00 |
      | 2040-11-04 01:30:00 | 2040-11-04 01:30:00 |
      | 2040-11-04 01:30:00 EDT | 2040-11-04 01:30:00 |
      | 2040-11-04 01:30:00-05:00 | 2040-11-04 01:30:00 |
      | 2040-07-01 12:00:00-05:00 | 2040-07-01 13:00:00 |

  Scenario Outline: A skipped local time is rejected for <text>
    Given date-parsing profile "current-value"
    And the parsing setting "zone" is "America/New_York"
    When I interpret the complete text "<text>" as a date
    Then parsing rejects the text with error "<error>"

    Examples:
      | text | error |
      | 2040-03-11 02:00:00 | parse/invalid-in-zone |
      | 2040-03-11 02:30:00 | parse/invalid-in-zone |
      | 2040-03-11 02:30:00 EDT | parse/unknown-zone |

  Scenario Outline: An explicit zone suffix converts <text> to local time
    Given date-parsing profile "current-text"
    When I interpret the complete text "<text>" as a date
    Then parsing succeeds with local date-time "<result>" in "Etc/UTC"

    Examples:
      | text | result |
      | 2040-02-29 16:05:09 America/New_York | 2040-02-29 21:05:09 |
      | 2040-02-29 16:05:09 Europe/Paris | 2040-02-29 15:05:09 |
      | 2040-02-29 16:05:09 +05:30 | 2040-02-29 10:35:09 |
      | 2040-02-29 16:05:09Z | 2040-02-29 16:05:09 |
      | 2040-02-29T16:05:09+0100 | 2040-02-29 15:05:09 |
      | 2040-02-29 16:05:09 EST5EDT | 2040-02-29 21:05:09 |
      | Wed Feb 29 16:05:09 EST 2040 | 2040-02-29 21:05:09 |

  Scenario Outline: The option <option> turns off the route that reads <text>
    Given date-parsing profile "<profile>"
    When I interpret the complete text "<text>" as a date with option "<option>"
    Then parsing rejects the text and returns no date value

    Examples:
      | profile | option | text |
      | current-value | noiso8601 | 2040-W09-3 |
      | current-text | nocommon | March 1 2040 |
      | current-value | nocommon | 02/29/2040 |
      | current-value | noother | last day of February 2040 |
      | current-value | noother | tomorrow |
      | current-value | nospecial | now |
      | current-text | nospecial | epoch 0 |
      | current-value | nodelta | 2 days ago |
      | current-value | nodelta | in 3 weeks |
      | current-value | nodow | Wednesday |
      | current-value | nodow | Wed Feb 29 2040 |
      | current-value | noholidays | Christmas |

  @observed-compatibility
  Scenario Outline: Other routes still read <text> with the option <option>
    Given date-parsing profile "current-value"
    When I interpret the complete text "<text>" as a date with option "<option>"
    Then parsing succeeds with local date-time "<result>" in "Etc/UTC"

    Examples:
      | option | text | result |
      | noiso8601 | 2040-02-29 | 2040-02-29 00:00:00 |
      | noiso8601 | 20400229 | 2040-10-21 13:04:19 |
      | nospecial | today | 2040-02-28 00:00:00 |

  Scenario Outline: A configured holiday name is read as <text>
    Given date-parsing profile "<profile>"
    And the configured holidays are "12/25 = Christmas; Feb 29 = Founders Day"
    When I interpret the complete text "<text>" as a date
    Then parsing succeeds with local date-time "<result>" in "Etc/UTC"

    Examples:
      | profile | text | result |
      | current-value | Christmas | 2040-12-25 00:00:00 |
      | current-text | Christmas 2041 | 2041-12-25 00:00:00 |
      | current-value | Founders Day | 2040-02-29 00:00:00 |
      | current-value | Founders Day 2040 | 2040-02-29 00:00:00 |

  Scenario: An unconfigured holiday name is rejected
    Given date-parsing profile "current-value"
    And the configured holidays are "12/25 = Christmas"
    When I interpret the complete text "Nope Day" as a date
    Then parsing rejects the text with error "parse/unrecognized"

  Scenario Outline: The current clock fills the omitted time of <text> when so configured
    Given date-parsing profile "current-value"
    And the parsing setting "default_time" is "curr"
    When I interpret the complete text "<text>" as a date
    Then parsing succeeds with local date-time "<result>" in "Etc/UTC"

    Examples:
      | text | result |
      | 2040-02-29 | 2040-02-29 00:00:00 |
      | 16:05 | 2040-02-28 16:05:00 |
      | March 1 2040 | 2040-03-01 10:20:30 |
      | Wednesday | 2040-02-29 10:20:30 |
      | tomorrow | 2040-02-29 10:20:30 |
      | last day of February 2040 | 2040-02-29 10:20:30 |

  Scenario Outline: A period separates time fields when so configured, reading <text>
    Given date-parsing profile "current-value"
    And the parsing setting "period_time_separator" is "1"
    When I interpret the complete text "<text>" as a date
    Then parsing succeeds with local date-time "<result>" in "Etc/UTC"

    Examples:
      | text | result |
      | 16.05.09 | 2040-02-28 16:05:09 |
      | 2040-02-29 16.05.09 | 2040-02-29 16:05:09 |
      | Feb 29 2040 4.05 PM | 2040-02-29 16:05:00 |

  Scenario: Without that setting a dotted triple is read as an impossible date
    Given date-parsing profile "current-value"
    When I interpret the complete text "16.05.09" as a date
    Then parsing rejects the text with error "parse/invalid-date"

  Scenario Outline: Composed and relative text <text> is read
    Given date-parsing profile "current-value"
    When I interpret the complete text "<text>" as a date
    Then parsing succeeds with local date-time "<result>" in "Etc/UTC"

    Examples:
      | text | result |
      | now America/New_York | 2040-02-28 10:20:30 |
      | today EST | 2040-02-28 05:00:00 |
      | epoch 0 EST | 1970-01-01 00:00:00 |
      | 29/Feb/2040:16:05:09 +0000 | 2040-02-29 16:05:09 |
      | 29/Feb/2040:16:05:09 -0500 | 2040-02-29 21:05:09 |
      | next year | 2041-02-28 00:00:00 |
      | last year | 2039-02-28 00:00:00 |
      | next month | 2040-03-28 00:00:00 |
      | last week | 2040-02-21 00:00:00 |
      | last Friday in 2040 | 2040-12-28 00:00:00 |
      | last Sunday in October | 2040-10-28 00:00:00 |
      | 2nd Sunday in March 2040 | 2040-03-11 00:00:00 |
      | Sunday, 4th March 2040 | 2040-03-04 00:00:00 |
      | Sunday week | 2040-03-11 00:00:00 |
      | Friday week | 2040-03-09 00:00:00 |
      | 15th | 2040-02-15 00:00:00 |
      | Sunday 15th | 2040-04-08 00:00:00 |
      | tomorrow week | 2040-03-07 00:00:00 |
      | today week | 2040-03-06 00:00:00 |
      | Friday in 3 weeks | 2040-03-23 10:20:30 |
      | in 3 weeks Friday | 2040-03-23 10:20:30 |
      | 2040-W09-7 | 2040-03-04 00:00:00 |
      | 2039-W52-7 | 2040-01-01 00:00:00 |
      | 2040-W09 | 2040-02-27 00:00:00 |
      | -0W093 | 2040-02-29 00:00:00 |
      | in 2 days EST | 2040-03-01 15:20:30 |
      | in 2 weeks at 12:00 EST | 2040-03-13 17:00:00 |
      | 29 February 2040 at 4pm EST | 2040-02-29 21:00:00 |
      | 1st March | 2040-03-01 00:00:00 |
      | 2040 1st Dec | 2040-12-01 00:00:00 |
      | in 1 business day | 2040-02-29 10:20:30 |
      | 2 business days ago | 2040-02-24 10:20:30 |
      | 16:05 tomorrow | 2040-02-29 16:05:00 |
      | noon Friday | 2040-03-02 12:00:00 |
      | Friday at 4pm | 2040-03-02 16:00:00 |
      | February 29th, 2040 | 2040-02-29 00:00:00 |
      | 2040-02-29 16.05 | 2040-02-29 16:03:00 |

  Scenario Outline: Composed text <text> is rejected
    Given date-parsing profile "current-value"
    When I interpret the complete text "<text>" as a date
    Then parsing rejects the text with error "<error>"

    Examples:
      | text | error |
      | a week from tomorrow | parse/unrecognized |
      | Friday in 2 days | parse/weekday-not-allowed |
      | 3 days ago EDT | parse/unknown-zone |
      | March 2040 1st | parse/unrecognized |
      | next business day | parse/unrecognized |
      | Christmas at noon | parse/unrecognized |
      | week 10 2040 | parse/invalid-date |
      | 16h05 | parse/unrecognized |
