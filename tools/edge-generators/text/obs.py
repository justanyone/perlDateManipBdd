import json, subprocess, os, sys, re
ROOT="/home/kevin/my_code/perlDateManipBdd"
def run(reqs, fam="edge-parsing"):
    env={"PATH":os.environ["PATH"],"TZ":"Etc/UTC","LANG":"C.UTF-8","LC_ALL":"C.UTF-8"}
    p=subprocess.run(["perl",ROOT+"/adapters/perl/adapter.pl"],input=json.dumps({"family":fam,"requests":reqs}),capture_output=True,text=True,env=env)
    if p.returncode: raise SystemExit(p.stderr[-3000:])
    return json.loads(p.stdout)["results"]
def req(settings,actions,clock="2040-02-28-10:20:30,Etc/UTC",limit=30):
    return {"op":"text.session","settings":[["Defaults","1"]]+settings+[["ForceDate",clock]],"actions":actions,"limit":limit}
def short(r):
    if "accepted" in r and not r["accepted"]: return "rejected:"+r.get("reason","")
    for k in("value","texts","values"):
        if k in r: return r[k]
    return r
if __name__=="__main__":
    import ast
    S=ast.literal_eval(sys.argv[1]); verb=sys.argv[2]
    A=[[verb]+l.rstrip("\n").split("¦") for l in sys.stdin if l.strip()]
    r=run([req(S,A)])[0]
    if not r["completed"]: print(r)
    else:
        for a,x in zip(A,r["value"]["results"]): print(a[1:],"->",short(x), x.get("universal","") if x.get("universal")!=x.get("value") else "")
