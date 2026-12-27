import numpy as np
from wsqit.core import *
rng=np.random.default_rng(1729)
for _ in range(200):
    r=rng.normal(size=3); r=r/np.linalg.norm(r)*rng.random()
    assert np.allclose(bloch(from_bloch(r)),r,atol=1e-12)
for v in [[0,0,0],[1,0,0],[0,1,0],[0,0,-1]]:
    assert np.allclose(bloch(from_bloch(v)),v)
try: from_bloch([2,0,0])
except ValueError: pass
else: raise AssertionError("invalid state accepted")
print("204 Bloch roundtrips and rejection")
