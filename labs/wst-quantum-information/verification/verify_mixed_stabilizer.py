from fractions import Fraction
from itertools import combinations,product
import random
import numpy as np
from wsqit.stabilizer import Stabilizer,Pauli
from wsqit.mixed_stabilizer import *
from wsqit.core import partial_trace,tensor,PAULI,entropy
rng=random.Random(321)
for n in (1,2,3,4):
    p=Stabilizer.zero(n)
    for _ in range(12):
        i=rng.randrange(n); p=p.h(i) if rng.randrange(2) else p.s(i)
        if n>1: p=p.cx(i,(i+1+rng.randrange(n-1))%n)
    for rank in range(n+1):
        q=MixedStabilizer(n,p.generators[:rank]); rho=q.expand().dense()
        assert abs(entropy(rho)-q.entropy_bits)<1e-10
        assert encode_mixed(decode_mixed(encode_mixed(q)))==encode_mixed(q)
        for k in range(1,n+1):
            for keep in combinations(range(n),k):
                assert np.allclose(q.marginal(keep).expand().dense(),partial_trace(rho,(2,)*n,keep))
        for _ in range(4):
            word="".join(rng.choice("IXYZ") for _ in range(n))
            op=tensor(*(PAULI["IXYZ".index(c)] for c in word))
            for sign in (-1,1):
                prob,post=q.measure(word,sign); proj=(np.eye(2**n)+sign*op)/2
                un=proj@rho@proj; pr=np.trace(un).real
                assert abs(float(prob)-pr)<1e-10
                if prob: assert np.allclose(post.expand().dense(),un/pr)
                else: assert post is None
a=MixedStabilizer(1,()); b=MixedStabilizer.from_pure(Stabilizer.zero(1))
assert np.allclose(a.tensor(b).expand().dense(),tensor(a.expand().dense(),b.expand().dense()))
assert a.measure("Z",1)[1].rank==1
# A GHZ marginal requires kernel elimination, not just dropping generators.
g=Stabilizer.zero(64).h(0)
for i in range(1,64):g=g.cx(0,i)
q=MixedStabilizer.from_pure(g).marginal((0,17,63))
assert q.rank==2 and q.entropy_bits==1 and q.expectation("ZZI")==1 and q.expectation("IZZ")==1 and q.expectation("XXX")==0
assert encode_mixed(q)==encode_mixed(MixedStabilizer(3,tuple(reversed(q.generators))))
print("14 rank profiles, all nonempty marginals, 112 conditional measurement branches, 64-qubit GHZ reduction")
