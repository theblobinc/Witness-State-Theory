"""Check the prime-power classification's closed counts against census receipts."""
from math import comb,isqrt
from pathlib import Path
import argparse,json


def prime_power(m):
    p=next((a for a in range(2,isqrt(m)+1) if m%a==0),m)
    n=m;k=0
    while n%p==0:
        n//=p;k+=1
    return (p,k) if n==1 else None


def check(rows):
    checked=[]
    for row in rows:
        m=row["degree"];pk=prime_power(m)
        if pk is None:continue
        p,k=pk
        if p==2 or (p==3 and k>1):continue
        n=(m-1)//2
        pairs=720*comb(n,3)+180*n*(n-1)+20*n
        indec=5**(k-1)-1 if p==5 else 0
        assert row["baseline"].get("cone",0)==pairs
        assert row["hodge"]==pairs+720*indec
        assert row["multisets"]==comb(n+2,3)+indec
        assert row["indec_multisets"]==indec
        assert len(row["indec_orbits"])==(k-1 if p==5 else 0)
        assert row["residual"]==0
        checked.append({"degree":m,"p":p,"k":k,"pairs":pairs,"indec_multisets":indec})
    return checked


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("receipts",nargs="+",type=Path)
    a=p.parse_args()
    rows={}
    for path in a.receipts:
        for row in json.loads(path.read_text())["degrees"]:
            if row["degree"] in rows:assert rows[row["degree"]]==row
            rows[row["degree"]]=row
    print(json.dumps({"verified":check([rows[m] for m in sorted(rows)])},sort_keys=True))
