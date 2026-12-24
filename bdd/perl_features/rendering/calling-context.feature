@rendering @perl-binding @excluded-from-portable-handoff
Feature: Scalar and list carriers of the rendering calls

  Scenario Outline: RENDER-SCALAR-AND-LIST The <profile> profile with zero, one and three patterns
    Given the <profile> rendering profile and date "<date>"
    When I render the patterns []
    Then the scalar result is "" and the list result is []
    When I render the patterns ["%Y"]
    Then the scalar result is "2040" and the list result is ["2040"]
    When I render the patterns ["%Y", "%m", "%d"]
    Then the scalar result is "<three>" and the list result is ["2040", "02", "29"]

    Examples:
      | profile | date | three |
      | object | 2040-02-29 16:05:09 |  |
      | current | 2040-02-29 16:05:09 | 2040 02 29 |
      | legacy | 02/29/2040 16:05:09 | 2040 02 29 |

  Scenario Outline: A one-call rendering of unreadable text in the <profile> profile
    Given the <profile> rendering profile and date "not a date"
    When I render the patterns ["%Y"]
    Then the scalar result is null and the list result is <list>

    Examples:
      | profile | list |
      | current | [] |
      | legacy | [] |

  Scenario Outline: Rendering without a date warns and returns nothing: <state>
    Given the object rendering profile and <state>
    When I render the patterns ["%Y"]
    Then the scalar result is null and the list result is [null]
    And each call warns "WARNING: [printf] Object must contain a valid date"

    Examples:
      | state |
      | no date |
      | date "not a date" |

  Scenario Outline: One-call duration rendering carriers in the <profile> profile
    Given the <profile> rendering profile and duration "1:2:3:4:5:6:7"
    When I render the duration with arguments <args>
    Then the scalar result is <scalar> and the list result is <list>

    Examples:
      | profile | args | scalar | list |
      | current | [2, "%hv", "%mv"] | "5 6" | ["5", "6"] |
      | current | [2] | "" | [] |
      | legacy | [2, "%hv", "%mv"] | "5 6" | ["5", "6"] |

  Scenario Outline: Duration object rendering carriers: <case>
    Given the object rendering profile and duration "<duration>"
    When I render the duration patterns <patterns>
    Then the scalar result is <scalar> and the list result is <list>

    Examples:
      | case | duration | patterns | scalar | list |
      | one pattern | 1:2:3:4:5:6:7 | ["%hv"] | "5" | ["5"] |
      | two patterns | 1:2:3:4:5:6:7 | ["%hv", "%mv"] | "" | ["5", "6"] |
      | unreadable duration | bad | ["%hv"] | null | [null] |
