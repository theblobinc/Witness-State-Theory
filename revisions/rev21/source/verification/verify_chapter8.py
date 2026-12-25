"""Finite exact and high-precision checks; not a worldsheet proof for D."""
from fractions import Fraction as F
from itertools import product
import sympy as s
import mpmath as mp

radii = [F(1, 3), F(1, 2), F(1), F(3, 2), F(2), F(3)]
charges = list(product(range(-4, 5), repeat=2))
for r, (n, w) in product(radii, charges):
    p, m = n/r+w*r, n/r-w*r
    assert (p*p-m*m)/4 == n*w
    assert (p*p+m*m)/2 == n*n/r**2+w*w*r**2
    rr=1/r
    assert w/rr+n*rr == p and w/rr-n*rr == -m
    assert (1/r)*r == 1
    assert (r*r-1/r**2)**2 == (rr*rr-1/rr**2)**2
print('exact charge and duality cases:', len(radii)*len(charges))
small = list(product(range(-2,3), repeat=2))
def e(a,b): return (-1)**((a[1]*b[0]) % 2)
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def t(a): return a[::-1]
def phase(a): return (-1)**((a[0]*a[1]) % 2)
for a,b,c in product(small, repeat=3):
    assert e(a,b)*e(add(a,b),c)==e(b,c)*e(a,add(b,c))
for a,b in product(small, repeat=2):
    assert e(t(a),t(b))*phase(a)*phase(b)==e(a,b)*phase(add(a,b))
print('cocycle associativity:',len(small)**3,'T-duality lifts:',len(small)**2)
rho, mu, kap, f = s.symbols('rho mu kap f', real=True, nonzero=True)
V = mu**2*s.sinh(2*rho)**2/(8*kap**2)
assert s.simplify(s.diff(V,rho)-mu**2*s.sinh(4*rho)/(4*kap**2)) == 0
assert s.simplify(s.diff(V,rho,2)-mu**2*s.cosh(4*rho)/kap**2) == 0
assert s.simplify(s.diff(V.subs(rho,kap*f),f,2).subs(f,0)-mu**2) == 0
assert s.simplify(s.diff(V.subs(rho,kap*f),f,4).subs(f,0)-16*mu**2*kap**2) == 0
assert V.subs(rho,0)==0 and s.simplify(V.subs(rho,-rho)-V)==0
print('symbolic potential derivative, mass, quartic, parity: PASS')
mp.mp.dps=60
L=32
def theta(r,t):
    a=mp.pi*t.imag/r**2; b=mp.pi*t.imag*r**2
    q=mp.mpc(0)
    for n,w in product(range(-L,L+1),repeat=2):
        q+=mp.exp(-a*n*n-b*w*w+2j*mp.pi*t.real*n*w)
    B=lambda x: 1+mp.sqrt(mp.pi/x)
    err=B(b)*mp.exp(-a*L*L)/(a*L)+B(a)*mp.exp(-b*L*L)/(b*L)
    return q,err
for r,tau in product([mp.mpf('0.7'),mp.mpf(1),mp.mpf('1.8')],[mp.mpc('.23','1.1'),mp.mpc('-.4','.8'),mp.mpc('.1','1.7')]):
    a,ea=theta(r,tau); b,eb=theta(r,-1/tau); c,ec=theta(r,tau+1)
    tol=mp.mpf('1e-48')
    assert abs(b-abs(tau)*a) <= eb+abs(tau)*ea+tol
    assert abs(c-a) <= ec+ea+tol
print('modular T/S: 9 complex points, square cutoff 32, 60 digits; analytic tail + 1e-48 roundoff allowance')
for N in range(0,9):
    y=mp.mpf('0.314159'); eps=mp.mpf('1e-24'); x=N+eps; z=-x-y
    gamma=lambda t: mp.gamma(-t)/mp.gamma(1+t)
    v=eps*gamma(x)*gamma(y)*gamma(z)
    target=1/y**2 if N==0 else mp.fprod((y+j)**2 for j in range(1,N))/mp.factorial(N)**2
    assert abs(v-target) <= mp.mpf('1e-20')*max(1,abs(target))
print('gamma residue samples N=0..8: PASS (numerical, generic nonintegral y)')
