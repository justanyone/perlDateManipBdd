@edge-parsing @portable @reference-observed
Feature: Dates written in English words
  Every ordinal day, month names in every order, weekday agreement and numbered weekdays.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EP-ORD Ordinal days in a written date, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-ORD-001 | October first 2041 | 2041-10-01 00:00:00 |
      | EP-ORD-002 | second October 2041 | 2041-10-02 00:00:00 |
      | EP-ORD-003 | October third 2041 | 2041-10-03 00:00:00 |
      | EP-ORD-004 | fourth October 2041 | 2041-10-04 00:00:00 |
      | EP-ORD-005 | October fifth 2041 | 2041-10-05 00:00:00 |
      | EP-ORD-006 | sixth October 2041 | 2041-10-06 00:00:00 |
      | EP-ORD-007 | October seventh 2041 | 2041-10-07 00:00:00 |
      | EP-ORD-008 | eighth October 2041 | 2041-10-08 00:00:00 |
      | EP-ORD-009 | October ninth 2041 | 2041-10-09 00:00:00 |
      | EP-ORD-010 | tenth October 2041 | 2041-10-10 00:00:00 |
      | EP-ORD-011 | October eleventh 2041 | 2041-10-11 00:00:00 |
      | EP-ORD-012 | twelfth October 2041 | 2041-10-12 00:00:00 |
      | EP-ORD-013 | October thirteenth 2041 | 2041-10-13 00:00:00 |
      | EP-ORD-014 | fourteenth October 2041 | 2041-10-14 00:00:00 |
      | EP-ORD-015 | October fifteenth 2041 | 2041-10-15 00:00:00 |
      | EP-ORD-016 | sixteenth October 2041 | 2041-10-16 00:00:00 |
      | EP-ORD-017 | October seventeenth 2041 | 2041-10-17 00:00:00 |
      | EP-ORD-018 | eighteenth October 2041 | 2041-10-18 00:00:00 |
      | EP-ORD-019 | October nineteenth 2041 | 2041-10-19 00:00:00 |
      | EP-ORD-020 | twentieth October 2041 | 2041-10-20 00:00:00 |
      | EP-ORD-021 | October twenty-first 2041 | 2041-10-21 00:00:00 |
      | EP-ORD-022 | twenty-second October 2041 | 2041-10-22 00:00:00 |
      | EP-ORD-023 | October twenty-third 2041 | 2041-10-23 00:00:00 |
      | EP-ORD-024 | twenty-fourth October 2041 | 2041-10-24 00:00:00 |
      | EP-ORD-025 | October twenty-fifth 2041 | 2041-10-25 00:00:00 |
      | EP-ORD-026 | twenty-sixth October 2041 | 2041-10-26 00:00:00 |
      | EP-ORD-027 | October twenty-seventh 2041 | 2041-10-27 00:00:00 |
      | EP-ORD-028 | twenty-eighth October 2041 | 2041-10-28 00:00:00 |
      | EP-ORD-029 | October twenty-ninth 2041 | 2041-10-29 00:00:00 |
      | EP-ORD-030 | thirtieth October 2041 | 2041-10-30 00:00:00 |
      | EP-ORD-031 | October thirty-first 2041 | 2041-10-31 00:00:00 |
      | EP-ORD-032 | 1st October 2041 | 2041-10-01 00:00:00 |
      | EP-ORD-033 | 2nd October 2041 | 2041-10-02 00:00:00 |
      | EP-ORD-034 | 3rd October 2041 | 2041-10-03 00:00:00 |
      | EP-ORD-035 | 4th October 2041 | 2041-10-04 00:00:00 |
      | EP-ORD-036 | 11th October 2041 | 2041-10-11 00:00:00 |
      | EP-ORD-037 | 12th October 2041 | 2041-10-12 00:00:00 |
      | EP-ORD-038 | 13th October 2041 | 2041-10-13 00:00:00 |
      | EP-ORD-039 | 21st October 2041 | 2041-10-21 00:00:00 |
      | EP-ORD-040 | 22nd October 2041 | 2041-10-22 00:00:00 |
      | EP-ORD-041 | 23rd October 2041 | 2041-10-23 00:00:00 |
      | EP-ORD-042 | 30th October 2041 | 2041-10-30 00:00:00 |
      | EP-ORD-043 | 31st October 2041 | 2041-10-31 00:00:00 |
      | EP-ORD-057 | 21ST October 2041 | 2041-10-21 00:00:00 |
      | EP-ORD-058 | Twenty-First October 2041 | 2041-10-21 00:00:00 |
      | EP-ORD-063 | 21st of October 2041 | 2041-10-21 00:00:00 |
      | EP-ORD-064 | 21st day of October 2041 | 2041-10-21 00:00:00 |
      | EP-ORD-067 | 21st of October, 2041 | 2041-10-21 00:00:00 |
      | EP-ORD-068 | one October 2041 | 2041-10-01 00:00:00 |

  Scenario Outline: EP-ORD Ordinal days in a written date (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-ORD-044 | 1th October 2041 |
      | EP-ORD-045 | 2st October 2041 |
      | EP-ORD-046 | 11st October 2041 |
      | EP-ORD-047 | 12nd October 2041 |
      | EP-ORD-048 | 23th October 2041 |
      | EP-ORD-049 | 31th October 2041 |
      | EP-ORD-050 | 32nd October 2041 |
      | EP-ORD-051 | 0th October 2041 |
      | EP-ORD-052 | 31st November 2041 |
      | EP-ORD-053 | thirty-first November 2041 |
      | EP-ORD-054 | thirty-second October 2041 |
      | EP-ORD-055 | zeroth October 2041 |
      | EP-ORD-056 | 21 st October 2041 |
      | EP-ORD-059 | twenty first October 2041 |
      | EP-ORD-060 | twentyfirst October 2041 |
      | EP-ORD-061 | the 21st October 2041 |
      | EP-ORD-062 | the 21st of October 2041 |
      | EP-ORD-065 | October the 21st 2041 |
      | EP-ORD-066 | October the 21st, 2041 |

  Scenario Outline: EP-FORM Month names, order and punctuation of a written date, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-FORM-001 | JAN 17 2041 | 2041-01-17 00:00:00 |
      | EP-FORM-002 | 17 january 2041 | 2041-01-17 00:00:00 |
      | EP-FORM-003 | 17-Jan-41 | 2041-01-17 00:00:00 |
      | EP-FORM-004 | FEB 17 2041 | 2041-02-17 00:00:00 |
      | EP-FORM-005 | 17 february 2041 | 2041-02-17 00:00:00 |
      | EP-FORM-006 | 17-Feb-41 | 2041-02-17 00:00:00 |
      | EP-FORM-007 | MAR 17 2041 | 2041-03-17 00:00:00 |
      | EP-FORM-008 | 17 march 2041 | 2041-03-17 00:00:00 |
      | EP-FORM-009 | 17-Mar-41 | 2041-03-17 00:00:00 |
      | EP-FORM-010 | APR 17 2041 | 2041-04-17 00:00:00 |
      | EP-FORM-011 | 17 april 2041 | 2041-04-17 00:00:00 |
      | EP-FORM-012 | 17-Apr-41 | 2041-04-17 00:00:00 |
      | EP-FORM-013 | MAY 17 2041 | 2041-05-17 00:00:00 |
      | EP-FORM-014 | 17 may 2041 | 2041-05-17 00:00:00 |
      | EP-FORM-015 | 17-May-41 | 2041-05-17 00:00:00 |
      | EP-FORM-016 | JUN 17 2041 | 2041-06-17 00:00:00 |
      | EP-FORM-017 | 17 june 2041 | 2041-06-17 00:00:00 |
      | EP-FORM-018 | 17-Jun-41 | 2041-06-17 00:00:00 |
      | EP-FORM-019 | JUL 17 2041 | 2041-07-17 00:00:00 |
      | EP-FORM-020 | 17 july 2041 | 2041-07-17 00:00:00 |
      | EP-FORM-021 | 17-Jul-41 | 2041-07-17 00:00:00 |
      | EP-FORM-022 | AUG 17 2041 | 2041-08-17 00:00:00 |
      | EP-FORM-023 | 17 august 2041 | 2041-08-17 00:00:00 |
      | EP-FORM-024 | 17-Aug-41 | 2041-08-17 00:00:00 |
      | EP-FORM-025 | SEP 17 2041 | 2041-09-17 00:00:00 |
      | EP-FORM-026 | 17 september 2041 | 2041-09-17 00:00:00 |
      | EP-FORM-027 | 17-Sep-41 | 2041-09-17 00:00:00 |
      | EP-FORM-028 | OCT 17 2041 | 2041-10-17 00:00:00 |
      | EP-FORM-029 | 17 october 2041 | 2041-10-17 00:00:00 |
      | EP-FORM-030 | 17-Oct-41 | 2041-10-17 00:00:00 |
      | EP-FORM-031 | NOV 17 2041 | 2041-11-17 00:00:00 |
      | EP-FORM-032 | 17 november 2041 | 2041-11-17 00:00:00 |
      | EP-FORM-033 | 17-Nov-41 | 2041-11-17 00:00:00 |
      | EP-FORM-034 | DEC 17 2041 | 2041-12-17 00:00:00 |
      | EP-FORM-035 | 17 december 2041 | 2041-12-17 00:00:00 |
      | EP-FORM-036 | 17-Dec-41 | 2041-12-17 00:00:00 |
      | EP-FORM-037 | Sept 17 2041 | 2041-09-17 00:00:00 |
      | EP-FORM-038 | SEPT. 17 2041 | 2041-09-17 00:00:00 |
      | EP-FORM-039 | Oct. 17, 2041 | 2041-10-17 00:00:00 |
      | EP-FORM-043 | Oct17 2041 | 2041-10-17 00:00:00 |
      | EP-FORM-044 | Oct17,2041 | 2041-10-17 00:00:00 |
      | EP-FORM-045 | 17Oct2041 | 2041-10-17 00:00:00 |
      | EP-FORM-046 | 17 Oct2041 | 2041-10-17 00:00:00 |
      | EP-FORM-047 | Oct 172041 | 2041-10-17 00:00:00 |
      | EP-FORM-048 | 2041Oct17 | 2041-10-17 00:00:00 |
      | EP-FORM-049 | 2041-Oct-17 | 2041-10-17 00:00:00 |
      | EP-FORM-050 | 2041/Oct/17 | 2041-10-17 00:00:00 |
      | EP-FORM-051 | Oct/17/2041 | 2041-10-17 00:00:00 |
      | EP-FORM-052 | Oct-17-2041 | 2041-10-17 00:00:00 |
      | EP-FORM-054 | Oct 17 41 | 2041-10-17 00:00:00 |
      | EP-FORM-055 | Oct 7 41 | 2041-10-07 00:00:00 |
      | EP-FORM-056 | 17 Oct 41 | 2041-10-17 00:00:00 |
      | EP-FORM-060 | Oct 17 0041 | 0041-10-17 00:00:00 |
      | EP-FORM-062 | Oct 17 | 2040-10-17 00:00:00 |
      | EP-FORM-063 | 17 Oct | 2040-10-17 00:00:00 |
      | EP-FORM-065 | Oct 2041 | 2041-10-20 00:00:00 |
      | EP-FORM-068 | 17 | 1700-01-01 00:00:00 |
      | EP-FORM-069 | 2041 17 Oct | 2041-10-17 00:00:00 |
      | EP-FORM-070 | 2041 Oct 17 | 2041-10-17 00:00:00 |
      | EP-FORM-074 | Oct  17   2041 | 2041-10-17 00:00:00 |
      | EP-FORM-075 | Oct 17 , 2041 | 2041-10-17 00:00:00 |
      | EP-FORM-076 | Oct 17,, 2041 | 2041-10-17 00:00:00 |
      | EP-FORM-078 | , Oct 17 2041 , | 2041-10-17 00:00:00 |
      | EP-FORM-080 | Oct.17.41 | 2041-10-17 00:00:00 |
      | EP-FORM-081 | {U+0020}{U+0020}Oct 17 2041 | 2041-10-17 00:00:00 |
      | EP-FORM-082 | Oct 17 2041{U+0020} | 2041-10-17 00:00:00 |
      | EP-FORM-083 | Oct{U+0009}17{U+0009}2041 | 2041-10-17 00:00:00 |
      | EP-FORM-084 | Oct{U+000A}17{U+000A}2041 | 2041-10-17 00:00:00 |
      | EP-FORM-085 | Oct{U+00A0}17{U+00A0}2041 | 2041-10-17 00:00:00 |
      | EP-FORM-086 | Oct 17 2041{U+000A} | 2041-10-17 00:00:00 |
      | EP-FORM-089 | October 17 in 2041 | 2041-10-17 00:00:00 |
      | EP-FORM-090 | Oct 17 of 2041 | 2041-10-17 00:00:00 |

  Scenario Outline: EP-FORM Month names, order and punctuation of a written date (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-FORM-040 | Octob 17 2041 |
      | EP-FORM-041 | Ocotber 17 2041 |
      | EP-FORM-042 | 0ctober 17 2041 |
      | EP-FORM-053 | Oct 17 '41 |
      | EP-FORM-057 | 41 Oct 17 |
      | EP-FORM-058 | Oct 17 1 |
      | EP-FORM-059 | Oct 17 104 |
      | EP-FORM-061 | Oct 17 20410 |
      | EP-FORM-064 | Oct 41 |
      | EP-FORM-066 | 2041 Oct |
      | EP-FORM-067 | October |
      | EP-FORM-071 | 17 2041 Oct |
      | EP-FORM-072 | Oct 17 Nov 2041 |
      | EP-FORM-073 | Oct 17 18 2041 |
      | EP-FORM-079 | Oct 17 2041. |
      | EP-FORM-087 | Oct 17 2041 AD |
      | EP-FORM-088 | Oct 17 2041 BC |

  @suspected-bug
  Scenario Outline: EP-FORM Month names, order and punctuation of a written date - suspected defects (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EP-FORM-077 | Oct 17,2041 | the comma between digits is taken as a fraction mark |

  Scenario Outline: EP-DOW A weekday beside a written date must agree with it, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-DOW-001 | Monday, 14 October 2041 | 2041-10-14 00:00:00 |
      | EP-DOW-003 | Mon Oct 14 2041 | 2041-10-14 00:00:00 |
      | EP-DOW-004 | 2041-10-14 Monday | 2041-10-14 00:00:00 |
      | EP-DOW-005 | Tuesday, 15 October 2041 | 2041-10-15 00:00:00 |
      | EP-DOW-007 | Tue Oct 15 2041 | 2041-10-15 00:00:00 |
      | EP-DOW-008 | 2041-10-15 Tuesday | 2041-10-15 00:00:00 |
      | EP-DOW-009 | Wednesday, 16 October 2041 | 2041-10-16 00:00:00 |
      | EP-DOW-011 | Wed Oct 16 2041 | 2041-10-16 00:00:00 |
      | EP-DOW-012 | 2041-10-16 Wednesday | 2041-10-16 00:00:00 |
      | EP-DOW-013 | Thursday, 17 October 2041 | 2041-10-17 00:00:00 |
      | EP-DOW-015 | Thu Oct 17 2041 | 2041-10-17 00:00:00 |
      | EP-DOW-016 | 2041-10-17 Thursday | 2041-10-17 00:00:00 |
      | EP-DOW-017 | Friday, 18 October 2041 | 2041-10-18 00:00:00 |
      | EP-DOW-019 | Fri Oct 18 2041 | 2041-10-18 00:00:00 |
      | EP-DOW-020 | 2041-10-18 Friday | 2041-10-18 00:00:00 |
      | EP-DOW-021 | Saturday, 19 October 2041 | 2041-10-19 00:00:00 |
      | EP-DOW-023 | Sat Oct 19 2041 | 2041-10-19 00:00:00 |
      | EP-DOW-024 | 2041-10-19 Saturday | 2041-10-19 00:00:00 |
      | EP-DOW-025 | Sunday, 20 October 2041 | 2041-10-20 00:00:00 |
      | EP-DOW-027 | Sun Oct 20 2041 | 2041-10-20 00:00:00 |
      | EP-DOW-028 | 2041-10-20 Sunday | 2041-10-20 00:00:00 |
      | EP-DOW-029 | Mon. Oct 14 2041 | 2041-10-14 00:00:00 |
      | EP-DOW-030 | Oct 14 2041 Monday | 2041-10-14 00:00:00 |
      | EP-DOW-031 | Oct 14 Monday 2041 | 2041-10-14 00:00:00 |
      | EP-DOW-037 | Thur Oct 17 2041 | 2041-10-17 00:00:00 |
      | EP-DOW-039 | Tues Oct 15 2041 | 2041-10-15 00:00:00 |
      | EP-DOW-040 | M Oct 14 2041 | 2041-10-14 00:00:00 |
      | EP-DOW-041 | W Oct 16 2041 | 2041-10-16 00:00:00 |
      | EP-DOW-042 | on Monday, Oct 14 2041 | 2041-10-14 00:00:00 |
      | EP-DOW-043 | Monday 14:00 Oct 14 2041 | 2041-10-14 14:00:00 |
      | EP-DOW-045 | Mon, 14 Oct 2041 13:14:15 +0000 | 2041-10-14 13:14:15 |
      | EP-DOW-046 | Mon, 14 Oct 2041 13:14:15 GMT | 2041-10-14 13:14:15 |
      | EP-DOW-047 | Mon Oct 14 13:14:15 2041 | 2041-10-14 13:14:15 |
      | EP-DOW-048 | Mon Oct 14 13:14:15 UTC 2041 | 2041-10-14 13:14:15 |
      | EP-DOW-049 | Monday, 14-Oct-41 13:14:15 GMT | 2041-10-14 13:14:15 |
      | EP-DOW-050 | 14/Oct/2041:13:14:15 +0000 | 2041-10-14 13:14:15 |
      | EP-DOW-054 | Wednesday Feb 29 2040 | 2040-02-29 00:00:00 |

  Scenario Outline: EP-DOW A weekday beside a written date must agree with it (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-DOW-002 | Tuesday, 14 October 2041 |
      | EP-DOW-006 | Wednesday, 15 October 2041 |
      | EP-DOW-010 | Thursday, 16 October 2041 |
      | EP-DOW-014 | Friday, 17 October 2041 |
      | EP-DOW-018 | Saturday, 18 October 2041 |
      | EP-DOW-022 | Sunday, 19 October 2041 |
      | EP-DOW-026 | Monday, 20 October 2041 |
      | EP-DOW-032 | Oct 14 2041 (Mon) |
      | EP-DOW-033 | Mon Mon Oct 14 2041 |
      | EP-DOW-034 | Mon Tue Oct 14 2041 |
      | EP-DOW-035 | Mond Oct 14 2041 |
      | EP-DOW-036 | Weds Oct 16 2041 |
      | EP-DOW-044 | Monday the 14th October 2041 |
      | EP-DOW-051 | 2041-10-14T13:14:15Z Monday |
      | EP-DOW-052 | Monday 2041-10-14T13:14:15 |
      | EP-DOW-053 | Tuesday 2041-10-14 |
      | EP-DOW-055 | Thursday Feb 29 2040 |

  @suspected-bug
  Scenario Outline: EP-DOW A weekday beside a written date must agree with it - suspected defects (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EP-DOW-038 | Thurs Oct 17 2041 | a usual English abbreviation is missing; expected 2041-10-17 00:00:00 |

  Scenario Outline: EP-NTH Numbered weekdays of a month and of a year, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-NTH-001 | first Monday in February 2041 | 2041-02-04 00:00:00 |
      | EP-NTH-002 | 2nd Monday in March 2041 | 2041-03-11 00:00:00 |
      | EP-NTH-003 | third Monday in April 2041 | 2041-04-15 00:00:00 |
      | EP-NTH-004 | 4th Monday in May 2041 | 2041-05-27 00:00:00 |
      | EP-NTH-006 | last Monday in March 2041 | 2041-03-25 00:00:00 |
      | EP-NTH-007 | 52nd Monday in 2041 | 2041-12-30 00:00:00 |
      | EP-NTH-009 | last Monday in 2041 | 2041-12-30 00:00:00 |
      | EP-NTH-010 | first Tuesday of July 2041 | 2041-07-02 00:00:00 |
      | EP-NTH-011 | 2nd Tuesday of August 2041 | 2041-08-13 00:00:00 |
      | EP-NTH-012 | third Tuesday of September 2041 | 2041-09-17 00:00:00 |
      | EP-NTH-013 | 4th Tuesday of October 2041 | 2041-10-22 00:00:00 |
      | EP-NTH-015 | last Tuesday in April 2041 | 2041-04-30 00:00:00 |
      | EP-NTH-016 | 52nd Tuesday in 2041 | 2041-12-24 00:00:00 |
      | EP-NTH-017 | 53rd Tuesday in 2041 | 2041-12-31 00:00:00 |
      | EP-NTH-019 | first Wednesday in December 2041 | 2041-12-04 00:00:00 |
      | EP-NTH-020 | 2nd Wednesday in January 2041 | 2041-01-09 00:00:00 |
      | EP-NTH-021 | third Wednesday in February 2041 | 2041-02-20 00:00:00 |
      | EP-NTH-022 | 4th Wednesday in March 2041 | 2041-03-27 00:00:00 |
      | EP-NTH-024 | last Wednesday in May 2041 | 2041-05-29 00:00:00 |
      | EP-NTH-025 | 52nd Wednesday in 2041 | 2041-12-25 00:00:00 |
      | EP-NTH-027 | last Wednesday in 2041 | 2041-12-25 00:00:00 |
      | EP-NTH-028 | first Thursday of May 2041 | 2041-05-02 00:00:00 |
      | EP-NTH-029 | 2nd Thursday of June 2041 | 2041-06-13 00:00:00 |
      | EP-NTH-030 | third Thursday of July 2041 | 2041-07-18 00:00:00 |
      | EP-NTH-031 | 4th Thursday of August 2041 | 2041-08-22 00:00:00 |
      | EP-NTH-033 | last Thursday in June 2041 | 2041-06-27 00:00:00 |
      | EP-NTH-034 | 52nd Thursday in 2041 | 2041-12-26 00:00:00 |
      | EP-NTH-036 | last Thursday in 2041 | 2041-12-26 00:00:00 |
      | EP-NTH-037 | first Friday in October 2041 | 2041-10-04 00:00:00 |
      | EP-NTH-038 | 2nd Friday in November 2041 | 2041-11-08 00:00:00 |
      | EP-NTH-039 | third Friday in December 2041 | 2041-12-20 00:00:00 |
      | EP-NTH-040 | 4th Friday in January 2041 | 2041-01-25 00:00:00 |
      | EP-NTH-042 | last Friday in July 2041 | 2041-07-26 00:00:00 |
      | EP-NTH-043 | 52nd Friday in 2041 | 2041-12-27 00:00:00 |
      | EP-NTH-045 | last Friday in 2041 | 2041-12-27 00:00:00 |
      | EP-NTH-046 | first Saturday of March 2041 | 2041-03-02 00:00:00 |
      | EP-NTH-047 | 2nd Saturday of April 2041 | 2041-04-13 00:00:00 |
      | EP-NTH-048 | third Saturday of May 2041 | 2041-05-18 00:00:00 |
      | EP-NTH-049 | 4th Saturday of June 2041 | 2041-06-22 00:00:00 |
      | EP-NTH-051 | last Saturday in August 2041 | 2041-08-31 00:00:00 |
      | EP-NTH-052 | 52nd Saturday in 2041 | 2041-12-28 00:00:00 |
      | EP-NTH-054 | last Saturday in 2041 | 2041-12-28 00:00:00 |
      | EP-NTH-055 | first Sunday in August 2041 | 2041-08-04 00:00:00 |
      | EP-NTH-056 | 2nd Sunday in September 2041 | 2041-09-08 00:00:00 |
      | EP-NTH-057 | third Sunday in October 2041 | 2041-10-20 00:00:00 |
      | EP-NTH-058 | 4th Sunday in November 2041 | 2041-11-24 00:00:00 |
      | EP-NTH-059 | fifth Sunday in December 2041 | 2041-12-29 00:00:00 |
      | EP-NTH-060 | last Sunday in September 2041 | 2041-09-29 00:00:00 |
      | EP-NTH-061 | 52nd Sunday in 2041 | 2041-12-29 00:00:00 |
      | EP-NTH-063 | last Sunday in 2041 | 2041-12-29 00:00:00 |
      | EP-NTH-067 | last day in February 2041 | 2041-02-28 00:00:00 |
      | EP-NTH-068 | last day in February 2044 | 2044-02-29 00:00:00 |
      | EP-NTH-069 | last day of December 2041 | 2041-12-31 00:00:00 |
      | EP-NTH-071 | first day of March 2041 | 2041-03-01 00:00:00 |
      | EP-NTH-072 | first day in March 2041 | 2041-03-01 00:00:00 |
      | EP-NTH-074 | last Monday March 2041 | 2041-03-25 00:00:00 |
      | EP-NTH-077 | last Mon in Mar 2041 | 2041-03-25 00:00:00 |
      | EP-NTH-080 | last Monday in March 41 | 2041-03-25 00:00:00 |
      | EP-NTH-081 | last Monday in March | 2040-03-26 00:00:00 |
      | EP-NTH-082 | last Monday in March 2041 at 9:15 | 2041-03-25 09:15:00 |
      | EP-NTH-083 | 9:15 last Monday in March 2041 | 2041-03-25 09:15:00 |

  Scenario Outline: EP-NTH Numbered weekdays of a month and of a year (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-NTH-005 | fifth Monday in June 2041 |
      | EP-NTH-014 | fifth Tuesday of November 2041 |
      | EP-NTH-023 | fifth Wednesday in April 2041 |
      | EP-NTH-032 | fifth Thursday of September 2041 |
      | EP-NTH-041 | fifth Friday in February 2041 |
      | EP-NTH-050 | fifth Saturday of July 2041 |
      | EP-NTH-064 | 0th Monday in March 2041 |
      | EP-NTH-065 | 6th Monday in March 2041 |
      | EP-NTH-066 | last Monday in Marchember 2041 |
      | EP-NTH-070 | last day in 2041 |
      | EP-NTH-073 | last day |
      | EP-NTH-076 | last weekday in March 2041 |
      | EP-NTH-079 | 2nd to last Monday in March 2041 |

  @suspected-bug
  Scenario Outline: EP-NTH Numbered weekdays of a month and of a year - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EP-NTH-008 | 53rd Monday in 2041 | 2042-01-06 00:00:00 | the count runs into the next year; expected a refusal |
      | EP-NTH-018 | last Tuesday in 2041 | 2041-12-24 00:00:00 | a year that ends on the asked weekday gives the day one week early; expected 2041-12-31 00:00:00 |
      | EP-NTH-026 | 53rd Wednesday in 2041 | 2042-01-01 00:00:00 | the count runs into the next year; expected a refusal |
      | EP-NTH-035 | 53rd Thursday in 2041 | 2042-01-02 00:00:00 | the count runs into the next year; expected a refusal |
      | EP-NTH-044 | 53rd Friday in 2041 | 2042-01-03 00:00:00 | the count runs into the next year; expected a refusal |
      | EP-NTH-053 | 53rd Saturday in 2041 | 2042-01-04 00:00:00 | the count runs into the next year; expected a refusal |
      | EP-NTH-062 | 53rd Sunday in 2041 | 2042-01-05 00:00:00 | the count runs into the next year; expected a refusal |

  @observed-compatibility
  Scenario Outline: EP-NTH Numbered weekdays of a month and of a year - readings that differ from plain expectation (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EP-NTH-075 | 1st Monday March 2041 | the joining word is required |

  @suspected-bug
  Scenario Outline: EP-NTH Numbered weekdays of a month and of a year - suspected defects (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EP-NTH-078 | LAST MONDAY IN MARCH 2041 | the joining word is read in lower case only; expected 2041-03-25 00:00:00 |

  Scenario Outline: EP-WKTEXT A weekday of a numbered week, in words, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-WKTEXT-001 | Monday week 1 in 2041 | 2040-12-31 00:00:00 |
      | EP-WKTEXT-002 | Tuesday week 52 in 2041 | 2041-12-24 00:00:00 |
      | EP-WKTEXT-003 | Wednesday week 1 in 2043 | 2042-12-31 00:00:00 |
      | EP-WKTEXT-004 | Thursday week 53 in 2043 | 2043-12-31 00:00:00 |
      | EP-WKTEXT-005 | Friday week 1 in 2037 | 2037-01-02 00:00:00 |
      | EP-WKTEXT-006 | Saturday week 53 in 2037 | 2038-01-02 00:00:00 |
      | EP-WKTEXT-007 | Sunday week 26 in 2041 | 2041-06-30 00:00:00 |
      | EP-WKTEXT-010 | Sunday 22nd week in 2041 | 2041-06-02 00:00:00 |
      | EP-WKTEXT-011 | Sunday twenty-second week in 2041 | 2041-06-02 00:00:00 |
      | EP-WKTEXT-012 | 22nd week Sunday 2041 | 2041-06-02 00:00:00 |
      | EP-WKTEXT-013 | Sunday week 22 2041 | 2041-06-02 00:00:00 |
      | EP-WKTEXT-014 | Sunday, week 22, 2041 | 2041-06-02 00:00:00 |
      | EP-WKTEXT-015 | Sunday week 22 | 2040-06-03 00:00:00 |
      | EP-WKTEXT-017 | week 22 Sunday in 2041 | 2041-06-02 00:00:00 |

  @suspected-bug
  Scenario Outline: EP-WKTEXT A weekday of a numbered week, in words - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EP-WKTEXT-008 | Sunday week 53 in 2041 | 2042-01-05 00:00:00 | the week does not exist in that year; expected a refusal |
      | EP-WKTEXT-009 | Sunday week 54 in 2043 | 2044-01-10 00:00:00 | the week does not exist in that year; expected a refusal |

  Scenario Outline: EP-WKTEXT A weekday of a numbered week, in words (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-WKTEXT-016 | week 22 in 2041 |

  Scenario Outline: EP-CASE Letter case of the small joining words, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-CASE-001 | Last Monday in March 2041 | 2041-03-25 00:00:00 |
      | EP-CASE-002 | LAST monday in MARCH 2041 | 2041-03-25 00:00:00 |
      | EP-CASE-005 | 2039-03-04 at 5:00 | 2039-03-04 05:00:00 |
      | EP-CASE-008 | on Monday | 2040-02-27 00:00:00 |
      | EP-CASE-010 | 17 OCTOBER 2041 5PM | 2041-10-17 17:00:00 |
      | EP-CASE-012 | FRIDAY WEEK 10 2041 | 2041-03-08 00:00:00 |
      | EP-CASE-013 | 3 DAYS AGO | 2040-02-25 10:20:30 |

  @suspected-bug
  Scenario Outline: EP-CASE Letter case of the small joining words - suspected defects (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EP-CASE-003 | last Monday IN March 2041 | the joining word is read in lower case only; expected 2041-03-25 00:00:00 |
      | EP-CASE-004 | 2nd Monday OF March 2041 | the joining word is read in lower case only; expected 2041-03-11 00:00:00 |
      | EP-CASE-006 | 2039-03-04 At 5:00 | the joining word is read in lower case only; expected 2039-03-04 05:00:00 |
      | EP-CASE-007 | 2039-03-04 AT 5:00 | the joining word is read in lower case only; expected 2039-03-04 05:00:00 |
      | EP-CASE-009 | ON Monday | the joining word is read in lower case only; expected 2040-02-27 00:00:00 |
      | EP-CASE-011 | FRIDAY WEEK 10 IN 2041 | the joining word is read in lower case only; expected 2041-03-08 00:00:00 |

  @suspected-bug
  Scenario Outline: EP-YEAREND The last weekday of a year that ends on that weekday - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result | note |
      | EP-YEAREND-001 | last Sunday in 2034 | 2034-12-24 00:00:00 | the day one week too early is given; expected 2034-12-31 00:00:00 |
      | EP-YEAREND-002 | last Monday in 2040 | 2040-12-24 00:00:00 | the day one week too early is given; expected 2040-12-31 00:00:00 |
      | EP-YEAREND-003 | last Wednesday in 2042 | 2042-12-24 00:00:00 | the day one week too early is given; expected 2042-12-31 00:00:00 |
      | EP-YEAREND-004 | last Thursday in 2043 | 2043-12-24 00:00:00 | the day one week too early is given; expected 2043-12-31 00:00:00 |
      | EP-YEAREND-005 | last Friday in 2032 | 2032-12-24 00:00:00 | the day one week too early is given; expected 2032-12-31 00:00:00 |
      | EP-YEAREND-006 | last Saturday in 2044 | 2044-12-24 00:00:00 | the day one week too early is given; expected 2044-12-31 00:00:00 |

  Scenario Outline: EP-YEAREND The last weekday of a year that ends on that weekday, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-YEAREND-007 | last Saturday in 2034 | 2034-12-30 00:00:00 |
      | EP-YEAREND-008 | last Sunday in 2040 | 2040-12-30 00:00:00 |
