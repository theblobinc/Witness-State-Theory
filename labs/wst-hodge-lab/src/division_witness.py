"""Produce explicit p-divisible cycle combinations using period-row dependencies."""
import json, hashlib
from pathlib import Path
import numpy as np
from independent_rank import bits

def mod2_dependency(m):
    piv={}
    best=None
    for i,row in enumerate(m):
        a=bits(row%2!=0);c=1<<i
        while a:
            j=a.bit_length()-1
            if j not in piv:piv[j]=(a,c);break
            b,d=piv[j];a^=b;c^=d
        else:
            if best is None or c.bit_count()<best.bit_count():best=c
    if best is None:raise ValueError("no dependency")
    return [(i,1) for i in range(m.shape[0]) if best>>i&1]

def add3(a,b,u,v,mask):
    z=mask^(a|b);w=mask^(u|v)
    return (a&w)|(z&u)|(b&v),(b&w)|(z&v)|(a&u)

def mod3_dependency(m):
    piv={}; mask=(1<<m.shape[1])-1;cmask=(1<<m.shape[0])-1
    best=None
    for i,row in enumerate(m):
        a=bits(row%3==1);b=bits(row%3==2)
        c=1<<i;d=0
        while a|b:
            j=(a|b).bit_length()-1
            if b>>j&1:a,b=b,a;c,d=d,c
            if j not in piv:piv[j]=(a,b,c,d);break
            u,v,x,y=piv[j]
            a,b=add3(a,b,v,u,mask)
            c,d=add3(c,d,y,x,cmask)
        else:
            if best is None or (c|d).bit_count()<(best[0]|best[1]).bit_count():best=(c,d)
    if best is None:raise ValueError("no dependency")
    c,d=best
    return [(i,1 if c>>i&1 else -1) for i in range(m.shape[0]) if (c|d)>>i&1]

def witness(g,m):
    records=[]
    for p,fn in [(2,mod2_dependency),(3,mod3_dependency)]:
        terms=fn(m)
        c=np.zeros(m.shape[0],dtype=np.int64)
        for i,x in terms:c[i]=x
        v=c@m
        if not np.any(c%p) or np.any(v%p):raise ValueError("invalid division witness")
        norm=int(c@g@c); degree=int(c@g[:,-1])
        if norm%(p*p) or degree%p:raise ValueError("nonintegral pairing")
        primitive=c.copy()
        if degree//p%6==0:
            correction=(len(c)-1,degree//(p*6))
        else:
            correction=(0,degree//p)
        primitive[correction[0]]-=p*correction[1]
        if int(primitive@g[:,-1]) or int(primitive@g@primitive)%(p*p):
            raise ValueError("primitive witness verification failed")
        records.append({"primitive_correction_row_and_coefficient":list(correction),
                        "primitive_divided_square":int(primitive@g@primitive)//(p*p),
                        "prime":p,"terms":[list(x) for x in terms],
                        "term_count":len(terms),"divided_square":norm//(p*p),
                        "divided_degree":degree//p,"divided_period_sha256":hashlib.sha256((v//p).astype("<i8").tobytes()).hexdigest()})
    return {"schema":"wst-hodge-explicit-division/v1","matrix_sha256":hashlib.sha256(m.astype("<i8").tobytes()).hexdigest(),
            "gram_sha256":hashlib.sha256(g.astype("<i8").tobytes()).hexdigest(),"records":records,
            "scope":"integral Hodge classes outside selected lattice; algebraicity after division not established"}

if __name__=="__main__":
    import sys
    result=witness(np.load(sys.argv[1]),np.load(sys.argv[2]))
    Path(sys.argv[3]).write_text(json.dumps(result,indent=2,sort_keys=True)+"\n")
    print([(r["prime"],r["term_count"],r["divided_square"],r["divided_degree"]) for r in result["records"]])
