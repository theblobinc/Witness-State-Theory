import hashlib,json,itertools
import sympy as s
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode,_uw
from wsqit.edge_mesh import planar
from wsqit.edge_witness import assemble
from wsqit.network_transport import Network,Port
from wsqit.adaptive_mesh import record,midpoint
from wsqit.refinement_binding import derive
from wsqit.refined_network import RefinedNetwork
from wsqit.functional_tensor import contract,verify
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid accepted")
a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
r=encode(FunctionalPolygon.from_ket([a,b],(2,),0));h=hashlib.sha256(r).hexdigest()
bundle=assemble("triangle",(1,1),{h:r},{1:(h,(0,),(1,2,3)),2:(h,(0,),(1,2,3))})
mesh=planar(1,1,"triangle")
p,q,z=[Port(1,v) for v in mesh.faces[0].vertices]
n=Network(bundle)
F={ (1,1):p,(1,2):q,(2,1):q,(2,2):z}
G={ (1,1):z,(1,2):p,(2,1):q,(2,2):z}
factors=[(("i","j"),F),(("j","k"),G)]
sizes={"i":2,"j":2,"k":2}
raw=contract(bundle,sizes,factors,("i","k"),("j",));o=json.loads(raw)
assert verify(raw)
for row in o["result"]["entries"]:
    from wsqit.wst_scalar import unword
    i,k=map(unword,row["index"])
    want=sum(n.locate(F[i,j])[1].expr*n.locate(G[j,k])[1].expr for j in (1,2))
    assert s.cancel(_uw(row["function"],0).expr-want)==0
# Full scalar contraction with different elimination orders.
a1=json.loads(contract(bundle,sizes,factors,(),("i","j","k")))
a2=json.loads(contract(bundle,sizes,factors,(),("k","j","i")))
assert a1["result"]==a2["result"]
assert a1["result_digest"]==a2["result_digest"]
assert a1["trace"]!=a2["trace"]
# Retain factor occurrence multiplicity, even with identical table digests.
fac=[(("i",),{(1,):p,(2,):q})]*2
o=json.loads(contract(bundle,{"i":2},fac,(),("i",)))
assert len(o["trace"][0]["inputs"])==2
assert s.cancel(_uw(o["result"]["entries"][0]["function"],0).expr-sum(n.locate(v)[1].expr**2 for v in (p,q)))==0
# Refined ports are admissible only if explicitly bound.
e=next(iter(mesh.shared_edges()));m=midpoint(*e)
binding=derive(record(bundle,((e,),)),((1,1,m),))
rp=Port(1,m);rq=Port(2,m)
rn=RefinedNetwork(binding)
rr=contract(binding,{"a":1},[(("a",),{(1,):rp})],(),("a",),True)
assert verify(rr)
assert s.cancel(_uw(json.loads(rr)["result"]["entries"][0]["function"],0).expr-rn.locate(rp)[1].expr)==0
reject(lambda:contract(binding,{"a":1},[(("a",),{(1,):rq})],(),("a",),True))
reject(lambda:contract(bundle,sizes,factors,("i",),("j",)))
reject(lambda:contract(bundle,{"i":2},[(("i",),{(1,):p})],(),("i",)))
for field in ("result_digest","bundle_digest","trace"):
    o=json.loads(raw)
    if field=="trace":o[field][0]["inputs"]=[]
    else:o[field]="forged"
    reject(lambda:verify(json.dumps(o,sort_keys=True,separators=(",",":")).encode()))
print("exact bound-port tensor contraction, brute matrix-product oracle, elimination-order parity, repeated factors, refined operands and forged evidence rejection")
