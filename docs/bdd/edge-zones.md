# edge-zones

Clock changes, conversions, epoch seconds and zone names.

Features: `bdd/features/edge-zones/` (1055 cases, all portable; 5 files).
Steps `bdd/steps/edge_zones.py` (shared sentences in `bdd/steps/edge_cz_common.py` and
`bdd/support/edge_cz.py`), adapter `adapters/perl/ops/edge-zones.pl` (shared code in
`adapters/perl/ops/edge-cz-lib.pl`). Each scenario is one session; each action in it
has a 20 s limit, and an action over the limit is a refusal.

Run: `BDD_JOBS=8 bdd/remote.sh HOST SLOT test_edge_zones.py -q`.

No file in `bdd/perl_features/`: every case has a language-neutral meaning. Perl
carriers (list and scalar returns, warnings, error texts) are in the older families.

## Public API map

`TZ::zone`, `date_period`, `periods`, `convert`;
`Date::parse` with a zone, `convert`, `set('zone')`, `set('zdate')`, `secs_since_1970_GMT`
(both directions), `cmp`, `calc`; setting `ForceDate`.

## Partitions

A case id names a row of a feature file. "Script" is a scenario without rows.

| Partition | Covered by |
| --- | --- |
| One second before and exactly at a change, per zone and per direction | ZON-INS-001..354 |
| Skipped clock readings, first and last second | ZON-WALL-001..156 |
| Repeated readings, both sides, daylight saving | ZON-WALL-157..264 |
| Repeated readings without daylight saving | ZON-WALL-265..316 |
| Half hour, quarter hour, two hour and second-level offsets; whole skipped or repeated days; negative daylight saving | Zones of ZON-INS and ZON-WALL (Lord Howe, Troll, Dublin, Apia, Manila, Monrovia and others); Kathmandu in ZON-CNV |
| Conversion over the date line and round trips | ZON-CNV-001..068 |
| Ends of the supported range x offset sign | ZON-CNV-069..092 |
| Last supported year x zones that keep changing the clock | ZON-CNV-137..161 |
| Abbreviation or offset in a date text, also in the wrong season | ZON-CNV-093..136 |
| Alias, abbreviation, offset, unknown name | ZON-NAM-001..049, 103..111 |
| Abbreviation x date x daylight preference | ZON-NAM-050..102 |
| Offset signs of the Etc zones | ZON-NAM-112..117 |
| List of the changes in a year | ZON-NAM-118..147 |
| Epoch zero, before zero, 2^31, overlaps, large values | ZON-EPO-001..070 |
| Set zone against convert, failed conversion and recovery, equal instants | 7 scripts in `zone-changes-of-dates.feature` |
| Finding the zone from the host, custom definitions | Not here: host dependent, or changes shared tables. See `zone-names.md` |

## Independent check

Python `zoneinfo` on the host, tzdata 2026f; Date::Manip 7.00 holds tzdata 2026c.
Python has no refusal for a skipped reading, so a reading that does not survive a round
trip through universal time counts as skipped.

## Disagreements (tag `@suspected-bug`)

- ZON-CNV-153..161: in a zone that still changes its clock (New York, London, Sydney)
  every date in 9999 is refused as "Invalid date in timezone". Zones with a constant
  offset work to the documented end, 9999-12-30.
- ZON-EPO-066..070: a date set from epoch seconds in the first pass of a repeated hour
  reads back as the second pass (New York, Sao Paulo, Troll; Pyongyang the other way).
- ZON-CNV-068: Moscow, 2014-10-25 22:30 universal time, converts there and back to
  21:30. The overlap has no daylight flag that could tell the sides apart.
- ZON-NAM-114..117, ZON-CNV-038, 039, 058, 130, 131: `Etc/GMT+5` is five hours ahead of
  universal time. In the tz database it is five hours behind.
- ZON-WALL-264: Phoenix, 1943-12-31 23:31 asked for as standard time answers the war
  time side. The overlap crosses the end of the year.
- Script "The two readings of a repeated clock are an hour apart": the comparison says
  equal, the exact difference says one hour. The comparison looks only at the reading
  when both dates have the same zone.
- ZON-WALL-155, 156 and ZON-INS-354: Reykjavik in 1968. A difference in the data, not
  in the logic: the host links this zone to Abidjan.
- Not tagged: after a failed conversion the date stays unusable until it is read again.

## Not covered

- All zones: 88 zones were chosen by the kind of change. `zone-transition*`
  and `zone-periods` hold more.
- Dates before the first change of a zone, apart from a few local mean times.
