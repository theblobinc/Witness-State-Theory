from itertools import product
from fractions import Fraction
import numpy as np
from wsqit.stabilizer import Pauli,Stabilizer
from wsqit.sparse_clifford import ExactPauli
from wsqit.core import PAULI,tensor
def mat(p): return (1j**p.phase)*tensor(*(np.linalg.matrix_power(PAULI[1],(p.x>>i)&1)@np.linalg.matrix_power(PAULI[3],(p.z>>i)&1) for i in range(p.n)))
for a,b in product("IXYZ",repeat=2):
    p,q=Pauli.word(a),Pauli.word(b)
    assert np.allclose(mat(p.mul(q)),mat(p)@mat(q))
    assert p.commutes(q)==np.allclose(mat(p)@mat(q),mat(q)@mat(p))
rng=np.random.default_rng(1729)
for n in (1,2,3,4):
    p=Stabilizer.zero(n); q=ExactPauli.zero(n)
    for _ in range(24):
        i=int(rng.integers(n)); g=int(rng.integers(3 if n>1 else 2))
        if g==0: p=p.h(i); q=q.h(i)
        elif g==1: p=p.s(i); q=q.s(i)
        else:
            j=(i+int(rng.integers(1,n)))%n; p=p.cx(i,j); q=q.cx(i,j)
        assert p.expand().values==q.values
    for w in map("".join,product("IXYZ",repeat=n)):
        assert p.expectation(w)==q.expectation(w)
    rho=q.dense()
    for _ in range(8):
        w="".join(rng.choice(list("IXYZ"),size=n))
        op=tensor(*(PAULI["IXYZ".index(c)] for c in w))
        for sign in [-1,1]:
            prob,post=p.measure(w,sign)
            proj=(np.eye(2**n)+sign*op)/2
            un=proj@rho@proj; pr=np.trace(un).real
            assert abs(float(prob)-pr)<1e-10
            if prob: assert np.allclose(post.expand().dense(),un/pr,atol=1e-10)
            else: assert post is None
bell=Stabilizer.zero(2).h(0).cx(0,1)
for sign in [-1,1]:
    pr,p=bell.measure("ZI",sign)
    assert pr==Fraction(1,2) and p.expectation("IZ")==sign and p.expectation("ZI")==sign
    assert p.measure("ZI",sign)[0]==1 and p.measure("ZI",-sign)==(0,None)
n=64; g=Stabilizer.zero(n).h(0)
for i in range(1,n): g=g.cx(0,i)
assert len(g.generators)==n and g.expectation("X"*n)==1 and g.expectation("ZZ"+"I"*(n-2))==1
assert g.expectation("Z"+"I"*(n-1))==0
assert len(g.polygon_generators()["generators"])==n
pr,post=g.measure("Z"+"I"*(n-1),-1)
assert pr==Fraction(1,2) and post.expectation("I"*(n-1)+"Z")==-1
for bad in [(Pauli.word("ZI"),Pauli.word("ZI")),(Pauli.word("ZI"),Pauli.word("XI"))]:
    try: Stabilizer(2,bad)
    except ValueError: pass
    else: raise AssertionError("invalid generators")
print("Pauli product/commutation, randomized Clifford agreement, exhaustive small expectation queries, dense measurement cross-check, 64-qubit GHZ and invalid generators")
