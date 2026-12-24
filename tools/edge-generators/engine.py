import json, re, subprocess, sys, os, collections
from concurrent.futures import ThreadPoolExecutor
ROOT="/home/kevin/my_code/perlDateManipBdd"
sys.path.insert(0, ROOT+"/bdd")
from support import edge_cz
ENV={"PATH":os.environ["PATH"],"TZ":"Etc/UTC","LANG":"C.UTF-8","LC_ALL":"C.UTF-8"}
def run_batch(family, msgs):
    d=subprocess.run(["perl",ROOT+"/adapters/perl/adapter.pl"],input=json.dumps({"family":family,"requests":msgs}),capture_output=True,text=True,env=ENV)
    if d.returncode: raise SystemExit(d.stderr[-3000:])
    return json.loads(d.stdout)["results"]
def run_all(family,msgs):
    n=max(1,(len(msgs)+5)//6)
    parts=[msgs[i:i+n] for i in range(0,len(msgs),n)]
    with ThreadPoolExecutor(6) as ex: return [r for p in ex.map(lambda p:run_batch(family,p),parts) for r in p]
def subst(t,row): 
    return re.sub(r"<([a-z0-9 _-]+)>",lambda m:str(row[m.group(1)]),t)
class Feature:
    def __init__(s,family,name,title,intro,prefix):
        s.family,s.name,s.title,s.intro,s.prefix=family,name,title,intro,prefix
        s.blocks=[];s.n=0;s.titles=set();s.log=[]
    def outline(s,title,steps,cols,rows,oracle=None,note="",background="",reason="",hang=False):
        """steps: list of lines; ask lines 'Then SUBJECT ?col'. oracle(row)->dict col->str (or None)"""
        seen=set();rr=[]
        for r in rows:
            r=tuple(map(str,r)); assert len(r)==len(cols),(title,r)
            if r in seen: print("DUP",title,r); continue
            seen.add(r); rr.append(dict(zip(cols,r)))
        s.blocks.append(dict(kind="o",title=title,steps=steps,cols=cols,rows=rr,oracle=oracle,note=note,reason=reason))
    def script(s,title,steps,tags="",note="",table=None):
        s.blocks.append(dict(kind="s",title=title,steps=steps,tags=tags,note=note))
    def _message(s,lines):
        ses=edge_cz.Session(); asks=[]
        for l in lines:
            if isinstance(l,tuple):  # table
                part,rows=l; ses.message[part]+= [list(r) for r in rows]; continue
            kw,text=l.split(" ",1)
            m=re.fullmatch(r"(.+) \?(\w*)",text)
            if m: asks.append((m.group(2),ses.ask(m.group(1))))
            else: ses.perform(text)
        return ses.message,asks
    def build(s):
        msgs=[];ref=[]
        for b in s.blocks:
            if b["kind"]=="o":
                for r in b["rows"]:
                    m,a=s._message([subst(l,r) if isinstance(l,str) else l for l in b["steps"]]); msgs.append(m);ref.append((b,r,a))
            else:
                m,a=s._message(b["steps"]);msgs.append(m);ref.append((b,None,a))
        res=run_all(s.family,msgs)
        for (b,r,a),x,m in zip(ref,res,msgs):
            assert x["completed"],(b["title"],r,x)
            got={}
            claimed={i for _,i in a}
            for i,v in enumerate(x["value"]):
                if "refused" in v and i not in claimed: print("UNCLAIMED",s.name,b["title"],r,m["actions"][i],v)
            for c,i in a:
                v=x["value"][i]; got[c]=("R",v["refused"]) if "refused" in v else ("V",edge_cz.shown(v["value"]))
            if b["kind"]=="s": b["got"]=[got.get(c) for c,_ in a]; b["asks"]=a; b["gotlist"]=[("R",x["value"][i]["refused"]) if "refused" in x["value"][i] else ("V",edge_cz.shown(x["value"][i]["value"])) for _,i in a]
            else: r["_got"]=got
        return s
    def emit(s,write=True):
        out=[]; tag="@"+s.family
        out.append(tag); out.append(f"Feature: {s.title}")
        for l in s.intro.strip().splitlines(): out.append("  "+l.strip())
        total=0; bugs=[]; hangs=0
        for b in s.blocks:
            if b["kind"]=="s":
                title=b["title"]; assert title not in s.titles,title; s.titles.add(title)
                tags=set(b["tags"].split())
                g=iter(b["gotlist"]); lines=[]
                for l in b["steps"]:
                    if isinstance(l,tuple):
                        part,rows=l
                        lines.append(f"    Given these {part}:"); lines.append("      | definition | name |")
                        lines+= [f"      | {d} | {n} |" for d,n in rows]; continue
                    m=re.fullmatch(r"(.+) \?(\w*)",l)
                    if m:
                        k,v=next(g)
                        if k=="V": lines.append(f'    {m.group(1)} is "{v}"')
                        else:
                            lines.append(f"    {m.group(1)} is refused")
                            if v=="time limit": tags.add("@hang")
                            elif v.startswith("interrupted"): tags.add("@suspected-bug")
                            s.log.append(("refusal",title,v))
                    else: lines.append("    "+l)
                out.append("")
                if tags: out.append("  "+" ".join(sorted(tags)))
                out.append(f"  Scenario: {title}")
                if b["note"]: out.append("    "+b["note"])
                kwprev=None
                for l in lines:
                    ls=l.strip().split(" ",1)
                    if not l.strip().startswith("|"):
                        if ls[0]==kwprev: l="    And "+ls[1]
                        kwprev=ls[0]
                    out.append(l)
                total+=1
                continue
            groups=collections.OrderedDict()
            asks=[re.fullmatch(r"(.+) \?(\w+)",l) for l in b["steps"] if isinstance(l,str)]
            askcols=[m.group(2) for m in asks if m]
            for r in b["rows"]:
                exp=b["oracle"](r) if b["oracle"] else None
                if exp is not None and not isinstance(exp,dict): exp={askcols[0]:exp}
                pat=[];dis=False;indep={}
                for c in askcols:
                    k,v=r["_got"][c]
                    pat.append("V" if k=="V" else "T" if v=="time limit" else "I" if v.startswith("interrupted") else "R")
                    if exp and exp.get(c) is not None:
                        e=str(exp[c]); g=v if k=="V" else "refused"
                        if e!=g: dis=True; indep[c]=e
                groups.setdefault((tuple(pat),dis),[]).append((r,indep))
                if dis or "I" in pat or "T" in pat: bugs.append((b["title"],{c:r[c] for c in b["cols"]},r["_got"],indep))
            multi=len(groups)>1
            for (pat,dis),rows in groups.items():
                tags=[]
                if dis or "I" in pat: tags.append("@suspected-bug")
                if "T" in pat: tags.append("@hang"); hangs+=len(rows)
                sfx=[]
                if any(p!="V" for p in pat): sfx.append("refused" if all(p!="V" for p in pat) else "partly refused")
                if "T" in pat: sfx=["no answer in the time limit"]
                if "I" in pat: sfx.append("without a reported reason")
                if dis: sfx.append("differs from the independent answer")
                if len(pat)>1 and any(p!="V" for p in pat) and not all(p!="V" for p in pat): sfx.append("("+", ".join(c for c,p in zip(askcols,pat) if p!="V")+")")
                title=b["title"]+(": "+" ".join(sfx) if sfx else "")
                assert title not in s.titles,title; s.titles.add(title)
                out.append("")
                if tags: out.append("  "+" ".join(tags))
                out.append(f"  Scenario Outline: {title} [<case>]")
                if b["note"]: out.append("    "+b["note"])
                if dis and b["reason"]: out.append("    "+b["reason"])
                kwprev=None; pi=iter(zip(askcols,pat)); valcols=[]
                for l in b["steps"]:
                    if isinstance(l,tuple):
                        part,rws=l; out.append(f"    {'And' if kwprev=='Given' else 'Given'} these {part}:"); out.append("      | definition | name |"); out+= [f"      | {d} | {n} |" for d,n in rws]; kwprev="Given"; continue
                    m=re.fullmatch(r"(.+) \?(\w+)",l)
                    if m:
                        c,p=next(pi)
                        if p=="V": l=f'{m.group(1)} is "<{c}>"'; valcols.append(c)
                        else: l=f"{m.group(1)} is refused"
                    k,t=l.split(" ",1)
                    out.append("    "+("And" if k==kwprev else k)+" "+t); kwprev=k
                usedcols=[c for c in b["cols"]]
                hdr=["case"]+usedcols+valcols+([f"independent {c}" for c in askcols if any(c in i for _,i in rows)] if dis else [])
                tab=[hdr]
                for r,indep in rows:
                    s.n+=1; total+=1
                    line=[f"{s.prefix}-{s.n:03d}"]+[r[c] for c in usedcols]+[r["_got"][c][1] for c in valcols]
                    if dis: line+=[indep.get(h[12:],"same") for h in hdr if h.startswith("independent ")]
                    tab.append(line)
                w=[max(len(x[i]) for x in tab) for i in range(len(hdr))]
                out.append(""); out.append("    Examples:")
                for x in tab: out.append("      | "+" | ".join(v.ljust(w[i]) for i,v in enumerate(x))+" |")
        s.total=total;s.bugs=bugs
        text="\n".join(out)+"\n"
        d=f"{ROOT}/bdd/features/{s.family}"; os.makedirs(d,exist_ok=True)
        if write: open(f"{d}/{s.name}.feature","w").write(text)
        print(f"{s.family}/{s.name}: {total} cases, {len(bugs)} flagged")
        return s
    def report(s,n=5,w=70):
        g=collections.OrderedDict()
        for t,r,got,i in s.bugs: g.setdefault((t,tuple(sorted(i))),[]).append((r,got,i))
        for (t,_),l in g.items():
            print(f"  ! {t} x{len(l)}")
            for r,got,i in l[:n]: print("      ",*r.values(),"| got",*[v[1][:w] for v in got.values()],"| indep",*[str(v)[:w] for v in i.values()])
        for x in dict.fromkeys(s.log): print("  .",x[1],"->",x[2][:140])
