@rendering @portable @edge
Feature: Render day, month, half-day and ordinal names in other languages

  Encoding is UTF-8; everything else follows the English profile.

  Scenario: Names in French
    Given the object rendering profile
    And the rendering setting "language" is "French"
    And the rendering setting "encoding" is "utf-8"
    And the date to render is "2040-08-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%a" | "dim" |
      | "%A" | "dimanche" |
      | "%v" | "d" |
      | "%b" | "août" |
      | "%h" | "août" |
      | "%B" | "août" |
      | "%p" | "du soir" |
      | "%E" | "5e" |
      | "%<A=1>" | "lundi" |
      | "%<a=2>" | "mar" |
      | "%<v=3>" | "me" |
      | "%<B=2>" | "février" |
      | "%<b=3>" | "mar" |
      | "%<p=2>" | "du soir" |
      | "%<E=1>" | "1er" |

  Scenario: Names in German
    Given the object rendering profile
    And the rendering setting "language" is "German"
    And the rendering setting "encoding" is "utf-8"
    And the date to render is "2040-08-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%a" | "So" |
      | "%A" | "Sonntag" |
      | "%v" | "So" |
      | "%b" | "Aug" |
      | "%h" | "Aug" |
      | "%B" | "August" |
      | "%p" | "EM" |
      | "%E" | "5." |
      | "%<A=1>" | "Montag" |
      | "%<a=2>" | "Di" |
      | "%<v=3>" | "Mi" |
      | "%<B=2>" | "Februar" |
      | "%<b=3>" | "Mär" |
      | "%<p=2>" | "EM" |
      | "%<E=1>" | "1." |

  Scenario: Names in Spanish
    Given the object rendering profile
    And the rendering setting "language" is "Spanish"
    And the rendering setting "encoding" is "utf-8"
    And the date to render is "2040-08-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%a" | "Dom" |
      | "%A" | "Domingo" |
      | "%v" | "D" |
      | "%b" | "Ago" |
      | "%h" | "Ago" |
      | "%B" | "Agosto" |
      | "%p" | "PM" |
      | "%E" | "5o" |
      | "%<A=1>" | "Lunes" |
      | "%<a=2>" | "Mar" |
      | "%<v=3>" | "Mi" |
      | "%<B=2>" | "Febrero" |
      | "%<b=3>" | "Mar" |
      | "%<p=2>" | "PM" |
      | "%<E=1>" | "1o" |

  Scenario: Names in Italian
    Given the object rendering profile
    And the rendering setting "language" is "Italian"
    And the rendering setting "encoding" is "utf-8"
    And the date to render is "2040-08-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%a" | "Dom" |
      | "%A" | "Domenica" |
      | "%v" | "D" |
      | "%b" | "Ago" |
      | "%h" | "Ago" |
      | "%B" | "Agosto" |
      | "%p" | "PM" |
      | "%E" | "5o" |
      | "%<A=1>" | "Lunedì" |
      | "%<a=2>" | "Mar" |
      | "%<v=3>" | "Me" |
      | "%<B=2>" | "Febbraio" |
      | "%<b=3>" | "Mar" |
      | "%<p=2>" | "PM" |
      | "%<E=1>" | "1o" |

  Scenario: Names in Dutch
    Given the object rendering profile
    And the rendering setting "language" is "Dutch"
    And the rendering setting "encoding" is "utf-8"
    And the date to render is "2040-08-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%a" | "zon" |
      | "%A" | "zondag" |
      | "%v" | "Zo" |
      | "%b" | "aug" |
      | "%h" | "aug" |
      | "%B" | "augustus" |
      | "%p" | "pm" |
      | "%E" | "5de" |
      | "%<A=1>" | "maandag" |
      | "%<a=2>" | "di" |
      | "%<v=3>" | "W" |
      | "%<B=2>" | "februari" |
      | "%<b=3>" | "maa" |
      | "%<p=2>" | "pm" |
      | "%<E=1>" | "1ste" |

  Scenario: Names in Polish
    Given the object rendering profile
    And the rendering setting "language" is "Polish"
    And the rendering setting "encoding" is "utf-8"
    And the date to render is "2040-08-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%a" | "ni" |
      | "%A" | "niedziela" |
      | "%v" | "n" |
      | "%b" | "sie" |
      | "%h" | "sie" |
      | "%B" | "sierpnia" |
      | "%p" | "PM" |
      | "%E" | "5." |
      | "%<A=1>" | "poniedziałek" |
      | "%<a=2>" | "wt" |
      | "%<v=3>" | "ś." |
      | "%<B=2>" | "luty" |
      | "%<b=3>" | "mar" |
      | "%<p=2>" | "PM" |
      | "%<E=1>" | "1." |

  Scenario: Names in Russian
    Given the object rendering profile
    And the rendering setting "language" is "Russian"
    And the rendering setting "encoding" is "utf-8"
    And the date to render is "2040-08-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%a" | "вск" |
      | "%A" | "воскресенье" |
      | "%v" | "вс" |
      | "%b" | "авг" |
      | "%h" | "авг" |
      | "%B" | "августа" |
      | "%p" | "ПП" |
      | "%E" | "5" |
      | "%<A=1>" | "понедельник" |
      | "%<a=2>" | "втр" |
      | "%<v=3>" | "ср" |
      | "%<B=2>" | "февраля" |
      | "%<b=3>" | "мрт" |
      | "%<p=2>" | "ПП" |
      | "%<E=1>" | "1" |

  Scenario: Names in Portuguese
    Given the object rendering profile
    And the rendering setting "language" is "Portuguese"
    And the rendering setting "encoding" is "utf-8"
    And the date to render is "2040-08-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%a" | "dom" |
      | "%A" | "domingo" |
      | "%v" | "D" |
      | "%b" | "Ago" |
      | "%h" | "Ago" |
      | "%B" | "Agosto" |
      | "%p" | "PM" |
      | "%E" | "5º" |
      | "%<A=1>" | "segunda" |
      | "%<a=2>" | "ter" |
      | "%<v=3>" | "Qa" |
      | "%<B=2>" | "Fevereiro" |
      | "%<b=3>" | "Mar" |
      | "%<p=2>" | "PM" |
      | "%<E=1>" | "1º" |

  Scenario: Names in Swedish
    Given the object rendering profile
    And the rendering setting "language" is "Swedish"
    And the rendering setting "encoding" is "utf-8"
    And the date to render is "2040-08-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%a" | "Sön" |
      | "%A" | "Söndag" |
      | "%v" | "S" |
      | "%b" | "Aug" |
      | "%h" | "Aug" |
      | "%B" | "Augusti" |
      | "%p" | "EM" |
      | "%E" | "5:e" |
      | "%<A=1>" | "Måndag" |
      | "%<a=2>" | "Tis" |
      | "%<v=3>" | "O" |
      | "%<B=2>" | "Februari" |
      | "%<b=3>" | "Mar" |
      | "%<p=2>" | "EM" |
      | "%<E=1>" | "1:a" |

  Scenario: Names in Norwegian
    Given the object rendering profile
    And the rendering setting "language" is "Norwegian"
    And the rendering setting "encoding" is "utf-8"
    And the date to render is "2040-08-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%a" | "søn" |
      | "%A" | "søndag" |
      | "%v" | "s" |
      | "%b" | "aug" |
      | "%h" | "aug" |
      | "%B" | "august" |
      | "%p" | "EM" |
      | "%E" | "femte" |
      | "%<A=1>" | "mandag" |
      | "%<a=2>" | "tir" |
      | "%<v=3>" | "o" |
      | "%<B=2>" | "februar" |
      | "%<b=3>" | "mar" |
      | "%<p=2>" | "EM" |
      | "%<E=1>" | "første" |

  Scenario: Names in Danish
    Given the object rendering profile
    And the rendering setting "language" is "Danish"
    And the rendering setting "encoding" is "utf-8"
    And the date to render is "2040-08-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%a" | "Søn" |
      | "%A" | "Søndag" |
      | "%v" | "S" |
      | "%b" | "Aug" |
      | "%h" | "Aug" |
      | "%B" | "August" |
      | "%p" | "EM" |
      | "%E" | "5." |
      | "%<A=1>" | "Mandag" |
      | "%<a=2>" | "Tir" |
      | "%<v=3>" | "O" |
      | "%<B=2>" | "Februar" |
      | "%<b=3>" | "Mar" |
      | "%<p=2>" | "EM" |
      | "%<E=1>" | "1." |

  Scenario: Names in Finnish
    Given the object rendering profile
    And the rendering setting "language" is "Finnish"
    And the rendering setting "encoding" is "utf-8"
    And the date to render is "2040-08-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%a" | "su" |
      | "%A" | "sunnuntai" |
      | "%v" | "su" |
      | "%b" | "elo" |
      | "%h" | "elo" |
      | "%B" | "elokuu" |
      | "%p" | "PM" |
      | "%E" | "5." |
      | "%<A=1>" | "maanantai" |
      | "%<a=2>" | "ti" |
      | "%<v=3>" | "ke" |
      | "%<B=2>" | "helmikuu" |
      | "%<b=3>" | "maalis" |
      | "%<p=2>" | "PM" |
      | "%<E=1>" | "1." |

  Scenario: Names in Turkish
    Given the object rendering profile
    And the rendering setting "language" is "Turkish"
    And the rendering setting "encoding" is "utf-8"
    And the date to render is "2040-08-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%a" | "paz" |
      | "%A" | "pazar" |
      | "%v" | "P" |
      | "%b" | "ağu" |
      | "%h" | "ağu" |
      | "%B" | "ağustos" |
      | "%p" | "öğleden sonra" |
      | "%E" | "beş" |
      | "%<A=1>" | "pazartesi" |
      | "%<a=2>" | "sal" |
      | "%<v=3>" | "Ç" |
      | "%<B=2>" | "şubat" |
      | "%<b=3>" | "mar" |
      | "%<p=2>" | "öğleden sonra" |
      | "%<E=1>" | "bir" |

  Scenario: Names in Romanian
    Given the object rendering profile
    And the rendering setting "language" is "Romanian"
    And the rendering setting "encoding" is "utf-8"
    And the date to render is "2040-08-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%a" | "dum" |
      | "%A" | "duminică" |
      | "%v" | "D" |
      | "%b" | "aug" |
      | "%h" | "aug" |
      | "%B" | "august" |
      | "%p" | "PM" |
      | "%E" | "a 5-a" |
      | "%<A=1>" | "luni" |
      | "%<a=2>" | "mar" |
      | "%<v=3>" | "Mi" |
      | "%<B=2>" | "februarie" |
      | "%<b=3>" | "mart" |
      | "%<p=2>" | "PM" |
      | "%<E=1>" | "a 1-a" |

  Scenario: Names in Catalan
    Given the object rendering profile
    And the rendering setting "language" is "Catalan"
    And the rendering setting "encoding" is "utf-8"
    And the date to render is "2040-08-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%a" | "Diu" |
      | "%A" | "Diumenge" |
      | "%v" | "Du" |
      | "%b" | "Ago" |
      | "%h" | "Ago" |
      | "%B" | "Agost" |
      | "%p" | "PM" |
      | "%E" | "5è" |
      | "%<A=1>" | "Dilluns" |
      | "%<a=2>" | "Dmt" |
      | "%<v=3>" | "Dc" |
      | "%<B=2>" | "Febrer" |
      | "%<b=3>" | "Mar" |
      | "%<p=2>" | "PM" |
      | "%<E=1>" | "1er" |

  Scenario: Names in Hungarian
    Given the object rendering profile
    And the rendering setting "language" is "Hungarian"
    And the rendering setting "encoding" is "utf-8"
    And the date to render is "2040-08-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%a" | "Sun" |
      | "%A" | "Sunday" |
      | "%v" | "S" |
      | "%b" | "Aug" |
      | "%h" | "Aug" |
      | "%B" | "August" |
      | "%p" | "PM" |
      | "%E" | "5th" |
      | "%<A=1>" | "Monday" |
      | "%<a=2>" | "Tue" |
      | "%<v=3>" | "W" |
      | "%<B=2>" | "February" |
      | "%<b=3>" | "Mar" |
      | "%<p=2>" | "PM" |
      | "%<E=1>" | "1st" |
