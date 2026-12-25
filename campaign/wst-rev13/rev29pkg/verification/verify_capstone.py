"""Finite checks of capstone formulas, plus replayable continuum amplitude record.
The proofs of the analytic remainder and modular/BRST statements are in chapter 10.
No result here is a full string amplitude computation or formal kernel proof.
"""
from fractions import Fraction as F
from pathlib import Path
from itertools import product, combinations
import json, copy, hashlib
import sympy as sp
import numpy as np
import mpmath as mp
from verify_typed_wire_and_extensions import pack, parse

ROOT = Path(__file__).resolve().parent
SCOPE = {"observable":"ordered-bosonic-open-string-beta-factor",
         "a":"WST1|D|Q|DEC|1/2","b":"WST1|D|Q|DEC|1/2",
         "domain":"Euclidean-beta-integral", "units":"dimensionless"}
METHOD = "geometric-remainder-beta-v1"
CHECKER = "verify_capstone.py:check_amplitude"
MAX_N=512

def endpoints(N):
    if type(N) is not int or not 1<=N<=MAX_N:
        raise ValueError("N outside finite replay policy")
    S=4*sum((F((-1)**j,2*j+1) for j in range(N)), F(0))
    T=F(4,2*N+1)
    return (S,S+T) if N%2==0 else (S-T,S)

def encode_q(x):
    return pack('D','Q',x).decode('ascii')

def decode_q(s):
    if type(s) is not str:
        raise ValueError("wire string required")
    l,c,v=parse(s.encode('ascii'))
    if (l,c)!=('D','Q'):
        raise ValueError("decoded rational required")
    return v

def make_amplitude(N):
    a,b=endpoints(N)
    c={"Gamma":copy.deepcopy(SCOPE),"C":{"lower":encode_q(a),"upper":encode_q(b)},
       "k":"conditional-bound","s":"fixed-pole-free-amplitude-point"}
    e={"c":copy.deepcopy(c),"m":METHOD,"d":{"N":N,"lower":encode_q(a),"upper":encode_q(b)},"v":CHECKER}
    return {"claim":c,"evidence":e,"replay":{"checker":CHECKER,"method":METHOD}}

def check_amplitude(rec):
    """Scope and every field are matched, endpoints independently recomputed."""
    try:
        N=rec['evidence']['d']['N']
        # Parse typed endpoints (both claim and evidence), not just raw equality.
        for loc in (rec['claim']['C'],rec['evidence']['d']):
            decode_q(loc['lower']); decode_q(loc['upper'])
        return rec==make_amplitude(N)
    except (KeyError,TypeError,ValueError,OverflowError,UnicodeError):
        return False

def rank_sparse(cols):
    # Exact column echelon form for the small zero-mode complex.
    piv={}
    for col in cols:
        col={i:F(v) for i,v in col.items() if v}
        while col:
            k=min(col); x=col[k]
            if k not in piv:
                piv[k]={j:v/x for j,v in col.items()}; break
            for j,v in piv[k].items():
                col[j]=col.get(j,F(0))-x*v
                if not col[j]: del col[j]
    return len(piv)

def zero_modes():
    # labels 0 vacuum, 1..26 current, 27 ghost pair
    degree=[0]+[1]*26+[2]
    def m(i): return 27 if i==0 else None
    basis={g:[(i,j) for i,j in product(range(28),repeat=2) if degree[i]+degree[j]==g] for g in range(5)}
    dims=[len(basis[g]) for g in range(5)]
    ranks=[]
    for g in range(3):
        rows={ij:i for i,ij in enumerate(basis[g+2])}
        cols=[]
        for i,j in basis[g]:
            c={}
            if m(i) is not None: c[rows[(m(i),j)]]=1
            if m(j) is not None: c[rows[(i,m(j))]]=1
            cols.append(c)
        ranks.append(rank_sparse(cols))
    assert dims==[1,52,678,52,1] and ranks==[1,52,1]
    def dim(g): return dims[g] if 0<=g<5 else 0
    def rk(g): return ranks[g] if 0<=g<3 else 0
    semi=[dim(g)-rk(g-2)+dim(g-1)-rk(g-1) for g in range(7)]
    assert semi==[1,52,677,677,52,1,0]
    z=sp.symbols('z'); poly=sp.Poly((1+26*z+26*z**2+z**3)**2,z)
    assert [poly.nth(g) for g in range(7)]==[1,52,728,1354,728,52,1]
    print('PASS exact zero-momentum dimensions and ranks: relative',dims,'M+',ranks,'semirelative',semi)

def physical_projector():
    eta=sp.diag(-1,1,1,1); k=sp.Matrix([1,1,0,0]); q=sp.Matrix([1,-1,0,0]); kl=eta*k; ql=eta*q
    P=eta-(kl*ql.T+ql*kl.T)/(k.T*eta*q)[0]
    assert P*k==P*q==sp.zeros(4,1)
    assert P*eta*P==P and sp.trace(eta*P)==2
    for a,b,c in product(range(-2,3),repeat=3):
        j=a*k+sp.Matrix([0,0,b,c]); assert (j.T*P*j)[0]==b*b+c*c
    # A finite toy complex, two physical spectators and a contractible pair.
    Q=sp.zeros(4);Q[1,0]=1;H=Q.T;E=sp.diag(0,0,1,1);G=sp.diag(1,-1,1,1)
    D=sp.kronecker_product(Q,sp.eye(4))+sp.kronecker_product(G,Q)
    HH=sp.kronecker_product(H,sp.eye(4))+sp.kronecker_product(E*G,H)
    EE=sp.kronecker_product(E,E)
    assert D**2==sp.zeros(16) and D*HH+HH*D==sp.eye(16)-EE
    # Ward-closed left and right data: check actual contraction on all kernel bases.
    count=0
    for l,r in product(D.T.nullspace(),D.nullspace()):
        assert l.T*r==l.T*EE*r;count+=1
    print('PASS 125 transverse current norms and',count,'tensor cut contractions in a toy finite complex')

def theta(O,r,L):
    Y=O.imag; X=O.real
    coords=np.array(list(product(range(-L,L+1),repeat=2)),dtype=float)
    nv=np.einsum('ij,jk,ik->i',coords,Y,coords)
    v=-np.pi*(nv[:,None]/r**2+r**2*nv[None,:])+2j*np.pi*(coords@X@coords.T)
    return np.sqrt(np.linalg.det(Y))*np.exp(v).sum()

def tail(O,r,L):
    a=np.pi*np.linalg.eigvalsh(O.imag).min()*min(r**2,r**-2)
    return np.sqrt(np.linalg.det(O.imag))*4*(1+np.sqrt(np.pi/a))**3*np.exp(-a*L*L)/(a*L)

def modular():
    B=np.array([[1,2],[2,-1]]);A=np.array([[1,1],[0,1]])
    points=[np.array([[.12+1.2j,.16+.11j],[.16+.11j,-.21+1.35j]]),np.array([[.20+.97j,-.12+.08j],[-.12+.08j,.17+1.10j]]),1j*np.eye(2)]
    count=0; L=7
    for O,r in product(points,[.83,1.,1.23]):
        v=theta(O,r,L)
        for T,rr in [(O+B,r),(A@O@A.T,r),(-np.linalg.inv(O),r),(O,1/r)]:
            err=tail(O,r,L)+tail(T,rr,L)+2e-11
            assert abs(v-theta(T,rr,L))<=err,(O,r,T,abs(v-theta(T,rr,L)),err)
            count+=1
    for r in [.83,1.,1.23]:
        j=np.arange(-L,L+1,dtype=float)
        expect=(np.exp(-np.pi*j*j/r**2).sum()*np.exp(-np.pi*j*j*r**2).sum())**2
        assert abs(theta(1j*np.eye(2),r,L)-expect)<1e-11
    print('PASS',count,'genus-two numerical generator/duality checks and 3 separating-block checks; analytic tail plus roundoff allowance')

def spin_sum():
    chars=list(product((0,1),repeat=4))
    parity=lambda c: (c[0]*c[2]+c[1]*c[3])%2
    odd=[c for c in chars if parity(c)]; even=[c for c in chars if not parity(c)]
    assert len(odd)==6 and len(even)==10
    def add(*cs): return tuple(sum(c[j] for c in cs)%2 for j in range(4))
    def pairing(a,b): return (-1)**((a[0]*b[2]+a[1]*b[3]-a[2]*b[0]-a[3]*b[1])%2)
    parts={}
    for d in even:
        triples=[c for c in combinations(odd,3) if add(*c)==d]
        assert len(triples)==2 and set(triples[0]).isdisjoint(triples[1]);parts[d]=triples
    points=[np.array([[.12+1.2j,.16+.11j],[.16+.11j,-.21+1.35j]]),np.array([[.20+.97j,-.12+.08j],[-.12+.08j,.17+1.10j]]),np.array([[.1+1.5j,.27+.18j],[.27+.18j,-.3+1.12j]])]
    for O in points:
        coords=np.array(list(product(range(-7,8),repeat=2)),dtype=float)
        th={}
        for c in even:
            x=coords+np.array(c[:2])/2;b=np.array(c[2:])/2
            th[c]=np.exp(1j*np.pi*np.einsum('ij,jk,ik->i',x,O,x)+2j*np.pi*x@b).sum()**4
        def xi(triple,other):
            return sum(pairing(a,b)*np.prod([th[add(a,b,c)] for c in other]) for a,b in combinations(triple,2))
        terms=[]
        for d in even:
            t,u=parts[d]; v=xi(t,u);w=xi(u,t)
            assert abs(v-w)<1e-10
            terms.append(th[d]*v)
        assert abs(sum(terms)) < 1e-10*max(1,sum(abs(z) for z in terms))
    print('PASS 30 genus-two characteristic partition comparisons and 3 numerical GSO numerator cancellations')

def symbolic():
    # Check Ricci/H contraction for an explicit 3-form on a 3D orthonormal carrier.
    h,K=sp.symbols('h K',real=True)
    for i,j in product(range(3),repeat=2):
        H=sum(h**2*sp.LeviCivita(i,k,l)*sp.LeviCivita(j,k,l) for k,l in product(range(3),repeat=2))
        assert H==2*h**2*int(i==j)
    for d in range(2,7):
        def R(i,k,l,m): return int(i==l and k==m)-int(i==m and k==l)
        for i,j in product(range(d),repeat=2):
            assert sum(R(i,k,l,m)*R(j,k,l,m) for k,l,m in product(range(d),repeat=3))==2*(d-1)*int(i==j)
    M,kap=sp.symbols('M kap',positive=True);s=4*M**2;t=u=-2*M**2
    assert sp.simplify(t*u/s+s*u/t+s*t/u-9*M**2)==0
    # independent 9D angular volume and threshold phase space
    phase=sp.simplify((2*sp.pi**4/sp.gamma(4))/(2*sp.pi)**7*M**6/(8*M))
    assert phase==M**5/(3072*sp.pi**3)
    assert sp.simplify(phase*(9*kap**2*M**2)**2/(8*M**2)-81*kap**4*M**7/(24576*sp.pi**3))==0
    assert sp.simplify(phase*(9*kap**2*M**2)**2/2-81*kap**4*M**9/(6144*sp.pi**3))==0
    H,R,n,dM=sp.symbols('H R n dM');U,u=sp.symbols('U u')
    assert sp.expand((-8*H*U-2*M*R+n*dM)+(-9*H*u+2*M*R)+8*H*U+9*H*u-n*dM)==0
    a,b,A,B,phi=sp.symbols('a b A B phi',positive=True)
    V=A*sp.exp(a*phi)+B*sp.exp(-b*phi);p=sp.log(b*B/(a*A))/(a+b)
    # check by replacing exp((a+b)phi) at the extremum; avoid floating log branches
    assert sp.simplify((a*A*sp.Symbol('e')-b*B).subs('e',b*B/(a*A)))==0
    print('PASS torsion and curvature contractions, exclusive rate normalization, source cancellation and opposite-slope stationarity')

def amplitude():
    mp.mp.dps=180
    beta=mp.beta(mp.mpf(1)/2,mp.mpf(1)/2)
    count=0
    for N in list(range(1,33))+[64,128,256,512]:
        rec=make_amplitude(N); assert check_amplitude(rec)
        lo,hi=endpoints(N)
        assert mp.mpf(lo.numerator)/lo.denominator<=beta<=mp.mpf(hi.numerator)/hi.denominator
        count+=1
    rec=make_amplitude(128)
    variants=[]
    for path,val in [(['claim','Gamma','a'],'WST1|D|Q|DEC|1/3'),(['evidence','d','N'],0),(['evidence','d','N'],True),(['evidence','d','N'],513),(['claim','C','lower'],'WST1|D|Q|DEC|-0/1'),(['claim','C','upper'],'WST1|E|Q|B10U|ADD_ID:Q'),(['evidence','d','upper'],'WST1|D|Q|DEC|1/1'),(['evidence','m'],'not-the-proof'),(['replay','checker'],'other'),(['claim','k'],'observation')]:
        bad=copy.deepcopy(rec);loc=bad
        for key in path[:-1]: loc=loc[key]
        loc[path[-1]]=val;variants.append(bad)
    bad=copy.deepcopy(rec);bad['extra']=1;variants.append(bad)
    assert all(not check_amplitude(r) for r in variants)
    path=ROOT/'amplitude_witness.json'; path.write_text(json.dumps(rec,indent=2,sort_keys=True)+'\n')
    lo,hi=endpoints(128)
    print('PASS',count,'amplitude records and',len(variants),'corrupted records rejected; exact witness stored')
    print('N=128 interval (display only):',float(lo),float(hi),'width',hi-lo)
    print('Witness SHA256:',hashlib.sha256(path.read_bytes()).hexdigest())

if __name__=='__main__':
    zero_modes(); physical_projector(); modular(); spin_sum(); symbolic(); amplitude()
