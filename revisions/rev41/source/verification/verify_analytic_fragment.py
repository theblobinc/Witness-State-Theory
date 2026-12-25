"""Finite checks of the stated analytic enclosure and physics identities."""
from fractions import Fraction as F
from itertools import product
import sympy as sp

def enclosure(coeff,a,b,N):
    if type(N) is not int or N<1 or not a<b or not coeff or not all(type(x) is F for x in (*coeff,a,b)):
        raise ValueError('domain')
    M=max(abs(a),abs(b)); h=(b-a)/N
    L=sum((j*abs(c)*M**(j-1) for j,c in enumerate(coeff) if j), F(0))
    S=h*sum((sum((c*(a+(F(i)+F(1,2))*h)**j for j,c in enumerate(coeff)),F(0)) for i in range(N)),F(0))
    return L,S,L*(b-a)**2/(4*N)

def check(coeff,a,b,N,record):
    try: return type(record) is tuple and all(type(x) is F for x in record) and enclosure(coeff,a,b,N)==record
    except (ValueError,TypeError): return False

count=0
for cs in product(range(-2,3),repeat=3):
    cs=tuple(map(F,cs))
    for a,b in [(F(0),F(1)),(F(-2),F(1,3)),(F(-1,3),F(2,3))]:
        exact=sum(c*(b**(j+1)-a**(j+1))/(j+1) for j,c in enumerate(cs))
        for N in [1,2,4,9]:
            rec=enclosure(cs,a,b,N); L,S,e=rec
            assert check(cs,a,b,N,rec) and S-e<=exact<=S+e
            assert not check(cs,a,b,N,(L,S+1,e))
            count+=1
assert enclosure((F(0),F(0),F(1)),F(0),F(1),4)==(F(2),F(21,64),F(1,8))
assert not check((F(1),),F(1),F(0),1,(F(0),)*3)
print(f'PASS {count} rational polynomial integral enclosures against exact antiderivatives and {count} corrupt records rejected')
r,R,a=sp.symbols('r R a',positive=True)
assert sp.simplify(sp.integrate(2*sp.pi*r**(2*a-1),(r,0,R))-sp.pi*R**(2*a)/a)==0
print('PASS positive-exponent single collar integral used in three-node product')
rho,k,M,nK,nW=sp.symbols('rho k M n_K n_W',real=True,positive=True)
U=M*(nK*sp.exp(-rho)+nW*sp.exp(rho)); root=sp.log(nK/nW)/2
assert sp.simplify(sp.diff(U,rho).subs(rho,root))==0
assert sp.simplify(sp.diff(U,rho,2).subs(rho,root)-2*M*sp.sqrt(nK*nW))==0
assert sp.simplify(U-U.subs({rho:-rho,nK:nW,nW:nK},simultaneous=True))==0
assert sp.simplify(sp.diff(U.subs(nW,nK),rho,4).subs(rho,0)-2*M*nK)==0
print('PASS symbolic charge-gas stationarity, curvature, quartic derivative and duality')
# Free supercurrent T contribution coefficients in t^-2 and t^-1.
assert F(1)+F(1,2)==F(3,2)
print('PASS free-supercurrent weight coefficient arithmetic; Wick derivation is in the text')
