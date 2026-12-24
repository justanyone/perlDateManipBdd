#!/usr/bin/env bash
# Usage: bdd/remote.sh HOST SLOT [pytest arguments]
# Copies the working tree to HOST:bdd-work/SLOT and runs the suite there.
set -euo pipefail
host=$1; slot=$2; shift 2
root="$(cd "$(dirname "$0")/.." && pwd)"
ssh "$host" "mkdir -p bdd-work/$slot"
rsync -a --delete --exclude .git --exclude __pycache__ "$root/" "$host:bdd-work/$slot/"
ssh "$host" "PATH=\$HOME/.local/bin:\$PATH bdd-work/$slot/bdd/run.sh $(printf '%q ' "$@")"
