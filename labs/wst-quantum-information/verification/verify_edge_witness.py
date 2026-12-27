import json,hashlib
import sympy as s
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.multivariate_polygon import MultivariatePolygon
from wsqit.multivariate_wire import encode as multi_encode
from wsqit.edge_witness import assemble,verify
from wsqit.edge_mesh import planar
def record(state,encoder=encode):
    raw=encoder(state);return hashlib.sha256(raw).hexdigest(),raw
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid accepted")
a=(1-t*t)/(1+t*t); b=2*s.I*t/(1+t*t)
h,r=record(FunctionalPolygon.from_ket([a,b],(2,),0))
j,q=record(FunctionalPolygon.from_ket([a,-b],(2,),0))
# One split square, two triangular faces with exactly three vertices.
mesh=planar(1,1,"triangle"); assert len(mesh.shared_edges())==1
# Shared edge connects first and third vertices of both faces after the map.
bindings={1:(h,(0,),(1,3,2)),2:(j,(0,),(1,2,3))}
raw=assemble("triangle",(1,1),{h:r,j:q},bindings)
assert verify(raw)
o=json.loads(raw); comparisons=o["seams"][0]["comparisons"][0]["endpoints"]
assert any(e["relation"]["kind"]=="distinct-function" and e["relation"]["reference_agreement"]=="agrees" and e["relation"]["residual"]["type"]["kind"]=="finite-vanishing" for e in comparisons)
for field in ("geometry","seam","port"):
    x=json.loads(raw)
    if field=="geometry":x["faces"][0]["vertices"].reverse()
    elif field=="seam":x["seams"][0]["comparisons"][0]["endpoints"][0]["relation"]["kind"]="forged"
    else:x["faces"][0]["ports"]=["1","1","3"]
    reject(lambda:verify(json.dumps(x,sort_keys=True,separators=(",",":")).encode()))
reject(lambda:assemble("square",(1,1),{h:r},{1:(h,(0,),(1,2,3,4))}))
k,z=record(MultivariatePolygon.from_ket([1,0],(2,),(0,0)),multi_encode)
d=json.loads(assemble("triangle",(1,1),{h:r,k:z},{1:(h,(0,),(1,2,3)),2:(k,(0,),(1,2,3))}))
assert all(e["relation"]["kind"]=="incompatible-domain" for e in d["seams"][0]["comparisons"][0]["endpoints"])
print("exact shared-edge witness binding, oriented port correspondence, noncollapse residual, domain fence and forged geometry/relationship rejection")
