@rendering @portable @edge
Feature: Render week-based years and week numbers at year boundaries

  English ASCII text, local zone Etc/UTC unless stated, fixed clock 2040-02-28
  10:20:30, month-first numeric dates, omitted time midnight, weeks start on
  Monday and week one contains January 4. Patterns are rendered in row order.

  Scenario: Week numbering on 2040-12-31
    Given the object rendering profile
    And the date to render is "2040-12-31 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2041" |
      | "%W" | "01" |
      | "%L" | "2041" |
      | "%U" | "01" |
      | "%J" | "2041-W01-1" |
      | "%w" | "1" |
      | "%a" | "Mon" |
      | "%j" | "366" |

  @observed-compatibility
  Scenario: Week numbering on 2040-12-31 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2040-12-31 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%g" | "41" |
      | "%V" | "01" |
      | "%G" | "2041" |
      | "%W" | "01" |
      | "%L" | "2041" |
      | "%U" | "01" |
      | "%J" | "2041-W01-1" |
      | "%u" | "1" |

  Scenario: Week numbering on 2041-01-01
    Given the object rendering profile
    And the date to render is "2041-01-01 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2041" |
      | "%W" | "01" |
      | "%L" | "2041" |
      | "%U" | "01" |
      | "%J" | "2041-W01-2" |
      | "%w" | "2" |
      | "%a" | "Tue" |
      | "%j" | "001" |

  @observed-compatibility
  Scenario: Week numbering on 2041-01-01 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2041-01-01 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%g" | "41" |
      | "%V" | "01" |
      | "%G" | "2041" |
      | "%W" | "52" |
      | "%L" | "2041" |
      | "%U" | "52" |
      | "%J" | "2041-W01-2" |
      | "%u" | "2" |

  Scenario: Week numbering on 2039-01-01
    Given the object rendering profile
    And the date to render is "2039-01-01 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2038" |
      | "%W" | "52" |
      | "%L" | "2038" |
      | "%U" | "52" |
      | "%J" | "2038-W52-6" |
      | "%w" | "6" |
      | "%a" | "Sat" |
      | "%j" | "001" |

  @observed-compatibility
  Scenario: Week numbering on 2039-01-01 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2039-01-01 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%g" | "38" |
      | "%V" | "52" |
      | "%G" | "2038" |
      | "%W" | "52" |
      | "%L" | "2038" |
      | "%U" | "52" |
      | "%J" | "2038-W52-6" |
      | "%u" | "6" |

  Scenario: Week numbering on 2038-12-31
    Given the object rendering profile
    And the date to render is "2038-12-31 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2038" |
      | "%W" | "52" |
      | "%L" | "2038" |
      | "%U" | "52" |
      | "%J" | "2038-W52-5" |
      | "%w" | "5" |
      | "%a" | "Fri" |
      | "%j" | "365" |

  @observed-compatibility
  Scenario: Week numbering on 2038-12-31 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2038-12-31 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%g" | "38" |
      | "%V" | "52" |
      | "%G" | "2038" |
      | "%W" | "52" |
      | "%L" | "2038" |
      | "%U" | "52" |
      | "%J" | "2038-W52-5" |
      | "%u" | "5" |

  Scenario: Week numbering on 2037-12-31
    Given the object rendering profile
    And the date to render is "2037-12-31 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2037" |
      | "%W" | "53" |
      | "%L" | "2037" |
      | "%U" | "52" |
      | "%J" | "2037-W53-4" |
      | "%w" | "4" |
      | "%a" | "Thu" |
      | "%j" | "365" |

  @observed-compatibility
  Scenario: Week numbering on 2037-12-31 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2037-12-31 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%g" | "37" |
      | "%V" | "53" |
      | "%G" | "2037" |
      | "%W" | "52" |
      | "%L" | "2037" |
      | "%U" | "52" |
      | "%J" | "2037-W53-4" |
      | "%u" | "4" |

  Scenario: Week numbering on 2036-12-29
    Given the object rendering profile
    And the date to render is "2036-12-29 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2037" |
      | "%W" | "01" |
      | "%L" | "2037" |
      | "%U" | "01" |
      | "%J" | "2037-W01-1" |
      | "%w" | "1" |
      | "%a" | "Mon" |
      | "%j" | "364" |

  @observed-compatibility
  Scenario: Week numbering on 2036-12-29 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2036-12-29 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%g" | "37" |
      | "%V" | "01" |
      | "%G" | "2037" |
      | "%W" | "52" |
      | "%L" | "2037" |
      | "%U" | "52" |
      | "%J" | "2037-W01-1" |
      | "%u" | "1" |

  Scenario: Week numbering on 2005-01-01
    Given the object rendering profile
    And the date to render is "2005-01-01 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2004" |
      | "%W" | "53" |
      | "%L" | "2004" |
      | "%U" | "53" |
      | "%J" | "2004-W53-6" |
      | "%w" | "6" |
      | "%a" | "Sat" |
      | "%j" | "001" |

  @observed-compatibility
  Scenario: Week numbering on 2005-01-01 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2005-01-01 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%g" | "04" |
      | "%V" | "53" |
      | "%G" | "2004" |
      | "%W" | "53" |
      | "%L" | "2004" |
      | "%U" | "53" |
      | "%J" | "2004-W53-6" |
      | "%u" | "6" |

  Scenario: Week numbering on 0001-01-02
    Given the object rendering profile
    And the date to render is "0001-01-02 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "0001" |
      | "%W" | "01" |
      | "%L" | "0001" |
      | "%U" | "01" |
      | "%J" | "0001-W01-2" |
      | "%w" | "2" |
      | "%a" | "Tue" |
      | "%j" | "002" |

  @observed-compatibility @suspected-bug
  Scenario: Week numbering on 0001-01-02 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "0001-01-02 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%g" | "0g" |
      | "%V" | "01" |
      | "%G" | "0001" |
      | "%W" | "01" |
      | "%L" | "0001" |
      | "%U" | "52" |
      | "%J" | "0001-W01-2" |
      | "%u" | "2" |

  Scenario: Week numbering on 9999-12-30
    Given the object rendering profile
    And the date to render is "9999-12-30 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "9999" |
      | "%W" | "52" |
      | "%L" | "9999" |
      | "%U" | "52" |
      | "%J" | "9999-W52-4" |
      | "%w" | "4" |
      | "%a" | "Thu" |
      | "%j" | "364" |

  @observed-compatibility
  Scenario: Week numbering on 9999-12-30 in POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "9999-12-30 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%g" | "99" |
      | "%V" | "52" |
      | "%G" | "9999" |
      | "%W" | "52" |
      | "%L" | "9999" |
      | "%U" | "52" |
      | "%J" | "9999-W52-4" |
      | "%u" | "4" |

  Scenario: Week one starting January 1 and weeks starting Sunday
    Given the object rendering profile
    And the rendering setting "week1ofyear" is "jan1"
    And the rendering setting "firstday" is "7"
    And the date to render is "2040-01-01 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2040" |
      | "%W" | "01" |
      | "%L" | "2040" |
      | "%U" | "01" |
      | "%J" | "2040-W01-7" |
      | "%w" | "7" |
      | "%a" | "Sun" |
      | "%j" | "001" |
