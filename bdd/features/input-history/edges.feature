@input-history @edges @observed-compatibility
Feature: Remembered source text at the boundaries

  Background:
    Given a fresh English ASCII context with local zone "Etc/UTC"
    And numeric dates use month/day/year order and omitted clocks use midnight
    And the fixed reference date-time is "2040-02-28 10:20:30 Etc/UTC"

  Scenario Outline: A date constructed from rejected text "<text>" keeps no source text
    Given a date constructed with text "<text>" and the fixed context options
    When I use read-source-text
    Then the result is ""
    And the error is "<error>"
    When I subsequently read the date value
    Then the date-value text is ""
    And the error is "<value error>"

    Examples:
      | text | error | value error |
      | nonsense | parse/unrecognized | value/no-value |
      | 2040-02-30 | parse/invalid-date | parse/invalid-date |

  Scenario: A date constructed with empty text keeps no source text
    Given a date constructed with empty text
    When I use read-source-text
    Then the result is ""
    And the error is "parse/empty"

  Scenario Outline: The remembered text is the accepted text "<text>" as given
    Given the parsing setting "language" is "<language>"
    And the parsing setting "encoding" is "utf-8"
    And a newly constructed date without initial text
    When I parse the complete date text with arguments ["<text>"]
    Then the action return is 0
    When I use read-source-text
    Then the result is "<text>"
    When I subsequently read the date value
    Then the date-value text is "2040-02-29 00:00:00"

    Examples:
      | language | text |
      | French | 29 février 2040 |
      | English | tomorrow |

  Scenario Outline: A text rejected for <reason> is not remembered
    Given a newly constructed date without initial text
    When I parse the complete date text with arguments ["<text>"]
    Then the action return is 1
    And the immediate error is "<error>"
    When I use read-source-text
    Then the result is ""

    Examples:
      | reason | text | error |
      | a skipped local time | 2040-03-11 02:30:00 America/New_York | parse/invalid-in-zone |
      | a falsy digit | 0 | parse/empty |

  Scenario: An empty pattern text is not remembered
    Given a newly constructed date without initial text
    When I parse with the supplied pattern and an empty text
    Then the action return is 1
    And the immediate error is "pattern/empty"
    When I use read-source-text
    Then the result is ""

  Scenario Outline: A rejected empty <part> replacement leaves the remembered text
    Given a date parsed from "2040-02-29"
    When I replace the <part> by parsing with arguments [""]
    Then the action return is 1
    And the immediate error is "<error>"
    When I use read-source-text
    Then the result is "2040-02-29"

    Examples:
      | part | error |
      | date | date-only/empty |
      | time | time-only/empty |
