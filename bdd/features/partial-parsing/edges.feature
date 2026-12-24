@partial-parsing @edges
Feature: Boundaries, rejections and recovery of date-only and time-only parsing

  Background:
    Given the local time zone is "Etc/UTC"
    And the fixed reference date-time is "2040-02-28 10:20:30 Etc/UTC"
    And numeric dates use month/day/year order
    And omitted clock fields default to midnight

  Scenario Outline: Date-only parsing accepts <text> and keeps the clock
    Given the date-time receiver is "2039-12-31 07:08:09 Etc/UTC"
    When I request date-only parsing of "<text>" with no parser gates
    Then the numeric status is 0
    And the receiver is local date-time "<result> 07:08:09 Etc/UTC"

    Examples:
      | text | result |
      | 20400229 | 2040-02-29 |
      | 400229 | 2040-02-29 |
      | 02/29/40 | 2040-02-29 |
      | 2000-02-29 | 2000-02-29 |
      | --0229 | 2040-02-29 |
      | -060 | 2040-02-29 |
      | 2040-W09-3 | 2040-02-29 |
      | 2040-366 | 2040-12-31 |
      | Feb 29 | 2040-02-29 |
      | 29 Feb | 2040-02-29 |
      | 02/29 | 2040-02-29 |
      | 2040 | 2040-01-01 |
      | Friday | 2040-03-02 |
      | next Friday | 2040-03-02 |
      | today | 2040-02-28 |
      | yesterday | 2040-02-27 |
      | last day of February 2040 | 2040-02-29 |
      | 1st Sunday of March 2040 | 2040-03-04 |
      | 01/02/50 | 2050-01-02 |
      | 01/02/51 | 1951-01-02 |

  Scenario Outline: Date-only parsing rejects <text> and a later request recovers
    Given the date-time receiver is "2039-12-31 07:08:09 Etc/UTC"
    When I request date-only parsing of "<text>" with no parser gates
    Then the numeric status is 1
    And the error text is "<error>"
    And reading the receiver as date-time text returns empty text while that error is present
    When I request date-only parsing of "2040-02-29" with no parser gates
    Then the numeric status is 0
    And the error text is empty

    Examples:
      | text | error |
      | 2039-02-29 | date-only/invalid-date |
      | 2100-02-29 | date-only/invalid-date |
      | 2039-366 | date-only/invalid-date |
      | 2040-00-10 | date-only/invalid-date |
      | 2040-13-01 | date-only/invalid-date |
      | W093 | date-only/unrecognized |
      | x | date-only/unrecognized |
      | 2040-02-29 16:05 | date-only/unrecognized |
      | now | date-only/unrecognized |
      | epoch 0 | date-only/unrecognized |
      | 0 | date-only/empty |
      | [empty text] | date-only/empty |

  Scenario: Date-only parsing treats an absent text as empty
    Given the date-time receiver is "2039-12-31 07:08:09 Etc/UTC"
    When I request date-only parsing of an absent text
    Then the numeric status is 1
    And the error text is "date-only/empty"

  Scenario Outline: Time-only parsing accepts <text>
    Given the date-time receiver is "2039-12-31 07:08:09 Etc/UTC"
    When I request time-only parsing of "<text>" with no parser gates
    Then the numeric status is 0
    And the receiver is local date-time "<result> Etc/UTC"

    Examples:
      | text | result |
      | 00:00:00 | 2039-12-31 00:00:00 |
      | 23:59:59 | 2039-12-31 23:59:59 |
      | 0:00 | 2039-12-31 00:00:00 |
      | 07 | 2039-12-31 07:00:00 |
      | 12:00 AM | 2039-12-31 00:00:00 |
      | 12:00 PM | 2039-12-31 12:00:00 |
      | midnight | 2039-12-31 00:00:00 |
      | noon | 2039-12-31 12:00:00 |
      | at noon | 2039-12-31 12:00:00 |
      | 4 pm | 2039-12-31 16:00:00 |
      | 4pm | 2039-12-31 16:00:00 |
      | 4 p.m. | 2039-12-31 16:00:00 |
      | 16:05:09 +05:30 | 2039-12-31 10:35:09 |
      | 16:05:09Z | 2039-12-31 16:05:09 |
      | 16:05:09 Europe/Paris | 2039-12-31 15:05:09 |

  Scenario Outline: Time-only parsing rejects <text> and a later request recovers
    Given the date-time receiver is "2039-12-31 07:08:09 Etc/UTC"
    When I request time-only parsing of "<text>" with no parser gates
    Then the numeric status is 1
    And the error text is "<error>"
    When I request time-only parsing of "16:05" with no parser gates
    Then the numeric status is 0
    And the error text is empty

    Examples:
      | text | error |
      | 24:00:01 | time-only/unrecognized |
      | 25:00:00 | time-only/unrecognized |
      | 23:60:00 | time-only/unrecognized |
      | 23:59:60 | time-only/unrecognized |
      | 13:00 PM | time-only/unrecognized |
      | 0 PM | time-only/unrecognized |
      | T16:05 | time-only/unrecognized |
      | 16h05 | time-only/unrecognized |
      | 7 | time-only/unrecognized |
      | 2040-02-29 16:05:09 | time-only/unrecognized |
      | 16:05:09 Nowhere/City | time-only/unrecognized |
      | 16:05:09 XYZ | time-only/unrecognized |
      | 0 | time-only/empty |
      | [empty text] | time-only/empty |

  Scenario: Time-only parsing treats an absent text as empty
    Given the date-time receiver is "2039-12-31 07:08:09 Etc/UTC"
    When I request time-only parsing of an absent text
    Then the numeric status is 1
    And the error text is "time-only/empty"

  Scenario Outline: Date-only parsing follows the <setting> setting for <text>
    Given the parsing setting "<setting>" is "<value>"
    And the date-time receiver is "2039-12-31 07:08:09 Etc/UTC"
    When I request date-only parsing of "<text>" with no parser gates
    Then the numeric status is 0
    And the receiver is local date-time "<result> 07:08:09 Etc/UTC"

    Examples:
      | setting | value | text | result |
      | date_order | day-month | 29/02/2040 | 2040-02-29 |
      | date_order | day-month | 01/02/2040 | 2040-02-01 |
      | date_order | day-month | 01/02/03 | 2003-02-01 |
      | two_digit_year | c19 | 01/02/40 | 1940-01-02 |

  Scenario: An unset receiver gets midnight from date-only parsing even with a current default time
    Given the parsing setting "default_time" is "curr"
    And the date-time receiver is unset
    When I request date-only parsing of "2040-02-29" with no parser gates
    Then the numeric status is 0
    And the receiver is local date-time "2040-02-29 00:00:00 Etc/UTC"

  Scenario Outline: Date-only parsing reads <language> words
    Given the parsing setting "language" is "<language>"
    And the parsing setting "encoding" is "utf-8"
    And the date-time receiver is "2039-12-31 07:08:09 Etc/UTC"
    When I request date-only parsing of "<text>" with no parser gates
    Then the numeric status is 0
    And the receiver is local date-time "<result> 07:08:09 Etc/UTC"

    Examples:
      | language | text | result |
      | French | 1 mars 2040 | 2040-03-01 |
      | French | demain | 2040-02-29 |
      | German | 1. März 2040 | 2040-03-01 |

  Scenario Outline: Time-only parsing reads <language> words
    Given the parsing setting "language" is "<language>"
    And the parsing setting "encoding" is "utf-8"
    And the date-time receiver is "2039-12-31 07:08:09 Etc/UTC"
    When I request time-only parsing of "<text>" with no parser gates
    Then the numeric status is 0
    And the receiver is local date-time "2039-12-31 <result> Etc/UTC"

    Examples:
      | language | text | result |
      | French | midi | 12:00:00 |
      | French | 16h30 | 16:30:00 |
      | German | mittag | 12:00:00 |
      | Swedish | kl 16:30 | 16:30:00 |
      | Dutch | 16u30 | 16:30:00 |
