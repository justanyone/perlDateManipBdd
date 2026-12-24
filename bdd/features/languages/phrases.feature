@portable @languages @reference-observed
Feature: Dates, times, durations and frequencies written in each supported language
  Every language starts from the same fixed moment, 2040-02-28 10:20:30 UTC,
  with day-before-month numeric order. "rejected" records a phrase that the
  reference implementation does not understand.

  Scenario: Catalan dates and relative days
    Given the selected language is "Catalan"
    Then each phrase parses to its date-time:
      | phrase | date-time |
      | 7 març 2040 | 2040-03-07 00:00:00 |
      | 19 maig 2040 | 2040-05-19 00:00:00 |
      | 23 setembre 2040 | 2040-09-23 00:00:00 |
      | 8 set 2040 | 2040-09-08 00:00:00 |
      | ahir | 2040-02-27 00:00:00 |
      | dema | 2040-02-29 00:00:00 |
      | dema passat | 2040-03-01 00:00:00 |
      | abans d'ahir | 2040-02-26 00:00:00 |
      | avui | 2040-02-28 10:20:30 |
      | dilluns passat | 2040-02-27 00:00:00 |
      | proper divendres | 2040-03-02 00:00:00 |
      | 2n dimarts de juny 2040 | 2040-06-12 00:00:00 |
      | darrer diumenge de març 2040 | 2040-03-25 00:00:00 |
      | en 3 dies | rejected |
      | fa 3 dies | 2040-02-25 10:20:30 |
      | fa 2 setmanes | 2040-02-14 10:20:30 |
      | d'aqui a 2 mesos | rejected |

  Scenario: Catalan times of day
    Given the selected language is "Catalan"
    Then each phrase changes the reference time of day to:
      | phrase | date-time |
      | a les 17:45 | 2040-02-28 17:45:00 |
      | migdia | 2040-02-28 12:00:00 |
      | mitjanit | 2040-02-28 00:00:00 |
      | a les 5:15 de la tarda | 2040-02-28 17:15:00 |

  Scenario: Catalan durations
    Given the selected language is "Catalan"
    Then each duration phrase has its value:
      | phrase | value |
      | 3 dies 4 hores | 0:0:0:3:4:0:0 |
      | 2 setmanes | 0:0:2:0:0:0:0 |
      | 1 any 6 mesos | rejected |
      | quatre hores trenta minuts | 0:0:0:0:4:30:0 |
      | 45 segons | 0:0:0:0:0:0:45 |
      | fa 5 dies | 0:0:0:-5:0:0:0 |

  Scenario: Catalan repeating events
    Given the selected language is "Catalan"
    Then each frequency phrase lists in 2040:
      | phrase | count and first dates |
      | cada 3 dies | 122 2040-01-01 2040-01-04 2040-01-07 |
      | cada dimarts | rejected |
      | cada 2n mes | rejected |
      | darrer divendres de cada mes | 12 2040-01-27 2040-02-24 2040-03-30 |
      | cada dia | 366 2040-01-01 2040-01-02 2040-01-03 |

  Scenario: Catalan names in formatted output
    Given the selected language is "Catalan"
    Then formatting "2040-01-02 09:05:00" with each pattern gives:
      | pattern | text |
      | %a | Dll |
      | %A | Dilluns |
      | %v | Dl |
      | %b | Gen |
      | %B | Gener |
      | %p | AM |
      | %E | 2n |
    And formatting "2040-05-09 21:30:00" with each pattern gives:
      | pattern | text |
      | %a | Dmc |
      | %A | Dimecres |
      | %v | Dc |
      | %b | Mai |
      | %B | Maig |
      | %p | PM |
      | %E | 9è |
    And formatting "2040-08-12 00:00:00" with each pattern gives:
      | pattern | text |
      | %a | Diu |
      | %A | Diumenge |
      | %v | Du |
      | %b | Ago |
      | %B | Agost |
      | %p | AM |
      | %E | 12è |
    And formatting "2040-10-18 12:00:00" with each pattern gives:
      | pattern | text |
      | %a | Dij |
      | %A | Dijous |
      | %v | Dj |
      | %b | Oct |
      | %B | Octubre |
      | %p | PM |
      | %E | 18è |

  Scenario: Danish dates and relative days
    Given the selected language is "Danish"
    Then each phrase parses to its date-time:
      | phrase | date-time |
      | 7 marts 2040 | 2040-03-07 00:00:00 |
      | 19 maj 2040 | 2040-05-19 00:00:00 |
      | 23 september 2040 | 2040-09-23 00:00:00 |
      | 8 sep 2040 | 2040-09-08 00:00:00 |
      | igår | 2040-02-27 00:00:00 |
      | imorgen | 2040-02-29 00:00:00 |
      | idag | 2040-02-28 00:00:00 |
      | sidste mandag | 2040-12-24 00:00:00 |
      | næste fredag | 2040-03-02 00:00:00 |
      | anden tirsdag om juni 2040 | 2040-06-12 00:00:00 |
      | forrige søndag om marts 2040 | 2040-03-25 00:00:00 |
      | om 3 dage | 2040-03-02 10:20:30 |
      | 3 dage siden | 2040-02-25 10:20:30 |
      | 2 uger siden | 2040-02-14 10:20:30 |
      | om 2 måneder | 2040-04-28 10:20:30 |

  Scenario: Danish times of day
    Given the selected language is "Danish"
    Then each phrase changes the reference time of day to:
      | phrase | date-time |
      | kl 17.45 | 2040-02-28 17:45:00 |
      | midnat | 2040-02-28 00:00:00 |
      | midt på dagen | 2040-02-28 12:00:00 |
      | klokken 5:15 e.m. | 2040-02-28 17:15:00 |

  Scenario: Danish durations
    Given the selected language is "Danish"
    Then each duration phrase has its value:
      | phrase | value |
      | 3 dage 4 timer | 0:0:0:3:4:0:0 |
      | 2 uger | 0:0:2:0:0:0:0 |
      | 1 år 6 måneder | 1:6:0:0:0:0:0 |
      | fire timer tredive minutter | 0:0:0:0:4:30:0 |
      | 45 sekunder | 0:0:0:0:0:0:45 |
      | 5 dage siden | 0:0:0:-5:0:0:0 |

  Scenario: Danish repeating events
    Given the selected language is "Danish"
    Then each frequency phrase lists in 2040:
      | phrase | count and first dates |
      | hver 3. dag | 122 2040-01-01 2040-01-04 2040-01-07 |
      | hver tirsdag | rejected |
      | hver anden måned | rejected |
      | sidste fredag om hver måned | 12 2040-01-27 2040-02-24 2040-03-30 |
      | hver dag | 366 2040-01-01 2040-01-02 2040-01-03 |

  Scenario: Danish names in formatted output
    Given the selected language is "Danish"
    Then formatting "2040-01-02 09:05:00" with each pattern gives:
      | pattern | text |
      | %a | Man |
      | %A | Mandag |
      | %v | M |
      | %b | Jan |
      | %B | Januar |
      | %p | FM |
      | %E | 2. |
    And formatting "2040-05-09 21:30:00" with each pattern gives:
      | pattern | text |
      | %a | Ons |
      | %A | Onsdag |
      | %v | O |
      | %b | Maj |
      | %B | Maj |
      | %p | EM |
      | %E | 9. |
    And formatting "2040-08-12 00:00:00" with each pattern gives:
      | pattern | text |
      | %a | Søn |
      | %A | Søndag |
      | %v | S |
      | %b | Aug |
      | %B | August |
      | %p | FM |
      | %E | 12. |
    And formatting "2040-10-18 12:00:00" with each pattern gives:
      | pattern | text |
      | %a | Tor |
      | %A | Torsdag |
      | %v | To |
      | %b | Okt |
      | %B | Oktober |
      | %p | EM |
      | %E | 18. |

  Scenario: Dutch dates and relative days
    Given the selected language is "Dutch"
    Then each phrase parses to its date-time:
      | phrase | date-time |
      | 7 maart 2040 | 2040-03-07 00:00:00 |
      | 19 mei 2040 | 2040-05-19 00:00:00 |
      | 23 september 2040 | 2040-09-23 00:00:00 |
      | 8 sep 2040 | 2040-09-08 00:00:00 |
      | gisteren | 2040-02-27 00:00:00 |
      | morgen | 2040-02-29 00:00:00 |
      | overmorgen | 2040-03-01 00:00:00 |
      | eergisteren | 2040-02-26 00:00:00 |
      | vandaag | 2040-02-28 00:00:00 |
      | vorige maandag | 2040-02-27 00:00:00 |
      | volgende vrijdag | 2040-03-02 00:00:00 |
      | tweede dinsdag van juni 2040 | 2040-06-12 00:00:00 |
      | laatste zondag van maart 2040 | 2040-03-25 00:00:00 |
      | over 3 dagen | 2040-03-02 10:20:30 |
      | 3 dagen geleden | 2040-02-25 10:20:30 |
      | 2 weken geleden | 2040-02-14 10:20:30 |
      | over 2 maanden | 2040-04-28 10:20:30 |

  Scenario: Dutch times of day
    Given the selected language is "Dutch"
    Then each phrase changes the reference time of day to:
      | phrase | date-time |
      | om 17:45 | 2040-02-28 17:45:00 |
      | middernacht | 2040-02-28 00:00:00 |
      | noen | 2040-02-28 12:00:00 |
      | om 17 uh 45 | rejected |
      | om 5:15 pm | 2040-02-28 17:15:00 |

  Scenario: Dutch durations
    Given the selected language is "Dutch"
    Then each duration phrase has its value:
      | phrase | value |
      | 3 dagen 4 uren | 0:0:0:3:4:0:0 |
      | 2 weken | 0:0:2:0:0:0:0 |
      | 1 jaar 6 maanden | 1:6:0:0:0:0:0 |
      | vier uur dertig minuten | 0:0:0:0:4:30:0 |
      | 45 seconden | 0:0:0:0:0:0:45 |
      | 5 dagen geleden | 0:0:0:-5:0:0:0 |

  Scenario: Dutch repeating events
    Given the selected language is "Dutch"
    Then each frequency phrase lists in 2040:
      | phrase | count and first dates |
      | elke 3de dag | 122 2040-01-01 2040-01-04 2040-01-07 |
      | elke dinsdag | rejected |
      | elke tweede maand | rejected |
      | laatste vrijdag van elke maand | 12 2040-01-27 2040-02-24 2040-03-30 |
      | elke dag | 366 2040-01-01 2040-01-02 2040-01-03 |

  Scenario: Dutch names in formatted output
    Given the selected language is "Dutch"
    Then formatting "2040-01-02 09:05:00" with each pattern gives:
      | pattern | text |
      | %a | ma |
      | %A | maandag |
      | %v | M |
      | %b | jan |
      | %B | januari |
      | %p | am |
      | %E | 2de |
    And formatting "2040-05-09 21:30:00" with each pattern gives:
      | pattern | text |
      | %a | wo |
      | %A | woensdag |
      | %v | W |
      | %b | mei |
      | %B | mei |
      | %p | pm |
      | %E | 9de |
    And formatting "2040-08-12 00:00:00" with each pattern gives:
      | pattern | text |
      | %a | zon |
      | %A | zondag |
      | %v | Zo |
      | %b | aug |
      | %B | augustus |
      | %p | am |
      | %E | 12de |
    And formatting "2040-10-18 12:00:00" with each pattern gives:
      | pattern | text |
      | %a | do |
      | %A | donderdag |
      | %v | D |
      | %b | oct |
      | %B | oktober |
      | %p | pm |
      | %E | 18de |

  Scenario: English dates and relative days
    Given the selected language is "English"
    Then each phrase parses to its date-time:
      | phrase | date-time |
      | 7 March 2040 | 2040-03-07 00:00:00 |
      | 19 May 2040 | 2040-05-19 00:00:00 |
      | 23 September 2040 | 2040-09-23 00:00:00 |
      | 8 Sept. 2040 | 2040-09-08 00:00:00 |
      | yesterday | 2040-02-27 00:00:00 |
      | tomorrow | 2040-02-29 00:00:00 |
      | overmorrow | 2040-03-01 00:00:00 |
      | ereyesterday | 2040-02-26 00:00:00 |
      | today | 2040-02-28 00:00:00 |
      | last Monday | 2040-02-27 00:00:00 |
      | next Friday | 2040-03-02 00:00:00 |
      | second Tuesday of June 2040 | 2040-06-12 00:00:00 |
      | last Sunday of March 2040 | 2040-03-25 00:00:00 |
      | in 3 days | 2040-03-02 10:20:30 |
      | 3 days ago | 2040-02-25 10:20:30 |
      | 2 weeks ago | 2040-02-14 10:20:30 |
      | 2 months from now | 2040-04-28 10:20:30 |

  Scenario: English times of day
    Given the selected language is "English"
    Then each phrase changes the reference time of day to:
      | phrase | date-time |
      | at 17:45 | 2040-02-28 17:45:00 |
      | midnight | 2040-02-28 00:00:00 |
      | noon | 2040-02-28 12:00:00 |
      | at 5:15 PM | 2040-02-28 17:15:00 |

  Scenario: English durations
    Given the selected language is "English"
    Then each duration phrase has its value:
      | phrase | value |
      | 3 days 4 hours | 0:0:0:3:4:0:0 |
      | 2 weeks | 0:0:2:0:0:0:0 |
      | 1 year 6 months | 1:6:0:0:0:0:0 |
      | four hours thirty minutes | 0:0:0:0:4:30:0 |
      | 45 seconds | 0:0:0:0:0:0:45 |
      | 5 days ago | 0:0:0:-5:0:0:0 |

  Scenario: English repeating events
    Given the selected language is "English"
    Then each frequency phrase lists in 2040:
      | phrase | count and first dates |
      | every 3rd day | 122 2040-01-01 2040-01-04 2040-01-07 |
      | every Tuesday | rejected |
      | every other month | rejected |
      | last Friday of every month | 12 2040-01-27 2040-02-24 2040-03-30 |
      | every day | 366 2040-01-01 2040-01-02 2040-01-03 |

  Scenario: English names in formatted output
    Given the selected language is "English"
    Then formatting "2040-01-02 09:05:00" with each pattern gives:
      | pattern | text |
      | %a | Mon |
      | %A | Monday |
      | %v | M |
      | %b | Jan |
      | %B | January |
      | %p | AM |
      | %E | 2nd |
    And formatting "2040-05-09 21:30:00" with each pattern gives:
      | pattern | text |
      | %a | Wed |
      | %A | Wednesday |
      | %v | W |
      | %b | May |
      | %B | May |
      | %p | PM |
      | %E | 9th |
    And formatting "2040-08-12 00:00:00" with each pattern gives:
      | pattern | text |
      | %a | Sun |
      | %A | Sunday |
      | %v | S |
      | %b | Aug |
      | %B | August |
      | %p | AM |
      | %E | 12th |
    And formatting "2040-10-18 12:00:00" with each pattern gives:
      | pattern | text |
      | %a | Thu |
      | %A | Thursday |
      | %v | Th |
      | %b | Oct |
      | %B | October |
      | %p | PM |
      | %E | 18th |

  Scenario: Finnish dates and relative days
    Given the selected language is "Finnish"
    Then each phrase parses to its date-time:
      | phrase | date-time |
      | 7 maaliskuuta 2040 | 2040-03-07 00:00:00 |
      | 19 toukokuu 2040 | 2040-05-19 00:00:00 |
      | 23 syyskuun 2040 | 2040-09-23 00:00:00 |
      | 8 syys 2040 | 2040-09-08 00:00:00 |
      | yesterdayeilen | 2040-02-27 00:00:00 |
      | eilen | rejected |
      | huomenna | 2040-02-29 00:00:00 |
      | ylihuomenna | 2040-03-01 00:00:00 |
      | toissapäivänä | 2040-02-26 00:00:00 |
      | tänään | 2040-02-28 00:00:00 |
      | viime maanantaina | 2040-02-27 00:00:00 |
      | ensi perjantai | 2040-03-02 00:00:00 |
      | toinen tiistai kesäkuuta 2040 | rejected |
      | viimeinen sunnuntai maaliskuuta 2040 | 2040-03-25 00:00:00 |
      | 3 päivää sitten | 2040-02-25 10:20:30 |
      | 2 viikkoa sitten | 2040-02-14 10:20:30 |
      | 3 päivää myöhemmin | 2040-03-02 10:20:30 |

  Scenario: Finnish times of day
    Given the selected language is "Finnish"
    Then each phrase changes the reference time of day to:
      | phrase | date-time |
      | kello 17.45 | 2040-02-28 17:45:00 |
      | keskiyö | 2040-02-28 00:00:00 |
      | keskipäivä | 2040-02-28 12:00:00 |
      | kello 5:15 illalla | 2040-02-28 17:15:00 |

  Scenario: Finnish durations
    Given the selected language is "Finnish"
    Then each duration phrase has its value:
      | phrase | value |
      | 3 päivää 4 tuntia | 0:0:0:3:4:0:0 |
      | 2 viikkoa | 0:0:2:0:0:0:0 |
      | 1 vuosi 6 kuukautta | 1:6:0:0:0:0:0 |
      | neljä tuntia 30 minuuttia | 0:0:0:0:4:30:0 |
      | 45 sekuntia | 0:0:0:0:0:0:45 |
      | 5 päivää sitten | 0:0:0:-5:0:0:0 |

  Scenario: Finnish repeating events
    Given the selected language is "Finnish"
    Then each frequency phrase lists in 2040:
      | phrase | count and first dates |
      | joka 3. päivä | 122 2040-01-01 2040-01-04 2040-01-07 |
      | joka tiistai | rejected |
      | joka toinen kuukausi | rejected |
      | viimeinen perjantai joka kuukausi | 12 2040-01-27 2040-02-24 2040-03-30 |
      | joka päivä | 366 2040-01-01 2040-01-02 2040-01-03 |

  Scenario: Finnish names in formatted output
    Given the selected language is "Finnish"
    Then formatting "2040-01-02 09:05:00" with each pattern gives:
      | pattern | text |
      | %a | ma |
      | %A | maanantai |
      | %v | ma |
      | %b | tammi |
      | %B | tammikuu |
      | %p | AM |
      | %E | 2. |
    And formatting "2040-05-09 21:30:00" with each pattern gives:
      | pattern | text |
      | %a | ke |
      | %A | keskiviikko |
      | %v | ke |
      | %b | touko |
      | %B | toukokuu |
      | %p | PM |
      | %E | 9. |
    And formatting "2040-08-12 00:00:00" with each pattern gives:
      | pattern | text |
      | %a | su |
      | %A | sunnuntai |
      | %v | su |
      | %b | elo |
      | %B | elokuu |
      | %p | AM |
      | %E | 12. |
    And formatting "2040-10-18 12:00:00" with each pattern gives:
      | pattern | text |
      | %a | to |
      | %A | torstai |
      | %v | to |
      | %b | loka |
      | %B | lokakuu |
      | %p | PM |
      | %E | 18. |

  Scenario: French dates and relative days
    Given the selected language is "French"
    Then each phrase parses to its date-time:
      | phrase | date-time |
      | 7 mars 2040 | 2040-03-07 00:00:00 |
      | 19 mai 2040 | 2040-05-19 00:00:00 |
      | 23 septembre 2040 | 2040-09-23 00:00:00 |
      | 8 sept. 2040 | 2040-09-08 00:00:00 |
      | hier | 2040-02-27 00:00:00 |
      | demain | 2040-02-29 00:00:00 |
      | aujourd'hui | 2040-02-28 00:00:00 |
      | lundi dernier | 2040-12-24 00:00:00 |
      | vendredi prochain | 2040-03-02 00:00:00 |
      | deuxième mardi de juin 2040 | 2040-06-12 00:00:00 |
      | dernier dimanche de mars 2040 | 2040-03-25 00:00:00 |
      | dans 3 jours | 2040-03-02 10:20:30 |
      | il y a 3 jours | 2040-02-25 10:20:30 |
      | il y a 2 semaines | 2040-02-14 10:20:30 |
      | dans 2 mois | 2040-04-28 10:20:30 |

  Scenario: French times of day
    Given the selected language is "French"
    Then each phrase changes the reference time of day to:
      | phrase | date-time |
      | à 17h45 | 2040-02-28 17:45:00 |
      | minuit | 2040-02-28 00:00:00 |
      | midi | 2040-02-28 12:00:00 |
      | à 5:15 du soir | 2040-02-28 17:15:00 |

  Scenario: French durations
    Given the selected language is "French"
    Then each duration phrase has its value:
      | phrase | value |
      | 3 jours 4 heures | 0:0:0:3:4:0:0 |
      | 2 semaines | 0:0:2:0:0:0:0 |
      | 1 an 6 mois | 1:6:0:0:0:0:0 |
      | quatre heures 30 minutes | 0:0:0:0:4:30:0 |
      | 45 secondes | 0:0:0:0:0:0:45 |
      | il y a 5 jours | 0:0:0:-5:0:0:0 |

  Scenario: French repeating events
    Given the selected language is "French"
    Then each frequency phrase lists in 2040:
      | phrase | count and first dates |
      | tous les 3 jours | 122 2040-01-01 2040-01-04 2040-01-07 |
      | chaque mardi | rejected |
      | tous les deux mois | rejected |
      | dernier vendredi de chaque mois | 12 2040-01-27 2040-02-24 2040-03-30 |
      | chaque jour | 366 2040-01-01 2040-01-02 2040-01-03 |

  Scenario: French names in formatted output
    Given the selected language is "French"
    Then formatting "2040-01-02 09:05:00" with each pattern gives:
      | pattern | text |
      | %a | lun |
      | %A | lundi |
      | %v | l |
      | %b | jan |
      | %B | janvier |
      | %p | du matin |
      | %E | 2e |
    And formatting "2040-05-09 21:30:00" with each pattern gives:
      | pattern | text |
      | %a | mer |
      | %A | mercredi |
      | %v | me |
      | %b | mai |
      | %B | mai |
      | %p | du soir |
      | %E | 9e |
    And formatting "2040-08-12 00:00:00" with each pattern gives:
      | pattern | text |
      | %a | dim |
      | %A | dimanche |
      | %v | d |
      | %b | août |
      | %B | août |
      | %p | du matin |
      | %E | 12e |
    And formatting "2040-10-18 12:00:00" with each pattern gives:
      | pattern | text |
      | %a | jeu |
      | %A | jeudi |
      | %v | j |
      | %b | oct |
      | %B | octobre |
      | %p | du soir |
      | %E | 18e |

  Scenario: German dates and relative days
    Given the selected language is "German"
    Then each phrase parses to its date-time:
      | phrase | date-time |
      | 7 März 2040 | 2040-03-07 00:00:00 |
      | 7. Maerz 2040 | 2040-03-07 00:00:00 |
      | 19 Mai 2040 | 2040-05-19 00:00:00 |
      | 23 September 2040 | 2040-09-23 00:00:00 |
      | 8 Sep 2040 | 2040-09-08 00:00:00 |
      | gestern | 2040-02-27 00:00:00 |
      | morgen | 2040-02-29 00:00:00 |
      | übermorgen | 2040-03-01 00:00:00 |
      | heute | 2040-02-28 00:00:00 |
      | letzten Montag | 2040-02-27 00:00:00 |
      | nächsten Freitag | 2040-03-02 00:00:00 |
      | zweite Dienstag im Juni 2040 | 2040-06-12 00:00:00 |
      | letzte Sonntag im März 2040 | 2040-03-25 00:00:00 |
      | in 3 Tagen | 2040-03-02 10:20:30 |
      | vor 3 Tagen | 2040-02-25 10:20:30 |
      | vor 2 Wochen | 2040-02-14 10:20:30 |
      | in 2 Monaten | 2040-04-28 10:20:30 |

  Scenario: German times of day
    Given the selected language is "German"
    Then each phrase changes the reference time of day to:
      | phrase | date-time |
      | um 17:45 | 2040-02-28 17:45:00 |
      | Mitternacht | 2040-02-28 00:00:00 |
      | Mittag | 2040-02-28 12:00:00 |
      | um 5:15 nachm. | 2040-02-28 17:15:00 |

  Scenario: German durations
    Given the selected language is "German"
    Then each duration phrase has its value:
      | phrase | value |
      | 3 Tage 4 Stunden | 0:0:0:3:4:0:0 |
      | 2 Wochen | 0:0:2:0:0:0:0 |
      | 1 Jahr 6 Monate | 1:6:0:0:0:0:0 |
      | vier Stunden 30 Minuten | 0:0:0:0:4:30:0 |
      | 45 Sekunden | 0:0:0:0:0:0:45 |
      | vor 5 Tagen | 0:0:0:-5:0:0:0 |

  Scenario: German repeating events
    Given the selected language is "German"
    Then each frequency phrase lists in 2040:
      | phrase | count and first dates |
      | jeden 3. Tag | 122 2040-01-01 2040-01-04 2040-01-07 |
      | jeden Dienstag | rejected |
      | jeden zweite Monat | rejected |
      | letzte Freitag im jeden Monat | 12 2040-01-27 2040-02-24 2040-03-30 |
      | jeden Tag | 366 2040-01-01 2040-01-02 2040-01-03 |

  Scenario: German names in formatted output
    Given the selected language is "German"
    Then formatting "2040-01-02 09:05:00" with each pattern gives:
      | pattern | text |
      | %a | Mo |
      | %A | Montag |
      | %v | M |
      | %b | Jän |
      | %B | Januar |
      | %p | FM |
      | %E | 2. |
    And formatting "2040-05-09 21:30:00" with each pattern gives:
      | pattern | text |
      | %a | Mi |
      | %A | Mittwoch |
      | %v | Mi |
      | %b | Mai |
      | %B | Mai |
      | %p | EM |
      | %E | 9. |
    And formatting "2040-08-12 00:00:00" with each pattern gives:
      | pattern | text |
      | %a | So |
      | %A | Sonntag |
      | %v | So |
      | %b | Aug |
      | %B | August |
      | %p | FM |
      | %E | 12. |
    And formatting "2040-10-18 12:00:00" with each pattern gives:
      | pattern | text |
      | %a | Do |
      | %A | Donnerstag |
      | %v | Do |
      | %b | Okt |
      | %B | Oktober |
      | %p | EM |
      | %E | 18. |

  Scenario: Italian dates and relative days
    Given the selected language is "Italian"
    Then each phrase parses to its date-time:
      | phrase | date-time |
      | 7 marzo 2040 | 2040-03-07 00:00:00 |
      | 19 maggio 2040 | 2040-05-19 00:00:00 |
      | 23 settembre 2040 | 2040-09-23 00:00:00 |
      | 8 set 2040 | 2040-09-08 00:00:00 |
      | ieri | 2040-02-27 00:00:00 |
      | domani | 2040-02-29 00:00:00 |
      | dopodomani | 2040-03-01 00:00:00 |
      | l'altroieri | 2040-02-26 00:00:00 |
      | oggi | 2040-02-28 00:00:00 |
      | scorso lunedì | 2040-02-27 00:00:00 |
      | prossimo venerdì | 2040-03-02 00:00:00 |
      | secondo martedì di giugno 2040 | 2040-06-12 00:00:00 |
      | ultima domenica di marzo 2040 | 2040-03-25 00:00:00 |
      | fra 3 giorni | 2040-03-02 10:20:30 |
      | 3 giorni fa | 2040-02-25 10:20:30 |
      | 2 settimane fa | 2040-02-14 10:20:30 |
      | 2 mesi dopo | 2040-04-28 10:20:30 |

  Scenario: Italian times of day
    Given the selected language is "Italian"
    Then each phrase changes the reference time of day to:
      | phrase | date-time |
      | alle 17:45 | 2040-02-28 17:45:00 |
      | mezzanotte | 2040-02-28 00:00:00 |
      | mezzogiorno | 2040-02-28 12:00:00 |
      | alle 5:15 PM | 2040-02-28 17:15:00 |

  Scenario: Italian durations
    Given the selected language is "Italian"
    Then each duration phrase has its value:
      | phrase | value |
      | 3 giorni 4 ore | 0:0:0:3:4:0:0 |
      | 2 settimane | 0:0:2:0:0:0:0 |
      | 1 anno 6 mesi | 1:6:0:0:0:0:0 |
      | quattro ore 30 minuti | 0:0:0:0:4:30:0 |
      | 45 secondi | 0:0:0:0:0:0:45 |
      | 5 giorni fa | 0:0:0:-5:0:0:0 |

  Scenario: Italian repeating events
    Given the selected language is "Italian"
    Then each frequency phrase lists in 2040:
      | phrase | count and first dates |
      | ogni 3 giorni | 122 2040-01-01 2040-01-04 2040-01-07 |
      | ogni martedì | rejected |
      | ogni secondo mese | rejected |
      | ultimo venerdì di ogni mese | 12 2040-01-27 2040-02-24 2040-03-30 |
      | ogni giorno | 366 2040-01-01 2040-01-02 2040-01-03 |

  Scenario: Italian names in formatted output
    Given the selected language is "Italian"
    Then formatting "2040-01-02 09:05:00" with each pattern gives:
      | pattern | text |
      | %a | Lun |
      | %A | Lunedì |
      | %v | L |
      | %b | Gen |
      | %B | Gennaio |
      | %p | AM |
      | %E | 2o |
    And formatting "2040-05-09 21:30:00" with each pattern gives:
      | pattern | text |
      | %a | Mer |
      | %A | Mercoledì |
      | %v | Me |
      | %b | Mag |
      | %B | Maggio |
      | %p | PM |
      | %E | 9o |
    And formatting "2040-08-12 00:00:00" with each pattern gives:
      | pattern | text |
      | %a | Dom |
      | %A | Domenica |
      | %v | D |
      | %b | Ago |
      | %B | Agosto |
      | %p | AM |
      | %E | 12o |
    And formatting "2040-10-18 12:00:00" with each pattern gives:
      | pattern | text |
      | %a | Gio |
      | %A | Giovedì |
      | %v | G |
      | %b | Ott |
      | %B | Ottobre |
      | %p | PM |
      | %E | 18o |

  Scenario: Norwegian dates and relative days
    Given the selected language is "Norwegian"
    Then each phrase parses to its date-time:
      | phrase | date-time |
      | 7 mars 2040 | 2040-03-07 00:00:00 |
      | 19 mai 2040 | 2040-05-19 00:00:00 |
      | 23 september 2040 | 2040-09-23 00:00:00 |
      | 8 sep 2040 | 2040-09-08 00:00:00 |
      | i går | 2040-02-27 00:00:00 |
      | i morgen | 2040-02-29 00:00:00 |
      | i dag | 2040-02-28 00:00:00 |
      | siste mandag | 2040-12-24 00:00:00 |
      | neste fredag | 2040-03-02 00:00:00 |
      | andre tirsdag på juni 2040 | rejected |
      | siste søndag på mars 2040 | rejected |
      | om 3 dager | 2040-03-02 10:20:30 |
      | 3 dager siden | 2040-02-25 10:20:30 |
      | 2 uker siden | 2040-02-14 10:20:30 |
      | om 2 måneder | 2040-04-28 10:20:30 |

  Scenario: Norwegian times of day
    Given the selected language is "Norwegian"
    Then each phrase changes the reference time of day to:
      | phrase | date-time |
      | kl 17:45 | 2040-02-28 17:45:00 |
      | midnatt | 2040-02-28 00:00:00 |
      | midt på dagen | 2040-02-28 12:00:00 |
      | klokken 5:15 EM | 2040-02-28 17:15:00 |

  Scenario: Norwegian durations
    Given the selected language is "Norwegian"
    Then each duration phrase has its value:
      | phrase | value |
      | 3 dager 4 timer | 0:0:0:3:4:0:0 |
      | 2 uker | 0:0:2:0:0:0:0 |
      | 1 år 6 måneder | 1:6:0:0:0:0:0 |
      | fire timer 30 minutter | 0:0:0:0:4:30:0 |
      | 45 sekunder | 0:0:0:0:0:0:45 |
      | 5 dager siden | 0:0:0:-5:0:0:0 |

  Scenario: Norwegian repeating events
    Given the selected language is "Norwegian"
    Then each frequency phrase lists in 2040:
      | phrase | count and first dates |
      | hver 3. dag | rejected |
      | hver tirsdag | rejected |
      | hver andre måned | rejected |
      | siste fredag hver måned | 12 2040-01-27 2040-02-24 2040-03-30 |
      | hver dag | 366 2040-01-01 2040-01-02 2040-01-03 |

  Scenario: Norwegian names in formatted output
    Given the selected language is "Norwegian"
    Then formatting "2040-01-02 09:05:00" with each pattern gives:
      | pattern | text |
      | %a | man |
      | %A | mandag |
      | %v | m |
      | %b | jan |
      | %B | januar |
      | %p | FM |
      | %E | andre |
    And formatting "2040-05-09 21:30:00" with each pattern gives:
      | pattern | text |
      | %a | ons |
      | %A | onsdag |
      | %v | o |
      | %b | mai |
      | %B | mai |
      | %p | EM |
      | %E | niende |
    And formatting "2040-08-12 00:00:00" with each pattern gives:
      | pattern | text |
      | %a | søn |
      | %A | søndag |
      | %v | s |
      | %b | aug |
      | %B | august |
      | %p | FM |
      | %E | tolvte |
    And formatting "2040-10-18 12:00:00" with each pattern gives:
      | pattern | text |
      | %a | tor |
      | %A | torsdag |
      | %v | to |
      | %b | okt |
      | %B | oktober |
      | %p | EM |
      | %E | attende |

  Scenario: Polish dates and relative days
    Given the selected language is "Polish"
    Then each phrase parses to its date-time:
      | phrase | date-time |
      | 7 marca 2040 | 2040-03-07 00:00:00 |
      | 19 maja 2040 | 2040-05-19 00:00:00 |
      | 23 września 2040 | 2040-09-23 00:00:00 |
      | 8 wrz 2040 | 2040-09-08 00:00:00 |
      | wczoraj | 2040-02-27 00:00:00 |
      | jutro | 2040-02-29 00:00:00 |
      | dzisaj | 2040-02-28 00:00:00 |
      | zeszły poniedziałek | 2040-02-27 00:00:00 |
      | następny piątek | 2040-03-02 00:00:00 |
      | 2. wtorek w czerwca 2040 | rejected |
      | ostatni niedziela w marca 2040 | 2040-03-25 00:00:00 |
      | za 3 dni | 2040-03-02 10:20:30 |
      | 3 dni temu | 2040-02-25 10:20:30 |
      | 2 tygodniu temu | 2040-02-14 10:20:30 |

  Scenario: Polish times of day
    Given the selected language is "Polish"
    Then each phrase changes the reference time of day to:
      | phrase | date-time |
      | o 17:45 | 2040-02-28 17:45:00 |
      | północ | 2040-02-28 00:00:00 |
      | południe | 2040-02-28 12:00:00 |
      | o 5:15 PM | 2040-02-28 17:15:00 |

  Scenario: Polish durations
    Given the selected language is "Polish"
    Then each duration phrase has its value:
      | phrase | value |
      | 3 dni 4 godziny | 0:0:0:3:4:0:0 |
      | 2 tygodniu | 0:0:2:0:0:0:0 |
      | 1 rok 6 miesięcy | 1:6:0:0:0:0:0 |
      | cztery godziny 30 minut | 0:0:0:0:4:30:0 |
      | 45 sekund | 0:0:0:0:0:0:45 |
      | 5 dni temu | 0:0:0:-5:0:0:0 |

  Scenario: Polish repeating events
    Given the selected language is "Polish"
    Then each frequency phrase lists in 2040:
      | phrase | count and first dates |
      | kazdy 3. dzień | 122 2040-01-01 2040-01-04 2040-01-07 |
      | każdy wtorek | rejected |
      | ostatni piątek w każdy miesiąc | 12 2040-01-27 2040-02-24 2040-03-30 |
      | każdy dzień | 366 2040-01-01 2040-01-02 2040-01-03 |

  Scenario: Polish names in formatted output
    Given the selected language is "Polish"
    Then formatting "2040-01-02 09:05:00" with each pattern gives:
      | pattern | text |
      | %a | po |
      | %A | poniedziałek |
      | %v | p |
      | %b | sty |
      | %B | stycznia |
      | %p | AM |
      | %E | 2. |
    And formatting "2040-05-09 21:30:00" with each pattern gives:
      | pattern | text |
      | %a | śr |
      | %A | środa |
      | %v | ś. |
      | %b | maj |
      | %B | maja |
      | %p | PM |
      | %E | 9. |
    And formatting "2040-08-12 00:00:00" with each pattern gives:
      | pattern | text |
      | %a | ni |
      | %A | niedziela |
      | %v | n |
      | %b | sie |
      | %B | sierpnia |
      | %p | AM |
      | %E | 12. |
    And formatting "2040-10-18 12:00:00" with each pattern gives:
      | pattern | text |
      | %a | cz |
      | %A | czwartek |
      | %v | c |
      | %b | paź |
      | %B | października |
      | %p | PM |
      | %E | 18. |

  Scenario: Portuguese dates and relative days
    Given the selected language is "Portuguese"
    Then each phrase parses to its date-time:
      | phrase | date-time |
      | 7 Março 2040 | 2040-03-07 00:00:00 |
      | 19 Maio 2040 | 2040-05-19 00:00:00 |
      | 23 Setembro 2040 | 2040-09-23 00:00:00 |
      | 8 Set 2040 | 2040-09-08 00:00:00 |
      | ontem | 2040-02-27 00:00:00 |
      | amanhã | 2040-02-29 00:00:00 |
      | hoje | 2040-02-28 00:00:00 |
      | ultima segunda-feira | 2040-02-27 00:00:00 |
      | próxima sexta-feira | 2040-03-02 00:00:00 |
      | segundo terça de junho 2040 | rejected |
      | último domingo de março 2040 | rejected |
      | em 3 dias | 2040-03-02 10:20:30 |
      | a 3 dias | 2040-03-02 10:20:30 |
      | à 2 semanas | 2040-02-14 10:20:30 |

  Scenario: Portuguese times of day
    Given the selected language is "Portuguese"
    Then each phrase changes the reference time of day to:
      | phrase | date-time |
      | às 17:45 | 2040-02-28 17:45:00 |
      | meia-noite | 2040-02-28 00:00:00 |
      | meio-dia | 2040-02-28 12:00:00 |
      | as 5:15 PM | 2040-02-28 17:15:00 |

  Scenario: Portuguese durations
    Given the selected language is "Portuguese"
    Then each duration phrase has its value:
      | phrase | value |
      | 3 dias 4 horas | 0:0:0:3:4:0:0 |
      | 2 semanas | 0:0:2:0:0:0:0 |
      | 1 ano 6 meses | 1:6:0:0:0:0:0 |
      | quatro horas 30 minutos | 0:0:0:0:4:30:0 |
      | 45 segundos | 0:0:0:0:0:0:45 |
      | a 5 dias | 0:0:0:-5:0:0:0 |

  Scenario: Portuguese repeating events
    Given the selected language is "Portuguese"
    Then each frequency phrase lists in 2040:
      | phrase | count and first dates |
      | cada 3 dias | 122 2040-01-01 2040-01-04 2040-01-07 |
      | cada terça | rejected |
      | cada segundo mês | rejected |
      | ultimo sexta de cada mês | rejected |
      | cada dia | 366 2040-01-01 2040-01-02 2040-01-03 |

  Scenario: Portuguese names in formatted output
    Given the selected language is "Portuguese"
    Then formatting "2040-01-02 09:05:00" with each pattern gives:
      | pattern | text |
      | %a | seg |
      | %A | segunda |
      | %v | Sg |
      | %b | Jan |
      | %B | Janeiro |
      | %p | AM |
      | %E | 2º |
    And formatting "2040-05-09 21:30:00" with each pattern gives:
      | pattern | text |
      | %a | qua |
      | %A | quarta |
      | %v | Qa |
      | %b | Mai |
      | %B | Maio |
      | %p | PM |
      | %E | 9º |
    And formatting "2040-08-12 00:00:00" with each pattern gives:
      | pattern | text |
      | %a | dom |
      | %A | domingo |
      | %v | D |
      | %b | Ago |
      | %B | Agosto |
      | %p | AM |
      | %E | 12º |
    And formatting "2040-10-18 12:00:00" with each pattern gives:
      | pattern | text |
      | %a | qui |
      | %A | quinta |
      | %v | Qi |
      | %b | Out |
      | %B | Outubro |
      | %p | PM |
      | %E | 18º |

  Scenario: Romanian dates and relative days
    Given the selected language is "Romanian"
    Then each phrase parses to its date-time:
      | phrase | date-time |
      | 7 martie 2040 | 2040-03-07 00:00:00 |
      | 19 mai 2040 | 2040-05-19 00:00:00 |
      | 23 septembrie 2040 | 2040-09-23 00:00:00 |
      | 8 sept 2040 | 2040-09-08 00:00:00 |
      | ieri | 2040-02-27 00:00:00 |
      | mîine | 2040-02-29 00:00:00 |
      | poimîine | 2040-03-01 00:00:00 |
      | alaltăieri | 2040-02-26 00:00:00 |
      | azi | 2040-02-28 00:00:00 |
      | ultima luni | 2040-02-27 00:00:00 |
      | următoarea vineri | 2040-03-02 00:00:00 |
      | a doua marți din iunie 2040 | 2040-06-12 00:00:00 |
      | ultima duminică din martie 2040 | 2040-03-25 00:00:00 |
      | în 3 zile | 2040-03-02 10:20:30 |
      | 3 zile în urmă | 2040-02-25 10:20:30 |
      | 2 săptămîni în urmă | 2040-02-14 10:20:30 |

  Scenario: Romanian times of day
    Given the selected language is "Romanian"
    Then each phrase changes the reference time of day to:
      | phrase | date-time |
      | la 17:45 | 2040-02-28 17:45:00 |
      | miezul nopții | 2040-02-28 00:00:00 |
      | amiază | 2040-02-28 12:00:00 |
      | la 5:15 PM | 2040-02-28 17:15:00 |

  Scenario: Romanian durations
    Given the selected language is "Romanian"
    Then each duration phrase has its value:
      | phrase | value |
      | 3 zile 4 ore | 0:0:0:3:4:0:0 |
      | 2 săptămîni | 0:0:2:0:0:0:0 |
      | 1 an 6 luni | 1:6:0:0:0:0:0 |
      | patru ore 30 minute | 0:0:0:0:4:30:0 |
      | 45 secunde | 0:0:0:0:0:0:45 |
      | 5 zile în urmă | 0:0:0:-5:0:0:0 |

  Scenario: Romanian repeating events
    Given the selected language is "Romanian"
    Then each frequency phrase lists in 2040:
      | phrase | count and first dates |
      | fiecare 3 zile | 122 2040-01-01 2040-01-04 2040-01-07 |
      | fiecare marți | rejected |
      | ultima vineri din fiecare luna | 12 2040-01-27 2040-02-24 2040-03-30 |
      | fiecare zi | 366 2040-01-01 2040-01-02 2040-01-03 |

  Scenario: Romanian names in formatted output
    Given the selected language is "Romanian"
    Then formatting "2040-01-02 09:05:00" with each pattern gives:
      | pattern | text |
      | %a | lun |
      | %A | luni |
      | %v | L |
      | %b | ian |
      | %B | ianuarie |
      | %p | AM |
      | %E | a 2-a |
    And formatting "2040-05-09 21:30:00" with each pattern gives:
      | pattern | text |
      | %a | mie |
      | %A | miercuri |
      | %v | Mi |
      | %b | mai |
      | %B | mai |
      | %p | PM |
      | %E | a 9-a |
    And formatting "2040-08-12 00:00:00" with each pattern gives:
      | pattern | text |
      | %a | dum |
      | %A | duminică |
      | %v | D |
      | %b | aug |
      | %B | august |
      | %p | AM |
      | %E | a 12-a |
    And formatting "2040-10-18 12:00:00" with each pattern gives:
      | pattern | text |
      | %a | joi |
      | %A | joi |
      | %v | J |
      | %b | oct |
      | %B | octombrie |
      | %p | PM |
      | %E | a 18-a |

  Scenario: Russian dates and relative days
    Given the selected language is "Russian"
    Then each phrase parses to its date-time:
      | phrase | date-time |
      | 7 марта 2040 | 2040-03-07 00:00:00 |
      | 19 мая 2040 | 2040-05-19 00:00:00 |
      | 23 сентября 2040 | 2040-09-23 00:00:00 |
      | 8 сен 2040 | 2040-09-08 00:00:00 |
      | вчера | 2040-02-27 00:00:00 |
      | завтра | 2040-02-29 00:00:00 |
      | позавчера | 2040-02-26 00:00:00 |
      | послезавтра | 2040-03-01 00:00:00 |
      | сегодня | 2040-02-28 00:00:00 |
      | предыдущий понедельник | 2040-02-27 00:00:00 |
      | следующий пятница | 2040-03-02 00:00:00 |
      | второй вторник июня 2040 | rejected |
      | последний воскресенье марта 2040 | 2040-03-25 00:00:00 |
      | вперед на 3 дня | 2040-03-02 15:00:00 |
      | назад на 3 дня | 2040-02-25 15:00:00 |
      | 3 дня позже | 2040-03-02 15:00:00 |

  Scenario: Russian times of day
    Given the selected language is "Russian"
    Then each phrase changes the reference time of day to:
      | phrase | date-time |
      | в 17ч45 | 2040-02-28 17:45:00 |
      | полночь | 2040-02-28 00:00:00 |
      | полдень | 2040-02-28 12:00:00 |
      | в 5:15 вечера | 2040-02-28 17:15:00 |

  Scenario: Russian durations
    Given the selected language is "Russian"
    Then each duration phrase has its value:
      | phrase | value |
      | 3 дня 4 часа | 0:0:0:3:4:0:0 |
      | 2 недели | 0:0:2:0:0:0:0 |
      | 1 год 6 месяцев | 1:6:0:0:0:0:0 |
      | четыре часа 30 минут | 0:0:0:0:4:30:0 |
      | 45 секунд | 0:0:0:0:0:0:45 |
      | назад на 5 дней | 0:0:0:-5:0:0:0 |

  Scenario: Russian repeating events
    Given the selected language is "Russian"
    Then each frequency phrase lists in 2040:
      | phrase | count and first dates |
      | каждый 3 день | 122 2040-01-01 2040-01-04 2040-01-07 |
      | каждый вторник | rejected |
      | каждый второй месяц | rejected |
      | последний пятница каждый месяц | 12 2040-01-27 2040-02-24 2040-03-30 |
      | каждый день | 366 2040-01-01 2040-01-02 2040-01-03 |

  Scenario: Russian names in formatted output
    Given the selected language is "Russian"
    Then formatting "2040-01-02 09:05:00" with each pattern gives:
      | pattern | text |
      | %a | пнд |
      | %A | понедельник |
      | %v | пн |
      | %b | янв |
      | %B | января |
      | %p | ДП |
      | %E | 2 |
    And formatting "2040-05-09 21:30:00" with each pattern gives:
      | pattern | text |
      | %a | срд |
      | %A | среда |
      | %v | ср |
      | %b | май |
      | %B | мая |
      | %p | ПП |
      | %E | 9 |
    And formatting "2040-08-12 00:00:00" with each pattern gives:
      | pattern | text |
      | %a | вск |
      | %A | воскресенье |
      | %v | вс |
      | %b | авг |
      | %B | августа |
      | %p | ДП |
      | %E | 12 |
    And formatting "2040-10-18 12:00:00" with each pattern gives:
      | pattern | text |
      | %a | чтв |
      | %A | четверг |
      | %v | чт |
      | %b | окт |
      | %B | октября |
      | %p | ПП |
      | %E | 18 |

  Scenario: Spanish dates and relative days
    Given the selected language is "Spanish"
    Then each phrase parses to its date-time:
      | phrase | date-time |
      | 7 marzo 2040 | 2040-03-07 00:00:00 |
      | 19 mayo 2040 | 2040-05-19 00:00:00 |
      | 23 septiembre 2040 | 2040-09-23 00:00:00 |
      | 8 sep 2040 | 2040-09-08 00:00:00 |
      | ayer | 2040-02-27 00:00:00 |
      | mañana | 2040-02-29 00:00:00 |
      | Hoy | 2040-02-28 00:00:00 |
      | lunes anterior | 2040-02-27 00:00:00 |
      | viernes siguiente | 2040-03-02 00:00:00 |
      | segundo martes de junio 2040 | 2040-06-12 00:00:00 |
      | último domingo de marzo 2040 | 2040-03-25 00:00:00 |
      | en 3 dias | 2040-03-02 10:20:30 |
      | hace 3 días | 2040-02-25 10:20:30 |
      | hace 2 semanas | 2040-02-14 10:20:30 |

  Scenario: Spanish times of day
    Given the selected language is "Spanish"
    Then each phrase changes the reference time of day to:
      | phrase | date-time |
      | a 17:45 | 2040-02-28 17:45:00 |
      | medianoche | 2040-02-28 00:00:00 |
      | mediodia | 2040-02-28 12:00:00 |
      | a 5:15 PM | 2040-02-28 17:15:00 |

  Scenario: Spanish durations
    Given the selected language is "Spanish"
    Then each duration phrase has its value:
      | phrase | value |
      | 3 días 4 horas | 0:0:0:3:4:0:0 |
      | 2 semanas | 0:0:2:0:0:0:0 |
      | 1 año 6 meses | 1:6:0:0:0:0:0 |
      | cuatro horas 30 minutos | 0:0:0:0:4:30:0 |
      | 45 segundos | 0:0:0:0:0:0:45 |
      | hace 5 dias | 0:0:0:-5:0:0:0 |

  Scenario: Spanish repeating events
    Given the selected language is "Spanish"
    Then each frequency phrase lists in 2040:
      | phrase | count and first dates |
      | cada 3 días | 122 2040-01-01 2040-01-04 2040-01-07 |
      | cada martes | rejected |
      | cada segundo mes | rejected |
      | último viernes de cada mes | 12 2040-01-27 2040-02-24 2040-03-30 |
      | cada día | rejected |

  Scenario: Spanish names in formatted output
    Given the selected language is "Spanish"
    Then formatting "2040-01-02 09:05:00" with each pattern gives:
      | pattern | text |
      | %a | Lun |
      | %A | Lunes |
      | %v | L |
      | %b | Ene |
      | %B | Enero |
      | %p | AM |
      | %E | 2o |
    And formatting "2040-05-09 21:30:00" with each pattern gives:
      | pattern | text |
      | %a | Mié |
      | %A | Miércoles |
      | %v | Mi |
      | %b | May |
      | %B | Mayo |
      | %p | PM |
      | %E | 9o |
    And formatting "2040-08-12 00:00:00" with each pattern gives:
      | pattern | text |
      | %a | Dom |
      | %A | Domingo |
      | %v | D |
      | %b | Ago |
      | %B | Agosto |
      | %p | AM |
      | %E | 12o |
    And formatting "2040-10-18 12:00:00" with each pattern gives:
      | pattern | text |
      | %a | Jue |
      | %A | Jueves |
      | %v | J |
      | %b | Oct |
      | %B | Octubre |
      | %p | PM |
      | %E | 18o |

  Scenario: Swedish dates and relative days
    Given the selected language is "Swedish"
    Then each phrase parses to its date-time:
      | phrase | date-time |
      | 7 mars 2040 | 2040-03-07 00:00:00 |
      | 19 maj 2040 | 2040-05-19 00:00:00 |
      | 23 september 2040 | 2040-09-23 00:00:00 |
      | 8 sep 2040 | 2040-09-08 00:00:00 |
      | igår | 2040-02-27 00:00:00 |
      | imorgon | 2040-02-29 00:00:00 |
      | idag | 2040-02-28 00:00:00 |
      | förra måndag | 2040-02-27 00:00:00 |
      | nästa fredag | 2040-03-02 00:00:00 |
      | andra tisdag om juni 2040 | 2040-06-12 00:00:00 |
      | senaste söndag om mars 2040 | 2040-03-25 00:00:00 |
      | om 3 dagar | 2040-03-02 10:20:30 |
      | 3 dagar sedan | 2040-02-25 10:20:30 |
      | 2 veckor sedan | 2040-02-14 10:20:30 |

  Scenario: Swedish times of day
    Given the selected language is "Swedish"
    Then each phrase changes the reference time of day to:
      | phrase | date-time |
      | kl 17.45 | 2040-02-28 17:45:00 |
      | midnatt | 2040-02-28 00:00:00 |
      | mitt på dagen | 2040-02-28 12:00:00 |
      | klockan 5:15 EM | 2040-02-28 17:15:00 |

  Scenario: Swedish durations
    Given the selected language is "Swedish"
    Then each duration phrase has its value:
      | phrase | value |
      | 3 dagar 4 timmar | 0:0:0:3:4:0:0 |
      | 2 veckor | 0:0:2:0:0:0:0 |
      | 1 år 6 månader | 1:6:0:0:0:0:0 |
      | fyra timmar 30 minuter | 0:0:0:0:4:30:0 |
      | 45 sekunder | 0:0:0:0:0:0:45 |
      | 5 dagar sedan | 0:0:0:-5:0:0:0 |

  Scenario: Swedish repeating events
    Given the selected language is "Swedish"
    Then each frequency phrase lists in 2040:
      | phrase | count and first dates |
      | varje 3:e dag | 122 2040-01-01 2040-01-04 2040-01-07 |
      | varje tisdag | rejected |
      | varje andra månad | rejected |
      | förra fredag om varje månad | 12 2040-01-27 2040-02-24 2040-03-30 |
      | varje dag | 366 2040-01-01 2040-01-02 2040-01-03 |

  Scenario: Swedish names in formatted output
    Given the selected language is "Swedish"
    Then formatting "2040-01-02 09:05:00" with each pattern gives:
      | pattern | text |
      | %a | Mån |
      | %A | Måndag |
      | %v | M |
      | %b | Jan |
      | %B | Januari |
      | %p | FM |
      | %E | 2:a |
    And formatting "2040-05-09 21:30:00" with each pattern gives:
      | pattern | text |
      | %a | Ons |
      | %A | Onsdag |
      | %v | O |
      | %b | Maj |
      | %B | Maj |
      | %p | EM |
      | %E | 9:e |
    And formatting "2040-08-12 00:00:00" with each pattern gives:
      | pattern | text |
      | %a | Sön |
      | %A | Söndag |
      | %v | S |
      | %b | Aug |
      | %B | Augusti |
      | %p | FM |
      | %E | 12:e |
    And formatting "2040-10-18 12:00:00" with each pattern gives:
      | pattern | text |
      | %a | Tor |
      | %A | Torsdag |
      | %v | To |
      | %b | Okt |
      | %B | Oktober |
      | %p | EM |
      | %E | 18:e |

  Scenario: Turkish dates and relative days
    Given the selected language is "Turkish"
    Then each phrase parses to its date-time:
      | phrase | date-time |
      | 7 mart 2040 | 2040-03-07 00:00:00 |
      | 19 mayıs 2040 | 2040-05-19 00:00:00 |
      | 23 eylül 2040 | 2040-09-23 00:00:00 |
      | 8 eyl 2040 | 2040-09-08 00:00:00 |
      | dün | 2040-02-27 00:00:00 |
      | yarın | 2040-02-29 00:00:00 |
      | bugün | 2040-02-28 00:00:00 |
      | geçen pazartesi | rejected |
      | gelecek cuma | 2040-03-02 00:00:00 |
      | ikinci salı haziran 2040 | rejected |
      | son pazar mart 2040 | 2040-03-25 00:00:00 |
      | 3 gün sonra | rejected |
      | 3 gün geçen | rejected |
      | gelecek 2 hafta | 2040-03-13 10:20:30 |

  Scenario: Turkish times of day
    Given the selected language is "Turkish"
    Then each phrase changes the reference time of day to:
      | phrase | date-time |
      | saat 17:45 | 2040-02-28 17:45:00 |
      | gece yarısı | 2040-02-28 00:00:00 |
      | öğlen | 2040-02-28 12:00:00 |
      | yarım | 2040-02-28 12:30:00 |

  Scenario: Turkish durations
    Given the selected language is "Turkish"
    Then each duration phrase has its value:
      | phrase | value |
      | 3 gün 4 saat | rejected |
      | 2 hafta | 0:0:2:0:0:0:0 |
      | 1 yil 6 ay | 1:6:0:0:0:0:0 |
      | dört saat 30 dakika | 0:0:0:0:4:30:0 |
      | 45 saniye | 0:0:0:0:0:0:45 |
      | 5 gün geçen | rejected |

  Scenario: Turkish repeating events
    Given the selected language is "Turkish"
    Then each frequency phrase lists in 2040:
      | phrase | count and first dates |
      | her 3 gün | rejected |
      | her salı | rejected |
      | her ikinci ay | rejected |
      | son cuma her ay | 12 2040-01-27 2040-02-24 2040-03-30 |
      | her gün | rejected |

  Scenario: Turkish names in formatted output
    Given the selected language is "Turkish"
    Then formatting "2040-01-02 09:05:00" with each pattern gives:
      | pattern | text |
      | %a | pzt |
      | %A | pazartesi |
      | %v | Pt |
      | %b | oca |
      | %B | ocak |
      | %p | ögleden önce |
      | %E | iki |
    And formatting "2040-05-09 21:30:00" with each pattern gives:
      | pattern | text |
      | %a | çar |
      | %A | çarşamba |
      | %v | Ç |
      | %b | may |
      | %B | mayıs |
      | %p | öğleden sonra |
      | %E | dokuz |
    And formatting "2040-08-12 00:00:00" with each pattern gives:
      | pattern | text |
      | %a | paz |
      | %A | pazar |
      | %v | P |
      | %b | ağu |
      | %B | ağustos |
      | %p | ögleden önce |
      | %E | on iki |
    And formatting "2040-10-18 12:00:00" with each pattern gives:
      | pattern | text |
      | %a | per |
      | %A | perşembe |
      | %v | Pr |
      | %b | eki |
      | %B | ekim |
      | %p | öğleden sonra |
      | %E | on sekiz |
