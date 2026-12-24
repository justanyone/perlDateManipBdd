@parsing @languages
Feature: Interpret date text in every supported language
  Every row uses a fresh context with the reference clock 2040-02-28 10:20:30
  in Etc/UTC, month-day numeric order and midnight as the omitted time.

  Scenario Outline: Accept native date words for <language> in <profile>
    Given date-parsing profile "<profile>"
    And the parsing setting "language" is "<language>"
    And the parsing setting "encoding" is "utf-8"
    When I interpret the complete text "<text>" as a date
    Then parsing succeeds with local date-time "<result>" in "Etc/UTC"

    Examples:
      | language | profile | text | result |
      | Catalan | current-value | 29 Febrer 2040 | 2040-02-29 00:00:00 |
      | Catalan | current-value | Dimecres 29 Febrer 2040 | 2040-02-29 00:00:00 |
      | Catalan | current-value | demà | 2040-02-29 00:00:00 |
      | Catalan | current-text | 29 Febrer 2040 | 2040-02-29 00:00:00 |
      | Catalan | current-text | Dimecres 29 Febrer 2040 | 2040-02-29 00:00:00 |
      | Catalan | current-text | demà | 2040-02-29 00:00:00 |
      | Danish | current-value | 29 Februar 2040 | 2040-02-29 00:00:00 |
      | Danish | current-value | Onsdag 29 Februar 2040 | 2040-02-29 00:00:00 |
      | Danish | current-value | imorgen | 2040-02-29 00:00:00 |
      | Danish | current-text | 29 Februar 2040 | 2040-02-29 00:00:00 |
      | Danish | current-text | Onsdag 29 Februar 2040 | 2040-02-29 00:00:00 |
      | Danish | current-text | imorgen | 2040-02-29 00:00:00 |
      | Danish | legacy-text | 29 Februar 2040 | 2040-02-29 00:00:00 |
      | Danish | legacy-text | Onsdag 29 Februar 2040 | 2040-02-29 00:00:00 |
      | Danish | legacy-text | imorgen | 2040-02-29 10:20:30 |
      | Dutch | current-value | 29 februari 2040 | 2040-02-29 00:00:00 |
      | Dutch | current-value | woensdag 29 februari 2040 | 2040-02-29 00:00:00 |
      | Dutch | current-value | morgen | 2040-02-29 00:00:00 |
      | Dutch | current-text | 29 februari 2040 | 2040-02-29 00:00:00 |
      | Dutch | current-text | woensdag 29 februari 2040 | 2040-02-29 00:00:00 |
      | Dutch | current-text | morgen | 2040-02-29 00:00:00 |
      | Dutch | legacy-text | 29 februari 2040 | 2040-02-29 00:00:00 |
      | Dutch | legacy-text | woensdag 29 februari 2040 | 2040-02-29 00:00:00 |
      | Dutch | legacy-text | morgen | 2040-02-29 10:20:30 |
      | English | current-value | 29 February 2040 | 2040-02-29 00:00:00 |
      | English | current-value | Wednesday 29 February 2040 | 2040-02-29 00:00:00 |
      | English | current-value | tomorrow | 2040-02-29 00:00:00 |
      | English | current-text | 29 February 2040 | 2040-02-29 00:00:00 |
      | English | current-text | Wednesday 29 February 2040 | 2040-02-29 00:00:00 |
      | English | current-text | tomorrow | 2040-02-29 00:00:00 |
      | English | legacy-text | 29 February 2040 | 2040-02-29 00:00:00 |
      | English | legacy-text | Wednesday 29 February 2040 | 2040-02-29 00:00:00 |
      | English | legacy-text | tomorrow | 2040-02-29 10:20:30 |
      | Finnish | current-value | 29 helmikuuta 2040 | 2040-02-29 00:00:00 |
      | Finnish | current-value | keskiviikko 29 helmikuuta 2040 | 2040-02-29 00:00:00 |
      | Finnish | current-value | huomenna | 2040-02-29 00:00:00 |
      | Finnish | current-text | 29 helmikuuta 2040 | 2040-02-29 00:00:00 |
      | Finnish | current-text | keskiviikko 29 helmikuuta 2040 | 2040-02-29 00:00:00 |
      | Finnish | current-text | huomenna | 2040-02-29 00:00:00 |
      | French | current-value | 29 février 2040 | 2040-02-29 00:00:00 |
      | French | current-value | mercredi 29 février 2040 | 2040-02-29 00:00:00 |
      | French | current-value | demain | 2040-02-29 00:00:00 |
      | French | current-text | 29 février 2040 | 2040-02-29 00:00:00 |
      | French | current-text | mercredi 29 février 2040 | 2040-02-29 00:00:00 |
      | French | current-text | demain | 2040-02-29 00:00:00 |
      | French | legacy-text | 29 février 2040 | 2040-02-29 00:00:00 |
      | French | legacy-text | mercredi 29 février 2040 | 2040-02-29 00:00:00 |
      | French | legacy-text | demain | 2040-02-29 10:20:30 |
      | German | current-value | 29 Februar 2040 | 2040-02-29 00:00:00 |
      | German | current-value | Mittwoch 29 Februar 2040 | 2040-02-29 00:00:00 |
      | German | current-value | morgen | 2040-02-29 00:00:00 |
      | German | current-value | Mi. 29. Feb. 2040 | 2040-02-29 00:00:00 |
      | German | current-text | 29 Februar 2040 | 2040-02-29 00:00:00 |
      | German | current-text | Mittwoch 29 Februar 2040 | 2040-02-29 00:00:00 |
      | German | current-text | morgen | 2040-02-29 00:00:00 |
      | German | current-text | Mi. 29. Feb. 2040 | 2040-02-29 00:00:00 |
      | German | legacy-text | 29 Februar 2040 | 2040-02-29 00:00:00 |
      | German | legacy-text | Mittwoch 29 Februar 2040 | 2040-02-29 00:00:00 |
      | German | legacy-text | morgen | 2040-02-29 10:20:30 |
      | German | legacy-text | Mi. 29. Feb. 2040 | 2040-02-29 00:00:00 |
      | Italian | current-value | 29 Febbraio 2040 | 2040-02-29 00:00:00 |
      | Italian | current-value | Mercoledì 29 Febbraio 2040 | 2040-02-29 00:00:00 |
      | Italian | current-value | domani | 2040-02-29 00:00:00 |
      | Italian | current-text | 29 Febbraio 2040 | 2040-02-29 00:00:00 |
      | Italian | current-text | Mercoledì 29 Febbraio 2040 | 2040-02-29 00:00:00 |
      | Italian | current-text | domani | 2040-02-29 00:00:00 |
      | Italian | legacy-text | 29 Febbraio 2040 | 2040-02-29 00:00:00 |
      | Italian | legacy-text | domani | 2040-02-29 10:20:30 |
      | Norwegian | current-value | 29 februar 2040 | 2040-02-29 00:00:00 |
      | Norwegian | current-value | onsdag 29 februar 2040 | 2040-02-29 00:00:00 |
      | Norwegian | current-value | i morgen | 2040-02-29 00:00:00 |
      | Norwegian | current-value | on. 29. feb. 2040 | 2040-02-29 00:00:00 |
      | Norwegian | current-text | 29 februar 2040 | 2040-02-29 00:00:00 |
      | Norwegian | current-text | onsdag 29 februar 2040 | 2040-02-29 00:00:00 |
      | Norwegian | current-text | i morgen | 2040-02-29 00:00:00 |
      | Norwegian | current-text | on. 29. feb. 2040 | 2040-02-29 00:00:00 |
      | Polish | current-value | 29 lutego 2040 | 2040-02-29 00:00:00 |
      | Polish | current-value | środa 29 lutego 2040 | 2040-02-29 00:00:00 |
      | Polish | current-value | jutro | 2040-02-29 00:00:00 |
      | Polish | current-text | 29 lutego 2040 | 2040-02-29 00:00:00 |
      | Polish | current-text | środa 29 lutego 2040 | 2040-02-29 00:00:00 |
      | Polish | current-text | jutro | 2040-02-29 00:00:00 |
      | Polish | legacy-text | jutro | 2040-03-06 10:20:30 |
      | Portuguese | current-value | 29 Fevereiro 2040 | 2040-02-29 00:00:00 |
      | Portuguese | current-value | quarta 29 Fevereiro 2040 | 2040-02-29 00:00:00 |
      | Portuguese | current-value | amanhã | 2040-02-29 00:00:00 |
      | Portuguese | current-text | 29 Fevereiro 2040 | 2040-02-29 00:00:00 |
      | Portuguese | current-text | quarta 29 Fevereiro 2040 | 2040-02-29 00:00:00 |
      | Portuguese | current-text | amanhã | 2040-02-29 00:00:00 |
      | Portuguese | legacy-text | 29 Fevereiro 2040 | 2040-02-29 00:00:00 |
      | Portuguese | legacy-text | quarta 29 Fevereiro 2040 | 2040-02-29 00:00:00 |
      | Portuguese | legacy-text | amanhã | 2040-02-29 10:20:30 |
      | Romanian | current-value | 29 februarie 2040 | 2040-02-29 00:00:00 |
      | Romanian | current-value | miercuri 29 februarie 2040 | 2040-02-29 00:00:00 |
      | Romanian | current-value | mîine | 2040-02-29 00:00:00 |
      | Romanian | current-text | 29 februarie 2040 | 2040-02-29 00:00:00 |
      | Romanian | current-text | miercuri 29 februarie 2040 | 2040-02-29 00:00:00 |
      | Romanian | current-text | mîine | 2040-02-29 00:00:00 |
      | Romanian | legacy-text | 29 februarie 2040 | 2040-02-29 00:00:00 |
      | Romanian | legacy-text | miercuri 29 februarie 2040 | 2040-02-29 00:00:00 |
      | Romanian | legacy-text | mîine | 2040-02-29 10:20:30 |
      | Russian | current-value | 29 февраля 2040 | 2040-02-29 00:00:00 |
      | Russian | current-value | среда 29 февраля 2040 | 2040-02-29 00:00:00 |
      | Russian | current-value | завтра | 2040-02-29 00:00:00 |
      | Russian | current-value | (среда) 29 февраля 2040 г. | 2040-02-29 00:00:00 |
      | Russian | current-text | 29 февраля 2040 | 2040-02-29 00:00:00 |
      | Russian | current-text | среда 29 февраля 2040 | 2040-02-29 00:00:00 |
      | Russian | current-text | завтра | 2040-02-29 00:00:00 |
      | Russian | current-text | (среда) 29 февраля 2040 г. | 2040-02-29 00:00:00 |
      | Spanish | current-value | 29 Febrero 2040 | 2040-02-29 00:00:00 |
      | Spanish | current-value | Miércoles 29 Febrero 2040 | 2040-02-29 00:00:00 |
      | Spanish | current-value | mañana | 2040-02-29 00:00:00 |
      | Spanish | current-text | 29 Febrero 2040 | 2040-02-29 00:00:00 |
      | Spanish | current-text | Miércoles 29 Febrero 2040 | 2040-02-29 00:00:00 |
      | Spanish | current-text | mañana | 2040-02-29 00:00:00 |
      | Spanish | legacy-text | 29 Febrero 2040 | 2040-02-29 00:00:00 |
      | Swedish | current-value | 29 Februari 2040 | 2040-02-29 00:00:00 |
      | Swedish | current-value | Onsdag 29 Februari 2040 | 2040-02-29 00:00:00 |
      | Swedish | current-value | i morgon | 2040-02-29 00:00:00 |
      | Swedish | current-text | 29 Februari 2040 | 2040-02-29 00:00:00 |
      | Swedish | current-text | Onsdag 29 Februari 2040 | 2040-02-29 00:00:00 |
      | Swedish | current-text | i morgon | 2040-02-29 00:00:00 |
      | Swedish | legacy-text | 29 Februari 2040 | 2040-02-29 00:00:00 |
      | Swedish | legacy-text | Onsdag 29 Februari 2040 | 2040-02-29 00:00:00 |
      | Turkish | current-value | 29 şubat 2040 | 2040-02-29 00:00:00 |
      | Turkish | current-value | çarşamba 29 şubat 2040 | 2040-02-29 00:00:00 |
      | Turkish | current-value | yarın | 2040-02-29 00:00:00 |
      | Turkish | current-value | çar. 29. şub. 2040 | 2040-02-29 00:00:00 |
      | Turkish | current-text | 29 şubat 2040 | 2040-02-29 00:00:00 |
      | Turkish | current-text | çarşamba 29 şubat 2040 | 2040-02-29 00:00:00 |
      | Turkish | current-text | yarın | 2040-02-29 00:00:00 |
      | Turkish | current-text | çar. 29. şub. 2040 | 2040-02-29 00:00:00 |

  Scenario Outline: Reject native date words that <profile> does not accept in <language>
    Given date-parsing profile "<profile>"
    And the parsing setting "language" is "<language>"
    And the parsing setting "encoding" is "utf-8"
    When I interpret the complete text "<text>" as a date
    Then parsing rejects the text and returns no date value

    Examples:
      | language | profile | text |
      | Italian | legacy-text | Mercoledì 29 Febbraio 2040 |
      | Polish | legacy-text | 29 lutego 2040 |
      | Polish | legacy-text | środa 29 lutego 2040 |
      | Russian | legacy-text | 29 февраля 2040 |
      | Russian | legacy-text | среда 29 февраля 2040 |
      | Russian | legacy-text | завтра |
      | Russian | legacy-text | (среда) 29 февраля 2040 г. |
      | Spanish | legacy-text | Miércoles 29 Febrero 2040 |
      | Spanish | legacy-text | mañana |
      | Swedish | legacy-text | i morgon |
      | Turkish | legacy-text | 29 şubat 2040 |
      | Turkish | legacy-text | çarşamba 29 şubat 2040 |
      | Turkish | legacy-text | yarın |
      | Turkish | legacy-text | çar. 29. şub. 2040 |

  Scenario Outline: Accept plain-letter date words for <language> with the ASCII encoding
    Given date-parsing profile "current-value"
    And the parsing setting "language" is "<language>"
    When I interpret the complete text "<text>" as a date
    Then parsing succeeds with local date-time "2040-02-29 00:00:00" in "Etc/UTC"

    Examples:
      | language | text |
      | Catalan | 29 Febrer 2040 |
      | Catalan | Dimecres 29 Febrer 2040 |
      | Catalan | dema |
      | Danish | 29 Februar 2040 |
      | Danish | Onsdag 29 Februar 2040 |
      | Danish | imorgen |
      | Dutch | 29 februari 2040 |
      | Dutch | woensdag 29 februari 2040 |
      | Dutch | morgen |
      | English | 29 February 2040 |
      | English | Wednesday 29 February 2040 |
      | English | tomorrow |
      | Finnish | 29 helmikuuta 2040 |
      | Finnish | keskiviikko 29 helmikuuta 2040 |
      | Finnish | huomenna |
      | French | 29 fevrier 2040 |
      | French | mercredi 29 fevrier 2040 |
      | French | demain |
      | German | 29 Februar 2040 |
      | German | Mittwoch 29 Februar 2040 |
      | German | morgen |
      | Italian | 29 Febbraio 2040 |
      | Italian | Mercoledi 29 Febbraio 2040 |
      | Italian | domani |
      | Norwegian | 29 februar 2040 |
      | Norwegian | onsdag 29 februar 2040 |
      | Norwegian | i morgen |
      | Polish | 29 lutego 2040 |
      | Polish | sroda 29 lutego 2040 |
      | Polish | jutro |
      | Portuguese | 29 Fevereiro 2040 |
      | Portuguese | quarta 29 Fevereiro 2040 |
      | Portuguese | amanha |
      | Romanian | 29 februarie 2040 |
      | Romanian | miercuri 29 februarie 2040 |
      | Romanian | miine |
      | Spanish | 29 Febrero 2040 |
      | Spanish | Miercoles 29 Febrero 2040 |
      | Spanish | manana |
      | Swedish | 29 Februari 2040 |
      | Swedish | Onsdag 29 Februari 2040 |
      | Swedish | i morgon |
      | Turkish | 29 subat 2040 |
      | Turkish | carsamba 29 subat 2040 |
      | Turkish | yarin |

  Scenario Outline: Reject a <problem> in <language> then accept a numeric date
    Given date-parsing profile "current-value"
    And the parsing setting "language" is "<language>"
    And the parsing setting "encoding" is "utf-8"
    When I interpret the complete text "<text>" as a date
    Then parsing rejects the text with error "<error>"
    When I interpret the complete text "2040-02-29" as a date
    Then parsing succeeds with local date-time "2040-02-29 00:00:00" in "Etc/UTC"

    Examples:
      | language | problem | text | error |
      | Catalan | wrong weekday | Dimecres 28 Febrer 2040 | parse/wrong-weekday |
      | Catalan | impossible leap day | 29 Febrer 2039 | parse/invalid-date |
      | Catalan | foreign word | tomorrow | parse/unrecognized |
      | Danish | wrong weekday | Onsdag 28 Februar 2040 | parse/wrong-weekday |
      | Danish | impossible leap day | 29 Februar 2039 | parse/invalid-date |
      | Danish | foreign word | tomorrow | parse/unrecognized |
      | Dutch | wrong weekday | woensdag 28 februari 2040 | parse/wrong-weekday |
      | Dutch | impossible leap day | 29 februari 2039 | parse/invalid-date |
      | Dutch | foreign word | tomorrow | parse/unrecognized |
      | English | wrong weekday | Wednesday 28 February 2040 | parse/wrong-weekday |
      | English | impossible leap day | 29 February 2039 | parse/invalid-date |
      | Finnish | wrong weekday | keskiviikko 28 helmikuuta 2040 | parse/wrong-weekday |
      | Finnish | impossible leap day | 29 helmikuuta 2039 | parse/invalid-date |
      | Finnish | foreign word | tomorrow | parse/unrecognized |
      | French | wrong weekday | mercredi 28 février 2040 | parse/wrong-weekday |
      | French | impossible leap day | 29 février 2039 | parse/invalid-date |
      | French | foreign word | tomorrow | parse/unrecognized |
      | German | wrong weekday | Mittwoch 28 Februar 2040 | parse/wrong-weekday |
      | German | impossible leap day | 29 Februar 2039 | parse/invalid-date |
      | German | foreign word | tomorrow | parse/unrecognized |
      | Italian | wrong weekday | Mercoledì 28 Febbraio 2040 | parse/wrong-weekday |
      | Italian | impossible leap day | 29 Febbraio 2039 | parse/invalid-date |
      | Italian | foreign word | tomorrow | parse/unrecognized |
      | Norwegian | wrong weekday | onsdag 28 februar 2040 | parse/wrong-weekday |
      | Norwegian | impossible leap day | 29 februar 2039 | parse/invalid-date |
      | Norwegian | foreign word | tomorrow | parse/unrecognized |
      | Polish | wrong weekday | środa 28 lutego 2040 | parse/wrong-weekday |
      | Polish | impossible leap day | 29 lutego 2039 | parse/invalid-date |
      | Polish | foreign word | tomorrow | parse/unrecognized |
      | Portuguese | wrong weekday | quarta 28 Fevereiro 2040 | parse/wrong-weekday |
      | Portuguese | impossible leap day | 29 Fevereiro 2039 | parse/invalid-date |
      | Portuguese | foreign word | tomorrow | parse/unrecognized |
      | Romanian | wrong weekday | miercuri 28 februarie 2040 | parse/wrong-weekday |
      | Romanian | impossible leap day | 29 februarie 2039 | parse/invalid-date |
      | Romanian | foreign word | tomorrow | parse/unrecognized |
      | Russian | wrong weekday | среда 28 февраля 2040 | parse/wrong-weekday |
      | Russian | impossible leap day | 29 февраля 2039 | parse/invalid-date |
      | Russian | foreign word | tomorrow | parse/unrecognized |
      | Spanish | wrong weekday | Miércoles 28 Febrero 2040 | parse/wrong-weekday |
      | Spanish | impossible leap day | 29 Febrero 2039 | parse/invalid-date |
      | Spanish | foreign word | tomorrow | parse/unrecognized |
      | Swedish | wrong weekday | Onsdag 28 Februari 2040 | parse/wrong-weekday |
      | Swedish | impossible leap day | 29 Februari 2039 | parse/invalid-date |
      | Swedish | foreign word | tomorrow | parse/unrecognized |
      | Turkish | wrong weekday | çarşamba 28 şubat 2040 | parse/wrong-weekday |
      | Turkish | impossible leap day | 29 şubat 2039 | parse/invalid-date |
      | Turkish | foreign word | tomorrow | parse/unrecognized |

  Scenario Outline: The legacy profile cannot be configured for <language>
    When the legacy profile is asked to interpret "2040-02-29" in language "<language>"
    Then the legacy request fails outright

    Examples:
      | language |
      | Catalan |
      | Finnish |
      | Norwegian |
