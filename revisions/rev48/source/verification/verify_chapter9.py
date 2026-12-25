"""Exact finite examples of the recurrence and projection theorems."""
from fractions import Fraction as F
from itertools import product
import sympy as s
q=F(1,3); fixed=F(1,2); T=lambda x:q*x+q
for signs in product([-1,0,1], repeat=8):
    x=F(0); b=abs(x-fixed)
    for sign in signs:
        err=F(sign,1000); x=T(x)+err
        b=q*b+abs(err)
        assert abs(x-fixed)<=b
        assert abs(x-fixed)<=abs(x-T(x))/(1-q)
print('exact inexact-iteration paths:',3**8,'steps:',8*3**8)
# Total complex with two contractible pairs and two harmonic directions.
Q=s.zeros(6); h=s.zeros(6); P=s.diag(0,0,0,0,1,1)
Q[1,0]=1; Q[3,2]=1; h[0,1]=1; h[2,3]=1
I=s.eye(6); O=s.zeros(6)
assert Q*Q==O and P*P==P and Q*P==P*Q==O and I-P==Q*h+h*Q
for c in product(range(-2,3),repeat=4):
    x=s.Matrix([*c,1,-1]); d=x-P*x-Q*h*x
    assert d==h*Q*x
    assert d.dot(d)<= (Q*x).dot(Q*x)
    y=P*x+Q*x
    assert Q*y==s.zeros(6,1) and P*y==P*x
print('projection vectors:',5**4,'exact identities PASS')
x=1
for j in range(12):
    assert x==(-1)**j
    x=-x
print('noncontractive counterexample: PASS')
