# Public configured week-year-start research

This batch records 23 original public request sequences for
`calendar.week-year-start` through `Date::Manip::Base->week1_day1`. It covers
selected `janN`, `dowN`, and `firstday` rules; Monday and Sunday week starts;
returned dates in both December and January; supported years 1 and 9999; eight
unsupported year shapes; an A-B-A configuration sequence; and retention after
invalid `FirstDay` and `Week1ofYear` requests.

The repository already had four direct default-profile calls for years
2039–2042. `cases.json` names those prior case IDs, and this batch does not
repeat their requests. The accepted 105-setting week-count matrix remains the
broad evidence for all valid setting combinations; these direct cases specify
the returned start-date contract without repeating that whole matrix.

Every case uses a new `Date::Manip::Base`, Perl process, and temporary working
directory. The probe applies the recorded `oo` profile in order, omitting
`ForceDate` because this Base service has no clock input. The environment fixes
the local Date-Manip 7.00 library, UTC, C UTF-8, Perl hash ordering, and
`PATH=/usr/bin:/bin`. Each case was captured twice and the two canonical JSON
outputs matched byte for byte.

For all configured valid and endpoint requests, the reviewer independently
calculates the result with Python's Gregorian calendar and weekday facilities.
It separately freezes the compatibility results for omitted, absent, empty,
text, fractional, zero, negative, and 10000 year inputs. Omitted and explicit
absent values return an absent year field with month 1 and day 2; empty and text
values retain those text fields. These are observed compatibility records, not
valid civil dates. Generic portable rows retain only whether a diagnostic was
emitted. Exact native warnings, source locations, scalar array-reference
returns, repeated scalar returns, list-context carriers, standard output, and
public error snapshots remain in the excluded binding feature.

`source-review.json` classifies the documented public method and configuration
surface. The private implementation was inspected only to select observable
partitions; the probe never calls a private entrypoint. `feature-map.json` ties
each of 23 portable rows and 41 native step rows to its exact request, profile,
result, diagnostics, and evidence. `coverage-map.json` lists remaining carriers,
settings, runtimes, releases, and source-measurement work. This batch did not
measure source coverage and makes no branch-completeness or whole-operation
completion claim.

Reproduce without replacing frozen evidence:

```sh
python3 tools/probes/week-year-start-family/run.py > /tmp/week-year-start-candidate.json
cmp /tmp/week-year-start-candidate.json docs/research/week-year-start-family/observations.json
python3 tools/probes/week-year-start-family/review.py
PERL5LIB=$PWD/local/bdd-runner/lib/perl5 perl tools/runner-trial/parse-features.pl spec/drafts/week-year-starts/*.feature
```

The authoring generator renders frozen research values into draft features. It
must not run as part of a future conformance test or replace a failing expected
result.
