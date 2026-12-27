import numpy as np
from wsqit.core import *
from wsqit.geometry import decode_polygon
from wsqit.polygon_algebra import PolygonCoordinates
rng=np.random.default_rng(20261213)
def state(d):
    a=rng.normal(size=(d,d))+1j*rng.normal(size=(d,d))
    r=a@a.conj().T; return r/np.trace(r)
a=state(2); b=state(3)
p=PolygonCoordinates.from_density(a,(2,)); q=PolygonCoordinates.from_density(b,(3,))
pq=p.tensor(q)
assert np.allclose(pq.validate_density(),tensor(a,b))
assert np.allclose(pq.marginal((0,)).validate_density(),a)
assert np.allclose(pq.marginal((1,)).validate_density(),b)
assert np.allclose(decode_polygon(pq.polygon_record()),tensor(a,b))
# Independent dense embedding for arbitrary ordered target axes.
def embed(u,dims,axes):
    d=int(np.prod(dims)); out=np.zeros((d,d),complex)
    sd=tuple(dims[i] for i in axes)
    for x in range(d):
        ix=np.unravel_index(x,dims)
        for y in range(d):
            iy=np.unravel_index(y,dims)
            if any(ix[i]!=iy[i] for i in range(len(dims)) if i not in axes): continue
            a=np.ravel_multi_index(tuple(ix[i] for i in axes),sd)
            b=np.ravel_multi_index(tuple(iy[i] for i in axes),sd)
            out[x,y]=u[a,b]
    return out
for dims,axes in [((2,3),(0,)),((2,3),(1,)),((2,3,2),(0,2)),((2,2,2),(1,2))]:
    d=int(np.prod(dims)); m=int(np.prod([dims[i] for i in axes]))
    r=state(d); p=PolygonCoordinates.from_density(r,dims)
    u,_=np.linalg.qr(rng.normal(size=(m,m))+1j*rng.normal(size=(m,m)))
    actual=p.local_channel(axes,[u]).validate_density()
    e=embed(u,dims,axes)
    assert np.allclose(actual,e@r@e.conj().T,atol=1e-12)
    assert np.allclose(p.marginal(axes).validate_density(),partial_trace(r,dims,axes))
g=.27; k0=np.diag([1,np.sqrt(1-g)]); k1=np.array([[0,np.sqrt(g)],[0,0]])
p=PolygonCoordinates.from_density(pure([0,1]),(2,))
assert np.allclose(p.local_channel((0,),[k0,k1]).validate_density(),np.diag([g,1-g]))
# Bell circuit directly on coefficients, then compare dense reference.
p=PolygonCoordinates.from_density(pure([1,0,0,0]),(2,2))
p=p.local_channel((0,),[H]).local_channel((0,1),[CNOT])
assert np.allclose(p.validate_density(),pure(np.array([1,0,0,1])/np.sqrt(2)))
assert np.allclose(p.marginal((0,)).validate_density(),I/2)
assert abs(p.expectation_word(("S0:1","S0:1"))-1)<1e-12
assert len(PolygonCoordinates.from_density(np.eye(8)/8,(2,2,2)).values)==1
for op in [lambda:p.local_channel((0,),[I/2]),lambda:p.marginal((1,0)),lambda:p.expectation_word(("bad","I"))]:
    try: op()
    except ValueError: pass
    else: raise AssertionError("invalid operation")
print("direct sparse tensor, partial trace, local channels on heterogeneous/nonadjacent axes, Bell circuit and invalid operations")
