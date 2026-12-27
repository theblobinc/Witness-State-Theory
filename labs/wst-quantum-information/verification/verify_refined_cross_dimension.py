import hashlib
import sympy as s
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.multivariate_witness import parameters
from wsqit.multivariate_polygon import MultivariatePolygon
from wsqit.multivariate_wire import encode as multi_encode
from wsqit.edge_witness import assemble
from wsqit.edge_mesh import planar
from wsqit.adaptive_mesh import record,midpoint
from wsqit.refinement_binding import derive
from wsqit.refined_network import RefinedNetwork,verify
from wsqit.network_transport import Port,Step
x,y=parameters(2);z=x+y
r=encode(FunctionalPolygon.from_ket([(1-t*t)/(1+t*t),2*s.I*t/(1+t*t)],(2,),0))
q=multi_encode(MultivariatePolygon.from_ket([(1-z*z)/(1+z*z),2*s.I*z/(1+z*z)],(2,),(0,0)))
h=hashlib.sha256(r).hexdigest();j=hashlib.sha256(q).hexdigest()
bundle=assemble("triangle",(1,1),{h:r,j:q},{1:(h,(0,),(1,3,2)),2:(j,(0,),(1,2,3))})
e=next(iter(planar(1,1,"triangle").shared_edges()));m=midpoint(*e)
net=RefinedNetwork(derive(record(bundle,((e,),)),((1,1,m),(1,2,m))))
u,v=Port(1,m),Port(2,m)
# The two faces have the same canonical terms at the shared endpoints.
assert s.cancel(net.locate(v)[1].expr.subs({x:t,y:0},simultaneous=True)-net.locate(u)[1].expr)==0
restrict=Step("seam",v,u,((1,),(0,)))
expand=Step("seam",u,v,((1,0),))
p,_=net.path((restrict,))
assert p["endpoint_comparison"]["kind"]=="identical-function"
p,_=net.path((expand,restrict))
assert p["loop"]=="identity-map"
p,_=net.path((restrict,expand))
assert p["map_invertibility"]=="not-invertible-affine" and p["loop"]=="nontrivial-witness-residual"
assert verify(net.record((restrict,expand)))
print("refined cross-dimensional restriction, expansion, nonidentity residual and asymmetric invertibility")
