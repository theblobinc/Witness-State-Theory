from dataclasses import replace
from fractions import Fraction as Q
from math import prod
import random
import numpy as np
import sympy as s
from wsqit.multivariate_modular_ntt import multiply,verify,reference,transform,polynomial,geometry,MAX_CELLS
from wsqit.modular_polynomial import PRIMES
from wsqit.modular_ntt import multiply as uni
from wsqit.multivariate_witness import MultivariateWitness,parameters
def reject(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid accepted")
rng=random.Random(91825)
for p in PRIMES:
    for shape in ((1,),(4,8),(2,4,8),(2,2,4,8),(128,128)):
        x=np.array([rng.randrange(p) for _ in range(2*prod(shape))],dtype=np.int64).reshape((2,)+shape)
        assert np.array_equal(transform(transform(x,p),p,True),x)
    x=np.full((2,4,8),p-1,dtype=np.int64)
    assert np.array_equal(transform(transform(x,p),p,True),x)
for d in (2,3,4):
    xs=parameters(d)
    def expr(rows):
        return sum((s.Rational(r.numerator,r.denominator)+s.I*s.Rational(v.numerator,v.denominator))*s.prod(x**i for x,i in zip(xs,k)) for k,(r,v) in rows)
    for trial in range(12):
        def fixture():
            rows={}
            for _ in range(6):
                rows[tuple(rng.randrange(3) for _ in range(d))]=(Q(rng.randrange(-9,10),rng.choice([1,2,3,5])),Q(rng.randrange(-9,10),3))
            return tuple(rows.items())
        a=fixture();b=fixture();c=multiply(d,a,b)
        assert verify(c) and c.coefficients==reference(d,a,b)
        assert s.expand(expr(c.left)*expr(c.right)-expr(c.coefficients))==0
        assert prod(c.primes)>2*c.bound
        perm=tuple(reversed(range(d)))
        def permute(rows):return tuple((tuple(k[i] for i in perm),v) for k,v in rows)
        other=multiply(d,permute(a),permute(b))
        assert other.coefficients==tuple(sorted(permute(c.coefficients)))
        assert other.shape==tuple(c.shape[i] for i in perm)
# Non-square supports, maximum grid and signed multi-prime reconstruction.
a=(((0,0),(2**75,-2**76)),((32,32),(-2**74,2**73)))
b=(((0,0),(-2**72,2**70)),((32,32),(2**71,-2**72)))
c=multiply(2,a,b)
assert c.shape==(128,128) and prod(c.shape)==MAX_CELLS and len(c.primes)>=5 and verify(c)
# More than one CRT reconstruction chunk.
a=tuple(((i,j),1) for i in range(11) for j in range(11))
c2=multiply(2,a,a);assert len(c2.support)==441 and verify(c2)
# Cancellation of a coefficient is distinguished from omission of a possible term.
c3=multiply(2,[((0,0),1),((1,0),1)],[((0,0),1),((1,0),-1)])
assert (1,0) in c3.support and (1,0) not in dict(c3.coefficients) and verify(c3)
assert verify(multiply(4,[],[((0,0,0,0),1)]))
assert verify(multiply(2,[((0,0),(Q(1,PRIMES[0]),Q(-1,3)))],[((1,0),Q(2,7))]))
u=uni([1,2,3],[2,-1]);v=multiply(1,[((i,),c) for i,c in enumerate([1,2,3])],[((i,),c) for i,c in enumerate([2,-1])])
assert v.coefficients==tuple(((i,),c) for i,c in enumerate(u.coefficients) if c!=(0,0)) and verify(v)
reject(lambda:multiply(4,[((32,32,32,32),1)],[((32,32,32,32),1)]))
reject(lambda:multiply(2,[((0,0),1),((0,0),2)],[]))
reject(lambda:multiply(2,[((True,0),1)],[]))
reject(lambda:multiply(2,[((0,0),1.5)],[]))
reject(lambda:transform(np.zeros((2,3,2),dtype=np.int64),PRIMES[0]))
reject(lambda:verify(replace(c,shape=(64,64))))
reject(lambda:verify(replace(c,support=c.support[:-1])))
images=list(c.images);rows=list(images[0]);rows[0]=((rows[0][0]+1)%c.primes[0],rows[0][1]);images[0]=tuple(rows)
reject(lambda:verify(replace(c,images=tuple(images))))
reject(lambda:verify(replace(c,coefficients=())))
x,y=parameters(2)
c=multiply(2,[((0,0),1),((1,0),Q(1,3))],[((0,1),1),((1,0),-1)])
e=sum(s.Rational(r.numerator,r.denominator)*x**k[0]*y**k[1] for k,(r,v) in c.coefficients)
assert MultivariateWitness(e,(0,0))==MultivariateWitness((1+x/3)*(y-x),(0,0))
print("36 randomized multivariate rational products with SymPy and axis-permutation parity; 36 transform round trips; max-grid multi-prime CRT; chunked reconstruction; cancellation and tamper rejection")
