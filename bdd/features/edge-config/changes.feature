@edge-config @portable @reference-observed
Feature: Settings changed after text was read
  A setting must have the same effect before and after the first use of what it controls.
  Cell notation: {U+000A} is that character and {nothing} is empty text.

  Background:
    Given the clock stands at "2041-10-17 09:00:00" in zone "Etc/UTC"

  Scenario: The numeric order may change between two texts
    When I read the text "3/4/2041"
    Then the result is "2041-03-04 00:00:00"
    When I change the setting "DateFormat" to "non-US"
    Then the setting is accepted
    When I read the text "3/4/2041"
    Then the result is "2041-04-03 00:00:00"
    When I change the setting "DateFormat" to "US"
    Then the setting is accepted
    When I read the text "3/4/2041"
    Then the result is "2041-03-04 00:00:00"

  @suspected-bug
  Scenario: The period separator set after a time was read has no effect
    When I read the text "5.06.07"
    Then the result is "2007-05-06 00:00:00"
    When I change the setting "PeriodTimeSep" to "1"
    Then the setting is accepted
    When I read the text "5.06.07"
    Then the result is "2007-05-06 00:00:00"

  Scenario: The period separator set before any text was read has its effect
    When I change the setting "PeriodTimeSep" to "1"
    Then the setting is accepted
    When I read the text "5.06.07"
    Then the result is "2041-10-17 05:06:07"

  @suspected-bug
  Scenario: The period separator taken back after a time was read stays in force
    When I change the setting "PeriodTimeSep" to "1"
    Then the setting is accepted
    When I read the text "5.06.07"
    Then the result is "2041-10-17 05:06:07"
    When I change the setting "PeriodTimeSep" to "0"
    Then the setting is accepted
    When I read the text "5.06.07"
    Then the result is "2041-10-17 05:06:07"

  Scenario: The period separator taken back before any text was read is gone
    When I change the setting "PeriodTimeSep" to "1"
    Then the setting is accepted
    When I change the setting "PeriodTimeSep" to "0"
    Then the setting is accepted
    When I read the text "5.06.07"
    Then the result is "2007-05-06 00:00:00"

  Scenario: A return to the defaults takes the period separator back
    When I change the setting "PeriodTimeSep" to "1"
    Then the setting is accepted
    When I read the text "5.06.07"
    Then the result is "2041-10-17 05:06:07"
    When I change the setting "Defaults" to "1"
    Then the setting is accepted
    When I read the text "5.06.07"
    Then the result is "2007-05-06 00:00:00"

  @suspected-bug
  Scenario: The month-and-year rule set after a date was read has no effect
    When I read the text "Feb 2041"
    Then the result is "2041-02-20 00:00:00"
    When I change the setting "Format_MMMYYYY" to "first"
    Then the setting is accepted
    When I read the text "Feb 2041"
    Then the result is "2041-02-20 00:00:00"

  @suspected-bug
  Scenario: The month-and-year rule taken back after a date was read stays in force
    When I change the setting "Format_MMMYYYY" to "last"
    Then the setting is accepted
    When I read the text "Feb 2041"
    Then the result is "2041-02-28 23:59:59"
    When I change the setting "Format_MMMYYYY" to "{nothing}"
    Then the setting is accepted
    When I read the text "Feb 2041"
    Then the result is "2041-02-28 23:59:59"

  Scenario: The month-and-year rule taken back before any date was read is gone
    When I change the setting "Format_MMMYYYY" to "first"
    Then the setting is accepted
    When I change the setting "Format_MMMYYYY" to "{nothing}"
    Then the setting is accepted
    When I read the text "Feb 2041"
    Then the result is "2041-02-20 00:00:00"

  Scenario: A refused month-and-year rule keeps the old one
    When I change the setting "Format_MMMYYYY" to "last"
    Then the setting is accepted
    When I read the text "Feb 2041"
    Then the result is "2041-02-28 23:59:59"
    When I change the setting "Format_MMMYYYY" to "bad"
    Then the setting is refused
    When I read the text "Feb 2041"
    Then the result is "2041-02-28 23:59:59"

  Scenario: A return to the defaults takes the month-and-year rule back
    When I change the setting "Format_MMMYYYY" to "first"
    Then the setting is accepted
    When I read the text "Feb 2041"
    Then the result is "2041-02-01 00:00:00"
    When I change the setting "Defaults" to "1"
    Then the setting is accepted
    When I read the text "Feb 2041"
    Then the result is "2041-02-20 00:00:00"

  Scenario: A refused century rule keeps the old one
    When I change the setting "YYtoYYYY" to "c19"
    Then the setting is accepted
    When I read the text "3/4/41"
    Then the result is "1941-03-04 00:00:00"
    When I change the setting "YYtoYYYY" to "x"
    Then the setting is refused
    When I read the text "3/4/41"
    Then the result is "1941-03-04 00:00:00"
    When I change the setting "YYtoYYYY" to "89"
    Then the setting is accepted
    When I read the text "3/4/41"
    Then the result is "2041-03-04 00:00:00"

  Scenario: The meaning of directives may change between two values
    When I change the setting "Use_POSIX_Printf" to "1"
    Then the setting is accepted
    When I write "2041-10-17 15:06:07" with the pattern "%P"
    Then the written text is "pm"
    When I change the setting "Use_POSIX_Printf" to "0"
    Then the setting is accepted
    When I write "2041-10-17 15:06:07" with the pattern "%P"
    Then the written text is "2041101715:06:07"

  Scenario: A file loaded later replaces the setting, and a direct setting replaces the file
    When I change the setting "DateFormat" to "non-US"
    Then the setting is accepted
    When I read the text "3/4/2041"
    Then the result is "2041-04-03 00:00:00"
    When I load a configuration file with the text "DateFormat=US"
    And I read the text "3/4/2041"
    Then the result is "2041-03-04 00:00:00"
    When I change the setting "DateFormat" to "non-US"
    Then the setting is accepted
    When I read the text "3/4/2041"
    Then the result is "2041-04-03 00:00:00"

  Scenario: A return to the defaults takes a file back
    When I load a configuration file with the text "DateFormat=non-US"
    And I change the setting "Defaults" to "1"
    Then the setting is accepted
    When I read the text "3/4/2041"
    Then the result is "2041-03-04 00:00:00"

  Scenario: A refused line keeps the earlier line of the same file
    When I load a configuration file with the text "FirstDay=7{U+000A}FirstDay=9"
    Then the setting is refused
    And the setting "FirstDay" holds "7"
    When I read the text "Sunday week 10 in 2041"
    Then the result is "2041-03-03 00:00:00"

  Scenario: Holidays of two files are both known when no name was read between them
    When I load a configuration file with the text "*Holidays{U+000A}1/2 = Alpha"
    And I load a configuration file with the text "*Holidays{U+000A}3/4 = Beta"
    And I read the text "Alpha"
    Then the result is "2041-01-02 00:00:00"
    When I read the text "Beta"
    Then the result is "2041-03-04 00:00:00"

  @suspected-bug
  Scenario: A holiday added after a name was read is not known
    When I load a configuration file with the text "*Holidays{U+000A}1/2 = Alpha"
    And I read the text "Alpha"
    Then the result is "2041-01-02 00:00:00"
    When I load a configuration file with the text "*Holidays{U+000A}3/4 = Beta"
    And I read the text "Beta"
    Then it is refused

  Scenario: An erased holiday name is not known
    When I load a configuration file with the text "*Holidays{U+000A}1/2 = Alpha"
    And I read the text "Alpha"
    Then the result is "2041-01-02 00:00:00"
    When I change the setting "EraseHolidays" to "1"
    Then the setting is accepted
    When I read the text "Alpha"
    Then it is refused

  @suspected-bug
  Scenario: An erased holiday defined again after a refused reading is not known
    When I load a configuration file with the text "*Holidays{U+000A}1/2 = Alpha"
    And I change the setting "EraseHolidays" to "1"
    Then the setting is accepted
    When I read the text "Alpha"
    Then it is refused
    When I load a configuration file with the text "*Holidays{U+000A}3/4 = Alpha"
    And I read the text "Alpha"
    Then it is refused

  Scenario: An erased holiday defined again at once has the new date
    When I load a configuration file with the text "*Holidays{U+000A}1/2 = Alpha"
    And I change the setting "EraseHolidays" to "1"
    Then the setting is accepted
    When I load a configuration file with the text "*Holidays{U+000A}3/4 = Alpha"
    And I read the text "Alpha"
    Then the result is "2041-03-04 00:00:00"

  Scenario: A return to the defaults forgets the holidays
    When I load a configuration file with the text "*Holidays{U+000A}1/2 = Alpha"
    And I change the setting "Defaults" to "1"
    Then the setting is accepted
    When I read the text "Alpha"
    Then it is refused

  Scenario: Working hours replace the 24-hour working day
    When I change the setting "WorkDay24Hr" to "1"
    Then the setting is accepted
    When I move "2041-10-18 23:00:00" by "0:0:0:0:2:0:0 business"
    Then the result is "2041-10-21 01:00:00"
    When I change the setting "WorkDayBeg" to "9:00"
    Then the setting is accepted
    When I change the setting "WorkDayEnd" to "17:00"
    Then the setting is accepted
    When I move "2041-10-18 16:00:00" by "0:0:0:0:2:0:0 business"
    Then the result is "2041-10-21 10:00:00"

  Scenario: The refused value "6" of WorkWeekBeg leaves the working time as it was
    When I change the setting "WorkWeekBeg" to "6"
    Then the setting is refused
    When I move "2041-10-18 16:00:00" by "0:0:0:0:2:0:0 business"
    Then the result is "2041-10-21 09:00:00"

  Scenario: The refused value "0" of WorkWeekEnd leaves the working time as it was
    When I change the setting "WorkWeekEnd" to "0"
    Then the setting is refused
    When I move "2041-10-18 16:00:00" by "0:0:0:0:2:0:0 business"
    Then the result is "2041-10-21 09:00:00"

  Scenario: The refused value "later" of WorkDayEnd leaves the working time as it was
    When I change the setting "WorkDayEnd" to "later"
    Then the setting is refused
    When I move "2041-10-18 16:00:00" by "0:0:0:0:2:0:0 business"
    Then the result is "2041-10-21 09:00:00"

  Scenario: The refused value "noon" of WorkDayBeg leaves the working time as it was
    When I change the setting "WorkDayBeg" to "noon"
    Then the setting is refused
    When I move "2041-10-18 16:00:00" by "0:0:0:0:2:0:0 business"
    Then the result is "2041-10-21 09:00:00"

  @hang @suspected-bug
  Scenario: After the refused value "7:00" of WorkDayEnd a movement does not come back
    Given at most 10 seconds are allowed for a call
    When I change the setting "WorkDayEnd" to "7:00"
    And I move "2041-10-18 16:00:00" by "0:0:0:0:2:0:0 business"
    Then it gives no result

  @hang @suspected-bug
  Scenario: After the refused value "18:00" of WorkDayBeg a movement does not come back
    Given at most 10 seconds are allowed for a call
    When I change the setting "WorkDayBeg" to "18:00"
    And I move "2041-10-18 16:00:00" by "0:0:0:0:2:0:0 business"
    Then it gives no result

  @hang @suspected-bug
  Scenario: After the refused value "24:00" of WorkDayBeg a movement does not come back
    Given at most 10 seconds are allowed for a call
    When I change the setting "WorkDayBeg" to "24:00"
    And I move "2041-10-18 16:00:00" by "0:0:0:0:2:0:0 business"
    Then it gives no result
