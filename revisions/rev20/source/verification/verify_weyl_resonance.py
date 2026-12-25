"""Finite exact/symbolic checks of Chapter 10 formulae, not a derivation of the Weyl Ward identity or a string loop."""
import sympy as s
from fractions import Fraction as F
from itertools import product
# Treat tensor contractions as independent components; check the derivative algebra.
dR,dlap,Rgrad,hessgrad,Hdiv,Hgrad,dH2=s.symbols('dR dlap Rgrad hessgrad Hdiv Hgrad dH2')
divG=dR/2+2*dlap+2*Rgrad-(Hdiv+dH2/6)/4
gradG=Rgrad+2*hessgrad-Hgrad/4
HB=-Hdiv/2+Hgrad
assert s.expand(-divG/2+gradG+HB/4-(-dR/4-dlap+2*hessgrad+dH2/48))==0
R,lap,grad2,H2=s.symbols('R lap grad2 H2')
assert s.expand(-R/4-lap+grad2+H2/48+(R+2*lap-H2/4)/4-(-lap/2+grad2-H2/24))==0
k=s.symbols('k',positive=True); assert s.limit(k*(3*k/(k+2)-3)/6,k,s.oo)==-1
print('PASS scalar consistency contraction, trace subtraction and WZW leading deficit')
# Antisymmetric 3-form and closed derivative from an exact polynomial two-form.
x=s.symbols('x0:4'); B=s.zeros(4)
for i in range(4):
 for j in range(i+1,4):
  B[i,j]=(i+1)*x[(i+j)%4]**2+(j+1)*x[i]*x[j]; B[j,i]=-B[i,j]
H={(i,j,k):s.diff(B[j,k],x[i])+s.diff(B[k,i],x[j])+s.diff(B[i,j],x[k]) for i,j,k in product(range(4),repeat=3)}
H2=sum(v*v for v in H.values())
for i in range(4):
 assert s.expand(6*sum(H[j,k,l]*s.diff(H[i,k,l],x[j]) for j,k,l in product(range(4),repeat=3))-s.diff(H2,x[i]))==0
print('PASS closed 3-form contraction in four polynomial components')
# Frame exponents.
phi,rho=s.symbols('phi rho',real=True); Phi=phi+rho/2
alog=2*phi/7-Phi/4; blog=rho-Phi/4
assert s.expand(7*alog+blog)==0
assert s.expand(-Phi/2-2*alog+4*phi/7)==0
assert s.expand(-7*alog-blog)==0
for g in range(21): assert s.expand((2*g-2)*Phi+18*phi/7).coeff(phi)==2*g+s.Rational(4,7)
print('PASS Einstein-frame circle factors and 21 genus exponents')
# Graviton tensor numerator and residue polynomial (crossing algebra).
a,z,t,u,ss=s.symbols('a z t u ss'); assert s.expand((t*t+u*u-(-t-u)**2)/2+t*u)==0
assert s.factor(a*(1-a)*(a*(1-a)+(1-a)/a+a/(1-a))-(1-a+a*a)**2)==0
poly=(3+z*z)**2/16
expansion=s.Rational(783,1280)+s.Rational(13,768)*s.gegenbauer(2,3,z)+s.Rational(1,3840)*s.gegenbauer(4,3,z)
assert s.expand(poly-expansion)==0
assert 16*(1-F(1,2)+F(1,4))**2==9
print('PASS first-pole residue and positive Gegenbauer coefficients')
# Maxwell moment in eight spatial dimensions.
p,M,T=s.symbols('p M T',positive=True)
assert s.simplify(s.integrate(p**3*s.exp(-p*p/(M*T)),(p,0,s.oo))/s.integrate(p**7*s.exp(-p*p/(M*T)),(p,0,s.oo))-1/(6*(M*T)**2))==0
print('PASS local-pole Maxwell moment, not dressed rate')
# Signed competing-source potential at a chosen exact minimum z*=Aroot/Croot.
a0,c0,lam,b,kap=s.symbols('a0 c0 lam b kap',positive=True); z0=s.symbols('z0',positive=True); zz=s.symbols('zz',positive=True)
P=c0*(zz-z0)**2+lam*(s.cosh(b*rho)-1); V=zz**(a0/2)*P
dphi=lambda f:2*zz*s.diff(f,zz)
sub={zz:z0,rho:0}
assert s.simplify(V.subs(sub))==0 and s.simplify(dphi(V).subs(sub))==0 and s.diff(V,rho).subs(sub)==0
assert s.simplify(dphi(dphi(V)).subs(sub)-8*c0*z0**(a0/2+2))==0
assert s.simplify(s.diff(V,rho,2).subs(sub)-z0**(a0/2)*lam*b*b)==0
assert s.simplify(dphi(s.diff(V,rho)).subs(sub))==0
print('PASS conditional zero-energy joint Hessian and canonical masses')
print('ALL CHECKS PASSED; local finite symbolic checks only')
