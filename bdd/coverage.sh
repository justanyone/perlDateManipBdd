#!/usr/bin/env bash
# Usage: BDD_COVER_DB=/path/dir bdd/run.sh && bdd/coverage.sh /path/dir
# Merges the per-process databases into DIR.merged and prints the report.
set -euo pipefail
dir=$1
root="$(cd "$(dirname "$0")/.." && pwd)"
cover() { perl -I"$root/local/devel-cover-1.52/lib/perl5" "$root/local/devel-cover-1.52/bin/cover" "$@"; }
rm -rf "$dir.merged"
cover -silent -write "$dir.merged" "$dir"/*/ >/dev/null
cover "$dir.merged"
