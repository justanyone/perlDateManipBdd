@rendering @portable @duration
Feature: Render durations with the one-call functions

  Arguments are an optional mode, an optional number of decimals and the
  patterns, as the caller lists them.

  Scenario: Field y forms, exact mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["exact", 2, "%yv", "%yd", "%yh", "%yt"] gives ["1", "1.17", "1.00", "1.17"]

  Scenario: Field y forms, semi mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["semi", 2, "%yv", "%yd", "%yh", "%yt"] gives ["1", "1.17", "1.00", "1.17"]

  Scenario: Field y forms, approx mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["approx", 2, "%yv", "%yd", "%yh", "%yt"] gives ["1", "1.24", "1.00", "1.24"]

  Scenario: Field y forms of a business duration, exact and semi mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7 business"
    Then the one-call duration rendering with arguments ["exact", 2, "%yv", "%yd", "%yh", "%yt"] gives ["1", "1.17", "1.00", "1.17"]
    And the one-call duration rendering with arguments ["semi", 2, "%yv", "%yd", "%yh", "%yt"] gives ["1", "1.17", "1.00", "1.17"]

  @observed-compatibility
  Scenario: Field y forms, exact mode (legacy profile)
    Given the legacy rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments [2, "%yv", "%yd", "%yh", "%yt"] gives ["1", "1.17", "1", "1.17"]

  @observed-compatibility
  Scenario: Field y forms, approximate mode (legacy profile)
    Given the legacy rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["approx", 2, "%yv", "%yd", "%yh", "%yt"] gives ["1", "1.24", "1", "1.24"]

  Scenario: Field M forms, exact mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["exact", 2, "%Mv", "%Md", "%Mh", "%Mt"] gives ["2", "2.00", "14.00", "14.00"]

  Scenario: Field M forms, semi mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["semi", 2, "%Mv", "%Md", "%Mh", "%Mt"] gives ["2", "2.00", "14.00", "14.00"]

  Scenario: Field M forms, approx mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["approx", 2, "%Mv", "%Md", "%Mh", "%Mt"] gives ["2", "2.83", "14.00", "14.83"]

  Scenario: Field M forms of a business duration, exact and semi mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7 business"
    Then the one-call duration rendering with arguments ["exact", 2, "%Mv", "%Md", "%Mh", "%Mt"] gives ["2", "2.00", "14.00", "14.00"]
    And the one-call duration rendering with arguments ["semi", 2, "%Mv", "%Md", "%Mh", "%Mt"] gives ["2", "2.00", "14.00", "14.00"]

  @observed-compatibility
  Scenario: Field M forms, exact mode (legacy profile)
    Given the legacy rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments [2, "%Mv", "%Md", "%Mh", "%Mt"] gives ["2", "2.00", "14", "14.00"]

  @observed-compatibility
  Scenario: Field M forms, approximate mode (legacy profile)
    Given the legacy rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["approx", 2, "%Mv", "%Md", "%Mh", "%Mt"] gives ["2", "2.83", "14", "14.83"]

  Scenario: Field w forms, exact mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["exact", 2, "%wv", "%wd", "%wh", "%wt"] gives ["3", "3.57", "3.00", "3.57"]

  Scenario: Field w forms, semi mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["semi", 2, "%wv", "%wd", "%wh", "%wt"] gives ["3", "3.60", "3.00", "3.60"]

  Scenario: Field w forms, approx mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["approx", 2, "%wv", "%wd", "%wh", "%wt"] gives ["3", "3.60", "63.87", "64.48"]

  Scenario: Field w forms of a business duration, exact and semi mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7 business"
    Then the one-call duration rendering with arguments ["exact", 2, "%wv", "%wd", "%wh", "%wt"] gives ["3", "3.00", "3.00", "3.00"]
    And the one-call duration rendering with arguments ["semi", 2, "%wv", "%wd", "%wh", "%wt"] gives ["3", "3.93", "3.00", "3.93"]

  @observed-compatibility
  Scenario: Field w forms, exact mode (legacy profile)
    Given the legacy rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments [2, "%wv", "%wd", "%wh", "%wt"] gives ["3", "3.60", "3", "3.60"]

  @observed-compatibility
  Scenario: Field w forms, approximate mode (legacy profile)
    Given the legacy rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["approx", 2, "%wv", "%wd", "%wh", "%wt"] gives ["3", "3.60", "63.875", "64.48"]

  Scenario: Field d forms, exact mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["exact", 2, "%dv", "%dd", "%dh", "%dt"] gives ["4", "4.00", "25.00", "25.00"]

  Scenario: Field d forms, semi mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["semi", 2, "%dv", "%dd", "%dh", "%dt"] gives ["4", "4.21", "25.00", "25.21"]

  Scenario: Field d forms, approx mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["approx", 2, "%dv", "%dd", "%dh", "%dt"] gives ["4", "4.21", "451.12", "451.33"]

  Scenario: Field d forms of a business duration, exact and semi mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7 business"
    Then the one-call duration rendering with arguments ["exact", 2, "%dv", "%dd", "%dh", "%dt"] gives ["4", "4.64", "4.00", "4.64"]
    And the one-call duration rendering with arguments ["semi", 2, "%dv", "%dd", "%dh", "%dt"] gives ["4", "4.64", "19.00", "19.64"]

  @observed-compatibility
  Scenario: Field d forms, exact mode (legacy profile)
    Given the legacy rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments [2, "%dv", "%dd", "%dh", "%dt"] gives ["4", "4.21", "25", "25.21"]

  @observed-compatibility
  Scenario: Field d forms, approximate mode (legacy profile)
    Given the legacy rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["approx", 2, "%dv", "%dd", "%dh", "%dt"] gives ["4", "4.21", "451.125", "451.34"]

  Scenario: Field h forms, exact mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["exact", 2, "%hv", "%hd", "%hh", "%ht"] gives ["5", "5.10", "5.00", "5.10"]

  Scenario: Field h forms, semi mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["semi", 2, "%hv", "%hd", "%hh", "%ht"] gives ["5", "5.10", "605.00", "605.10"]

  Scenario: Field h forms, approx mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["approx", 2, "%hv", "%hd", "%hh", "%ht"] gives ["5", "5.10", "10831.79", "10831.89"]

  Scenario: Field h forms of a business duration, exact and semi mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7 business"
    Then the one-call duration rendering with arguments ["exact", 2, "%hv", "%hd", "%hh", "%ht"] gives ["5", "5.10", "37.00", "37.10"]
    And the one-call duration rendering with arguments ["semi", 2, "%hv", "%hd", "%hh", "%ht"] gives ["5", "5.10", "157.00", "157.10"]

  @observed-compatibility
  Scenario: Field h forms, exact mode (legacy profile)
    Given the legacy rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments [2, "%hv", "%hd", "%hh", "%ht"] gives ["5", "5.10", "605", "605.10"]

  @observed-compatibility
  Scenario: Field h forms, approximate mode (legacy profile)
    Given the legacy rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["approx", 2, "%hv", "%hd", "%hh", "%ht"] gives ["5", "5.10", "10832", "10832.10"]

  Scenario: Field m forms, exact mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["exact", 2, "%mv", "%md", "%mh", "%mt"] gives ["6", "6.12", "306.00", "306.12"]

  Scenario: Field m forms, semi mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["semi", 2, "%mv", "%md", "%mh", "%mt"] gives ["6", "6.12", "36306.00", "36306.12"]

  Scenario: Field m forms, approx mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["approx", 2, "%mv", "%md", "%mh", "%mt"] gives ["6", "6.12", "649913.40", "649913.52"]

  Scenario: Field m forms of a business duration, exact and semi mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7 business"
    Then the one-call duration rendering with arguments ["exact", 2, "%mv", "%md", "%mh", "%mt"] gives ["6", "6.12", "2226.00", "2226.12"]
    And the one-call duration rendering with arguments ["semi", 2, "%mv", "%md", "%mh", "%mt"] gives ["6", "6.12", "9426.00", "9426.12"]

  @observed-compatibility
  Scenario: Field m forms, exact mode (legacy profile)
    Given the legacy rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments [2, "%mv", "%md", "%mh", "%mt"] gives ["6", "6.12", "36306", "36306.12"]

  @observed-compatibility
  Scenario: Field m forms, approximate mode (legacy profile)
    Given the legacy rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["approx", 2, "%mv", "%md", "%mh", "%mt"] gives ["6", "6.12", "649926", "649926.12"]

  Scenario: Field s forms, exact mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["exact", 2, "%sv", "%sd", "%sh", "%st"] gives ["7", "7.00", "18367.00", "18367.00"]

  Scenario: Field s forms, semi mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["semi", 2, "%sv", "%sd", "%sh", "%st"] gives ["7", "7.00", "2178367.00", "2178367.00"]

  Scenario: Field s forms, approx mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["approx", 2, "%sv", "%sd", "%sh", "%st"] gives ["7", "7.00", "38994811.00", "38994811.00"]

  Scenario: Field s forms of a business duration, exact and semi mode (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7 business"
    Then the one-call duration rendering with arguments ["exact", 2, "%sv", "%sd", "%sh", "%st"] gives ["7", "7.00", "133567.00", "133567.00"]
    And the one-call duration rendering with arguments ["semi", 2, "%sv", "%sd", "%sh", "%st"] gives ["7", "7.00", "565567.00", "565567.00"]

  @observed-compatibility
  Scenario: Field s forms, exact mode (legacy profile)
    Given the legacy rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments [2, "%sv", "%sd", "%sh", "%st"] gives ["7", "7.00", "2178367", "2178367.00"]

  @observed-compatibility
  Scenario: Field s forms, approximate mode (legacy profile)
    Given the legacy rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["approx", 2, "%sv", "%sd", "%sh", "%st"] gives ["7", "7.00", "38995567", "38995567.00"]

  Scenario: Argument forms (current profile)
    Given the current rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["exact", null, "%hv", "%hd"] gives ["5", "5"]
    And the one-call duration rendering with arguments [2, "%hd", "%ht"] gives ["5.10", "5.10"]
    And the one-call duration rendering with arguments ["%hv", "%mv"] gives ["5", "6"]
    And the one-call duration rendering with arguments [null, "%hv", "%mv"] gives ["5", "6"]
    And the one-call duration rendering with arguments ["exact", 2, "%hhs", "%Dt", "%q", "%"] gives ["5.10194444444444", "+1:2:+3:4:+5:6:7", "%q", "%"]
    And the one-call duration rendering with arguments ["exact", 2] gives []

  Scenario: Negative values and literal forms (current profile)
    Given the current rendering profile
    And the duration to render is "-1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments ["exact", 3, "%dd", "%ht", "%yv", "%%", "%q", "x", "%%%"] gives ["-4.000", "-5.102", "-1", "%", "%q", "x", "%%"]

  Scenario: Unreadable duration text gives no items (current profile)
    Given the current rendering profile
    And the duration to render is "bad"
    Then the one-call duration rendering with arguments [2, "%hv"] gives []

  @observed-compatibility
  Scenario: Argument forms (legacy profile)
    Given the legacy rendering profile
    And the duration to render is "1:2:3:4:5:6:7"
    Then the one-call duration rendering with arguments [null, "%hv", "%mv"] gives ["5", "6"]
    And the one-call duration rendering with arguments ["%hv", "%mv"] gives ["6"]
    And the one-call duration rendering with arguments [2, "%q", "%", "%%", "x"] gives ["q", "", "%", "x"]
    And the one-call duration rendering with arguments [0, "%sv", "%st"] gives ["7", "2178367.000000"]

  @observed-compatibility
  Scenario: Unreadable duration text gives one empty item (legacy profile)
    Given the legacy rendering profile
    And the duration to render is "bad"
    Then the one-call duration rendering with arguments [2, "%hv"] gives [""]
