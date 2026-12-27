from dataclasses import replace
from fractions import Fraction as Q
from math import prod
import random
import sympy as s
from wsqit.modular_polynomial import multiply,verify,reference,clear,image,reconstruct,select_primes,polynomial,PRIMES
from wsqit.functional_witness import FunctionalWitness,t
def reject(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid accepted")
# Independently establish the fixed prime profile and int64 safety bound.
assert len(set(PRIMES))==len(PRIMES) and all(s.isprime(p) and 2*(p-1)**2<2**63 for p in PRIMES)
rng=random.Random(91823)
for _ in range(60):
    a=[(Q(rng.randint(-50,50),rng.choice([1,2,3,5,7])),Q(rng.randint(-50,50),rng.choice([1,2,3]))) for i in range(rng.randint(1,9))]
    b=[(Q(rng.randint(-30,30),rng.choice([1,2,3,5])),Q(rng.randint(-30,30),rng.choice([1,2,3]))) for i in range(rng.randint(1,9))]
    c=multiply(a,b)
    assert verify(c) and c.coefficients==reference(a,b)
    # Exact complex polynomial parity with independent SymPy expansion.
    def expr(coeffs):return sum((s.Rational(r.numerator,r.denominator)+s.I*s.Rational(v.numerator,v.denominator))*t**i for i,(r,v) in enumerate(coeffs))
    assert s.expand(expr(c.left)*expr(c.right)-expr(c.coefficients))==0
    assert prod(c.primes)>2*c.bound
# Negative values and large integers require multiple primes.
a=[(2**75,-2**76),(-2**74,2**73)]
b=[(-2**72,2**70),(2**71,-2**72)]
c=multiply(a,b)
assert len(c.primes)>=5 and verify(c)
assert verify(multiply([0],[Q(1,3),-2]))
assert verify(multiply([(1,1)],[(1,-1)]))
# Direct residue arithmetic near the int64 maximum allowed by the profile.
p=max(PRIMES);x=((p-1,p-1),)*3
assert image(x,x,p)==tuple((0,2*k%p) for k in (1,2,3,2,1))
# Exact rational denominators divisible by a chosen prime: denominator
# clearing avoids requiring an inverse of the original denominator mod p.
c2=multiply([Q(1,PRIMES[0]),(Q(2,3),Q(-1,5))],[Q(-1,7),1])
assert verify(c2)
reject(lambda:multiply([2**120],[2**120]))
reject(lambda:multiply([1.2],[1]))
reject(lambda:multiply([True],[1]))
reject(lambda:multiply([1]*130,[1]))
reject(lambda:reconstruct(c.images,c.primes,prod(c.primes)))
reject(lambda:verify(replace(c,bound=c.bound+1)))
bad=list(c.images);rows=list(bad[0]);rows[0]=((rows[0][0]+1)%c.primes[0],rows[0][1]);bad[0]=tuple(rows)
reject(lambda:verify(replace(c,images=tuple(bad))))
reject(lambda:verify(replace(c,coefficients=((Q(1),Q(1)),)*len(c.coefficients))))
# Recover an existing exact witness from a rational polynomial product.
c=multiply([1,0,1],[Q(1,3),Q(-2,5)])
e=sum((s.Rational(r.numerator,r.denominator)+s.I*s.Rational(v.numerator,v.denominator))*t**i for i,(r,v) in enumerate(c.coefficients))
assert FunctionalWitness(e,0)==FunctionalWitness((1+t*t)*(s.Rational(1,3)-2*t/5),0)
print("60 seeded Gaussian-rational convolutions, SymPy parity, large signed CRT, int64 residue safety, denominator-prime collision, insufficient modulus and tamper rejection")
