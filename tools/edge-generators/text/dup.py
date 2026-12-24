import importlib,gen,collections,json
for m in "d_parse1 d_parse2 d_parse3 d_parse4 d_parse5 d_parse6 d_format d_config d_lang1 d_lang2".split(): importlib.import_module(m)
seen={}; n=0
for o in gen.OUTS:
    keep=[]
    for r in o.rows:
        q=gen.build(o,r); q.pop("limit"); k=json.dumps(q,sort_keys=True)
        # settings that repeat the default order do not make a new case
        if k in seen: n+=1; print("dup",o.pid,r[:len(o.cols)],"=",seen[k]) if n<60 else None
        else: seen[k]=o.pid; keep.append(r)
    o.rows=keep
print(n)
