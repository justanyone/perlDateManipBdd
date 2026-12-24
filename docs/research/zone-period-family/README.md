# Public timezone-period queries

This bounded family characterizes the public `Date::Manip::TZ` methods `periods`,
`all_periods`, and `date_period`, mapped to `zone.list-periods`,
`zone.list-all-periods`, and `zone.period-for-date`. It contains 31 original
requests: 11 beginning-period queries, 8 intersecting-period queries, and 12
date-to-period queries. Twenty-three rows are portable, two are disputed, and six
preserve Perl carrier, warning, or coercion behavior only.

The requests deliberately use `America/Chicago` for transition cases. The older
zones-business research already has basic New York gap/overlap examples, while
the zone-transition-boundaries family has exact New York, London, Lord Howe,
Apia, and UTC boundary seconds plus eight period enumerations. This family adds
the three public call shapes, range direction, omitted start, years 1 and 9999,
generated year 2100 rules, native contexts, invalid carriers, and exact call
completion semantics without duplicating those fixtures.

## Reference setup and evidence

Every case ran twice in a separate `/usr/bin/perl` process and fresh temporary
working directory, with at most four processes active and a 15-second timeout.
The environment contained only:

```text
PATH=/usr/bin:/bin
PERL5LIB=/home/kevin/my_code/perlDateManipBdd/local/date-manip-7.00/lib/perl5
TZ=Etc/UTC
LANG=C.UTF-8
LC_ALL=C.UTF-8
```

Each process constructed a new `Date::Manip::Date` 7.00 receiver and applied the
exact `oo` settings in `docs/automation/reference-profiles.json`: `Defaults=1`,
the fixed `2040-02-28 10:20:30 Etc/UTC` clock, English/ASCII/US input, and the
recorded calendar and business defaults. The public timezone service reported
`tzdata2026c` and `tzcode2026c`. `observations.json` pins the profile, contract,
API map, probe, runner, and loaded source hashes. Both complete process payloads
were byte-identical for every case. Public `err` was read immediately before and
after each scalar and list call; it remained the empty string throughout.

`periods` and `all_periods` return record counts in scalar context and ordered
twelve-field period records in list context. `date_period` returns one record or
undefined in scalar context and zero or one record in list context. Invalid zone
calls completed with warnings, an undefined scalar result, and an empty list.
The unsupported text date carrier interrupted both calls; the evidence therefore
has an exception and deliberately has no return or return-type fields. The Perl
warning text and native record hashes live only in the excluded binding feature.

## Reviewed behavior

For Chicago in 2040, beginning-period enumeration returns the March and November
transitions, while intersecting-period enumeration also returns the carry-in CST
record. A 2039–2040 request returns four beginnings. An omitted start ending in
1883 returns the initial LMT record and the first CST record. Decreasing bounds
return no records. Generated 2100 behavior retains the current two-transition
shape. Intersecting enumeration at years 1 and 9999 returns exact endpoint
records; the final year record ends in 10000.

An ordinary absolute instant and ordinary wall time select CST. Chicago's
2040-03-11 02:30 wall time has no period. Its repeated 2040-11-04 01:30 wall time
selects CST with selector zero and CDT with selector one. Independent Python
`zoneinfo` checks against system tzdata 2026c confirm the Chicago offsets, the
two overlap folds, and the gap's failure to round-trip through UTC.

The fixed zone needs separate treatment. System IANA tzdata 2026c interprets
`Etc/GMT+5` as UTC minus five, but Date-Manip 7.00's returned period says
`+05:00:00` and `GMT+5`. `ZP-ALL-FIXED` and `ZP-DATE-WALL-FIXED` are therefore
tagged `@disputed` rather than defining the portable contract. Beginning-period
queries for this stable zone return no records and do not expose the sign, so
those empty results remain portable observations.

## Reproduction and review

```sh
python3 tools/probes/zone-period-family/run.py > /tmp/zone-period-replay.json
cmp /tmp/zone-period-replay.json docs/research/zone-period-family/observations.json
python3 tools/probes/zone-period-family/review.py
PERL5LIB=local/bdd-runner/lib/perl5 perl tools/runner-trial/parse-features.pl spec/drafts/zone-periods
```

The strict reviewer checks every case ID, exact request, profile and provenance
hash, completion/no-return shape, warning, observer result, native list hash,
portable period literal, disputed literal, feature map, canonical operation ID,
and independent zone fact.

## Finite remaining work

This is branch-directed evidence, not a claim that the full zone/year/carrier
domain is complete. The bounded follow-up domains are list years zero, negative,
fractional, and empty text; reference and extra-argument carriers; an omitted
`isdst` argument and non-scalar flags for `date_period`; field arrays longer than
six elements; and additional aliases or fixed offsets. A further historical-zone
matrix would overlap the dedicated transition-boundary family and should be added
only for a specific uncovered public branch or semantic question.
