#!/usr/bin/env python3
"""Capture timezone period public calls twice in isolated processes."""
from concurrent.futures import ThreadPoolExecutor
import hashlib, json
from pathlib import Path
import subprocess, tempfile

ROOT=Path(__file__).resolve().parents[3]
FAMILY=ROOT/'docs/research/zone-period-family'
MANIFEST=FAMILY/'cases.json'; PROBE=ROOT/'tools/probes/zone-period-family/probe.pl'; RUNNER=Path(__file__).resolve()
PROFILE=ROOT/'docs/automation/reference-profiles.json'; CONTRACT=ROOT/'docs/research/contracts/zones-business.json'; API=ROOT/'docs/research/api/contract-map.json'
ENV={'PATH':'/usr/bin:/bin','PERL5LIB':str(ROOT/'local/date-manip-7.00/lib/perl5'),'TZ':'Etc/UTC','LANG':'C.UTF-8','LC_ALL':'C.UTF-8'}
CASES=json.loads(MANIFEST.read_text())['cases']
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()

def run_case(case):
    attempts=[]
    for _ in range(2):
        with tempfile.TemporaryDirectory(prefix='datemanip-zone-period-') as cwd:
            p=subprocess.run(['/usr/bin/perl',str(PROBE),case['case_id']],cwd=cwd,env=ENV,text=True,capture_output=True,timeout=15,check=False)
        attempts.append({'exit_code':p.returncode,'stdout':p.stdout,'stderr':p.stderr})
    if attempts[0]!=attempts[1]: raise RuntimeError('nonrepeatable '+case['case_id'])
    a=attempts[0]
    if a['exit_code'] or a['stderr']: raise RuntimeError(f"process failure {case['case_id']}: {a}")
    row=json.loads(a['stdout'])
    row['process_attempts']=[{'exit_code':x['exit_code'],'stdout_sha256':hashlib.sha256(x['stdout'].encode()).hexdigest(),
      'stderr':x['stderr'],'stderr_sha256':hashlib.sha256(x['stderr'].encode()).hexdigest()} for x in attempts]
    row['process_attempts_byte_equal']=True
    return row

with ThreadPoolExecutor(max_workers=4) as pool: observations=list(pool.map(run_case,CASES))
paths=[MANIFEST,PROBE,RUNNER,PROFILE,CONTRACT,API,*[ROOT/p for p in (
 'local/date-manip-7.00/lib/perl5/Date/Manip.pm','local/date-manip-7.00/lib/perl5/Date/Manip/Date.pm',
 'local/date-manip-7.00/lib/perl5/Date/Manip/Obj.pm','local/date-manip-7.00/lib/perl5/Date/Manip/Base.pm',
 'local/date-manip-7.00/lib/perl5/Date/Manip/TZ.pm','local/date-manip-7.00/lib/perl5/Date/Manip/TZ.pod',
 'local/date-manip-7.00/lib/perl5/Date/Manip/Zones.pm')]]
record={'schema_version':1,'status':'research evidence; literal and independent review required',
 'operation_ids':['zone.list-periods','zone.list-all-periods','zone.period-for-date'],
 'execution':{'command':'python3 tools/probes/zone-period-family/run.py','environment':ENV,'perl':'/usr/bin/perl',
  'repetitions_per_case':2,'fresh_temporary_directory_per_repetition':True,'timeout_seconds':15,'parallel_workers':4},
 'sha256':{str(p.relative_to(ROOT)):sha(p) for p in paths},'observations':observations}
print(json.dumps(record,indent=2,sort_keys=True))
