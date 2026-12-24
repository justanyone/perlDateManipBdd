@base-gap2 @portable
Feature: Values, settings and zone data that reach the remaining calendar paths

  Scenario: base gap2 an offset of twenty five hours is not split
    Then the session answers "split" with ["offset", "+25"] as null

  Scenario: base gap2 an offset of minus twenty four hours is not split
    Then the session answers "split" with ["offset", "-24:00:00"] as null

  Scenario: base gap2 a duration with a field that is not a number is not joined
    Then the session answers "join" with ["delta", ["a", 0, 0, 0, 0, 0, 0]] as null

  Scenario: base gap2 a reserved name in a holiday section is accepted and other holidays remain
    When the session does "config-file" with ["*Holidays", "_vars = anything", "12/25 = Christmas"]
    Then the session answers "parse" with ["2024-12-25"] as {"value": "2024122500:00:00", "holiday": "Christmas"}

  Scenario: base gap2 a settings file that cannot be opened leaves the settings unchanged
    When the session does "config-file-without-handles" with ["DateFormat = Other"]
    Then the session answers "read-setting" with ["dateformat"] as "US"

  # Suspected bug: a number of years larger than the current year is accepted,
  # and every two digit year then gives an invalid date.
  @suspected-bug
  Scenario: base gap2 a two digit year window that starts before year zero rejects the date
    When the session does "setting" with ["YYtoYYYY", "5000"]
    Then the session answers "parse" with ["3/4/75"] as {"error": "[parse] Invalid date"}

  Scenario: base gap2 periods over a range that passes the last tabulated year
    Then the session answers "periods" with ["America/New_York", 2095, 2098] as {"count": 8, "first": "2095-03-13 03:00:00 -04:00:00 EDT", "last": "2098-11-02 01:00:00 -05:00:00 EST"}

  # Suspected bug: asking for the periods of a year without changes stores an
  # empty year, and later lookups for the next year find no period.
  @suspected-bug
  Scenario: base gap2 a period lookup fails after an empty year was queried
    Then the session answers "periods" with ["Asia/Tokyo", 2000] as {"count": 0, "first": null, "last": null}
    And the session answers "period-at" with [[2001, 6, 1, 0, 0, 0], "Asia/Tokyo"] as null

  @suspected-bug
  Scenario: base gap2 the periods around a year are lost after an empty year was queried
    When the session does "periods" with ["Asia/Tokyo", 2000]
    Then the session answers "all-periods" with ["Asia/Tokyo", 2001] as {"count": 0, "first": null, "last": null}

  Scenario: base gap2 the same period lookup succeeds in a fresh process
    Then the session answers "period-at" with [[2001, 6, 1, 0, 0, 0], "Asia/Tokyo"] as "1951-09-09 00:00:00 +09:00:00 JST"

  Scenario: base gap2 a conversion that starts in universal time
    Then the session answers "convert" with [[2024, 7, 1, 12, 0, 0], "Etc/GMT", "America/New_York"] as {"wall": "2024-07-01 08:00:00", "abbreviation": "EDT"}

  Scenario: base gap2 a conversion that ends in universal time
    Then the session answers "convert" with [[2024, 7, 1, 12, 0, 0], "America/New_York", "Etc/GMT"] as {"wall": "2024-07-01 16:00:00", "abbreviation": "GMT"}

  # Suspected bug: a date written as text is never accepted by the zone lookup.
  @suspected-bug
  Scenario: base gap2 a zone lookup with a date written as text finds nothing
    Then the session answers "zone-lookup" with ["2024070112:00:00", "America/New_York"] as null

  Scenario: base gap2 a zone lookup with a date given as fields finds the zone
    Then the session answers "zone-lookup" with [[2024, 7, 1, 12, 0, 0], "America/New_York"] as "America/New_York"

  Scenario: base gap2 a current time setting with zone zero uses the system zone
    When the session does "setting" with ["SetDate", "zone,0"]
    Then the session answers "current-zone" as "Etc/UTC"
