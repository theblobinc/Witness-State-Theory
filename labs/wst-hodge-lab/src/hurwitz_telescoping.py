"""Exact discrete Hurwitz-tail positivity certificate (no float quadrature).

For positive integer m and y>0:
    L(y)-L(y+1) <= y**(-m-1) <= U(y)-U(y+1).
See docs/HURWITZ_TELESCOPING.md for the all-orders coefficient proof.
"""
from fractions import Fraction
from math import comb, prod

def _choose(n,j):
    return comb(n,j) if 0 <= j <= n else 0

def bounds(m,y):
    if type(m) is not int or m < 1:
        raise ValueError("m must be a positive integer")
    y=Fraction(y)
    if y<=0: raise ValueError("y must be positive")
    u=1/(m*y**m)+1/(2*y**(m+1))+Fraction(m+1,12)/y**(m+2)
    w=Fraction((m+1)*(m+2)*(m+3),720)/y**(m+4)
    return u-w,u

def coefficients(m):
    """Ascending exact integer coefficients after clearing positive denominators."""
    if type(m) is not int or m < 1: raise ValueError("m must be a positive integer")
    c=m*(m+1)
    d=c*(m+2)*(m+3)
    a=(c,-6*m,12)
    b=(12+6*m+c,24+6*m,12)
    u=tuple(sum(t*_choose(m+2,j-k) for k,t in enumerate(a))
            - (b[j-m-2] if m+2<=j<=m+4 else 0)
            for j in range(m+5))
    a=(d,0,-60*c,360*m,-720)
    b=(720+360*m+60*c-d,2880+1080*m+120*c,
        4320+1080*m+60*c,2880+360*m,720)
    l=tuple(sum(t*_choose(m+4,j-k) for k,t in enumerate(a))
            + (b[j-m-4] if m+4<=j<=m+8 else 0)
            for j in range(m+9))
    return u,l

def closed_coefficients(m):
    """Independent factored coefficient identity, including all cancellations."""
    u=tuple(Fraction(_choose(m+2,j)*(j-m)*(j-m-1)*(m+3)*(m+4),
                     (m+3-j)*(m+4-j)) if j<=m+1 else Fraction(0)
            for j in range(m+5))
    def lower(j):
        if j>=m+4: return Fraction(0)
        k=m+1-j
        t=(m-8)*(m+3)*k*k+(19*m*m+25*m+24)*k+60*m*(m+1)
        return Fraction(_choose(m+4,j)*(m+5)*(m+6)*(j-m-3)*(j-m-2)*t,
                        prod(m+i-j for i in range(5,9)))
    l=tuple(lower(j) for j in range(m+9))
    return u,l

def witness(m):
    u,l=coefficients(m)
    assert (u,l)==closed_coefficients(m)
    assert all(c>=0 for c in u+l)
    return u,l

def eval_poly(coeff,y):
    result=Fraction(0)
    for c in reversed(coeff):
        result=result*y+c
    return result

def check_point(m,y):
    y=Fraction(y)
    l,u=bounds(m,y)
    ln,un=bounds(m,y+1)
    t=1/y**(m+1)
    p,q=witness(m)
    assert u-un-t == eval_poly(p,y)/(12*m*y**(m+2)*(y+1)**(m+2))
    assert t-l+ln == eval_poly(q,y)/(720*m*y**(m+4)*(y+1)**(m+4))
    assert l-ln<=t<=u-un
    return True

if __name__=='__main__':
    for m in range(1,101): witness(m)
    for m in range(1,17):
        for y in (Fraction(1,6),Fraction(5,6),Fraction(1),Fraction(17,3),Fraction(100)): check_point(m,y)
    print("100 coefficient identities and 80 exact point checks passed")
