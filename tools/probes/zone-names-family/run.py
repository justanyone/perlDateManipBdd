#!/usr/bin/env python3
"""Run each public zone-name customization sequence twice in isolation."""
import hashlib
import json
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[3]
FAMILY = ROOT / "docs/research/zone-names-family"
MANIFEST = FAMILY / "cases.json"
PROFILE = ROOT / "docs/automation/reference-profiles.json"
PROBE = Path(__file__).with_name("probe.pl")
LIB = ROOT / "local/date-manip-7.00/lib/perl5"
ENVIRONMENT = {
    "PATH": "/usr/bin:/bin", "PERL5LIB": str(LIB), "TZ": "Etc/UTC",
    "LANG": "C.UTF-8", "LC_ALL": "C.UTF-8",
    "PERL_HASH_SEED": "0", "PERL_PERTURB_KEYS": "0",
}
RESEARCH_SOURCES = (
    LIB / "Date/Manip/TZ.pm", LIB / "Date/Manip/TZ.pod",
    LIB / "Date/Manip/Obj.pm", LIB / "Date/Manip/Date.pm",
    ROOT / "docs/research/contracts/zones-business.json",
    ROOT / "docs/research/api/contract-map.json",
)


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def observe(case):
    outputs = []
    for _ in range(2):
        with tempfile.TemporaryDirectory(prefix="zone-name-") as cwd:
            result = subprocess.run(
                ["/usr/bin/perl", str(PROBE), case["case_id"]],
                cwd=cwd, env=ENVIRONMENT, capture_output=True, check=True, timeout=20,
            )
        assert result.stderr == b"", (case["case_id"], result.stderr)
        outputs.append(result.stdout)
    assert outputs[0] == outputs[1], case["case_id"]
    return json.loads(outputs[0])


manifest = json.loads(MANIFEST.read_text())
with ThreadPoolExecutor(max_workers=4) as pool:
    observations = list(pool.map(observe, manifest["cases"]))
loaded = {}
for observation in observations:
    for name, raw in observation["loaded"].items():
        path = Path(raw).resolve()
        assert path == LIB / name, (name, path)
        loaded[str(path.relative_to(ROOT))] = digest(path)
observer_sources = (MANIFEST, PROFILE, PROBE, Path(__file__).resolve())
print(json.dumps({
    "schema_version": 1,
    "status": "repeatable public-call research only",
    "execution": {
        "repetitions_per_case": 2, "parallel_workers": 4, "timeout_seconds": 20,
        "fresh_process_and_temporary_working_directory_per_attempt": True,
        "environment": ENVIRONMENT,
    },
    "observations": observations,
    "observer_source_sha256": {
        str(path.relative_to(ROOT)): digest(path) for path in observer_sources
    },
    "research_source_sha256": {
        str(path.relative_to(ROOT)): digest(path) for path in RESEARCH_SOURCES
    },
    "loaded_module_sha256": loaded,
}, indent=2, ensure_ascii=False, sort_keys=True))
