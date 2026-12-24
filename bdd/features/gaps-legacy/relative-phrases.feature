@gaps-legacy @legacy @portable
Feature: Relative phrases read by the legacy engine

  English profile, US numeric order, local zone GMT, fixed clock 2040-02-28 10:20:30
  (a Tuesday), work week Monday to Friday 09:00-17:00. Each row is its own session;
  the settings or surroundings column changes the profile for that row.

  Scenario Outline: Weekday of a month counted from either end: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | last friday in October 2041 | [] | parse | ["last friday in October 2041"] | "2041102500:00:00" |
      | 1st monday of March 2041 | [] | parse | ["1st monday of March 2041"] | "2041030400:00:00" |
      | 2nd tuesday in June 2041 | [] | parse | ["2nd tuesday in June 2041"] | "2041061100:00:00" |
      | third sunday of November 2040 | [] | parse | ["third sunday of November 2040"] | "2040111800:00:00" |
      | 5th wednesday in August 2040 | [] | parse | ["5th wednesday in August 2040"] | "2040082900:00:00" |
      | last monday of december 40 | [] | parse | ["last monday of december 40"] | "2040123100:00:00" |
      | first friday in january | [] | parse | ["first friday in january"] | "2040010600:00:00" |
      | last sunday of february 2040 | [] | parse | ["last sunday of february 2040"] | "2040022600:00:00" |

  Scenario Outline: Last day of a named month: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | last day of October 2040 | [] | parse | ["last day of October 2040"] | "2040103100:00:00" |
      | last day in February 2041 | [] | parse | ["last day in February 2041"] | "2041022800:00:00" |
      | last day of February 40 | [] | parse | ["last day of February 40"] | "2040022900:00:00" |
      | last day of April | [] | parse | ["last day of April"] | "2040043000:00:00" |

  Scenario Outline: A weekday named alone or with a direction: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | friday | [] | parse | ["friday"] | "2040030200:00:00" |
      | next friday | [] | parse | ["next friday"] | "2040030200:00:00" |
      | last friday | [] | parse | ["last friday"] | "2040022400:00:00" |
      | previous monday | [] | parse | ["previous monday"] | "2040022700:00:00" |
      | next tuesday at 5pm | [] | parse | ["next tuesday at 5pm"] | "2040030617:00:00" |
      | last tuesday at 17:45:10 | [] | parse | ["last tuesday at 17:45:10"] | "2040022117:45:10" |
      | friday at noon | [] | parse | ["friday at noon"] | "2040030212:00:00" |
      | wednesday midnight | [] | parse | ["wednesday midnight"] | "2040022900:00:00" |

  Scenario Outline: The week or month next to the current one: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | next week | [] | parse | ["next week"] | "2040030600:00:00" |
      | last week | [] | parse | ["last week"] | "2040022100:00:00" |
      | next month | [] | parse | ["next month"] | "2040032800:00:00" |
      | last month | [] | parse | ["last month"] | "2040012800:00:00" |
      | previous week | [] | parse | ["previous week"] | "2040022100:00:00" |
      | next week at 7:30 | [] | parse | ["next week at 7:30"] | "2040030607:30:00" |
      | last week at 6pm | [] | parse | ["last week at 6pm"] | "2040022118:00:00" |
      | next month at noon | [] | parse | ["next month at noon"] | "2040032812:00:00" |
      | last month at 23:59:59 | [] | parse | ["last month at 23:59:59"] | "2040012823:59:59" |

  Scenario Outline: A count of units ahead or back with a clock time: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | in 2 days at 5pm | [] | parse | ["in 2 days at 5pm"] | "2040030117:00:00" |
      | 3 days later at 08:15 | [] | parse | ["3 days later at 08:15"] | "2040030208:15:00" |
      | 4 days ago at noon | [] | parse | ["4 days ago at noon"] | "2040022412:00:00" |
      | in 2 weeks at 5pm | [] | parse | ["in 2 weeks at 5pm"] | "2040031317:00:00" |
      | 3 weeks later at 08:15 | [] | parse | ["3 weeks later at 08:15"] | "2040032008:15:00" |
      | 4 weeks ago at noon | [] | parse | ["4 weeks ago at noon"] | "2040013112:00:00" |
      | in 2 months at 5pm | [] | parse | ["in 2 months at 5pm"] | "2040042817:00:00" |
      | 3 months later at 08:15 | [] | parse | ["3 months later at 08:15"] | "2040052808:15:00" |
      | 4 months ago at noon | [] | parse | ["4 months ago at noon"] | "2039102812:00:00" |

  Scenario Outline: A count of units without a clock time: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | in 2 days | [] | parse | ["in 2 days"] | "2040030110:20:30" |
      | 3 days later | [] | parse | ["3 days later"] | "2040030210:20:30" |
      | 4 days ago | [] | parse | ["4 days ago"] | "2040022410:20:30" |
      | in 2 weeks | [] | parse | ["in 2 weeks"] | "2040031310:20:30" |
      | 3 weeks ago | [] | parse | ["3 weeks ago"] | "2040020710:20:30" |
      | in 5 months | [] | parse | ["in 5 months"] | "2040072810:20:30" |
      | 2 months ago | [] | parse | ["2 months ago"] | "2039122810:20:30" |

  Scenario Outline: A weekday some weeks away: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | friday in 2 weeks | [] | parse | ["friday in 2 weeks"] | "2040031600:00:00" |
      | friday 2 weeks later | [] | parse | ["friday 2 weeks later"] | "2040031600:00:00" |
      | friday 3 weeks ago | [] | parse | ["friday 3 weeks ago"] | "2040021000:00:00" |
      | in 2 weeks on friday | [] | parse | ["in 2 weeks on friday"] | "2040031600:00:00" |
      | 2 weeks later on monday | [] | parse | ["2 weeks later on monday"] | "2040031200:00:00" |
      | 3 weeks ago on tuesday | [] | parse | ["3 weeks ago on tuesday"] | "2040020700:00:00" |
      | monday week | [] | parse | ["monday week"] | "2040030500:00:00" |
      | friday in 2 weeks at 09:30 | [] | parse | ["friday in 2 weeks at 09:30"] | "2040031609:30:00" |
      | 3 weeks ago on tuesday at noon | [] | parse | ["3 weeks ago on tuesday at noon"] | "2040020712:00:00" |

  Scenario Outline: One week from a named day: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | now week | [] | parse | ["now week"] | "2040030610:20:30" |
      | today week | [] | parse | ["today week"] | "2040030610:20:30" |
      | tomorrow week | [] | parse | ["tomorrow week"] | "2040030710:20:30" |
      | yesterday week | [] | parse | ["yesterday week"] | "2040030510:20:30" |
      | today week at 5pm | [] | parse | ["today week at 5pm"] | "2040030617:00:00" |
      | tomorrow week at 06:00 | [] | parse | ["tomorrow week at 06:00"] | "2040030706:00:00" |
      | now week at noon | [] | parse | ["now week at noon"] | "2040030612:00:00" |

  Scenario Outline: A day of the current month: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | 15th | [] | parse | ["15th"] | "2040021500:00:00" |
      | 1st | [] | parse | ["1st"] | "2040020100:00:00" |
      | twenty-first | [] | parse | ["twenty-first"] | "2040022100:00:00" |
      | 31st | [] | parse | ["31st"] | "" |
      | second | [] | parse | ["second"] | "2040020200:00:00" |

  Scenario Outline: The nth weekday of a year: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | 22nd sunday in 2041 | [] | parse | ["22nd sunday in 2041"] | "2041060200:00:00" |
      | 1st sunday in 2041 | [] | parse | ["1st sunday in 2041"] | "2041010600:00:00" |
      | 3 monday | [] | parse | ["3 monday"] | "2040011600:00:00" |
      | 2 friday 41 | [] | parse | ["2 friday 41"] | "2041011100:00:00" |
      | sunday week 22 in 2041 | [] | parse | ["sunday week 22 in 2041"] | "2041060200:00:00" |
      | sunday 22nd week in 2041 | [] | parse | ["sunday 22nd week in 2041"] | "2041060200:00:00" |
      | monday week 1 2041 | [] | parse | ["monday week 1 2041"] | "2040123100:00:00" |
      | friday 10th week | [] | parse | ["friday 10th week"] | "2040030900:00:00" |

  Scenario Outline: Named days with a clock time: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | today at 5pm | [] | parse | ["today at 5pm"] | "2040022817:00:00" |
      | now at 03:04:05 | [] | parse | ["now at 03:04:05"] | "2040022803:04:05" |
      | tomorrow at 17:00 | [] | parse | ["tomorrow at 17:00"] | "2040022917:00:00" |
      | yesterday at noon | [] | parse | ["yesterday at noon"] | "2040022712:00:00" |
      | today at midnight | [] | parse | ["today at midnight"] | "2040022800:00:00" |
      | epoch 100 | [] | parse | ["epoch 100"] | "1970010100:01:40" |
      | epoch -86400 | [] | parse | ["epoch -86400"] | "1969123100:00:00" |
      | epoch-60 | [] | parse | ["epoch-60"] | "1969123123:59:00" |
      | noon | [] | parse | ["noon"] | "2040022812:00:00" |
      | midnight | [] | parse | ["midnight"] | "2040022800:00:00" |
      | March 5 2040 noon | [] | parse | ["March 5 2040 noon"] | "2040030512:00:00" |
      | March 5 2040 midnight | [] | parse | ["March 5 2040 midnight"] | "2040030500:00:00" |
      | noon March 5 2040 | [] | parse | ["noon March 5 2040"] | "2040030512:00:00" |

  Scenario Outline: Relative words with the zone read again on every call: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | last friday in October 2041 | ["UpdateCurrTZ=1"] | parse | ["last friday in October 2041"] | "2041102500:00:00" |
      | 1st monday of March 2041 | ["UpdateCurrTZ=1"] | parse | ["1st monday of March 2041"] | "2041030400:00:00" |
      | 2nd tuesday in June 2041 | ["UpdateCurrTZ=1"] | parse | ["2nd tuesday in June 2041"] | "2041061100:00:00" |
      | third sunday of November 2040 | ["UpdateCurrTZ=1"] | parse | ["third sunday of November 2040"] | "2040111800:00:00" |
      | 5th wednesday in August 2040 | ["UpdateCurrTZ=1"] | parse | ["5th wednesday in August 2040"] | "2040082900:00:00" |
      | last monday of december 40 | ["UpdateCurrTZ=1"] | parse | ["last monday of december 40"] | "2040123100:00:00" |
      | first friday in january | ["UpdateCurrTZ=1"] | parse | ["first friday in january"] | "2040010600:00:00" |
      | last sunday of february 2040 | ["UpdateCurrTZ=1"] | parse | ["last sunday of february 2040"] | "2040022600:00:00" |
      | last day of October 2040 | ["UpdateCurrTZ=1"] | parse | ["last day of October 2040"] | "2040103100:00:00" |
      | last day in February 2041 | ["UpdateCurrTZ=1"] | parse | ["last day in February 2041"] | "2041022800:00:00" |
      | last day of February 40 | ["UpdateCurrTZ=1"] | parse | ["last day of February 40"] | "2040022900:00:00" |
      | last day of April | ["UpdateCurrTZ=1"] | parse | ["last day of April"] | "2040043000:00:00" |
      | friday | ["UpdateCurrTZ=1"] | parse | ["friday"] | "2040030200:00:00" |
      | next friday | ["UpdateCurrTZ=1"] | parse | ["next friday"] | "2040030200:00:00" |
      | last friday | ["UpdateCurrTZ=1"] | parse | ["last friday"] | "2040022400:00:00" |
      | previous monday | ["UpdateCurrTZ=1"] | parse | ["previous monday"] | "2040022700:00:00" |
      | next tuesday at 5pm | ["UpdateCurrTZ=1"] | parse | ["next tuesday at 5pm"] | "2040030617:00:00" |
      | last tuesday at 17:45:10 | ["UpdateCurrTZ=1"] | parse | ["last tuesday at 17:45:10"] | "2040022117:45:10" |
      | friday at noon | ["UpdateCurrTZ=1"] | parse | ["friday at noon"] | "2040030212:00:00" |
      | wednesday midnight | ["UpdateCurrTZ=1"] | parse | ["wednesday midnight"] | "2040022900:00:00" |
      | next week | ["UpdateCurrTZ=1"] | parse | ["next week"] | "2040030600:00:00" |
      | last week | ["UpdateCurrTZ=1"] | parse | ["last week"] | "2040022100:00:00" |
      | next month | ["UpdateCurrTZ=1"] | parse | ["next month"] | "2040032800:00:00" |
      | last month | ["UpdateCurrTZ=1"] | parse | ["last month"] | "2040012800:00:00" |
      | previous week | ["UpdateCurrTZ=1"] | parse | ["previous week"] | "2040022100:00:00" |
      | next week at 7:30 | ["UpdateCurrTZ=1"] | parse | ["next week at 7:30"] | "2040030607:30:00" |
      | last week at 6pm | ["UpdateCurrTZ=1"] | parse | ["last week at 6pm"] | "2040022118:00:00" |
      | next month at noon | ["UpdateCurrTZ=1"] | parse | ["next month at noon"] | "2040032812:00:00" |
      | last month at 23:59:59 | ["UpdateCurrTZ=1"] | parse | ["last month at 23:59:59"] | "2040012823:59:59" |
      | in 2 days at 5pm | ["UpdateCurrTZ=1"] | parse | ["in 2 days at 5pm"] | "2040030117:00:00" |
      | 3 days later at 08:15 | ["UpdateCurrTZ=1"] | parse | ["3 days later at 08:15"] | "2040030208:15:00" |
      | 4 days ago at noon | ["UpdateCurrTZ=1"] | parse | ["4 days ago at noon"] | "2040022412:00:00" |
      | in 2 weeks at 5pm | ["UpdateCurrTZ=1"] | parse | ["in 2 weeks at 5pm"] | "2040031317:00:00" |
      | 3 weeks later at 08:15 | ["UpdateCurrTZ=1"] | parse | ["3 weeks later at 08:15"] | "2040032008:15:00" |
      | 4 weeks ago at noon | ["UpdateCurrTZ=1"] | parse | ["4 weeks ago at noon"] | "2040013112:00:00" |
      | in 2 months at 5pm | ["UpdateCurrTZ=1"] | parse | ["in 2 months at 5pm"] | "2040042817:00:00" |
      | 3 months later at 08:15 | ["UpdateCurrTZ=1"] | parse | ["3 months later at 08:15"] | "2040052808:15:00" |
      | 4 months ago at noon | ["UpdateCurrTZ=1"] | parse | ["4 months ago at noon"] | "2039102812:00:00" |
      | in 2 days | ["UpdateCurrTZ=1"] | parse | ["in 2 days"] | "2040030110:20:30" |
      | 3 days later | ["UpdateCurrTZ=1"] | parse | ["3 days later"] | "2040030210:20:30" |
      | 4 days ago | ["UpdateCurrTZ=1"] | parse | ["4 days ago"] | "2040022410:20:30" |
      | in 2 weeks | ["UpdateCurrTZ=1"] | parse | ["in 2 weeks"] | "2040031310:20:30" |
      | 3 weeks ago | ["UpdateCurrTZ=1"] | parse | ["3 weeks ago"] | "2040020710:20:30" |
      | in 5 months | ["UpdateCurrTZ=1"] | parse | ["in 5 months"] | "2040072810:20:30" |
      | 2 months ago | ["UpdateCurrTZ=1"] | parse | ["2 months ago"] | "2039122810:20:30" |
      | friday in 2 weeks | ["UpdateCurrTZ=1"] | parse | ["friday in 2 weeks"] | "2040031600:00:00" |
      | friday 2 weeks later | ["UpdateCurrTZ=1"] | parse | ["friday 2 weeks later"] | "2040031600:00:00" |
      | friday 3 weeks ago | ["UpdateCurrTZ=1"] | parse | ["friday 3 weeks ago"] | "2040021000:00:00" |
      | in 2 weeks on friday | ["UpdateCurrTZ=1"] | parse | ["in 2 weeks on friday"] | "2040031600:00:00" |
      | 2 weeks later on monday | ["UpdateCurrTZ=1"] | parse | ["2 weeks later on monday"] | "2040031200:00:00" |
      | 3 weeks ago on tuesday | ["UpdateCurrTZ=1"] | parse | ["3 weeks ago on tuesday"] | "2040020700:00:00" |
      | monday week | ["UpdateCurrTZ=1"] | parse | ["monday week"] | "2040030500:00:00" |
      | friday in 2 weeks at 09:30 | ["UpdateCurrTZ=1"] | parse | ["friday in 2 weeks at 09:30"] | "2040031609:30:00" |
      | 3 weeks ago on tuesday at noon | ["UpdateCurrTZ=1"] | parse | ["3 weeks ago on tuesday at noon"] | "2040020712:00:00" |
      | now week | ["UpdateCurrTZ=1"] | parse | ["now week"] | "2040030610:20:30" |
      | today week | ["UpdateCurrTZ=1"] | parse | ["today week"] | "2040030610:20:30" |
      | tomorrow week | ["UpdateCurrTZ=1"] | parse | ["tomorrow week"] | "2040030710:20:30" |
      | yesterday week | ["UpdateCurrTZ=1"] | parse | ["yesterday week"] | "2040030510:20:30" |
      | today week at 5pm | ["UpdateCurrTZ=1"] | parse | ["today week at 5pm"] | "2040030617:00:00" |
      | tomorrow week at 06:00 | ["UpdateCurrTZ=1"] | parse | ["tomorrow week at 06:00"] | "2040030706:00:00" |
      | now week at noon | ["UpdateCurrTZ=1"] | parse | ["now week at noon"] | "2040030612:00:00" |
      | 15th | ["UpdateCurrTZ=1"] | parse | ["15th"] | "2040021500:00:00" |
      | 1st | ["UpdateCurrTZ=1"] | parse | ["1st"] | "2040020100:00:00" |
      | twenty-first | ["UpdateCurrTZ=1"] | parse | ["twenty-first"] | "2040022100:00:00" |
      | 31st | ["UpdateCurrTZ=1"] | parse | ["31st"] | "" |
      | second | ["UpdateCurrTZ=1"] | parse | ["second"] | "2040020200:00:00" |
      | 22nd sunday in 2041 | ["UpdateCurrTZ=1"] | parse | ["22nd sunday in 2041"] | "2041060200:00:00" |
      | 1st sunday in 2041 | ["UpdateCurrTZ=1"] | parse | ["1st sunday in 2041"] | "2041010600:00:00" |
      | 3 monday | ["UpdateCurrTZ=1"] | parse | ["3 monday"] | "2040011600:00:00" |
      | 2 friday 41 | ["UpdateCurrTZ=1"] | parse | ["2 friday 41"] | "2041011100:00:00" |
      | sunday week 22 in 2041 | ["UpdateCurrTZ=1"] | parse | ["sunday week 22 in 2041"] | "2041060200:00:00" |
      | sunday 22nd week in 2041 | ["UpdateCurrTZ=1"] | parse | ["sunday 22nd week in 2041"] | "2041060200:00:00" |
      | monday week 1 2041 | ["UpdateCurrTZ=1"] | parse | ["monday week 1 2041"] | "2040123100:00:00" |
      | friday 10th week | ["UpdateCurrTZ=1"] | parse | ["friday 10th week"] | "2040030900:00:00" |
      | today at 5pm | ["UpdateCurrTZ=1"] | parse | ["today at 5pm"] | "2040022817:00:00" |
      | now at 03:04:05 | ["UpdateCurrTZ=1"] | parse | ["now at 03:04:05"] | "2040022803:04:05" |
      | tomorrow at 17:00 | ["UpdateCurrTZ=1"] | parse | ["tomorrow at 17:00"] | "2040022917:00:00" |
      | yesterday at noon | ["UpdateCurrTZ=1"] | parse | ["yesterday at noon"] | "2040022712:00:00" |
      | today at midnight | ["UpdateCurrTZ=1"] | parse | ["today at midnight"] | "2040022800:00:00" |
      | epoch 100 | ["UpdateCurrTZ=1"] | parse | ["epoch 100"] | "1970010100:01:40" |
      | epoch -86400 | ["UpdateCurrTZ=1"] | parse | ["epoch -86400"] | "1969123100:00:00" |
      | epoch-60 | ["UpdateCurrTZ=1"] | parse | ["epoch-60"] | "1969123123:59:00" |
      | noon | ["UpdateCurrTZ=1"] | parse | ["noon"] | "2040022812:00:00" |
      | midnight | ["UpdateCurrTZ=1"] | parse | ["midnight"] | "2040022800:00:00" |
      | March 5 2040 noon | ["UpdateCurrTZ=1"] | parse | ["March 5 2040 noon"] | "2040030512:00:00" |
      | March 5 2040 midnight | ["UpdateCurrTZ=1"] | parse | ["March 5 2040 midnight"] | "2040030500:00:00" |
      | noon March 5 2040 | ["UpdateCurrTZ=1"] | parse | ["noon March 5 2040"] | "2040030512:00:00" |

  Scenario Outline: Weeks ahead of a relative day with the zone read again: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | tomorrow week | ["UpdateCurrTZ=1"] | parse | ["tomorrow week"] | "2040030710:20:30" |
      | today week at 5pm | ["UpdateCurrTZ=1"] | parse | ["today week at 5pm"] | "2040030617:00:00" |
      | friday week | ["UpdateCurrTZ=1"] | parse | ["friday week"] | "2040030900:00:00" |
      | next friday week | ["UpdateCurrTZ=1"] | parse | ["next friday week"] | "" |
      | 2 weeks ago friday | ["UpdateCurrTZ=1"] | parse | ["2 weeks ago friday"] | "2040021700:00:00" |
      | in 2 weeks on friday | ["UpdateCurrTZ=1"] | parse | ["in 2 weeks on friday"] | "2040031600:00:00" |
      | tomorrow at 5pm | ["UpdateCurrTZ=1"] | parse | ["tomorrow at 5pm"] | "2040022917:00:00" |
      | yesterday | ["UpdateCurrTZ=1"] | parse | ["yesterday"] | "2040022710:20:30" |
      | today | ["UpdateCurrTZ=1"] | parse | ["today"] | "2040022810:20:30" |
      | now | ["UpdateCurrTZ=1"] | parse | ["now"] | "2040022810:20:30" |
      | noon yesterday | ["UpdateCurrTZ=1"] | parse | ["noon yesterday"] | "2040022712:00:00" |

  Scenario Outline: Direction words that appear twice: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | in 2 days ago | [] | parse | ["in 2 days ago"] | "" |
      | 2 days ago later | [] | parse | ["2 days ago later"] | "" |
      | in 2 days later | [] | parse | ["in 2 days later"] | "" |
      | 3 weeks ago in | [] | parse | ["3 weeks ago in"] | "" |
      | 1 day before now | [] | parse | ["1 day before now"] | "" |
      | in 1 day before | [] | parse | ["in 1 day before"] | "" |
      | past 2 days ago | [] | parse | ["past 2 days ago"] | "" |
