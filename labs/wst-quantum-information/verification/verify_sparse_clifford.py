import numpy as np
from itertools import product
from wsqit.core import H,CNOT,PAULI,tensor,pure
from wsqit.sparse_clifford import ExactPauli,H_MAP,S_MAP,CX_MAP
s=np.diag([1,1j])
def mat(w): return tensor(*(PAULI["IXYZ".index(c)] for c in w))
for u,table in [(H,H_MAP),(s,S_MAP),(CNOT,CX_MAP)]:
    for a,(b,sgn) in table.items():
        assert np.allclose(u@mat(a)@u.conj().T,sgn*mat(b))
p=ExactPauli.zero(2).h(0).cx(0,1)
assert np.allclose(p.dense(),pure(np.array([1,0,0,1])/np.sqrt(2)))
assert p.expectation("XX")==1 and p.expectation("YY")==-1 and p.expectation("ZZ")==1
assert p.marginal((0,)).values=={"I":1}
assert p.cx(0,1).h(0).values==ExactPauli.zero(2).values
q=ExactPauli.zero(3).h(2).cx(2,0).s(0)
assert q.s(0).s(0).s(0).cx(2,0).h(2).values==ExactPauli.zero(3).values
n=10
g=ExactPauli.zero(n).h(0)
for i in range(1,n): g=g.cx(0,i)
assert len(g.values)==2**n
assert g.expectation("X"*n)==1
assert g.expectation("ZZ"+"I"*(n-2))==1
assert g.marginal((0,1)).values=={"II":1,"ZZ":1}
for i in reversed(range(1,n)): g=g.cx(0,i)
assert g.h(0).values==ExactPauli.zero(n).values
print("24 Clifford conjugation identities, exact Bell and 10-qubit GHZ circuit, inverse and marginals")
