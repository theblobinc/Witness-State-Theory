import random
from fractions import Fraction as Q
import numpy as np
from wsqit.modular_ntt import transform,image,multiply,_plan,ROOTS
from wsqit.modular_polynomial import PRIMES,image as schoolbook,multiply as direct,verify
def reject(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid accepted")
rng=random.Random(91824)
for p in PRIMES:
    for n in (1,2,4,8,16,32,64,128,256,512):
        x=np.array([rng.randrange(p) for _ in range(n)],dtype=np.int64)
        assert np.array_equal(transform(transform(x,p),p,True),x)
        if n<=16:
            w=pow(ROOTS[p],(p-1)//n,p)
            assert transform(x,p).tolist()==[sum(int(v)*pow(w,i*j,p) for i,v in enumerate(x))%p for j in range(n)]
    for m,n in ((1,1),(2,3),(8,9),(17,16),(32,33),(64,65),(128,129),(129,129)):
        a=tuple((rng.randrange(-p,p),rng.randrange(-p,p)) for _ in range(m))
        b=tuple((rng.randrange(-p,p),rng.randrange(-p,p)) for _ in range(n))
        assert image(a,b,p)==schoolbook(a,b,p)
    x=((p-1,p-1),)*129
    assert image(x,x,p)==schoolbook(x,x,p)
    perm,tw=_plan(p,512,False)
    assert not perm.flags.writeable and all(not a.flags.writeable for a in tw)
for n in (1,2,8,17,33,65,129):
    a=[(Q(rng.randrange(-100,101),rng.choice([1,2,3,5])),Q(rng.randrange(-50,51),7)) for _ in range(n)]
    b=[(Q(rng.randrange(-100,101),3),Q(rng.randrange(-50,51),5)) for _ in range(n)]
    c=multiply(a,b)
    assert c==direct(a,b) and verify(c)
c=multiply([(2**75,-2**76),(-2**74,2**73)],[(-2**72,2**70),(2**71,-2**72)])
assert len(c.primes)>=5 and verify(c)
assert multiply([0],[Q(1,3),-2])==direct([0],[Q(1,3),-2])
for bad in ([1,2,3],[-1,2],[1.0,2.0],[PRIMES[0],1],[],[1]*1024):
    reject(lambda:transform(bad,PRIMES[0]))
reject(lambda:image([(1,0)],[(1,0)],17))
reject(lambda:multiply([2**120],[2**120]))
print("60 transform round trips; direct finite-field DFT parity; 54 Gaussian modular convolution cases; exact rational CRT certificate parity; invalid inputs rejected")
