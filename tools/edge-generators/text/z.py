from obs import *
for v in ("2041-02-29-00:00:00","2041-10-17-24:00:00","2041-13-01-00:00:00"):
    r=run([req([],[["read","now"],["read","tomorrow"],["read","2041-10-17"]],clock=v)])[0]; print(v,[short(x) for x in r["value"]["results"]] if r["completed"] else r)
for amt in ("0:0:0:0:1:0:0 business","0:0:0:1:0:0:0 business","0:0:0:0:0:0:1 business"):
  for s in ([["WorkDayEnd","17:00"],["WorkDayBeg","17:00"]],[["WorkDayEnd","08:00"]]):
    r=run([req(s,[["shift","2041-10-17 12:00:00",amt]],limit=8)])[0]; print(amt,s,[short(x) for x in r["value"]["results"]] if r["completed"] else r["error"])
# all days holidays
r=run([req([],[["load","*Holidays","0:0:0:1*0:0:0 = Always"],["shift","2041-10-17 12:00:00","0:0:0:1:0:0:0 business"]],limit=15)])[0]; print(short(r["value"]["results"][-1]) if r["completed"] else r["error"])
for rr in ("0","-1","x","1"):
  r=run([req([["MaxRecurAttempts",rr]],[["repeat","0:0:0:1*0:0:0","2041-01-01","2041-01-01","2041-01-05"],["repeat","1*2:30:0:0:0","2041-01-01","2041-01-01","2045-01-05"],["repeat","last day of every month","2041-01-01","2041-01-01","2041-03-05"]],limit=20)])[0]; print(rr,[short(x) for x in r["value"]["results"]] if r["completed"] else r["error"])
for w in ("day","week","month","year"):
  for c in ("2040-02-29-12:00:00,Etc/UTC","2041-12-31-12:00:00,Etc/UTC"):
    r=run([req([["RecurRange",w]],[["repeat","0:0:0:1*0:0:0","","",""]],clock=c,limit=20)])[0]; x=r["value"]["results"][0]; print(w,c,x.get("accepted"),len(x.get("values",[])),x.get("values",["-"])[:1],x.get("values",["-"])[-1:])
