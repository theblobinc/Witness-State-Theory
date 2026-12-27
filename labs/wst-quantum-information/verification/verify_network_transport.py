import hashlib,json
from fractions import Fraction
import sympy as s
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble
from wsqit.network_transport import Network,Port,Step,verify
from wsqit.wst_scalar import pack
def reject(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid accepted")
a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
r=encode(FunctionalPolygon.from_ket([a,b],(2,),0));q=encode(FunctionalPolygon.from_ket([a,-b],(2,),0))
h=hashlib.sha256(r).hexdigest();j=hashlib.sha256(q).hexdigest()
bundle=assemble("triangle",(1,1),{h:r,j:q},{1:(h,(0,),(1,3,2)),2:(j,(0,),(1,2,3))})
n=Network(bundle)
P=next(p for p in ((0,0),(1,1)) if n.locate(Port(1,p))[1].expr!=n.locate(Port(2,p))[1].expr)
u,v=Port(1,P),Port(2,P)
step=lambda a,b,k=1,scale=1,offset=0,kind="seam":Step(kind,a,b,((k,),),scale,offset)
forward=step(u,v,-1);back=step(v,u,-1)
raw=n.record((forward,back));assert verify(raw)
o=json.loads(raw)["path"];assert o["loop"]=="identity-map" and o["map_invertibility"]=="invertible-affine"
raw=n.record((step(u,v),step(v,u)))
p=json.loads(raw)["path"];assert verify(raw)
assert p["trace"][0]["cumulative_comparison"]["kind"]=="distinct-function"
assert p["trace"][1]["declared_local_comparison"]["kind"]=="distinct-function"
assert p["endpoint_comparison"]["kind"]=="identical-function"
raw=n.record((forward,step(v,u)))
p=json.loads(raw)["path"];assert p["loop"]=="nontrivial-witness-residual"
assert p["endpoint_comparison"]["reference_agreement"]=="agrees"
raw=n.record((step(u,v,0),step(v,u)))
assert json.loads(raw)["path"]["map_invertibility"]=="not-invertible-affine"
raw=n.record((step(u,v,1,2,1),step(v,u,1,3,4)));assert verify(raw)
p=json.loads(raw)["path"];assert p["composite"]["scale"]==pack("Q",Fraction(6))
assert p["composite"]["offset"]==pack("Q",Fraction(7))
raw=n.compare((forward,back),(forward,step(v,u)))
p=json.loads(raw);assert verify(raw) and p["same_composite_map"]=="no"
assert p["comparison"]["kind"]=="distinct-function" and p["comparison"]["reference_agreement"]=="agrees"
Q=next(p for p in ((0,0),(1,1)) if p!=P);w=Port(2,Q);z=Port(1,Q)
raw=n.record((forward,step(v,w,kind="intra-face"),step(w,z)))
assert verify(raw)
reject(lambda:n.record((forward,step(w,z))))
reject(lambda:n.record((step(v,w),)))
for field in ("trace","composite","digest"):
    o=json.loads(raw)
    if field=="trace":o["path"]["trace"][0]["cumulative_comparison"]["kind"]="forged"
    elif field=="composite":o["path"]["composite"]["matrix"]=[]
    else:o["bundle_digest"]="forged"
    reject(lambda:verify(json.dumps(o,sort_keys=True,separators=(",",":")).encode()))
u,v=Port(1,Q),Port(2,Q)
p=json.loads(n.record((step(u,v,-1),step(v,u))))["path"]
assert p["loop"]=="witness-invariant-nonidentity-map"
print("verified loops, propagated intermediate functions, affine composition, path comparison, explicit intra-face routing and tamper rejection")

# Real cross-dimensional path through a bound multivariate face.
from wsqit.multivariate_witness import parameters
from wsqit.multivariate_polygon import MultivariatePolygon
from wsqit.multivariate_wire import encode as multi_encode
x,y=parameters(2)
aa=(1-x*x-y*y)/(1+x*x+y*y);bb=2*s.I*x/(1+x*x+y*y)+2*y/(1+x*x+y*y)
m=multi_encode(MultivariatePolygon.from_ket([aa,bb],(2,),(0,0)))
mh=hashlib.sha256(m).hexdigest()
bundle=assemble("triangle",(1,1),{h:r,mh:m},{1:(h,(0,),(1,3,2)),2:(mh,(0,),(1,2,3))})
net=Network(bundle)
u,v=Port(1,P),Port(2,P)
# Embed the function into the 2D target by using x, then restrict y=0.
p=Step("seam",u,v,((1,0),))
q=Step("seam",v,u,((1,),(0,)))
raw=net.record((p,q));assert verify(raw)
o=json.loads(raw)["path"];assert o["loop"]=="identity-map"
# Reverse composition is a rank-one map of a two-dimensional carrier.
raw=net.record((q,p));assert verify(raw)
o=json.loads(raw)["path"];assert o["map_invertibility"]=="not-invertible-affine"
assert o["loop"]!="identity-map"
print("cross-dimensional mesh path: embedding/restriction and asymmetric invertibility")
