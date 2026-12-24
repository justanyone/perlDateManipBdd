@edge-language @portable @reference-observed
Feature: Changing the language of one context
  A new language brings its own words, and the encodings return to those of the language.
  Cell notation: {U+000A} is that character and {nothing} is empty text.

  Background:
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"

  Scenario: Each language knows only its own words for the days beside today
    When I change the setting "Language" to "German"
    Then the setting is accepted
    When I read the text "morgen"
    Then the result is "2041-10-18 00:00:00"
    When I change the setting "Language" to "Dutch"
    Then the setting is accepted
    When I read the text "morgen"
    Then the result is "2041-10-18 00:00:00"
    When I read the text "gestern"
    Then it is refused
    When I read the text "gisteren"
    Then the result is "2041-10-16 00:00:00"
    When I change the setting "Language" to "Swedish"
    Then the setting is accepted
    When I read the text "i morgon"
    Then the result is "2041-10-18 00:00:00"
    When I change the setting "Language" to "English"
    Then the setting is accepted
    When I read the text "tomorrow"
    Then the result is "2041-10-18 00:00:00"
    When I read the text "morgen"
    Then it is refused

  Scenario: The same three letters name a weekday in Spanish and in French
    When I change the setting "Language" to "Spanish"
    Then the setting is accepted
    When I read the text "mar 15 octubre 2041"
    Then the result is "2041-10-15 00:00:00"
    When I change the setting "Language" to "French"
    Then the setting is accepted
    When I read the text "mar 15 octobre 2041"
    Then the result is "2041-10-15 00:00:00"

  Scenario: A return to the defaults brings English back
    When I change the setting "Language" to "German"
    Then the setting is accepted
    When I change the setting "Defaults" to "1"
    Then the setting is accepted
    When I read the text "tomorrow"
    Then the result is "2041-10-18 00:00:00"
    When I read the text "morgen"
    Then it is refused
    And the setting "Language" holds "english"

  Scenario: Refused text does not disturb the chosen language
    When I change the setting "Language" to "German"
    Then the setting is accepted
    When I read the text "rubbish"
    Then it is refused
    When I read the text "morgen"
    Then the result is "2041-10-18 00:00:00"
    When I read the text "31. Februar 2041"
    Then it is refused
    When I read the text "28. Februar 2041"
    Then the result is "2041-02-28 00:00:00"

  Scenario: A refused language keeps the one in use
    When I change the setting "Language" to "French"
    Then the setting is accepted
    When I change the setting "Language" to "klingon"
    Then the setting is refused
    When I read the text "3 avril 2041"
    Then the result is "2041-04-03 00:00:00"
    When I read the text "3 April 2041"
    Then it is refused

  Scenario: Writing, durations and repetitions follow the language
    When I change the setting "Language" to "French"
    Then the setting is accepted
    When I write "2041-08-15" with the pattern "%B"
    Then the written text is "août"
    When I change the setting "Language" to "German"
    Then the setting is accepted
    When I write "2041-03-15" with the pattern "%B"
    Then the written text is "März"
    When I read the duration "3 jours"
    Then it is refused
    When I read the duration "3 Tage"
    Then the duration is "0:0:0:3:0:0:0" of kind "standard"
    When I list the repetition "jeden Tag" from "2041-10-30" to "2041-10-31"
    Then the dates are "2041-10-30, 2041-10-31"

  Scenario: A new language takes the chosen encoding away
    When I change the setting "Language" to "French"
    Then the setting is accepted
    When I change the setting "Encoding" to "iso-8859-1"
    Then the setting is accepted
    When I read the bytes "33 31 20 61 6F FB 74 20 32 30 34 31"
    Then the result is "2041-08-31 00:00:00"
    When I read the bytes "33 31 20 61 6F C3 BB 74 20 32 30 34 31"
    Then it is refused
    When I change the setting "Language" to "Spanish"
    Then the setting is accepted
    When I read the bytes "6D 61 C3 B1 61 6E 61"
    Then the result is "2041-10-18 00:00:00"
    When I read the bytes "6D 61 F1 61 6E 61"
    Then the result is "2041-10-18 00:00:00"

  @suspected-bug
  Scenario: The encoding setting still shows the old name after a new language
    When I change the setting "Language" to "French"
    Then the setting is accepted
    When I change the setting "Encoding" to "iso-8859-1"
    Then the setting is accepted
    When I change the setting "Language" to "Russian"
    Then the setting is accepted
    When I read the bytes "DA C1 D7 D4 D2 C1"
    Then the result is "2041-10-18 00:00:00"
    And the setting "Encoding" holds "iso-8859-1"

  Scenario: An encoding chosen before the language has no effect
    When I change the setting "Encoding" to "iso-8859-1"
    Then the setting is accepted
    When I change the setting "Language" to "French"
    Then the setting is accepted
    When I read the bytes "33 31 20 61 6F C3 BB 74 20 32 30 34 31"
    Then the result is "2041-08-31 00:00:00"

  Scenario: A refused encoding keeps the old one
    When I change the setting "Language" to "French"
    Then the setting is accepted
    When I change the setting "Encoding" to "iso-8859-1"
    Then the setting is accepted
    When I change the setting "Encoding" to "utf-9"
    Then the setting is refused
    When I read the bytes "33 31 20 61 6F FB 74 20 32 30 34 31"
    Then the result is "2041-08-31 00:00:00"
    When I read the bytes "33 31 20 61 6F C3 BB 74 20 32 30 34 31"
    Then it is refused

  Scenario: Bytes that are broken in one encoding do not spoil the next text
    When I change the setting "Language" to "French"
    Then the setting is accepted
    When I change the setting "Encoding" to "utf-8"
    Then the setting is accepted
    When I read the bytes "33 31 20 61 6F FB 74 20 32 30 34 31"
    Then it is refused
    When I read the bytes "33 31 20 61 6F C3 BB 74 20 32 30 34 31"
    Then the result is "2041-08-31 00:00:00"

  Scenario: Setting the same language again takes the chosen encoding away
    When I change the setting "Language" to "French"
    Then the setting is accepted
    When I change the setting "Encoding" to "iso-8859-1"
    Then the setting is accepted
    When I change the setting "Language" to "French"
    Then the setting is accepted
    When I read the bytes "33 31 20 61 6F C3 BB 74 20 32 30 34 31"
    Then the result is "2041-08-31 00:00:00"
