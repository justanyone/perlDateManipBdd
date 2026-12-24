@rendering @portable @duration
Feature: Render durations with field patterns

  Delta fields are year, month, week, day, hour, minute, second.

  Scenario: Every single field
    Given the object rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the stored duration text is "1:2:3:4:5:6:7"
    And rendering each duration pattern gives:
      | pattern | text |
      | "%yv" | "1" |
      | "%Mv" | "2" |
      | "%wv" | "3" |
      | "%dv" | "4" |
      | "%hv" | "5" |
      | "%mv" | "6" |
      | "%sv" | "7" |
      | "%yyy" | "1" |
      | "%MMM" | "2" |
      | "%www" | "3" |
      | "%ddd" | "4" |
      | "%hhh" | "5" |
      | "%mmm" | "6" |
      | "%sss" | "7" |

  Scenario: Field ranges, sums and unknown forms
    Given the object rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the stored duration text is "1:2:3:4:5:6:7"
    And rendering each duration pattern gives:
      | pattern | text |
      | "%Dt" | "+1:2:+3:4:+5:6:7" |
      | "%Dyy" | "+1" |
      | "%DyM" | "+1:2" |
      | "%Dys" | "+1:2:+3:4:+5:6:7" |
      | "%Dwd" | "+3:4" |
      | "%Dhs" | "+5:6:7" |
      | "%Ddd" | "+4" |
      | "%Dsy" | "%Dsy" |
      | "%syy" | "31556952" |
      | "%.2yys" | "1.24" |
      | "%.0dhs" | "0" |
      | "%.3hms" | "0.102" |
      | "%dMy" | "%dMy" |
      | "%%" | "%" |
      | "%q" | "%q" |
      | "abc%" | "abc%" |
      | "%5" | "%5" |
      | "%10.3zz" | "%10.3zz" |

  Scenario: Sign, padding, width and precision of a positive value
    Given the object rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the stored duration text is "1:2:3:4:5:6:7"
    And rendering each duration pattern gives:
      | pattern | text |
      | "%+hv" | "+5" |
      | "%5hv" | "    5" |
      | "%05hv" | "00005" |
      | "%<5hv" | "    5" |
      | "%>5hv" | "5    " |
      | "%+05hv" | "+0005" |
      | "%+>6hv" | "+5    " |
      | "%+<6hv" | "    +5" |
      | "%.2hhh" | "5.00" |
      | "%8.3hhh" | "   5.000" |
      | "%6hms" | "0.1019" |
      | "%06hms" | "0.1019" |
      | "%>8hms" | "0.101944" |
      | "%+.1hms" | "+0.1" |
      | "%3hms" | "0.1" |
      | "%20Dt" | "    +1:2:+3:4:+5:6:7" |
      | "%>20Dt" | "+1:2:+3:4:+5:6:7    " |
      | "%+Dt" | "+1:+2:+3:+4:+5:+6:+7" |
      | "%+Dhs" | "+5:+6:+7" |
      | "%2Dt" | "+1:2:+3:4:+5:6:7" |
      | "%12Dhs" | "      +5:6:7" |
      | "%>12Dhs" | "+5:6:7      " |

  Scenario: Sign, padding, width and precision of a negative value
    Given the object rendering profile
    And the duration to render is "-1:2:3:4:5:6:7"
    Then the stored duration text is "-1:2:3:4:5:6:7"
    And rendering each duration pattern gives:
      | pattern | text |
      | "%+hv" | "-5" |
      | "%5hv" | "   -5" |
      | "%05hv" | "-0005" |
      | "%<5hv" | "   -5" |
      | "%>5hv" | "-5   " |
      | "%+05hv" | "-0005" |
      | "%+>6hv" | "-5    " |
      | "%+<6hv" | "    -5" |
      | "%.2hhh" | "-5.00" |
      | "%8.3hhh" | "  -5.000" |
      | "%6hms" | "-0.102" |
      | "%06hms" | "-0.102" |
      | "%>8hms" | "-0.10194" |
      | "%+.1hms" | "-0.1" |
      | "%3hms" | "-0.101944444444444" |
      | "%20Dt" | "    -1:2:-3:4:-5:6:7" |
      | "%>20Dt" | "-1:2:-3:4:-5:6:7    " |
      | "%+Dt" | "-1:-2:-3:-4:-5:-6:-7" |
      | "%+Dhs" | "-5:-6:-7" |
      | "%2Dt" | "-1:2:-3:4:-5:6:7" |
      | "%12Dhs" | "      -5:6:7" |
      | "%>12Dhs" | "-5:6:7      " |

  Scenario: Mixed field signs are normalized
    Given the object rendering profile
    And the duration to render is "0:0:0:0:1:-2:3"
    Then the stored duration text is "0:0:0:0:0:57:57"
    And rendering each duration pattern gives:
      | pattern | text |
      | "%Dt" | "+0:0:+0:0:+0:57:57" |
      | "%+Dt" | "+0:+0:+0:+0:+0:+57:+57" |
      | "%hv" | "0" |
      | "%mv" | "57" |
      | "%sv" | "57" |
      | "%.4hms" | "0.9658" |
      | "%+.4mhs" | "+57.9500" |
      | "%shs" | "3477" |

  Scenario: Fractions of a unit
    Given the object rendering profile
    And the duration to render is "0:0:0:0:1:30:0"
    Then the stored duration text is "0:0:0:0:1:30:0"
    And rendering each duration pattern gives:
      | pattern | text |
      | "%.4hhm" | "1.5000" |
      | "%hhs" | "1.5" |
      | "%.2dhs" | "0.06" |
      | "%.2hms" | "0.50" |
      | "%hv" | "1" |

  Scenario: Weeks and days
    Given the object rendering profile
    And the duration to render is "0:0:1:2:3:4:5"
    Then the stored duration text is "0:0:1:2:3:4:5"
    And rendering each duration pattern gives:
      | pattern | text |
      | "%.4wwd" | "1.2857" |
      | "%.4dwd" | "9.0000" |
      | "%.4hwh" | "219.0000" |
      | "%Dwh" | "+1:2:+3" |
      | "%Dwd" | "+1:2" |
      | "%Ddh" | "+2:+3" |

  Scenario: Years and months
    Given the object rendering profile
    And the duration to render is "1:6:0:0:0:0:0"
    Then the stored duration text is "1:6:0:0:0:0:0"
    And rendering each duration pattern gives:
      | pattern | text |
      | "%.4yyM" | "1.5000" |
      | "%.4MyM" | "18.0000" |
      | "%DyM" | "+1:6" |
      | "%.4dys" | "547.8637" |
      | "%.4yys" | "1.5000" |
      | "%.4ddd" | "0.0000" |

  Scenario: Business durations with a year part
    Given the object rendering profile
    And the duration to render is "1:6:2:3:4:5:6 business"
    Then the stored duration text is "1:6:2:3:4:5:6"
    And rendering each duration pattern gives:
      | pattern | text |
      | "%Dt" | "+1:6:+2:+3:4:5:6" |
      | "%.4dhs" | "0.5106" |
      | "%.4wwd" | "2.6000" |
      | "%.4yyM" | "1.5000" |
      | "%Dyw" | "+1:6:+2" |
      | "%Dwd" | "+2:+3" |
      | "%.4hhs" | "4.0850" |

  Scenario: Business durations with a week part
    Given the object rendering profile
    And the duration to render is "0:0:2:3:4:5:6 business"
    Then the stored duration text is "0:0:2:3:4:5:6"
    And rendering each duration pattern gives:
      | pattern | text |
      | "%Dt" | "+0:0:+2:+3:4:5:6" |
      | "%.4dhs" | "0.5106" |
      | "%.4wws" | "2.7021" |
      | "%Dwh" | "+2:+3:4" |
      | "%Dds" | "+3:4:5:6" |

  Scenario: Business ranges ending at months or reaching days
    Given the object rendering profile
    And the duration to render is "1:2:3:4:5:6:7 business"
    Then the stored duration text is "1:2:3:4:5:6:7"
    And rendering each duration pattern gives:
      | pattern | text |
      | "%DyM" | "+1:2" |
      | "%DMM" | "+2" |
      | "%Dyd" | "+1:2:+3:+4" |
      | "%Dyw" | "+1:2:+3" |
      | "%DMd" | "+2:+3:+4" |

  Scenario: A fractional input field
    Given the object rendering profile
    And the duration to render is "1.5:0:0:0:0:0:0"
    Then the stored duration text is "1:6:0:0:0:0:0"
    And rendering each duration pattern gives:
      | pattern | text |
      | "%Dt" | "+1:6:+0:0:+0:0:0" |
      | "%.2yyy" | "1.00" |
      | "%yv" | "1" |
      | "%Mv" | "6" |

  Scenario: A zero duration
    Given the object rendering profile
    And the duration to render is "0:0:0:0:0:0:0"
    Then the stored duration text is "0:0:0:0:0:0:0"
    And rendering each duration pattern gives:
      | pattern | text |
      | "%Dt" | "+0:0:+0:0:+0:0:0" |
      | "%+Dt" | "+0:+0:+0:+0:+0:+0:+0" |
      | "%hv" | "0" |
      | "%+hv" | "+0" |
      | "%5.2hhs" | " 0.00" |
      | "%05hv" | "00000" |
