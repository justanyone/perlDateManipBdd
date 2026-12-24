import json,sys,importlib,time
import gen, emit, heads
for m in "d_parse1 d_parse2 d_parse3 d_parse4 d_parse5 d_parse6 d_format d_config d_lang1 d_lang2".split(): importlib.import_module(m)
seen=set()
import re
if len(sys.argv)>1: gen.OUTS[:]=[o for o in gen.OUTS if o.family=="edge-config"]
for o in gen.OUTS:
    keep=[]
    for r in o.rows:
        q=gen.build(o,r); q.pop("limit"); k=json.dumps(q,sort_keys=True)
        if k not in seen: seen.add(k); keep.append(r)
    o.rows=keep
rows=gen.review("" if len(sys.argv)<2 else sys.argv[1])
idx=emit.emit(rows,heads.H)
old=[i for i in json.load(open("index.json")) if len(sys.argv)>1 and i["family"]!="edge-config"]
idx=json.loads(json.dumps(idx,default=str))
json.dump(old+idx if len(sys.argv)>1 else idx,open("index.json","w"),ensure_ascii=False,default=str)
import collections
print(collections.Counter((i["family"],i["mark"]) for i in idx))
