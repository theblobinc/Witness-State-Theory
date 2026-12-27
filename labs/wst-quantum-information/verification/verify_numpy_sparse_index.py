import random,hashlib,json,itertools
from collections import defaultdict
import numpy as np
import sympy as s
from wsqit.numpy_sparse_index import match
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_mesh import planar
from wsqit.edge_witness import assemble
from wsqit.network_transport import Network,Port
from wsqit.sparse_functional_tensor import contract,verify
def reject(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid accepted")
def oracle(a,b,li,ri):
    return [(i,j) for i,x in enumerate(a) for j,y in enumerate(b) if tuple(x[k] for k in li)==tuple(y[k] for k in ri)]
rng=random.Random(713)
for _ in range(100):
    m=rng.randrange(1,17);n=rng.randrange(1,17);common=rng.randrange(min(m,n)+1)
    li=tuple(rng.sample(range(m),common));ri=tuple(rng.sample(range(n),common))
    a=tuple(sorted({tuple(rng.randrange(1,5) for _ in range(m)) for _ in range(30)}))
    b=tuple(sorted({tuple(rng.randrange(1,5) for _ in range(n)) for _ in range(30)}))
    assert match(a,b,li,ri).tolist()==[list(p) for p in oracle(a,b,li,ri)]
assert match([()], [()], (), ()).tolist()==[[0,0]]
assert match([],[(1,)],(0,),(0,)).shape==(0,2)
assert match([(1,)],[],(0,),(0,)).shape==(0,2)
assert match([(64,)*16],[(64,)*16],tuple(range(16)),tuple(range(16))).tolist()==[[0,0]]
for width in (10,11,16):
    a=tuple(sorted({(64,)*width,(1,)*width,(64,)+(1,)*(width-1),(1,)*(width-1)+(64,)}))
    cols=tuple(range(width))
    assert match(a,a,cols,cols).tolist()==[[i,i] for i in range(len(a))]
    assert match(a,a,cols,cols[::-1]).tolist()==[list(p) for p in oracle(a,a,cols,cols[::-1])]
reject(lambda:match([(1,)]*2,[(1,)],(0,),(0,)))
reject(lambda:match([(65,)],[(1,)],(0,),(0,)))
reject(lambda:match([(1,),(2,)],[(1,),(2,)],(),(),limit=3))
a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
r=encode(FunctionalPolygon.from_ket([a,b],(2,),0));q=encode(FunctionalPolygon.from_ket([a,-b],(2,),0))
h=hashlib.sha256(r).hexdigest();j=hashlib.sha256(q).hexdigest()
bundle=assemble("triangle",(1,1),{h:r,j:q},{1:(h,(0,),(1,2,3)),2:(j,(0,),(1,2,3))})
mesh=planar(1,1,"triangle");net=Network(bundle)
ps=[Port(1,p) for p in mesh.faces[0].vertices]
zero=next(p for p in ps if net.locate(p)[1].expr==0)
f=next(p for p in ps if net.locate(p)[1].zero_type().kind=="finite-vanishing")
u=next(p for p in ps if net.locate(p)[1].zero_type().kind=="nonvanishing")
g=next(p for p in [Port(2,p) for p in mesh.faces[1].vertices] if s.cancel(net.locate(p)[1].expr+net.locate(f)[1].expr)==0)
cases=[
({"j":2},[(("j",),{(1,):f,(2,):g})],(),("j",)),
({"j":2},[(("j",),{(1,):f,(2,):zero})]*2,(),("j",)),
({"i":2,"j":2},[(("i",),{(1,):zero,(2,):zero}),(("j",),{(1,):u,(2,):f})],("i","j"),()),
({"i":64,"j":2,"k":64},[(("i","j"),{(i,j):f if (i,j)==(1,1) else zero for i in range(1,65) for j in (1,2)}),(("j","k"),{(j,k):u if (j,k)==(1,1) else zero for j in (1,2) for k in range(1,65)})],("i","k"),("j",))]
for d,fs,out,order in cases:
    old=contract(bundle,d,fs,out,order)
    new=contract(bundle,d,fs,out,order,index_backend="numpy")
    assert old==new and verify(new)
    assert contract(bundle,d,fs,out,order,index_backend="auto")==old
    assert contract(bundle,d,fs,out,order,index_backend="array")==old
print("100 seeded structural join comparisons; full 16-axis ordinals; empty and scalar joins; bounded pair allocation; byte-identical exact cancellation, multiplicity, sparse contraction and canonical replay")
