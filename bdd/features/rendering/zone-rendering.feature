@rendering @portable @edge
Feature: Render zone, offset and epoch fields

  English ASCII text, local zone Etc/UTC unless stated, fixed clock 2040-02-28
  10:20:30, month-first numeric dates, omitted time midnight, weeks start on
  Monday and week one contains January 4. Patterns are rendered in row order.

  Scenario: Zone fields for a half-hour offset
    Given the object rendering profile
    And the local zone is "Asia/Kolkata"
    And the date to render is "2040-06-01 12:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Z" | "IST" |
      | "%z" | "+0530" |
      | "%N" | "+05:30:00" |
      | "%s" | "2222145000" |
      | "%o" | "2222164800" |
      | "%c" | "Fri Jun  1 12:00:00 2040" |
      | "%C" | "Fri Jun  1 12:00:00 IST 2040" |
      | "%u" | "Fri Jun  1 12:00:00 IST 2040" |
      | "%g" | "Fri, 01 Jun 2040 12:00:00 IST" |
      | "%O" | "2040-06-01T12:00:00" |

  Scenario: Zone fields for local mean time with seconds
    Given the object rendering profile
    And the local zone is "America/New_York"
    And the date to render is "1880-06-01 12:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Z" | "LMT" |
      | "%z" | "-045602" |
      | "%N" | "-04:56:02" |
      | "%s" | "-2826947038" |
      | "%o" | "-2826965038" |
      | "%c" | "Tue Jun  1 12:00:00 1880" |
      | "%C" | "Tue Jun  1 12:00:00 LMT 1880" |
      | "%u" | "Tue Jun  1 12:00:00 LMT 1880" |
      | "%g" | "Tue, 01 Jun 1880 12:00:00 LMT" |
      | "%O" | "1880-06-01T12:00:00" |

  Scenario: Zone fields for a negative offset with seconds
    Given the object rendering profile
    And the local zone is "Africa/Monrovia"
    And the date to render is "1970-01-01 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Z" | "MMT" |
      | "%z" | "-004430" |
      | "%N" | "-00:44:30" |
      | "%s" | "2670" |
      | "%o" | "0" |
      | "%c" | "Thu Jan  1 00:00:00 1970" |
      | "%C" | "Thu Jan  1 00:00:00 MMT 1970" |
      | "%u" | "Thu Jan  1 00:00:00 MMT 1970" |
      | "%g" | "Thu, 01 Jan 1970 00:00:00 MMT" |
      | "%O" | "1970-01-01T00:00:00" |

  Scenario: Zone fields for a negative half-hour before 1970
    Given the object rendering profile
    And the local zone is "America/St_Johns"
    And the date to render is "1969-12-31 23:59:59"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Z" | "NST" |
      | "%z" | "-0330" |
      | "%N" | "-03:30:00" |
      | "%s" | "12599" |
      | "%o" | "-1" |
      | "%c" | "Wed Dec 31 23:59:59 1969" |
      | "%C" | "Wed Dec 31 23:59:59 NST 1969" |
      | "%u" | "Wed Dec 31 23:59:59 NST 1969" |
      | "%g" | "Wed, 31 Dec 1969 23:59:59 NST" |
      | "%O" | "1969-12-31T23:59:59" |

  Scenario: Zone fields for a zone without a letter abbreviation
    Given the object rendering profile
    And the local zone is "Australia/Lord_Howe"
    And the date to render is "2040-01-01 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Z" | "+11" |
      | "%z" | "+1100" |
      | "%N" | "+11:00:00" |
      | "%s" | "2208949200" |
      | "%o" | "2208985200" |
      | "%c" | "Sun Jan  1 00:00:00 2040" |
      | "%C" | "Sun Jan  1 00:00:00 +11 2040" |
      | "%u" | "Sun Jan  1 00:00:00 +11 2040" |
      | "%g" | "Sun, 01 Jan 2040 00:00:00 +11" |
      | "%O" | "2040-01-01T00:00:00" |

  Scenario: Zone fields for a historical summer offset
    Given the object rendering profile
    And the local zone is "Europe/Dublin"
    And the date to render is "1930-01-01 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Z" | "GMT" |
      | "%z" | "+0000" |
      | "%N" | "+00:00:00" |
      | "%s" | "-1262304000" |
      | "%o" | "-1262300400" |
      | "%c" | "Wed Jan  1 00:00:00 1930" |
      | "%C" | "Wed Jan  1 00:00:00 GMT 1930" |
      | "%u" | "Wed Jan  1 00:00:00 GMT 1930" |
      | "%g" | "Wed, 01 Jan 1930 00:00:00 GMT" |
      | "%O" | "1930-01-01T00:00:00" |

  Scenario: Zone fields for the repeated autumn hour
    Given the object rendering profile
    And the local zone is "America/New_York"
    And the date to render is "2040-11-04 01:30:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Z" | "EST" |
      | "%z" | "-0500" |
      | "%N" | "-05:00:00" |
      | "%s" | "2235623400" |
      | "%o" | "2235605400" |
      | "%c" | "Sun Nov  4 01:30:00 2040" |
      | "%C" | "Sun Nov  4 01:30:00 EST 2040" |
      | "%u" | "Sun Nov  4 01:30:00 EST 2040" |
      | "%g" | "Sun, 04 Nov 2040 01:30:00 EST" |
      | "%O" | "2040-11-04T01:30:00" |

  Scenario: Zone fields for the first time after the spring gap
    Given the object rendering profile
    And the local zone is "America/New_York"
    And the date to render is "2040-03-11 03:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Z" | "EDT" |
      | "%z" | "-0400" |
      | "%N" | "-04:00:00" |
      | "%s" | "2215062000" |
      | "%o" | "2215044000" |
      | "%c" | "Sun Mar 11 03:00:00 2040" |
      | "%C" | "Sun Mar 11 03:00:00 EDT 2040" |
      | "%u" | "Sun Mar 11 03:00:00 EDT 2040" |
      | "%g" | "Sun, 11 Mar 2040 03:00:00 EDT" |
      | "%O" | "2040-03-11T03:00:00" |

  Scenario: The repeated autumn hour taken as daylight time
    Given the object rendering profile
    And the local zone is "America/New_York"
    And the date to render is "2040-11-04 01:30:00 EDT"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Z" | "EDT" |
      | "%z" | "-0400" |
      | "%s" | "2235619800" |
