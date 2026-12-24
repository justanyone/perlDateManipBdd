# Public timezone name customization research

This family records 33 original public-call sequences for
`zone.define-alias` and `zone.define-abbreviation`, using `zone.resolve` only as
a public observer of mutable state. The manifest has 75 target or resolver
steps. Twenty-six cases have generic typed requests and literal outcomes;
seven additional cases preserve Perl scalar/list carrier behavior only and are
excluded from portable handoff.

The batch extends the earlier zones/business samples without repeating their
basic examples as its main scope. Alias cases cover case folding, replacement,
failed replacement with retained state, an installed alias as a target, a
resolved custom-alias chain, built-in override and restoration, global reset,
an empty name, omitted or missing inputs, extra arity, and native list returns.
Abbreviation cases cover reordered subsets, duplicate removal, an installed
zone alias, an empty preference, per-name and global reset, documented errors
1/2/3, omitted/empty/undefined values, and every distinct scalar-collapse
result. One reused-service sequence observes a token configured as both an
alias and abbreviation.

Every case starts with a new Date and timezone service in a fresh Perl process
and temporary working directory. The probe applies every entry of the pinned
`oo` profile, including its fixed clock, then checks Date-Manip 7.00,
tzdata2026c, and tzcode2026c through public metadata calls. The environment
fixes the local library, UTC, C UTF-8, Perl hash ordering, and
`PATH=/usr/bin:/bin`. Evidence retains the full profile, archive identity,
runtime, loaded module paths, installed-module hashes, observer-source hashes,
and research-source hashes.

Two final complete captures were byte-identical. Within each capture all 31
cases ran twice, for 66 isolated attempts. The stored representative records
contain all 75 target calls. Each target call is preceded by a public error
clear and error read, and followed immediately by another error read. All clear
calls complete with an undefined scalar; every before/after read is empty.
Every target call completes, standard output and exceptions are empty, and no
value is invented for a thrown call.

Native warnings occur only for selected compatibility shapes: three warnings
for an entirely omitted alias request, two for a missing alias target, one for
an omitted abbreviation, and two for an undefined abbreviation-zone entry.
The raw evidence preserves full diagnostics. The excluded binding feature uses
path-independent diagnostic text and records each return carrier exactly.
Alias success/failure returns scalar `0`/`1`, while list context returns `[0]`
or `[1]`. Abbreviation success is an empty list but an undefined scalar;
reset is `[0]` or scalar `0`; errors 2 and 3 collapse in scalar context to the
offending zone rather than the numeric code. These Perl context effects are not
portable outcomes.

The portable features describe first-zone and all-zone resolution as separate
generic operations. They distinguish an unrecognized request with an absent
result from a recognized abbreviation preference with no matching zones, whose
first result is empty text and all-results value is an empty list. Unsupported
empty, omitted, extra-arity, chain-snapshot, and collision observations remain
tagged `@observed-compatibility @disputed`.

`source-review.json` confirms the documented public entry points and records
private logic inspected only to select branch-distinct public cases. The probe
does not call private helpers. `coverage-map.json` leaves all seven assigned
partitions at `observed-selected-not-complete`. Remaining domains include other
tzdata names and histories, native reference/overload/Unicode carriers,
interactions with offset preferences and date/DST filters, parsing and
conversion effects, configuration reloads, concurrency, and other releases.

Reproduce without replacing the frozen observation:

```sh
python3 tools/probes/zone-names-family/run.py > /tmp/zone-names-candidate.json
cmp /tmp/zone-names-candidate.json docs/research/zone-names-family/observations.json
python3 tools/probes/zone-names-family/review.py
```

The reviewer verifies every manifest key, profile field, setup return, target
call, error-observer sequence, warning, feature literal, operation/partition
map, binding, and provenance hash. It also checks selected named-zone and EDT
facts with Python's independent standard-library zone database and parses all
four drafts with the repository's installed Gherkin parser. These checks close
this research batch only; they are not passing executable BDD scenarios.
