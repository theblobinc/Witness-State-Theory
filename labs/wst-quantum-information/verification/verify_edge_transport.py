import json,hashlib
import sympy as s
from wsqit.functional_witness import FunctionalWitness,t
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble
from wsqit.edge_transport import pullback,derive,verify
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid accepted")
x,y=parameters(2)
a=MultivariateWitness(x-y+y**3,(0,0)); b=FunctionalWitness(t,0)
w,r=pullback(a,b,[[1],[1]])
assert w.expr==t**3 and w.zero_type().order==3 and r.zero_type().order==1
w,r=pullback(FunctionalWitness(t-2,2),MultivariateWitness(x+y-3,(1,2)),[[1,1]])
assert r.zero_type().kind=="identically-vanishing"
w,r=pullback(FunctionalWitness(t,0),FunctionalWitness(-t,0),[[-1]])
assert r.expr==0
reject(lambda:pullback(a,b,[[1,1]]))
reject(lambda:pullback(a,b,[[s.Float(.5)],[1]]))
u=(1-t*t)/(1+t*t);v=2*s.I*t/(1+t*t)
r=encode(FunctionalPolygon.from_ket([u,v],(2,),0));q=encode(FunctionalPolygon.from_ket([u,-v],(2,),0))
h=hashlib.sha256(r).hexdigest();j=hashlib.sha256(q).hexdigest()
bundle=assemble("triangle",(1,1),{h:r,j:q},{1:(h,(0,),(1,3,2)),2:(j,(0,),(1,2,3))})
# A shared endpoint carries the first or second canonical coefficient; select
# both endpoints and check at least one nonconstant phase-sensitive relation.
outputs=[derive(bundle,1,2,p,[[-1]]) for p in [(0,0),(1,1)]]
assert all(verify(o) for o in outputs)
assert all(json.loads(o)["relation"]=="identical-function" for o in outputs)
for mode in ("map","result","digest"):
    o=json.loads(outputs[1])
    if mode=="map":o["map"]["scale"]="WST1|E|Q|B10U|ADD_ID:Q"
    elif mode=="result":o["relation"]="forged"
    else:o["bundle_digest"]="forged"
    reject(lambda:verify(json.dumps(o,sort_keys=True,separators=(",",":")).encode()))
reject(lambda:derive(bundle,1,2,(1,0),[[1]]))
print("exact dimension-changing affine pullbacks, shifted reference points, directional cancellation, seam replay, malformed transport rejection")
