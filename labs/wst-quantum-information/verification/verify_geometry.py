import numpy as np
from wsqit.core import *
from wsqit.geometry import witness_geometry
rng=np.random.default_rng(123)
for n in range(1,4):
    a=rng.normal(size=(2**n,2**n))+1j*rng.normal(size=(2**n,2**n))
    r=a@a.conj().T; r/=np.trace(r)
    g=witness_geometry(r,n)
    assert len(g["coordinates"])==4**n
    assert sum(len(l["vertices"]) for l in g["layers"])==4**n-1
    assert np.allclose(from_pauli(g["coordinates"],n),r,atol=1e-12)
print("Pauli reconstruction and geometry for 1-3 qubits")
