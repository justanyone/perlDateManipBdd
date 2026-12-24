"""Run one batch of requests through the implementation under test.

The adapter is a separate program chosen by BDD_ADAPTER, so that step
definitions carry no knowledge of the implementation language.
"""
import json
import os
import shlex
import subprocess
import uuid
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def command():
    override = os.environ.get("BDD_ADAPTER")
    if override:
        return shlex.split(override)
    perl = ["perl"]
    cover_db = os.environ.get("BDD_COVER_DB")
    if cover_db:
        # One database per process; bdd/coverage.sh merges them.
        os.makedirs(cover_db, exist_ok=True)
        cover_db = f"{cover_db}/{uuid.uuid4().hex}"
        perl += [f"-I{ROOT}/local/devel-cover-1.52/lib/perl5",
                 f"-MDevel::Cover=-db,{cover_db},-silent,1,-merge,0,"
                 "-coverage,statement,branch,condition,subroutine,"
                 "+select,Date/Manip,+ignore,."]
    return perl + [str(ROOT / "adapters/perl/adapter.pl")]


def run(family, requests):
    """Return one result per request, all made in one fresh process."""
    env = {"PATH": os.environ["PATH"], "TZ": "Etc/UTC",
           "LANG": "C.UTF-8", "LC_ALL": "C.UTF-8"}
    done = subprocess.run(
        command(), input=json.dumps({"family": family, "requests": requests}),
        capture_output=True, text=True, env=env, check=False)
    if done.returncode != 0:
        raise AssertionError(
            f"adapter exit {done.returncode}: {done.stderr[-4000:]}")
    return json.loads(done.stdout)["results"]
