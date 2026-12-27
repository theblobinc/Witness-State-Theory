import hashlib,json
import sympy as s
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble
from wsqit.edge_mesh import planar
from wsqit.adaptive_mesh import record,midpoint,double,edge
from wsqit.refinement_binding import derive
from wsqit.network_transport import Port,Step
from wsqit.refined_audit import audit,select,verify
from wsqit.verification_cache import clear,stats,independent_replay
from wsqit.wst_scalar import unpack
a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
r=encode(FunctionalPolygon.from_ket([a,b],(2,),0));q=encode(FunctionalPolygon.from_ket([a,-b],(2,),0))
h=hashlib.sha256(r).hexdigest();j=hashlib.sha256(q).hexdigest()
base=assemble("triangle",(1,1),{h:r,j:q},{1:(h,(0,),(1,3,2)),2:(j,(0,),(1,2,3))})
e=next(iter(planar(1,1,"triangle").shared_edges()));m=midpoint(*e);c=edge(double(e[0]),m)
binding=derive(record(base,((e,),(c,))),((1,1,m),(1,2,m)))
u,v=Port(1,double(m)),Port(2,double(m))
f=Step("seam",u,v,((-1,),));g=Step("seam",v,u,((-1,),))
clear()
raw=audit(binding,(f,g));o=json.loads(raw)
assert o["map_status"]=="identity-map-consistent"
assert o["local_witness_status"]=="all-match"
assert unpack(o["absent_count"],"Z")==2 and unpack(o["counts"]["ports"],"Z")==8
assert verify(raw) and stats()["hits"]>0
route=select(binding,(f,g),u,v);p=json.loads(route)
assert p["candidates"][0]["endpoint_rank"]=="functional-match" and verify(route)
with independent_replay():assert audit(binding,(f,g))==raw
o=json.loads(route);o["candidates"][0]["endpoint_rank"]="forged"
try:verify(json.dumps(o,sort_keys=True,separators=(",",":")).encode())
except ValueError:pass
else:raise AssertionError("forgery")
absent=Port(1,midpoint(*c))
try:select(binding,(f,g),u,absent)
except ValueError:pass
else:raise AssertionError("absent destination")
print("shared audit/routing engine over derived ports, absent exclusion, cached and independent replay agreement")
