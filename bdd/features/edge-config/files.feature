@edge-config @portable @reference-observed
Feature: Configuration file text
  Layout of lines, order of settings, sections and holiday lines.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EC-FILE Layout of the lines of a configuration file, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    Given a configuration file with the text "<file>"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | file | text | result |
      | EC-FILE-001 | DateFormat=non-US | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-002 | DateFormat = non-US | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-003 | {U+0020}{U+0020}DateFormat = non-US{U+0020}{U+0020} | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-004 | {U+0009}DateFormat{U+0009}={U+0009}non-US | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-005 | dateformat=non-US | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-006 | DATEFORMAT=non-US | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-007 | DateFormat=NON-US | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-008 | {U+0020}# DateFormat=non-US | 3/4/2041 | 2041-03-04 00:00:00 |
      | EC-FILE-009 | DateFormat=non-US # trailing words | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-011 | DateFormat=non-US{U+000D} | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-012 | DateFormat=US{U+000D} | 3/4/2041 | 2041-03-04 00:00:00 |
      | EC-FILE-013 | {U+FEFF}DateFormat=non-US | 3/4/2041 | 2041-03-04 00:00:00 |
      | EC-FILE-014 | {U+000A}{U+000A}DateFormat=non-US{U+000A}{U+000A} | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-015 | DateFormat=non-US{U+000A}DateFormat=US | 3/4/2041 | 2041-03-04 00:00:00 |
      | EC-FILE-016 | DateFormat=US{U+000A}DateFormat=non-US | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-017 | DateFormat | 3/4/2041 | 2041-03-04 00:00:00 |
      | EC-FILE-018 | DateFormat: non-US | 3/4/2041 | 2041-03-04 00:00:00 |
      | EC-FILE-019 | DateFormat non-US | 3/4/2041 | 2041-03-04 00:00:00 |
      | EC-FILE-020 | nonsense{U+000A}DateFormat=non-US | 3/4/2041 | 2041-03-04 00:00:00 |
      | EC-FILE-021 | NoSuchName=1{U+000A}DateFormat=non-US | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-022 | FirstDay=9{U+000A}DateFormat=non-US | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-023 | *Conf{U+000A}DateFormat=non-US | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-024 | *CONF{U+000A}DateFormat=non-US | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-025 | *NoSuchSection{U+000A}DateFormat=non-US | 3/4/2041 | 2041-03-04 00:00:00 |
      | EC-FILE-026 | *Holidays{U+000A}DateFormat=non-US | 3/4/2041 | 2041-03-04 00:00:00 |
      | EC-FILE-027 | *Holidays{U+000A}1/2 = Sample Day{U+000A}*Conf{U+000A}DateFormat=non-US | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-028 | Defaults=1{U+000A}DateFormat=non-US | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-029 | DateFormat=non-US{U+000A}Defaults=1 | 3/4/2041 | 2041-03-04 00:00:00 |
      | EC-FILE-030 | Language=French | 3 août 2041 | 2041-08-03 00:00:00 |
      | EC-FILE-031 | Language=French{U+000A}Encoding=iso-8859-1 | 3 mars 2041 | 2041-03-03 00:00:00 |
      | EC-FILE-032 | Language=French{U+000A}Language=English | 3 March 2041 | 2041-03-03 00:00:00 |
      | EC-FILE-033 | {nothing} | 3/4/2041 | 2041-03-04 00:00:00 |
      | EC-FILE-034 | {U+0023}{U+0020}{9000 x n}{U+000A}DateFormat=non-US | 3/4/2041 | 2041-04-03 00:00:00 |
      | EC-FILE-035 | DateFormat{3000 x SPACE}= non-US | 3/4/2041 | 2041-04-03 00:00:00 |

  @suspected-bug
  Scenario Outline: EC-FILE Layout of the lines of a configuration file - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    Given a configuration file with the text "<file>"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | file | text | result | note |
      | EC-FILE-010 | DateFormat=US # trailing words | 3/4/2041 | 2041-04-03 00:00:00 | text after the value becomes part of the value, and any value but US means day first |

  Scenario Outline: EC-HOL Holiday lines read back by name, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    Given a configuration file with the text "<file>"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | file | text | result |
      | EC-HOL-001 | *Holidays{U+000A}1/2 = Sample Day | Sample Day | 2040-01-02 00:00:00 |
      | EC-HOL-004 | *Holidays{U+000A}1/2 = Sample Day | Sample Day 2041 | 2041-01-02 00:00:00 |
      | EC-HOL-005 | *Holidays{U+000A}1/2 = Sample Day | 2041 Sample Day | 2041-01-02 00:00:00 |
      | EC-HOL-006 | *Holidays{U+000A}1/2 = Sample Day | Sample Day 2041 noon | 2041-01-02 12:00:00 |
      | EC-HOL-008 | *Holidays{U+000A}2/29 = Leap Day | Leap Day | 2040-02-29 00:00:00 |
      | EC-HOL-010 | *Holidays{U+000A}2/29 = Leap Day | Leap Day 2044 | 2044-02-29 00:00:00 |
      | EC-HOL-011 | *Holidays{U+000A}last Monday in May = Late May | Late May 2041 | 2041-05-27 00:00:00 |
      | EC-HOL-013 | *Holidays{U+000A}1*0:0:0:0:0:0*EASTER = Spring Feast | Spring Feast 2041 | 2041-04-21 00:00:00 |
      | EC-HOL-014 | *Holidays{U+000A}1*0:0:0:0:0:0*EASTER,BD2 = Good Day | Good Day 2041 | 2041-04-19 00:00:00 |
      | EC-HOL-015 | *Holidays{U+000A}1/2 = Fête d'été | Fête d'été 2041 | 2041-01-02 00:00:00 |
      | EC-HOL-016 | *Holidays{U+000A}1/2 = 元日 | 元日 2041 | 2041-01-02 00:00:00 |
      | EC-HOL-017 | *Holidays{U+000A}1/2 = Friday | Friday | 2040-03-02 00:00:00 |
      | EC-HOL-018 | *Holidays{U+000A}1/2 = now | now | 2040-02-28 10:20:30 |
      | EC-HOL-019 | *Holidays{U+000A}1/2 = A.B(C)+ | A.B(C)+ 2041 | 2041-01-02 00:00:00 |
      | EC-HOL-020 | *Holidays{U+000A}1/2 = Day 7 | Day 7 2041 | 2041-01-02 00:00:00 |
      | EC-HOL-021 | *Holidays{U+000A}1/2 = Same{U+000A}3/4 = Same | Same | 2040-01-02 00:00:00 |
      | EC-HOL-022 | *Holidays{U+000A}4th Thursday in November = Harvest | Harvest 2041 | 2041-11-28 00:00:00 |
      | EC-HOL-023 | *Holidays{U+000A}1/2 = Alpha{U+000A}1/2 = Beta | Alpha 2041 | 2041-01-02 00:00:00 |
      | EC-HOL-024 | *Holidays{U+000A}1/2 = Alpha{U+000A}1/2 = Beta | Beta 2041 | 2041-01-02 00:00:00 |
      | EC-HOL-025 | *Holidays{U+000A}1/2 = Alpha{U+000A}3/4 = Beta | Beta 2041 | 2041-03-04 00:00:00 |
      | EC-HOL-027 | *Holidays{U+000A}2041-07-09 = Once | Once 2041 | 2041-07-09 00:00:00 |

  Scenario Outline: EC-HOL Holiday lines read back by name (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    Given a configuration file with the text "<file>"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | file | text |
      | EC-HOL-002 | *Holidays{U+000A}1/2 = Sample Day | sample day |
      | EC-HOL-003 | *Holidays{U+000A}1/2 = Sample Day | SAMPLE DAY 2041 |
      | EC-HOL-007 | *Holidays{U+000A}1/2 = Sample Day | Sample Day 41 |
      | EC-HOL-009 | *Holidays{U+000A}2/29 = Leap Day | Leap Day 2041 |
      | EC-HOL-026 | *Holidays{U+000A}2/30 = Never | Never |
      | EC-HOL-028 | *Holidays{U+000A}2041-07-09 = Once | Once |

  @observed-compatibility
  Scenario Outline: EC-HOL Holiday lines read back by name - readings that differ from plain expectation (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    Given a configuration file with the text "<file>"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | file | text | note |
      | EC-HOL-012 | *Holidays{U+000A}4th Thursday in November = Fourth | Fourth 2041 | a name that is also a number word is not looked up |
