import numpy as np
from wsqit.core import *
rng=np.random.default_rng(51)
for dims in [(2,2),(2,3),(2,2,2)]:
    n=int(np.prod(dims)); v=rng.normal(size=n)+1j*rng.normal(size=n); r=pure(v/np.linalg.norm(v))
    assert np.allclose(partial_trace(r,dims,tuple(range(len(dims)))),r)
    assert np.allclose(partial_trace(r,dims,()),[[1]])
    for i,d in enumerate(dims):
        m=partial_trace(r,dims,(i,)); assert m.shape==(d,d)
        assert abs(np.trace(m)-1)<1e-12
a=from_bloch([.2,.3,.4]); b=from_bloch([-.1,0,.3])
assert np.allclose(partial_trace(tensor(a,b),(2,2),(0,)),a)
assert np.allclose(partial_trace(tensor(a,b),(2,2),(1,)),b)
print("heterogeneous tensor dimensions, marginals and trace")
