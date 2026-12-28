
import json
from fractions import Fraction
N=200000
def floorA(k):
    A=0
    while (1<<A) <= 3**k: A+=1
    return A
best={}
for n0 in range(3,N+1,2):
    m=n0; a=0; A=0
    while True:
        if m%2==1:
            m=3*m+1; a+=1
        else:
            m//=2; A+=1
        if m<n0:
            if a>=1:
                cur=best.get(a)
                if cur is None or A<cur[0]: best[a]=(A,n0)
            break
        if a>60: break
rows=[]
for k in sorted(best):
    A,n0=best[k]; f=floorA(k)
    rows.append({"k":k,"minA":A,"achiever":n0,"floorA":f,"gap":A-f})
out={"N":N,"rows":rows,"all_at_floor":all(r["gap"]==0 for r in rows),"max_gap":max((r["gap"] for r in rows), default=None)}
print(json.dumps(out))
