@edge-parsing @perl-only @reference-observed
Feature: Perl argument kinds, contexts and caller-side variables when text is read
  The clock stands at 2041-10-17 09:00:00 UTC with day-first numeric order.

  Scenario Outline: Reading <argument> in <language> gives a value
    When Perl reads <argument> in <language>
    Then the Perl status is 0 and the stored value is "<value>"
    And Perl gives no warning

    Examples:
      | argument | language | value |
      | the number 20411017 | English | 2041101700:00:00 |
      | the number 2041.5 | English | 2041101720:41:30 |
      | an object that reads as 2041-10-17 | English | 2041101700:00:00 |
      | a character string | French | 2041083100:00:00 |
      | a character string with the wide flag | French | 2041083100:00:00 |
      | UTF-8 bytes | French | 2041083100:00:00 |
      | a wide character string | Russian | 2041101700:00:00 |

  Scenario Outline: Reading <argument> in <language> gives no value
    When Perl reads <argument> in <language>
    Then the Perl status is 1 and the stored value is ""
    And Perl gives no warning

    Examples:
      | argument | language |
      | an undefined value | English |
      | the number 0 | English |
      | an array reference | English |
      | UTF-8 bytes with the wide flag | French |

  Scenario: List context gives the fields and one text per pattern
    When Perl reads the text "2041-10-17 05:06:07" and asks in both contexts
    Then the list of fields is [2041, 10, 17, 5, 6, 7]
    And the scalar value is "2041101705:06:07"
    And three patterns give the list ["2041", "10", "17"]
    And no pattern gives a list of 0 items

  @observed-compatibility
  Scenario: Three patterns in scalar context give empty text
    When Perl reads the text "2041-10-17 05:06:07" and asks in both contexts
    Then three patterns in scalar context give ""

  Scenario: A refused text gives an empty list of fields and warnings from writing
    When Perl reads the text "2041-02-30" and asks in both contexts
    Then the list of fields is []
    And the scalar value is ""
    And three patterns give the list [null]
    And every writing call warns "WARNING: [printf] Object must contain a valid date"

  Scenario Outline: Reading "<text>" leaves the variables of the caller alone
    When Perl reads a caller's variable with "<text>"
    Then the variable still holds "<text>"
    And the topic and the last captures of the caller are unchanged

    Examples:
      | text |
      | Oct, 17 2041 |
      | 31 février |
      | 17. Oct 2041 |

  Scenario: Reading plain ASCII text leaves a pending error of the caller alone
    When Perl reads a caller's variable with "Oct, 17 2041"
    Then the pending error of the caller is unchanged

  @suspected-bug
  Scenario: The first text outside ASCII in a process clears a pending error of the caller
    When Perl reads a caller's variable with "31 février"
    Then the pending error of the caller is lost

  Scenario Outline: The message after "<text>" can be read and cleared
    When Perl reads the text "<text>" and asks for the message
    Then the message is "<message>" and is empty after clearing

    Examples:
      | text | message |
      | rubbish | [parse] Invalid date string |
      | 2041-02-30 | [parse] Invalid date |
      | Friday 17 October 2041 | [parse] Day of week invalid |
      | in 99999 years | [parse] Delta too large |
      | 10:00 in 2 hours | [parse] Two times entered or implied |
      | in 2 days on Friday | [parse] Day of week not allowed |
