import json,collections
I=json.load(open('index.json'))
g=collections.OrderedDict()
for i in I:
    k=(i['family'],i['file'],i['pid']); g.setdefault(k,collections.Counter())[i['mark'] or 'ok']+=1
print("total",len(I))
last=None
for (f,fi,p),c in g.items():
    if f!='edge-language' or fi in('encodings','danish'): print(f,fi,p,dict(c))
b=collections.OrderedDict()
for i in I:
    if i['mark'] in('!','hang'): b.setdefault((i['family'],i['pid'],i['why']),[]).append((i['cid']," ¦ ".join(i['cells'])[:50],str(i['got'])[:30]))
for k,v in b.items(): print(k,len(v),v[0])
