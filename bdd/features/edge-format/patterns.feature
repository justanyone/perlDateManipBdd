@edge-format @portable @reference-observed
Feature: Literal text, broken directives and forms that depend on the clock
  The date is 17 October 2041, 05:06:07.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EF-LIT Literal text and broken directives in a pattern, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EF-LIT-001 | 2041-10-17 05:06:07 | %% | % |
      | EF-LIT-002 | 2041-10-17 05:06:07 | %%Y | %Y |
      | EF-LIT-003 | 2041-10-17 05:06:07 | %%%Y | %2041 |
      | EF-LIT-004 | 2041-10-17 05:06:07 | %%%% | %% |
      | EF-LIT-005 | 2041-10-17 05:06:07 | %%%%Y | %%Y |
      | EF-LIT-006 | 2041-10-17 05:06:07 | 100%% | 100% |
      | EF-LIT-007 | 2041-10-17 05:06:07 | %Y% | 2041 |
      | EF-LIT-008 | 2041-10-17 05:06:07 | %Y%% | 2041% |
      | EF-LIT-009 | 2041-10-17 05:06:07 | % | {nothing} |
      | EF-LIT-010 | 2041-10-17 05:06:07 | % Y | {U+0020}Y |
      | EF-LIT-011 | 2041-10-17 05:06:07 | %{U+00A0}Y | {U+00A0}Y |
      | EF-LIT-012 | 2041-10-17 05:06:07 | {U+0020} | {U+0020} |
      | EF-LIT-013 | 2041-10-17 05:06:07 | {U+0020}%Y{U+0020} | {U+0020}2041{U+0020} |
      | EF-LIT-014 | 2041-10-17 05:06:07 | %n | {U+000A} |
      | EF-LIT-015 | 2041-10-17 05:06:07 | %t | {U+0009} |
      | EF-LIT-016 | 2041-10-17 05:06:07 | %Y%n%m%t%d | 2041{U+000A}10{U+0009}17 |
      | EF-LIT-017 | 2041-10-17 05:06:07 | %+ | + |
      | EF-LIT-018 | 2041-10-17 05:06:07 | %Y%+%m | 2041+10 |
      | EF-LIT-019 | 2041-10-17 05:06:07 | no directive | no directive |
      | EF-LIT-020 | 2041-10-17 05:06:07 | Y | Y |
      | EF-LIT-021 | 2041-10-17 05:06:07 | 1 | 1 |
      | EF-LIT-023 | 2041-10-17 05:06:07 | %Y00 | 204100 |
      | EF-LIT-024 | 2041-10-17 05:06:07 | 0%Y | 02041 |
      | EF-LIT-025 | 2041-10-17 05:06:07 | 00 | 00 |
      | EF-LIT-027 | 2041-10-17 05:06:07 | {nothing} | {nothing} |
      | EF-LIT-028 | 2041-10-17 05:06:07 | %5Y | 5Y |
      | EF-LIT-029 | 2041-10-17 05:06:07 | %-d | -d |
      | EF-LIT-030 | 2041-10-17 05:06:07 | %_d | _d |
      | EF-LIT-031 | 2041-10-17 05:06:07 | %0e | 0e |
      | EF-LIT-032 | 2041-10-17 05:06:07 | %^a | ^a |
      | EF-LIT-033 | 2041-10-17 05:06:07 | %#Z | #Z |
      | EF-LIT-034 | 2041-10-17 05:06:07 | %Ey | 17thy |
      | EF-LIT-035 | 2041-10-17 05:06:07 | %Od | 2041-10-17T05:06:07d |
      | EF-LIT-036 | 2041-10-17 05:06:07 | %:z | :z |
      | EF-LIT-037 | 2041-10-17 05:06:07 | %::z | ::z |
      | EF-LIT-038 | 2041-10-17 05:06:07 | %1 | 1 |
      | EF-LIT-039 | 2041-10-17 05:06:07 | %é | é |
      | EF-LIT-040 | 2041-10-17 05:06:07 | %日 | 日 |
      | EF-LIT-041 | 2041-10-17 05:06:07 | %Y年%m月%d日 | 2041年10月17日 |
      | EF-LIT-042 | 2041-10-17 05:06:07 | %d/%m/%Y ☃ | 17/10/2041 ☃ |
      | EF-LIT-043 | 2041-10-17 05:06:07 | %Y{U+000A}%m | 2041{U+000A}10 |
      | EF-LIT-044 | 2041-10-17 05:06:07 | %Y{U+0000}%m | 2041{U+0000}10 |
      | EF-LIT-045 | 2041-10-17 05:06:07 | %Y{U+005C}n%m | 2041{U+005C}n10 |
      | EF-LIT-046 | 2041-10-17 05:06:07 | $Y @d %Y | $Y @d 2041 |
      | EF-LIT-047 | 2041-10-17 05:06:07 | {U+0022}%Y{U+0022} | {U+0022}2041{U+0022} |
      | EF-LIT-048 | 2041-10-17 05:06:07 | %YY | 2041Y |
      | EF-LIT-049 | 2041-10-17 05:06:07 | %y%Y | 412041 |
      | EF-LIT-050 | 2041-10-17 05:06:07 | %A%A | ThursdayThursday |
      | EF-LIT-051 | 2041-10-17 05:06:07 | %H%M%S%% | 050607% |
      | EF-LIT-052 | 2041-10-17 05:06:07 | {3 x %Y} | 204120412041 |
      | EF-LIT-053 | 2041-10-17 05:06:07 | %G-W%W-%w | 2041-W42-4 |
      | EF-LIT-054 | 2041-10-17 05:06:07 | %{U+003C} | {U+003C} |
      | EF-LIT-055 | 2041-10-17 05:06:07 | %{U+003C}A | {U+003C}A |
      | EF-LIT-056 | 2041-10-17 05:06:07 | %{U+003C}A={U+003E} | %{U+003C}A={U+003E} |
      | EF-LIT-057 | 2041-10-17 05:06:07 | %{U+003C}A=0{U+003E} | %{U+003C}A=0{U+003E} |
      | EF-LIT-058 | 2041-10-17 05:06:07 | %{U+003C}A=1{U+003E} | Monday |
      | EF-LIT-059 | 2041-10-17 05:06:07 | %{U+003C}A=7{U+003E} | Sunday |
      | EF-LIT-060 | 2041-10-17 05:06:07 | %{U+003C}A=8{U+003E} | %{U+003C}A=8{U+003E} |
      | EF-LIT-061 | 2041-10-17 05:06:07 | %{U+003C}A=01{U+003E} | %{U+003C}A=01{U+003E} |
      | EF-LIT-062 | 2041-10-17 05:06:07 | %{U+003C}A=-1{U+003E} | %{U+003C}A=-1{U+003E} |
      | EF-LIT-063 | 2041-10-17 05:06:07 | %{U+003C}A=1.5{U+003E} | %{U+003C}A=1.5{U+003E} |
      | EF-LIT-064 | 2041-10-17 05:06:07 | %{U+003C}A= 1{U+003E} | %{U+003C}A= 1{U+003E} |
      | EF-LIT-065 | 2041-10-17 05:06:07 | %{U+003C}v=7{U+003E} | S |
      | EF-LIT-066 | 2041-10-17 05:06:07 | %{U+003C}B=01{U+003E} | January |
      | EF-LIT-067 | 2041-10-17 05:06:07 | %{U+003C}B=012{U+003E} | %{U+003C}B=012{U+003E} |
      | EF-LIT-068 | 2041-10-17 05:06:07 | %{U+003C}B=13{U+003E} | %{U+003C}B=13{U+003E} |
      | EF-LIT-069 | 2041-10-17 05:06:07 | %{U+003C}B=00{U+003E} | %{U+003C}B=00{U+003E} |
      | EF-LIT-070 | 2041-10-17 05:06:07 | %{U+003C}b=9{U+003E} | Sep |
      | EF-LIT-071 | 2041-10-17 05:06:07 | %{U+003C}p=0{U+003E} | %{U+003C}p=0{U+003E} |
      | EF-LIT-072 | 2041-10-17 05:06:07 | %{U+003C}p=3{U+003E} | %{U+003C}p=3{U+003E} |
      | EF-LIT-073 | 2041-10-17 05:06:07 | %{U+003C}E=0{U+003E} | %{U+003C}E=0{U+003E} |
      | EF-LIT-074 | 2041-10-17 05:06:07 | %{U+003C}E=11{U+003E} | 11th |
      | EF-LIT-075 | 2041-10-17 05:06:07 | %{U+003C}E=21{U+003E} | 21st |
      | EF-LIT-076 | 2041-10-17 05:06:07 | %{U+003C}E=54{U+003E} | %{U+003C}E=54{U+003E} |
      | EF-LIT-077 | 2041-10-17 05:06:07 | %{U+003C}Y=1{U+003E} | %{U+003C}Y=1{U+003E} |
      | EF-LIT-078 | 2041-10-17 05:06:07 | %{U+003C}A=1{U+003E}%{U+003C}B=1{U+003E} | MondayJanuary |
      | EF-LIT-079 | 2041-10-17 05:06:07 | %%{U+003C}A=1{U+003E} | %{U+003C}A=1{U+003E} |
      | EF-LIT-080 | 2041-10-17 05:06:07 | %{U+003C}A=1 | {U+003C}A=1 |
      | EF-LIT-081 | 2041-10-17 05:06:07 | %{U+003C}A=一{U+003E} | %{U+003C}A=一{U+003E} |

  @suspected-bug
  Scenario Outline: EF-LIT Literal text and broken directives in a pattern - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written | note |
      | EF-LIT-022 | 2041-10-17 05:06:07 | %Y0 | 2041 | a final 0 disappears; expected 20410 |
      | EF-LIT-026 | 2041-10-17 05:06:07 | %d0 | 17 | a final 0 disappears; expected 170 |

  Scenario Outline: EF-LS The recent-or-distant form around six months from the clock, case <case>
    Given the clock stands at "<clock>" in zone "Etc/UTC"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | clock | date | pattern | written |
      | EF-LS-001 | 2040-08-31 12:00:00 | 2041-02-27 12:00:00 | %l | Feb 27 12:00 |
      | EF-LS-002 | 2040-08-31 12:00:00 | 2041-02-28 11:59:59 | %l | Feb 28 11:59 |
      | EF-LS-003 | 2040-08-31 12:00:00 | 2041-02-28 12:00:00 | %l | Feb 28 {U+0020}2041 |
      | EF-LS-004 | 2040-08-31 12:00:00 | 2040-02-29 12:00:00 | %l | Feb 29 12:00 |
      | EF-LS-005 | 2040-08-31 12:00:00 | 2040-02-29 11:59:59 | %l | Feb 29 {U+0020}2040 |
      | EF-LS-006 | 2041-03-31 00:00:00 | 2040-09-30 00:00:00 | %l | Sep 30 00:00 |
      | EF-LS-007 | 2041-03-31 00:00:00 | 2040-09-29 23:59:59 | %l | Sep 29 {U+0020}2040 |
      | EF-LS-008 | 2041-01-01 00:00:00 | 2040-12-31 23:59:59 | %l | Dec 31 23:59 |
      | EF-LS-009 | 2041-01-01 00:00:00 | 0999-01-05 00:00:00 | %l | Jan {U+0020}5 {U+0020}0999 |
      | EF-LS-010 | 2041-01-01 00:00:00 | 9999-01-05 00:00:00 | %l | Jan {U+0020}5 {U+0020}9999 |

  Scenario Outline: EF-ORDER Numeric date order in the short forms, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "DateFormat" is "<order>"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | order | date | pattern | written |
      | EF-ORDER-001 | US | 2041-03-04 05:06:07 | %x | 03/04/41 |
      | EF-ORDER-002 | non-US | 2041-03-04 05:06:07 | %x | 04/03/41 |
      | EF-ORDER-003 | non-US | 2041-03-04 05:06:07 | %D | 03/04/41 |
      | EF-ORDER-004 | US | 2041-03-04 05:06:07 | %D | 03/04/41 |
      | EF-ORDER-005 | anything | 2041-03-04 05:06:07 | %x | 04/03/41 |
