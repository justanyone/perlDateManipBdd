@fixed-offsets @perl-binding @excluded-from-portable-handoff
Feature: Native diagnostics of a rejected offset

  Scenario: Report the observed failure for a seconds offset input in FO-REJECT-SECONDS
    When Perl parses "2040-02-29 12:34:56 +00:06:04" and then reads the value
    Then the parse status is 1
    And the parse error text is "[parse] Unable to determine timezone"
    And the scalar value read is "empty text" and the list value read is "list of 0"
    And the value reads emit 0 warnings

  Scenario Outline: Debugging variables limit the names the parser recognizes
    When Perl parses "<text>" with the variable "<name>" set to "<value>"
    Then the parse outcome is "<outcome>"

    Examples:
      | text                              | name                     | value         | outcome |
      | 2040-02-29 12:34:56 Asia/Tokyo    | DATE_MANIP_DEBUG_ZONES   | asia/tokyo    | 2040-02-29 12:34:56 +0900 JST |
      | 2040-02-29 12:34:56 Europe/Paris  | DATE_MANIP_DEBUG_ZONES   | asia/tokyo    | rejected |
      | 2040-02-29 12:34:56 EST           | DATE_MANIP_DEBUG_ABBREVS | est           | 2040-02-29 12:34:56 -0500 EST |
      | 2040-02-29 12:34:56 JST           | DATE_MANIP_DEBUG_ABBREVS | est           | rejected |
