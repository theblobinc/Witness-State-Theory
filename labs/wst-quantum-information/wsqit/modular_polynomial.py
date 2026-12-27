"""Bounded exact polynomial convolution via modular images and signed CRT.

Coefficients are Gaussian rationals, represented as pairs of Fraction values.
No floating-point arithmetic or probabilistic reconstruction. The bound is
computed from the exact denominator-cleared inputs. Modular images alone
are never treated as admitted WST witnesses.
"""
from fractions import Fraction
from math import gcd,lcm,prod
from dataclasses import dataclass
import numpy as np

# Fixed distinct prime fields. Each product of residues fits signed int64.
PRIMES=(998244353,1004535809,469762049,167772161,754974721,1224736769)
MAX_TERMS=129
MAX_BITS=128
MAX_BOUND_BITS=176

def _coeff(x):
    if isinstance(x,(int,Fraction)) and not isinstance(x,bool):x=(x,0)
    if type(x) not in (tuple,list) or len(x)!=2 or any(type(v) not in (int,Fraction) for v in x):raise ValueError("exact Gaussian rational coefficient required")
    q=tuple(Fraction(v) for v in x)
    if any(max(v.numerator.bit_length(),v.denominator.bit_length())>MAX_BITS for v in q):raise ValueError("coefficient bit limit")
    return q

def polynomial(a):
    a=tuple(_coeff(x) for x in a)
    if not 1<=len(a)<=MAX_TERMS:raise ValueError("polynomial length")
    while len(a)>1 and a[-1]==(0,0):a=a[:-1]
    return a

def clear(a):
    d=lcm(*(q.denominator for c in a for q in c))
    if d.bit_length()>MAX_BOUND_BITS:raise ValueError("denominator budget")
    return tuple(tuple(int(q*d) for q in c) for c in a),d

def bound(a,b):
    # Each output is a sum of at most min(lengths) Gaussian products;
    # the real and imaginary parts each contain two integer products.
    return 2*min(len(a),len(b))*max(abs(x) for c in a for x in c)*max(abs(x) for c in b for x in c)

def select_primes(B):
    ps=[];m=1
    for p in PRIMES:
        ps.append(p);m*=p
        if m>2*B:return tuple(ps)
    raise ValueError("insufficient reconstruction modulus")

def image(a,b,p):
    if p not in PRIMES:raise ValueError("prime profile")
    x=np.array([[v%p for v in c] for c in a],dtype=np.int64)
    y=np.array([[v%p for v in c] for c in b],dtype=np.int64)
    out=np.zeros((len(a)+len(b)-1,2),dtype=np.int64)
    # Reduce each multiplication and addition before the next accumulation.
    # p < 2^31, hence the two-product sum fits signed int64.
    for i,(r,s) in enumerate(x):
        re=(r*y[:,0]-s*y[:,1])%p
        im=(r*y[:,1]+s*y[:,0])%p
        out[i:i+len(b),0]=(out[i:i+len(b),0]+re)%p
        out[i:i+len(b),1]=(out[i:i+len(b),1]+im)%p
    return tuple(tuple(int(v) for v in c) for c in out)

def reconstruct(images,ps,B):
    ps=tuple(ps);images=tuple(images)
    if not ps or len(ps)!=len(images) or len(set(ps))!=len(ps) or any(p not in PRIMES for p in ps):raise ValueError("CRT prime profile")
    if type(B) is not int or B<0 or prod(ps)<=2*B:raise ValueError("insufficient signed CRT bound")
    n=len(images[0])
    if not 1<=n<=2*MAX_TERMS-1 or any(len(a)!=n for a in images):raise ValueError("image dimensions")
    x=[[0,0] for _ in range(n)];m=1
    for p,rows in zip(ps,images):
        inv=pow(m,-1,p)
        for i,row in enumerate(rows):
            if len(row)!=2 or any(type(v) is not int or not 0<=v<p for v in row):raise ValueError("noncanonical residue")
            for j,v in enumerate(row):x[i][j]+=m*((v-x[i][j])*inv%p)
        m*=p
    out=tuple(tuple(v-m if v>m//2 else v for v in row) for row in x)
    if any(abs(v)>B for row in out for v in row):raise ValueError("coefficient exceeds certified bound")
    return out

@dataclass(frozen=True)
class Product:
    left:tuple
    right:tuple
    denominator:int
    bound:int
    primes:tuple
    images:tuple
    coefficients:tuple

def multiply(a,b):
    a=polynomial(a);b=polynomial(b)
    x,d=clear(a);y,e=clear(b);B=bound(x,y)
    ps=select_primes(B)
    images=tuple(image(x,y,p) for p in ps)
    z=reconstruct(images,ps,B)
    return Product(a,b,d*e,B,ps,images,tuple(tuple(Fraction(v,d*e) for v in row) for row in z))

def reference(a,b):
    a=polynomial(a);b=polynomial(b)
    z=[[Fraction(0),Fraction(0)] for _ in range(len(a)+len(b)-1)]
    for i,(r,s) in enumerate(a):
        for j,(u,v) in enumerate(b):
            z[i+j][0]+=r*u-s*v;z[i+j][1]+=r*v+s*u
    return tuple(tuple(row) for row in z)

def verify(c):
    if type(c) is not Product:raise ValueError("certificate type")
    a=polynomial(c.left);b=polynomial(c.right)
    x,d=clear(a);y,e=clear(b);B=bound(x,y)
    if c.left!=a or c.right!=b or c.denominator!=d*e or c.bound!=B or c.primes!=select_primes(B):raise ValueError("certificate parameters")
    z=reconstruct(c.images,c.primes,B)
    if c.coefficients!=tuple(tuple(Fraction(v,d*e) for v in row) for row in z):raise ValueError("CRT output mismatch")
    # Independent direct rational arithmetic, not the NumPy modular kernel.
    if c.coefficients!=reference(a,b):raise ValueError("exact convolution mismatch")
    return True
