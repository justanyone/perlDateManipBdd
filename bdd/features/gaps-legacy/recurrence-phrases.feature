@gaps-legacy @legacy @portable
Feature: Recurrences written in words

  English profile, US numeric order, local zone GMT, fixed clock 2040-02-28 10:20:30
  (a Tuesday), work week Monday to Friday 09:00-17:00. Each row is its own session;
  the settings or surroundings column changes the profile for that row.

  Scenario Outline: Text form of a worded recurrence: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | every day | [] | recurrence-text | ["every day"] | "0:0:0:1:0:0:0**2039123100:00:00*2040010100:00:00*2041010100:00:00" |
      | every 2nd day in 2041 | [] | recurrence-text | ["every 2nd day in 2041"] | "0:0:0:2:0:0:0**2040123100:00:00*2041010100:00:00*2042010100:00:00" |
      | every 3 days in june 2041 | [] | recurrence-text | ["every 3 days in june 2041"] | "0:0:0:3:0:0:0**2041053100:00:00*2041060100:00:00*2041070100:00:00" |
      | every day in june | [] | recurrence-text | ["every day in june"] | "0:0:0:1:0:0:0**2040053100:00:00*2040060100:00:00*2040070100:00:00" |
      | 2nd day of every month | [] | recurrence-text | ["2nd day of every month"] | "0:1:0*2:0:0:0**2040010100:00:00*2040010100:00:00*2041010100:00:00" |
      | 15th of every month in 2041 | [] | recurrence-text | ["15th of every month in 2041"] | "0:1:0*15:0:0:0**2041010100:00:00*2041010100:00:00*2042010100:00:00" |
      | 10 of each month | [] | recurrence-text | ["10 of each month"] | "0:1:0*10:0:0:0**2040010100:00:00*2040010100:00:00*2041010100:00:00" |
      | 2nd tuesday of every month | [] | recurrence-text | ["2nd tuesday of every month"] | "0:1*2:2:0:0:0**2040010100:00:00*2040010100:00:00*2041010100:00:00" |
      | last friday of every month in 2041 | [] | recurrence-text | ["last friday of every month in 2041"] | "0:1*-1:5:0:0:0**2041010100:00:00*2041010100:00:00*2042010100:00:00" |
      | every monday | [] | recurrence-text | ["every monday"] | "0:0:1*1:0:0:0**2039123100:00:00*2040010100:00:00*2041010100:00:00" |
      | every 2nd tuesday in june 2041 | [] | recurrence-text | ["every 2nd tuesday in june 2041"] | "0:0:2*2:0:0:0**2041053100:00:00*2041060100:00:00*2041070100:00:00" |
      | every friday in 2041 | [] | recurrence-text | ["every friday in 2041"] | "0:0:1*5:0:0:0**2040123100:00:00*2041010100:00:00*2042010100:00:00" |
      | every 3 sunday of march | [] | recurrence-text | ["every 3 sunday of march"] | "0:0:3*7:0:0:0**2040022900:00:00*2040030100:00:00*2040040100:00:00" |
      | every | [] | recurrence-text | ["every"] | "" |
      | every banana | [] | recurrence-text | ["every banana"] | "" |
      | tomorrow | [] | recurrence-text | ["tomorrow"] | "" |
      | 2nd tuesday of month | [] | recurrence-text | ["2nd tuesday of month"] | "" |

  Scenario Outline: Occurrences of a worded recurrence: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | every day in february 2041 | [] | recurrence | ["every day in february 2041"] | ["2041020100:00:00", "2041020200:00:00", "2041020300:00:00", "2041020400:00:00", "2041020500:00:00", "2041020600:00:00", "2041020700:00:00", "2041020800:00:00", "2041020900:00:00", "2041021000:00:00", "2041021100:00:00", "2041021200:00:00", "2041021300:00:00", "2041021400:00:00", "2041021500:00:00", "2041021600:00:00", "2041021700:00:00", "2041021800:00:00", "2041021900:00:00", "2041022000:00:00", "2041022100:00:00", "2041022200:00:00", "2041022300:00:00", "2041022400:00:00", "2041022500:00:00", "2041022600:00:00", "2041022700:00:00", "2041022800:00:00"] |
      | every 10th day in 2041 | [] | recurrence | ["every 10th day in 2041"] | ["2041011000:00:00", "2041012000:00:00", "2041013000:00:00", "2041020900:00:00", "2041021900:00:00", "2041030100:00:00", "2041031100:00:00", "2041032100:00:00", "2041033100:00:00", "2041041000:00:00", "2041042000:00:00", "2041043000:00:00", "2041051000:00:00", "2041052000:00:00", "2041053000:00:00", "2041060900:00:00", "2041061900:00:00", "2041062900:00:00", "2041070900:00:00", "2041071900:00:00", "2041072900:00:00", "2041080800:00:00", "2041081800:00:00", "2041082800:00:00", "2041090700:00:00", "2041091700:00:00", "2041092700:00:00", "2041100700:00:00", "2041101700:00:00", "2041102700:00:00", "2041110600:00:00", "2041111600:00:00", "2041112600:00:00", "2041120600:00:00", "2041121600:00:00", "2041122600:00:00"] |
      | 1st of every month | [] | recurrence | ["1st of every month"] | ["2040010100:00:00", "2040020100:00:00", "2040030100:00:00", "2040040100:00:00", "2040050100:00:00", "2040060100:00:00", "2040070100:00:00", "2040080100:00:00", "2040090100:00:00", "2040100100:00:00", "2040110100:00:00", "2040120100:00:00"] |
      | last friday of every month | [] | recurrence | ["last friday of every month"] | ["2040012700:00:00", "2040022400:00:00", "2040033000:00:00", "2040042700:00:00", "2040052500:00:00", "2040062900:00:00", "2040072700:00:00", "2040083100:00:00", "2040092800:00:00", "2040102600:00:00", "2040113000:00:00", "2040122800:00:00"] |
      | 2nd tuesday of every month in 2041 | [] | recurrence | ["2nd tuesday of every month in 2041"] | ["2041010800:00:00", "2041021200:00:00", "2041031200:00:00", "2041040900:00:00", "2041051400:00:00", "2041061100:00:00", "2041070900:00:00", "2041081300:00:00", "2041091000:00:00", "2041100800:00:00", "2041111200:00:00", "2041121000:00:00"] |
      | every 2nd monday in 2041 | [] | recurrence | ["every 2nd monday in 2041"] | ["2041011400:00:00", "2041012800:00:00", "2041021100:00:00", "2041022500:00:00", "2041031100:00:00", "2041032500:00:00", "2041040800:00:00", "2041042200:00:00", "2041050600:00:00", "2041052000:00:00", "2041060300:00:00", "2041061700:00:00", "2041070100:00:00", "2041071500:00:00", "2041072900:00:00", "2041081200:00:00", "2041082600:00:00", "2041090900:00:00", "2041092300:00:00", "2041100700:00:00", "2041102100:00:00", "2041110400:00:00", "2041111800:00:00", "2041120200:00:00", "2041121600:00:00", "2041123000:00:00"] |
      | every 2nd wednesday of march 2041 | [] | recurrence | ["every 2nd wednesday of march 2041"] | ["2041031300:00:00", "2041032700:00:00"] |

  Scenario Outline: A worded recurrence with explicit limits: <case>
    Given the legacy world <world>
    When the legacy operation "<operation>" is given <arguments>
    Then the legacy answer is <answer>

    Examples:
      | case | world | operation | arguments | answer |
      | day limits replace the phrase year | [] | recurrence | ["every monday in june 2041", null, "2040-03-01", "2040-03-31"] | ["2040030500:00:00", "2040031200:00:00", "2040031900:00:00", "2040032600:00:00"] |
      | start only | [] | recurrence | ["every friday in june 2041", null, "2041-06-10"] | ["2041061400:00:00", "2041062100:00:00", "2041062800:00:00"] |
      | end only | [] | recurrence | ["every friday in june 2041", null, null, "2041-06-10"] | ["2041060700:00:00"] |
      | month rule limited | [] | recurrence | ["3rd of every month", null, "2040-04-01", "2040-08-01"] | ["2040040300:00:00", "2040050300:00:00", "2040060300:00:00", "2040070300:00:00"] |
      | unreadable start | [] | recurrence | ["every monday", null, "not a date"] | [""] |
      | unreadable end | [] | recurrence | ["every monday", null, null, "not a date"] | [""] |
      | unreadable base | [] | recurrence | ["every monday", "not a date"] | [""] |
