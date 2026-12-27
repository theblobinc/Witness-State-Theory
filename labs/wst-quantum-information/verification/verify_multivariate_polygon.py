import json
import sympy as s
from wsqit.multivariate_witness import *
from wsqit.multivariate_polygon import MultivariatePolygon
from wsqit.multivariate_wire import encode,decode,signature
x,y=parameters(2); p=(0,0)
a=MultivariateWitness(x*x+y*y,p); b=MultivariateWitness(x*x-y*y,p)
assert a.zero_type().degree==b.zero_type().degree==2
assert a.zero_type().leading!=b.zero_type().leading
assert a.direction((1,1)).zero_type().lead==2
assert b.direction((1,1)).zero_type().kind=="identically-vanishing"
w=MultivariateWitness(x-y+y**3,p)
assert w.zero_type().degree==1 and w.direction((1,1)).zero_type().order==3
assert MultivariateWitness((x-1)**2+s.I*(y-2),(1,2)).zero_type().leading==s.I*y
assert MultivariateWitness(x+s.I*y,p).born_weight().zero_type().leading==x*x+y*y
assert MultivariateWitness(x+y+x*x,p).add(MultivariateWitness(-x-y+y*y,p)).zero_type()==a.zero_type()
for e in [x*y/(x*x+y*y),s.Float(.5)*x,s.sqrt(2)*x,1/x]:
    try:MultivariateWitness(e,p)
    except ValueError:pass
    else:raise AssertionError("unsupported germ")
z=MultivariateWitness((x+y)/(2+2*x),p)
assert z.zero_type().leading==(x+y)/2
u=1+x*x+y*y; ket=[(1-x*x-y*y)/u,2*(x+s.I*y)/u]
f=MultivariatePolygon.from_ket(ket,(2,),p)
g=MultivariatePolygon.from_ket([ket[0],-ket[1]],(2,),p)
assert f.evaluate()==g.evaluate()==s.diag(1,0)
assert encode(f)!=encode(g)
raw=encode(f); assert encode(decode(raw))==raw and len(signature(raw))==64
assert f.direction((1,0)).reconstruct()==f.reconstruct().subs({x: t,y:0},simultaneous=True).applyfunc(s.cancel)
assert f.coordinates[("S0:1",)].zero_type().leading==4*x
assert f.coordinates[("A0:1",)].zero_type().leading==4*y
U=s.Matrix([[ket[0],-s.conjugate(ket[1])],[ket[1],ket[0]]])
assert encode(MultivariatePolygon.from_ket([1,0],(2,),p).transform(U))==raw
for mode in ("degree","leading","edge"):
    o=json.loads(raw)
    if mode=="degree":o["polygons"][0]["vertices"][0]["witness"]["type"]["degree"]="forged"
    if mode=="leading":o["polygons"][0]["vertices"][0]["witness"]["type"]["leading"]=[]
    if mode=="edge":o["polygons"][0]["edges"][0]=["1","1"]
    try:decode(json.dumps(o,sort_keys=True,separators=(",",":")).encode())
    except ValueError:pass
    else:raise AssertionError(mode)
# General finite parameter count; no inference from sampled directions.
xs=parameters(4); assert MultivariateWitness(sum(x*x for x in xs),(0,0,0,0)).zero_type().degree==2
print("homogeneous jets, directional order, shifted point, complex phase, cancellation, exact multivariate polygon, typed wire and malformed rejection")
