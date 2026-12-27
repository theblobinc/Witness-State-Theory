import hashlib,json
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble
from wsqit.network_transport import Network,Port,Step
from wsqit.network_routing import select,verify
from wsqit.wst_scalar import unpack
import sympy as s
# Two bound triangles form a four-port cycle using two seam and two intra-face hops.
a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
r=encode(FunctionalPolygon.from_ket([a,b],(2,),0));q=encode(FunctionalPolygon.from_ket([a,-b],(2,),0))
h=hashlib.sha256(r).hexdigest();j=hashlib.sha256(q).hexdigest()
bundle=assemble("triangle",(1,1),{h:r,j:q},{1:(h,(0,),(1,3,2)),2:(j,(0,),(1,2,3))})
net=Network(bundle)
P=next(p for p in ((0,0),(1,1)) if net.locate(Port(1,p))[1].expr!=net.locate(Port(2,p))[1].expr)
Q=next(p for p in ((0,0),(1,1)) if p!=P)
u,v,w,z=Port(1,P),Port(2,P),Port(2,Q),Port(1,Q)
def st(a,b,k=1):return Step("intra-face" if a.face==b.face else "seam",a,b,((k,),))
# Direct identity fails functional agreement; alternate reflection succeeds.
rules=(st(u,v),st(v,u),st(u,z,-1),st(z,u,-1),st(z,w),st(w,z),st(w,v),st(v,w))
raw=select(bundle,rules,u,v)
o=json.loads(raw)
assert verify(raw) and select(bundle,tuple(reversed(rules)),u,v)==raw
assert len(o["candidates"])==2 and o["search_scope"]=="all-simple-paths-examined"
assert o["candidates"][0]["endpoint_rank"]=="functional-match"
assert unpack(o["candidates"][0]["hops"],"Z")==3
assert o["candidates"][1]["endpoint_rank"]=="reference-only-match"
assert o["conflict_localization"]["conflicts"] and o["conflict_localization"]["greedy_review_set"]
assert o["conflict_localization"]["interpretation"]=="participation-not-fault-attribution"
# Bound one candidate: do not claim global route optimum.
o=json.loads(select(bundle,rules,u,v,max_candidates=1))
assert o["search_scope"]=="bounded-partial-search" and o["candidates"][0]["endpoint_rank"]=="reference-only-match"
assert json.loads(select(bundle,rules,u,v,max_expansions=1))["status"]=="no-candidate-within-bounds"
assert json.loads(select(bundle,(),u,v))["status"]=="unreachable-in-declared-graph"
o=json.loads(raw);o["candidates"][0]["endpoint_rank"]="forged"
try:verify(json.dumps(o,sort_keys=True,separators=(",",":")).encode())
except ValueError:pass
else:raise AssertionError("forged ranking")
print("alternative route selected by exact functional agreement; bounded search, cycle participation, unreachable graph, deterministic replay and tamper rejection")
