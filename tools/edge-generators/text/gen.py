"""Case tables -> observation -> review -> feature files. Scratch only."""
import re, sys, collections
from obs import run, req
ROOT="/home/kevin/my_code/perlDateManipBdd"
OUTS=[]   # outlines
def disp(t):
    if t=="" : return "{nothing}"
    out=[]
    for i,c in enumerate(t):
        o=ord(c)
        edge = c==" " and (i==0 or i==len(t)-1 or t[i-1]==" ")
        import unicodedata
        if edge or o<32 or o==127 or c in '|"\\' or unicodedata.category(c) in("Cc","Cf","Zs","Zl","Zp","Mn","Cn","Co") and c!=" ": out.append("{U+%04X}"%o)
        else: out.append(c)
    return "".join(out)
def undisp(text):
    if text=="{nothing}": return ""
    text=re.sub(r"\{(\d+) x ([^{}]+)\}",lambda m:m[2].replace("SPACE"," ")*int(m[1]),text)
    return re.sub(r"\{U\+([0-9A-F]{4,6})\}",lambda m:chr(int(m[1],16)),text)
class O: pass
def G(family,file,pid,title,rows,verb="read",cols=("text",),clock="2040-02-28 10:20:30",zone="Etc/UTC",settings=(),when=None,extra=(),then="result",tags=(),about="",limit=None,pre=()):
    """rows: list of (cells..., expected[, mark, why]); expected None = to be looked at.
    mark: '~' accepted observation differs from my reading, '!' suspected defect"""
    o=O(); o.__dict__.update(locals()); OUTS.append(o)
def T(block):
    """text => expected [~ why | ! why]; REJ for refusal"""
    r=[]
    for l in block.strip("\n").split("\n"):
        l=l.strip()
        if not l or l.startswith("#"): continue
        m=re.match(r"(.*?)\s*=>\s*(.*?)(?:\s+([~!])\s*(.*))?$",l)
        if not m: r.append((*l.split(" ¦ "),None)); continue
        cells=[c.strip() for c in m[1].split(" ¦ ")]
        r.append((*cells, m[2] or None, m[3], m[4]) if m[3] else (*cells,m[2] or None))
    return r
W={"read":('I read the text "<text>"',lambda c:["read",c["text"]]),
 "read-opt":('I read the text "<text>" with the options "<options>"',lambda c:["read",c["text"],*c["options"].split()]),
 "read-bytes":('I read the bytes "<bytes>"',lambda c:["read-bytes",c["bytes"].replace(" ","")]),
 "read-time":('I read the time "<text>" onto "<base>"',lambda c:["read-time",c["base"],c["text"]]),
 "read-date":('I read the date "<text>" onto "<base>"',lambda c:["read-date",c["base"],c["text"]]),
 "read-pattern":('I read "<text>" with the pattern "<pattern>"',lambda c:["read-pattern",c["pattern"],c["text"]]),
 "write":('I write "<date>" with the pattern "<pattern>"',lambda c:["write",c["date"],c["pattern"]]),
 "write-bytes":('I write "<date>" as bytes with the pattern "<pattern>"',lambda c:["write-bytes",c["date"],c["pattern"]]),
 "duration":('I read the duration "<text>"',lambda c:["duration",c["text"]]),
 "duration-write":('I write the duration "<duration>" with the pattern "<pattern>"',lambda c:["duration-write",c["duration"],c["pattern"]]),
 "repeat":('I list the repetition "<text>" from "<from>" to "<to>"',lambda c:["repeat",c["text"],c["from"],c["from"],c["to"]]),
 "repeat0":('I list the repetition "<text>" from "" to ""',lambda c:["repeat",c["text"],"","",""]),
 "shift":('I move "<date>" by "<amount>"',lambda c:["shift",c["date"],c["amount"]]),
 "set":('I change the setting "<name>" to "<value>"',lambda c:["set",c["name"],c["value"]]),
}
SPECIAL={"clock","zone"}
def build(o,row):
    cells=dict(zip(o.cols,row)); c={k:undisp(v) for k,v in cells.items()}
    ck=c.get("clock",o.clock); z=c.get("zone",o.zone)
    st=[]
    for n,v in o.settings:
        for k,x in c.items(): v=v.replace("<%s>"%k,x)
        st.append([n,v])
    r=req(st,[a(c) for _,a in o.pre]+[W[o.verb][1](c)],clock=ck.replace(" ","-")+","+z,limit=o.limit or 60)
    # clock is set first in steps; keep the same order
    r["settings"]=[["Defaults","1"],["ForceDate",ck.replace(" ","-")+","+z]]+st
    return r
def norm(o,x):
    if x.get("accepted") is False:
        return "REJ" if x["reason"] not in("time-limit","exception") else "REJ*"+x["reason"] if "reason" in x and x["reason"] in("time-limit","exception") else "REJ"
    if "texts" in x: return x["texts"][0] if x["texts"][0] is not None else "None"
    if "values" in x: return ", ".join(v.replace(" 00:00:00","") for v in x["values"]) or "NONE"
    if o.verb=="duration": return x["value"]+(" b" if x["kind"]=="business" else "")
    if o.then=="universal": return x["value"]+" / "+x["universal"]
    if o.then=="setting": return "OK"
    return x["value"]
def observe(only=None):
    todo=[(o,row) for o in OUTS if not only or re.search(only,o.pid) for row in o.rows]
    from concurrent.futures import ThreadPoolExecutor
    # each request in its own process group of 1: isolation equals the suite
    def one(t):
        o,row=t; r=run([build(o,row)])[0]
        if not r["completed"]: return "DIED "+r["error"][:150]
        x=r["value"]["results"][-1]
        if x.get("accepted") is False and "reason" not in x: x["reason"]="x"
        return norm(o,x)
    with ThreadPoolExecutor(10) as ex: res=list(ex.map(one,todo))
    return list(zip(todo,res))
def want(s):
    if s is None: return None
    if re.fullmatch(r"\d{4}-\d\d-\d\d",s): return s+" 00:00:00"
    return s

RAISE="the call raises instead of reporting a refusal"
SLOW="the call does not come back in reasonable time"
def classify(o,row,got,V):
    """-> (status, expected, mark, why)"""
    k=len(o.cols); exp=row[k]
    if o.verb in("read","read-opt","read-bytes","read-time","read-date","read-pattern","shift"):
        exp=want(exp)
    if o.verb in("write","write-bytes","duration-write") and exp is not None: exp=undisp(exp)
    mark=why=None
    if len(row)>k+1: mark,why=row[k+1],row[k+2]
    for key in (" ¦ ".join(row[:k]),row[0],row[k-1]):
        if key in V.get(o.pid,{}): mark,why=V[o.pid][key]
    if got=="REJ*exception": mark,why="!",RAISE
    if got=="REJ*time-limit": mark,why="hang",SLOW
    if o.family=="edge-language" and exp not in(None,"REJ") and got=="REJ" and not mark: mark,why="?",""
    if o.verb=="write" and exp is not None and exp.casefold()==got.casefold() and not mark: exp=got
    bad = got.startswith("DIED") or (exp is not None and exp!=got and not mark) or (exp==got and mark in("!","~","?") and exp is not None)
    return bad,exp,mark,why
def review(only=None,V=None):
    if V is None:
        import glob,importlib; V={}
        for f in sorted(glob.glob("d_verdict_*.py")): 
            m=importlib.import_module(f[:-3]); V.update(m.V)
    obs=observe(only); n=0; allr=[]
    for (o,row),got in obs:
        bad,exp,mark,why=classify(o,row,got,V); allr.append((o,row,got,exp,mark,why))
        if bad or (exp is None and not mark and not QUIET):
            if bad or not QUIET: n+=1; print(f"{o.pid} | {' ¦ '.join(row[:len(o.cols)])[:90]} => {got}   [{exp}] {mark or ''}")
    print(len(obs),"cases",n,"to review"); return allr
QUIET=True
