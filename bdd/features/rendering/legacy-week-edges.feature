@rendering @portable @edge
Feature: Year-end week numbers and zone settings in compatibility rendering

  @observed-compatibility
  Scenario: Week fields on 2040-12-23, first week holds January 4
    Given the legacy rendering profile
    And the date to render is "2040-12-23"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2040" |
      | "%W" | "51" |
      | "%L" | "2040" |
      | "%U" | "52" |
      | "%J" | "2040-W51-7" |

  @observed-compatibility
  Scenario: Week fields on 2040-12-23, first week holds January 1
    Given the legacy rendering profile
    And the rendering setting "jan1week1" is "1"
    And the date to render is "2040-12-23"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2040" |
      | "%W" | "52" |
      | "%L" | "2040" |
      | "%U" | "52" |
      | "%J" | "2040-W52-7" |

  @observed-compatibility
  Scenario: Week fields on 2040-12-24, first week holds January 4
    Given the legacy rendering profile
    And the date to render is "2040-12-24"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2040" |
      | "%W" | "52" |
      | "%L" | "2040" |
      | "%U" | "52" |
      | "%J" | "2040-W52-1" |

  @observed-compatibility
  Scenario: Week fields on 2040-12-24, first week holds January 1
    Given the legacy rendering profile
    And the rendering setting "jan1week1" is "1"
    And the date to render is "2040-12-24"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2040" |
      | "%W" | "53" |
      | "%L" | "2040" |
      | "%U" | "52" |
      | "%J" | "2040-W53-1" |

  @observed-compatibility
  Scenario: Week fields on 2000-12-24, first week holds January 4
    Given the legacy rendering profile
    And the date to render is "2000-12-24"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2000" |
      | "%W" | "51" |
      | "%L" | "2000" |
      | "%U" | "52" |
      | "%J" | "2000-W51-7" |

  @observed-compatibility
  Scenario: Week fields on 2000-12-24, first week holds January 1
    Given the legacy rendering profile
    And the rendering setting "jan1week1" is "1"
    And the date to render is "2000-12-24"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2000" |
      | "%W" | "52" |
      | "%L" | "2000" |
      | "%U" | "53" |
      | "%J" | "2000-W52-7" |

  @observed-compatibility
  Scenario: Week fields on 2037-12-24, first week holds January 4
    Given the legacy rendering profile
    And the date to render is "2037-12-24"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2037" |
      | "%W" | "52" |
      | "%L" | "2037" |
      | "%U" | "51" |
      | "%J" | "2037-W52-4" |

  @observed-compatibility
  Scenario: Week fields on 2037-12-24, first week holds January 1
    Given the legacy rendering profile
    And the rendering setting "jan1week1" is "1"
    And the date to render is "2037-12-24"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2037" |
      | "%W" | "52" |
      | "%L" | "2037" |
      | "%U" | "52" |
      | "%J" | "2037-W52-4" |

  @observed-compatibility
  Scenario: Week fields on 2038-01-01, first week holds January 4
    Given the legacy rendering profile
    And the date to render is "2038-01-01"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2037" |
      | "%W" | "53" |
      | "%L" | "2037" |
      | "%U" | "52" |
      | "%J" | "2037-W53-5" |

  @observed-compatibility
  Scenario: Week fields on 2038-01-01, first week holds January 1
    Given the legacy rendering profile
    And the rendering setting "jan1week1" is "1"
    And the date to render is "2038-01-01"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2038" |
      | "%W" | "01" |
      | "%L" | "2038" |
      | "%U" | "01" |
      | "%J" | "2038-W01-5" |

  @observed-compatibility
  Scenario: Week fields on 2036-12-28, first week holds January 4
    Given the legacy rendering profile
    And the date to render is "2036-12-28"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2036" |
      | "%W" | "52" |
      | "%L" | "2036" |
      | "%U" | "53" |
      | "%J" | "2036-W52-7" |

  @observed-compatibility
  Scenario: Week fields on 2036-12-28, first week holds January 1
    Given the legacy rendering profile
    And the rendering setting "jan1week1" is "1"
    And the date to render is "2036-12-28"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2036" |
      | "%W" | "52" |
      | "%L" | "2037" |
      | "%U" | "01" |
      | "%J" | "2036-W52-7" |

  @observed-compatibility
  Scenario: Week fields on 2040-12-31, first week holds January 4
    Given the legacy rendering profile
    And the date to render is "2040-12-31"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2041" |
      | "%W" | "01" |
      | "%L" | "2041" |
      | "%U" | "01" |
      | "%J" | "2041-W01-1" |

  @observed-compatibility
  Scenario: Week fields on 2040-12-31, first week holds January 1
    Given the legacy rendering profile
    And the rendering setting "jan1week1" is "1"
    And the date to render is "2040-12-31"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2041" |
      | "%W" | "01" |
      | "%L" | "2041" |
      | "%U" | "01" |
      | "%J" | "2041-W01-1" |

  @observed-compatibility
  Scenario: Zone fields when conversion is ignored
    Given the legacy rendering profile
    And the rendering setting "ConvTZ" is "IGNORE"
    And the date to render is "2040-02-29 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Z" | "UTC" |
      | "%z" | "+0000" |

  @observed-compatibility
  Scenario: Zone fields for a numeric offset zone
    Given the legacy rendering profile
    And the rendering setting "TZ" is "+0500"
    And the date to render is "2040-02-29 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Z" | "+0500" |
      | "%z" | "+0500" |

  @observed-compatibility
  Scenario: Zone fields when converting to another zone
    Given the legacy rendering profile
    And the rendering setting "ConvTZ" is "+0500"
    And the date to render is "2040-02-29 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Z" | "+0500" |
      | "%z" | "+0500" |
