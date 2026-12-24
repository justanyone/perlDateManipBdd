import sys, glob, importlib, collections, json, os, gen
from gen import *
FILES={}  # (family,file)->title, about
def safe(c): return c.replace("\\","{U+005C}").replace("|","{U+007C}").replace('"',"{U+0022}").replace("<","{U+003C}").replace(">","{U+003E}")
def thenline(o,got):
    v=o.verb
    if got=="REJ": return "Then the setting is refused" if o.then=="setting" else "Then it is refused",[]
    if got.startswith("REJ*"): return "Then it gives no result",[]
    if v in("write","duration-write"): return 'Then the written text is "<written>"',[("written",safe(disp(got)))]
    if v=="write-bytes": return 'Then the written bytes are "<bytes>"',[("bytes",got)]
    if v=="duration":
        val,_,b=got.partition(" "); return 'Then the duration is "<duration>" of kind "<kind>"',[("duration",val),("kind","business" if b else "standard")]
    if v in("repeat","repeat0"):
        return ("Then there are no dates",[]) if got=="NONE" else ('Then the dates are "<dates>"',[("dates",got)])
    if o.then=="universal":
        a,b=got.split(" / "); return 'Then the result is "<result>", which is "<universal>" in universal time',[("result",a),("universal",b)]
    if o.then=="setting": return "Then the setting is accepted",[]
    return 'Then the result is "<result>"',[("result",got)]
CAT={None:("",""),"~":(" - readings that differ from plain expectation","@observed-compatibility"),"!":(" - suspected defects","@suspected-bug"),"hang":(" - calls that do not come back","@hang @suspected-bug"),"?":(" - usual wording that is not understood","@observed-compatibility @wording-not-understood")}
def emit(allrows,heads,extra_tail={}):
    byfile=collections.OrderedDict(); num=collections.Counter(); index=[]
    for o,row,got,exp,mark,why in allrows:
        num[o.pid]+=1; cid=f"{o.pid}-{num[o.pid]:03d}"
        t,cols=thenline(o,got)
        g=byfile.setdefault((o.family,o.file),collections.OrderedDict())
        g.setdefault((id(o),mark,t),[o,[]])[1].append((cid,row,cols,why,exp))
        index.append(dict(family=o.family,file=o.file,pid=o.pid,cid=cid,cells=row[:len(o.cols)],got=got,exp=exp,mark=mark,why=why))
    for (fam,f),groups in byfile.items():
        title,about=heads[(fam,f)] if (fam,f) in heads else heads[fam](f)
        out=[f"@{fam} @portable @reference-observed",f"Feature: {title}"]+["  "+l for l in about.split("\n")]+[""]
        names=set()
        for (oid,mark,t),(o,rows) in groups.items():
            suffix,tag=CAT[mark]
            nm=f"{o.pid} {o.title}{suffix}"
            if t.endswith("refused"): nm+=" (refused)"
            elif t.endswith("no result"): nm+=" (no result)"
            elif t.endswith("no dates"): nm+=" (no dates)"
            assert nm not in names,nm; names.add(nm)
            if tag: out.append("  "+tag)
            out.append(f"  Scenario Outline: {nm}, case <case>")
            ck="<clock>" if "clock" in o.cols else o.clock; z="<zone>" if "zone" in o.cols else o.zone
            out.append(f'    Given the clock stands at "{ck}" in zone "{z}"')
            for n,v in o.settings: out.append(f'    And the setting "{n}" is "{v}"')
            for t_,_ in o.pre: out.append("    "+t_)
            if mark=="hang": out.append("    And at most 10 seconds are allowed for a call")
            if o.when: 
                for w in o.when: out.append("    When "+w)
            w=W[o.verb][0]
            out.append(f"    When {w}"); out.append("    "+t); out.append(""); out.append("    Examples:")
            note=mark in("!","~","hang")
            # for a defect also show what an independent reading expects
            head=["case",*o.cols,*[c for c,_ in rows[0][2]]]+(["note"] if note else [])
            tab=[head]
            for cid,row,cols,why,exp in rows:
                line=[cid,*[safe(c) for c in row[:len(o.cols)]],*[v for _,v in cols]]
                if note: line.append(safe((why or "")+(f"; expected {disp(str(exp)) if exp!='REJ' else 'a refusal'}" if mark=="!" and exp else "")))
                tab.append(line)
            for l in tab: out.append("      | "+" | ".join(l)+" |")
            out.append("")
        p=f"{ROOT}/bdd/features/{fam}/{f}.feature"; os.makedirs(os.path.dirname(p),exist_ok=True)
        open(p,"w").write("\n".join(out).rstrip()+"\n")
    return index
