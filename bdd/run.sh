#!/usr/bin/env bash
# Usage: bdd/run.sh [pytest arguments]
# Coverage: BDD_COVER_DB=/path/cover_db bdd/run.sh
set -euo pipefail
cd "$(dirname "$0")"
venv="${BDD_VENV:-$HOME/.cache/date-manip-bdd-venv}"
if [ ! -x "$venv/bin/pytest" ]; then
  uv venv -q "$venv"
  VIRTUAL_ENV="$venv" uv pip install -q -r requirements.txt
fi
exec "$venv/bin/pytest" -n "${BDD_JOBS:-12}" "$@"
