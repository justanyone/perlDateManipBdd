# Executable specification (pytest-bdd)

```sh
bdd/run.sh                              # whole suite (not on a box that forbids pytest)
bdd/remote.sh HOST SLOT test_x.py       # copy the tree to HOST and run there
BDD_COVER_DB=/tmp/cover bdd/run.sh      # with Devel::Cover
BDD_ADAPTER="cargo run -q --bin x" bdd/run.sh   # another implementation
```

## Layout

| Path | Content | In the implementation handoff |
| --- | --- | --- |
| `features/<family>/` | portable scenarios | yes |
| `steps/<family_with_underscores>.py`, `test_<...>.py`, `support/` | Python bindings | yes |
| `perl_features/<family>/`, `test_perl_<...>.py`, `steps/perl_<...>.py` | Perl carriers: scalar/list, native warnings | no |
| `../adapters/perl/` | adapter over public Date::Manip calls | no |

## Protocol

Standard input: `{"family": "<family>", "requests": [{"op": "...", ...}]}`.
Standard output: `{"results": [{"completed": bool, "value": ..., "error": "...",
"warnings": [...]}]}`. One process per batch, so no state crosses batches.
Steps that need state across calls send one request that carries the whole action
list. Operation names, argument names and value shapes are neutral: no module,
method or Perl type names in anything that portable steps send or read.

## Rules

- Expected values are literals in the feature. A step never computes one.
- A scenario that fails is checked against a fresh reference observation. Fix the
  binding. Change a literal only when the observation shows the draft was wrong,
  and record it in the family's `CHANGES` section of `docs/bdd/<family>.md`.
- No skip or xfail without a reason written in `docs/bdd/<family>.md`.
- Portable steps never read `error` text or Perl warning text.
