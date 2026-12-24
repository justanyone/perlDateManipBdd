@edge-parsing @portable @reference-observed
Feature: Reading with some routes switched off
  One option alone and options together.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EP-OPT Reading routes switched off, alone and together, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>" with the options "<options>"
    Then the result is "<result>"

    Examples:
      | case | text | options | result |
      | EP-OPT-001 | 2041-10-17 | noiso8601 | 2041-10-17 00:00:00 |
      | EP-OPT-005 | 2041/10/17 | noiso8601 | 2041-10-17 00:00:00 |
      | EP-OPT-008 | October 17 2041 | noother | 2041-10-17 00:00:00 |
      | EP-OPT-018 | noon | nospecial | 2040-02-28 12:00:00 |
      | EP-OPT-024 | 05:06 | noiso8601 nocommon noother nospecial nodelta nodow noholidays | 2040-02-28 05:06:00 |
      | EP-OPT-025 | 2041-10-17 | nosuchoption | 2041-10-17 00:00:00 |
      | EP-OPT-026 | in 1 day | NODELTA | 2040-02-29 10:20:30 |

  Scenario Outline: EP-OPT Reading routes switched off, alone and together (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>" with the options "<options>"
    Then it is refused

    Examples:
      | case | text | options |
      | EP-OPT-002 | 20411017T050607 | noiso8601 |
      | EP-OPT-003 | 2041-290 | noiso8601 |
      | EP-OPT-004 | 2041-10-17 | noiso8601 nocommon |
      | EP-OPT-006 | 2041/10/17 | nocommon |
      | EP-OPT-007 | October 17 2041 | nocommon |
      | EP-OPT-009 | Thursday October 17 2041 | nodow |
      | EP-OPT-010 | Thursday | nodow |
      | EP-OPT-011 | next Thursday | nodow |
      | EP-OPT-012 | next Thursday | noother |
      | EP-OPT-013 | last Thursday in October 2041 | noother |
      | EP-OPT-014 | last Thursday in October 2041 | nodow |
      | EP-OPT-015 | now | nospecial |
      | EP-OPT-016 | epoch 1 | nospecial |
      | EP-OPT-017 | today | noother |
      | EP-OPT-019 | in 1 day | nodelta |
      | EP-OPT-020 | 1:2:3 | nodelta |
      | EP-OPT-021 | 5 days | nodelta |
      | EP-OPT-022 | 2041-10-17 | noiso8601 nocommon noother nospecial nodelta nodow noholidays |
      | EP-OPT-023 | October 17 2041 | noiso8601 nocommon noother nospecial nodelta nodow noholidays |
