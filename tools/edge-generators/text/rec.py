from obs import *
def go(st,acts,clock="2040-02-28-10:20:30,Etc/UTC"):
    r=run([req(st,acts,clock)])[0]
    if not r["completed"]: print("DIED",r["error"][:200]); return
    print(" | ".join(f"{'/'.join(map(str,a))[:50]} -> {short(x)}" for a,x in zip(acts,r["value"]["results"])))
K="kept-read"; T="kept-read-time"; Dd="kept-read-date"; V=["kept-value"]; F="kept-read-pattern"
for bad in (["kept-read","2041-02-30"],["kept-read","rubbish"],["kept-read",""],[T,"25:00"],[Dd,"2041-02-30"],[F,"%Y-%m-%d","2041-13-01"],[F,"%Y","x"],["kept-read","2041-10-17 12:00 Nowhere/City"],["kept-read","in 99999 years"],["kept-read","Friday 17 October 2041"]):
    go([],[[K,"2041-10-17 05:06:07"],bad,V,[T,"08:09"],V,[K,"2042-01-02"],V])
go([],[[T,"08:09:10"],V,[Dd,"2041-10-17"],V])
go([],[[Dd,"2041-10-17"],V,[T,"08:09:10"],V,[T,"noon"],V,[Dd,"tomorrow"],V])
go([],[[K,"2041-10-17 05:06:07 EST"],V,[T,"08:09"],V,[Dd,"2041-07-04"],V])
go([],[[K,"2040-02-29"],[Dd,"2041-02-29"],V,[Dd,"2041-02-28"],V])
go([],[[K,"2041-10-17 05:06:07"],["set","DateFormat","non-US"],V,[K,"3/4/2041"],V,["set","DateFormat","US"],[K,"3/4/2041"]])
go([],[[K,"3/4/2041"],["set","Language","French"],V,[K,"3 mars 2041"],["set","Language","bogus"],[K,"3 avril 2041"],["set","Language","English"],[K,"3 avril 2041"],[K,"3 April 2041"]])
go([],[["read","rubbish"],["set","FirstDay","9"],["read","2041-W10-1"],["set","FirstDay","7"],["read","2041-W10-1"]])
go([],[[K,"now"],["set","ForceDate","2041-10-17-05:06:07,Asia/Tokyo"],V,[K,"now"],[K,"today"]])
go([],[["read","tomorrow"],["set","ForceDate","garbage"],["read","tomorrow"],["set","ForceDate","2041-12-31-23:00:00,Etc/UTC"],["read","tomorrow"]])
go([],[[F,"%Y-%y","2041-41"],[F,"%Y-%m-%d","2041-10-17"],[F,"%Y-%y","2041-41"],[F,"%m/%d","10/17"]])
go([],[["duration","rubbish"],["duration","1:2:3"],["repeat","rubbish","2041-01-01","2041-01-01","2041-01-02"],["repeat","every day","2041-01-01","2041-01-01","2041-01-02"]])
go([],[[K,"2041-10-17 05:06:07"],[T,"24:00"],V])
go([],[[K,"2041-10-17 05:06:07"],[T,"24:00:00","noiso8601"],V])
go([],[[K,"2041-12-31 05:06:07"],[T,"24:00"],V])
