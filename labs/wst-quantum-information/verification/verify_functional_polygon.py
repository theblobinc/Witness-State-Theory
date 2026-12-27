import json
import sympy as s
from wsqit.functional_witness import t,FunctionalWitness
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode,decode,signature
a=(1-t*t)/(1+t*t); b=2*s.I*t/(1+t*t)
f=FunctionalPolygon.from_ket([a,b],(2,),0)
g=FunctionalPolygon.from_ket([a,-b],(2,),0)
h=FunctionalPolygon.from_ket([1,0],(2,),0)
assert f.evaluate()==g.evaluate()==h.evaluate()==s.diag(1,0)
assert len({encode(f),encode(g),encode(h)})==3
assert f.coordinates[("A0:1",)].zero_type().order==1
assert f.coordinates[("A0:1",)].zero_type().lead==4
assert g.coordinates[("A0:1",)].zero_type().lead==-4
assert h.coordinates[("A0:1",)].zero_type().kind=="identically-vanishing"
raw=encode(f); assert encode(decode(raw))==raw and len(signature(raw))==64
assert decode(raw).reconstruct()==f.reconstruct()
# Symbolic unitary family, recomputation after transformation.
u=s.Matrix([[a,-s.conjugate(b)],[b,a]])
assert encode(h.transform(u))==raw
q=f.tensor(h)
assert q.evaluate()==s.diag(1,0,0,0)
assert len(q.layout()[0])==3 and sum(len(p["vertices"]) for p in q.layout()[0])==15
assert encode(decode(encode(q)))==encode(q)
# Verified attribution is retained as identity metadata, not inferred.
expr=f.coordinates[("A0:1",)].expr
f2=FunctionalPolygon.from_density(f.reconstruct(),(2,),0,{("A0:1",):(("linear-channel",t,1),("remaining-factor",s.cancel(expr/t),1))})
assert decode(encode(f2)).coordinates[("A0:1",)].zero_type().attribution==(("linear-channel",1),("remaining-factor",0))
assert f2.reconstruct()==f.reconstruct() and encode(f2)!=raw
for mode in ("type","edge","missing"):
    o=json.loads(raw)
    if mode=="type":o["polygons"][0]["vertices"][0]["witness"]["type"]["kind"]="forged"
    if mode=="edge":o["polygons"][0]["edges"][0]=["1","1"]
    if mode=="missing":o["polygons"][0]["vertices"].pop()
    try:decode(json.dumps(o,sort_keys=True,separators=(",",":")).encode())
    except ValueError:pass
    else:raise AssertionError(mode)
try:FunctionalPolygon.from_density(s.eye(2)/2,(2,),0)
except ValueError:pass
else:raise AssertionError("mixed state outside profile")
print("functional polygon inverse, distinct evaluation fibres, signed jets, unitary family, tensor, attribution and malformed rejection")
