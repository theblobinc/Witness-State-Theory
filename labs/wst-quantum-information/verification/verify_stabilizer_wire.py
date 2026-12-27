import json, random
from itertools import product
from wsqit.stabilizer import Stabilizer, Pauli
from wsqit.stabilizer_wire import *
rng=random.Random(1729)
for n in [1,2,3,5,12]:
    a=Stabilizer.zero(n).h(0)
    for i in range(1,n): a=a.cx(0,i)
    raw=encode_stabilizer(a); sig=signature(a)
    assert encode_stabilizer(decode_stabilizer(raw))==raw
    assert equivalent(a,decode_stabilizer(raw))
    for _ in range(12):
        rows=list(a.generators)
        rng.shuffle(rows)
        if n>1:
            for _ in range(3*n):
                i,j=rng.sample(range(n),2); rows[i]=rows[i].mul(rows[j])
        b=Stabilizer(n,tuple(rows))
        assert encode_stabilizer(b)==raw and signature(b)==sig
    rows=list(a.generators); p=rows[0]
    rows[0]=Pauli(n,p.x,p.z,(p.phase+2)%4)
    assert not equivalent(a,Stabilizer(n,tuple(rows)))
    obj=json.loads(raw); obj["generators"][0]["support"]=[]
    for bad in [raw+b" ",json.dumps(obj,sort_keys=True,separators=(",",":")).encode()]:
        try: decode_stabilizer(bad)
        except ValueError: pass
        else: raise AssertionError("noncanonical accepted")
# Full equality oracle on many random small circuits.
states=[]
for _ in range(32):
    p=Stabilizer.zero(3)
    for _ in range(10):
        i=rng.randrange(3); k=rng.randrange(3)
        if k==0:p=p.h(i)
        elif k==1:p=p.s(i)
        else:p=p.cx(i,(i+1+rng.randrange(2))%3)
    states.append((encode_stabilizer(p),dict(p.expand().values)))
for a,av in states:
    for b,bv in states: assert (a==b)==(av==bv)
print("60 generator basis changes, exact canonical roundtrips, sign distinctions, 1024 explicit group equivalence comparisons")
