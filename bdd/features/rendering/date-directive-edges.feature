@rendering @portable @edge
Feature: Render directives at clock, calendar and syntax boundaries

  English ASCII text, local zone Etc/UTC unless stated, fixed clock 2040-02-28
  10:20:30, month-first numeric dates, omitted time midnight, weeks start on
  Monday and week one contains January 4. Patterns are rendered in row order.

  Scenario: Hour forms at 00:00:00
    Given the object rendering profile
    And the date to render is "2040-03-05 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%H" | "00" |
      | "%k" | " 0" |
      | "%I" | "12" |
      | "%i" | "12" |
      | "%p" | "AM" |
      | "%l" | "Mar  5 00:00" |
      | "%r" | "12:00:00 AM" |
      | "%R" | "00:00" |
      | "%T" | "00:00:00" |

  Scenario: Hour forms at 00:00:00 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2040-03-05 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%l" | "12" |
      | "%P" | "am" |
      | "%p" | "AM" |
      | "%I" | "12" |
      | "%k" | " 0" |
      | "%H" | "00" |

  Scenario: Hour forms at 00:30:00
    Given the object rendering profile
    And the date to render is "2040-03-05 00:30:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%H" | "00" |
      | "%k" | " 0" |
      | "%I" | "12" |
      | "%i" | "12" |
      | "%p" | "AM" |
      | "%l" | "Mar  5 00:30" |
      | "%r" | "12:30:00 AM" |
      | "%R" | "00:30" |
      | "%T" | "00:30:00" |

  Scenario: Hour forms at 00:30:00 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2040-03-05 00:30:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%l" | "12" |
      | "%P" | "am" |
      | "%p" | "AM" |
      | "%I" | "12" |
      | "%k" | " 0" |
      | "%H" | "00" |

  Scenario: Hour forms at 01:00:00
    Given the object rendering profile
    And the date to render is "2040-03-05 01:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%H" | "01" |
      | "%k" | " 1" |
      | "%I" | "01" |
      | "%i" | " 1" |
      | "%p" | "AM" |
      | "%l" | "Mar  5 01:00" |
      | "%r" | "01:00:00 AM" |
      | "%R" | "01:00" |
      | "%T" | "01:00:00" |

  Scenario: Hour forms at 01:00:00 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2040-03-05 01:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%l" | " 1" |
      | "%P" | "am" |
      | "%p" | "AM" |
      | "%I" | "01" |
      | "%k" | " 1" |
      | "%H" | "01" |

  Scenario: Hour forms at 11:59:59
    Given the object rendering profile
    And the date to render is "2040-03-05 11:59:59"
    Then rendering each pattern gives:
      | pattern | text |
      | "%H" | "11" |
      | "%k" | "11" |
      | "%I" | "11" |
      | "%i" | "11" |
      | "%p" | "AM" |
      | "%l" | "Mar  5 11:59" |
      | "%r" | "11:59:59 AM" |
      | "%R" | "11:59" |
      | "%T" | "11:59:59" |

  Scenario: Hour forms at 11:59:59 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2040-03-05 11:59:59"
    Then rendering each pattern gives:
      | pattern | text |
      | "%l" | "11" |
      | "%P" | "am" |
      | "%p" | "AM" |
      | "%I" | "11" |
      | "%k" | "11" |
      | "%H" | "11" |

  Scenario: Hour forms at 12:00:00
    Given the object rendering profile
    And the date to render is "2040-03-05 12:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%H" | "12" |
      | "%k" | "12" |
      | "%I" | "12" |
      | "%i" | "12" |
      | "%p" | "PM" |
      | "%l" | "Mar  5 12:00" |
      | "%r" | "12:00:00 PM" |
      | "%R" | "12:00" |
      | "%T" | "12:00:00" |

  Scenario: Hour forms at 12:00:00 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2040-03-05 12:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%l" | "12" |
      | "%P" | "pm" |
      | "%p" | "PM" |
      | "%I" | "12" |
      | "%k" | "12" |
      | "%H" | "12" |

  Scenario: Hour forms at 12:30:00
    Given the object rendering profile
    And the date to render is "2040-03-05 12:30:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%H" | "12" |
      | "%k" | "12" |
      | "%I" | "12" |
      | "%i" | "12" |
      | "%p" | "PM" |
      | "%l" | "Mar  5 12:30" |
      | "%r" | "12:30:00 PM" |
      | "%R" | "12:30" |
      | "%T" | "12:30:00" |

  Scenario: Hour forms at 12:30:00 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2040-03-05 12:30:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%l" | "12" |
      | "%P" | "pm" |
      | "%p" | "PM" |
      | "%I" | "12" |
      | "%k" | "12" |
      | "%H" | "12" |

  Scenario: Hour forms at 13:00:00
    Given the object rendering profile
    And the date to render is "2040-03-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%H" | "13" |
      | "%k" | "13" |
      | "%I" | "01" |
      | "%i" | " 1" |
      | "%p" | "PM" |
      | "%l" | "Mar  5 13:00" |
      | "%r" | "01:00:00 PM" |
      | "%R" | "13:00" |
      | "%T" | "13:00:00" |

  Scenario: Hour forms at 13:00:00 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2040-03-05 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%l" | " 1" |
      | "%P" | "pm" |
      | "%p" | "PM" |
      | "%I" | "01" |
      | "%k" | "13" |
      | "%H" | "13" |

  Scenario: Hour forms at 23:59:59
    Given the object rendering profile
    And the date to render is "2040-03-05 23:59:59"
    Then rendering each pattern gives:
      | pattern | text |
      | "%H" | "23" |
      | "%k" | "23" |
      | "%I" | "11" |
      | "%i" | "11" |
      | "%p" | "PM" |
      | "%l" | "Mar  5 23:59" |
      | "%r" | "11:59:59 PM" |
      | "%R" | "23:59" |
      | "%T" | "23:59:59" |

  Scenario: Hour forms at 23:59:59 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2040-03-05 23:59:59"
    Then rendering each pattern gives:
      | pattern | text |
      | "%l" | "11" |
      | "%P" | "pm" |
      | "%p" | "PM" |
      | "%I" | "11" |
      | "%k" | "23" |
      | "%H" | "23" |

  Scenario: Hour forms at 24:00:00
    Given the object rendering profile
    And the date to render is "2040-03-05 24:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%H" | "00" |
      | "%k" | " 0" |
      | "%I" | "12" |
      | "%i" | "12" |
      | "%p" | "AM" |
      | "%l" | "Mar  6 00:00" |
      | "%r" | "12:00:00 AM" |
      | "%R" | "00:00" |
      | "%T" | "00:00:00" |

  Scenario: Hour forms at 24:00:00 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2040-03-05 24:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%l" | "12" |
      | "%P" | "am" |
      | "%p" | "AM" |
      | "%I" | "12" |
      | "%k" | " 0" |
      | "%H" | "00" |

  Scenario: Recent-date form exactly six months before the clock
    Given the object rendering profile
    And the date to render is "2039-08-28 10:20:30"
    Then rendering each pattern gives:
      | pattern | text |
      | "%l" | "Aug 28 10:20" |

  Scenario: Recent-date form one second more than six months before the clock
    Given the object rendering profile
    And the date to render is "2039-08-28 10:20:29"
    Then rendering each pattern gives:
      | pattern | text |
      | "%l" | "Aug 28  2039" |

  Scenario: Recent-date form one second before six months after the clock
    Given the object rendering profile
    And the date to render is "2040-08-28 10:20:29"
    Then rendering each pattern gives:
      | pattern | text |
      | "%l" | "Aug 28 10:20" |

  Scenario: Recent-date form exactly six months after the clock
    Given the object rendering profile
    And the date to render is "2040-08-28 10:20:30"
    Then rendering each pattern gives:
      | pattern | text |
      | "%l" | "Aug 28  2040" |

  Scenario: Single-digit month, day and clock fields
    Given the object rendering profile
    And the date to render is "2040-02-05 01:02:03"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Y" | "2040" |
      | "%y" | "40" |
      | "%m" | "02" |
      | "%f" | " 2" |
      | "%d" | "05" |
      | "%e" | " 5" |
      | "%j" | "036" |
      | "%H" | "01" |
      | "%k" | " 1" |
      | "%i" | " 1" |
      | "%I" | "01" |
      | "%M" | "02" |
      | "%S" | "03" |
      | "%v" | "S" |
      | "%E" | "5th" |
      | "%V" | "0205010240" |
      | "%Q" | "20400205" |
      | "%q" | "20400205010203" |
      | "%K" | "2040-036" |

  Scenario: A three-digit year keeps four year digits
    Given the object rendering profile
    And the date to render is "0999-02-03 04:05:06"
    Then rendering each pattern gives:
      | pattern | text |
      | "%l" | "Feb  3  0999" |
      | "%Y" | "0999" |
      | "%y" | "99" |
      | "%c" | "Sun Feb  3 04:05:06 0999" |
      | "%x" | "02/03/99" |
      | "%D" | "02/03/99" |
      | "%F" | "Sunday, February  3, 0999" |
      | "%s" | "-30638894094" |
      | "%o" | "-30638894094" |
      | "%Q" | "09990203" |
      | "%q" | "09990203040506" |
      | "%K" | "0999-034" |
      | "%O" | "0999-02-03T04:05:06" |

  @observed-compatibility @suspected-bug
  Scenario: A three-digit year in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "0999-02-03 04:05:06"
    Then rendering each pattern gives:
      | pattern | text |
      | "%y" | "99" |
      | "%C" | "99" |
      | "%g" | "0g" |

  @observed-compatibility @suspected-bug
  Scenario: The first supported year
    Given the object rendering profile
    And the date to render is "0001-01-02 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Y" | "0001" |
      | "%y" | " 1" |
      | "%s" | "-62135510400" |
      | "%o" | "-62135510400" |
      | "%C" | "Tue Jan  2 00:00:00 UTC 0001" |

  Scenario: Day-first numeric date order
    Given the object rendering profile
    And the rendering setting "dateformat" is "non-US"
    And the date to render is "2040-02-03 04:05:06"
    Then rendering each pattern gives:
      | pattern | text |
      | "%x" | "03/02/40" |
      | "%D" | "02/03/40" |

  Scenario: Epoch seconds one second before 1970
    Given the object rendering profile
    And the date to render is "1969-12-31 23:59:59"
    Then rendering each pattern gives:
      | pattern | text |
      | "%s" | "-1" |
      | "%o" | "-1" |

  Scenario: Epoch seconds at 1970
    Given the object rendering profile
    And the date to render is "1970-01-01 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%s" | "0" |
      | "%o" | "0" |

  Scenario: Every ordinal day suffix form
    Given the object rendering profile
    And the date to render is "2040-03-01 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%<E=1>" | "1st" |
      | "%<E=2>" | "2nd" |
      | "%<E=3>" | "3rd" |
      | "%<E=4>" | "4th" |
      | "%<E=11>" | "11th" |
      | "%<E=12>" | "12th" |
      | "%<E=13>" | "13th" |
      | "%<E=21>" | "21st" |
      | "%<E=22>" | "22nd" |
      | "%<E=23>" | "23rd" |
      | "%<E=31>" | "31st" |
      | "%<E=50>" | "50th" |
      | "%<E=51>" | "51st" |
      | "%<E=53>" | "53rd" |
      | "%<E=01>" | "1st" |
      | "%<E=0>" | "%<E=0>" |

  Scenario: Every weekday, month and half-day selector
    Given the object rendering profile
    And the date to render is "2040-02-29 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%<A=1>" | "Monday" |
      | "%<A=2>" | "Tuesday" |
      | "%<A=3>" | "Wednesday" |
      | "%<A=4>" | "Thursday" |
      | "%<A=5>" | "Friday" |
      | "%<A=6>" | "Saturday" |
      | "%<A=7>" | "Sunday" |
      | "%<a=1>" | "Mon" |
      | "%<a=2>" | "Tue" |
      | "%<a=3>" | "Wed" |
      | "%<a=4>" | "Thu" |
      | "%<a=5>" | "Fri" |
      | "%<a=6>" | "Sat" |
      | "%<a=7>" | "Sun" |
      | "%<v=1>" | "M" |
      | "%<v=2>" | "T" |
      | "%<v=3>" | "W" |
      | "%<v=4>" | "Th" |
      | "%<v=5>" | "F" |
      | "%<v=6>" | "Sa" |
      | "%<v=7>" | "S" |
      | "%<B=1>" | "January" |
      | "%<B=2>" | "February" |
      | "%<B=3>" | "March" |
      | "%<B=4>" | "April" |
      | "%<B=5>" | "May" |
      | "%<B=6>" | "June" |
      | "%<B=7>" | "July" |
      | "%<B=8>" | "August" |
      | "%<B=9>" | "September" |
      | "%<B=10>" | "October" |
      | "%<B=11>" | "November" |
      | "%<B=12>" | "December" |
      | "%<b=1>" | "Jan" |
      | "%<b=2>" | "Feb" |
      | "%<b=3>" | "Mar" |
      | "%<b=4>" | "Apr" |
      | "%<b=5>" | "May" |
      | "%<b=6>" | "Jun" |
      | "%<b=7>" | "Jul" |
      | "%<b=8>" | "Aug" |
      | "%<b=9>" | "Sep" |
      | "%<b=10>" | "Oct" |
      | "%<b=11>" | "Nov" |
      | "%<b=12>" | "Dec" |
      | "%<p=1>" | "AM" |
      | "%<p=2>" | "PM" |

  Scenario: Selectors outside their domain or unknown
    Given the object rendering profile
    And the date to render is "2040-02-29 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%<a=0>" | "%<a=0>" |
      | "%<a=8>" | "%<a=8>" |
      | "%<v=0>" | "%<v=0>" |
      | "%<v=8>" | "%<v=8>" |
      | "%<p=0>" | "%<p=0>" |
      | "%<p=3>" | "%<p=3>" |
      | "%<b=0>" | "%<b=0>" |
      | "%<b=00>" | "%<b=00>" |
      | "%<Z=1>" | "%<Z=1>" |
      | "%<A=10>" | "%<A=10>" |

  Scenario: Unfinished, empty and unknown directives
    Given the object rendering profile
    And the date to render is "2040-02-29 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%" | "" |
      | "%%%" | "%" |
      | "a%%0" | "a%" |
      | "%<>" | "<>" |
      | "%<" | "<" |
      | "%Ex" | "29thx" |
      | "% " | " " |
      | "%1" | "1" |
      | "é%Y" | "é2040" |
      | "%é" | "é" |
      | "%\n" | "\n" |
      | "x0" | "x0" |
      | "00" | "00" |

  @observed-compatibility @suspected-bug
  Scenario: A trailing zero character is dropped from a pattern
    Given the object rendering profile
    And the date to render is "2040-02-29 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "0" | "" |
      | "%Y0" | "2040" |
      | "%H0" | "16" |
