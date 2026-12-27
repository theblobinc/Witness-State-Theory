"""Explicit degree-eight contact cycle and exact integral period orbit.
No product-transfer or algebraic division assumed for this new cycle.
General-degree cone/Betti comparison remains a premise for the base rows.
"""
from pathlib import Path
from collections import deque
from itertools import product
from functools import lru_cache
import json,hashlib
import numpy as np
import sympy as sp
from fermat_cone_frontier import labels,descriptor_row,LowRank,census
from fermat_surface_lattice import basis,digest
from orbit_saturation import Rank

# Q(zeta_8), zeta^4=-1. The gamma coefficient times the block
# determinant coefficient is already in this field.
def mul(a,b):
    c=[0]*4
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            k=i+j;c[k%4]+=x*y*(-1 if k>=4 else 1)
    return tuple(c)
def scale(a,n):return tuple(n*x for x in a)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
ROOT=tuple(tuple((1 if k<4 else -1) if j==k%4 else 0 for j in range(4)) for k in range(8))
ONE=ROOT[0];SQRT2=add(ROOT[1],ROOT[7])
DIFF=tuple(add(z,scale(ONE,-1)) for z in ROOT)

def block():
    # q=a²-rbc, g=sum (a²)^(3-j)(rbc)^j, s=b⁴+c⁴, r⁴=2.
    a,b,c,r=sp.symbols('a b c r');q=a*a-r*b*c
    g=sum((a*a)**(3-j)*(r*b*c)**j for j in range(4));s=b**4+c**4
    if sp.Poly(sp.expand(q*g+s*s-a**8-b**8-c**8),r).rem(sp.Poly(r**4-2,r)).as_expr()!=0:raise ValueError('factor identity')
    D=sp.Poly(sp.Matrix([q,g,s]).jacobian([a,b,c]).det(),a,b,c)
    out={}
    for e,v in D.terms():
        if max(e)>6:continue
        co=sp.Poly(v,r).terms()
        if len(co)!=1:raise ValueError('monomial block')
        (j,),n=co[0];out[tuple(x+1 for x in e)]=(int(n),int(j))
    expected={(6,5,1):(-32,1),(6,1,5):(32,1),(4,6,2):(-32,2),(4,2,6):(32,2),(2,7,3):(-32,3),(2,3,7):(32,3)}
    if out!=expected:raise ValueError('block determinant')
    # D_fourfold = -2*i * D_left * D_right. Pair against complementary
    # monomials, using r^4=2 and i^2=-1: (-2i)^2 times product of blocks.
    dot=0
    for a,(n,j) in out.items():
        n2,j2=out[tuple(8-x for x in a)]
        if (j+j2)%4:raise ValueError('nonrational pairing coefficient')
        dot+=n*n2*2**((j+j2)//4)
    primitive=4*dot*dot//8**7
    if 4*dot*dot!=primitive*8**7 or primitive!=288:raise ValueError('self-square')
    return out,primitive

def exact_period():
    D,primitive=block()
    g=labels(8,True)
    coeff=np.zeros((len(g),4),dtype=np.int64)
    # Gamma product on a block divided by pi^(3/2) is r^5,r^2,r^3
    # for the three displayed unordered triples. This follows from
    # duplication at 1/8 and 3/8 and reflection at 1/4.
    gamma={(1,5,6):5,(2,4,6):2,(2,3,7):3}
    # Geometric normalization -(i/(8*m^6)) times D.
    # Our orientation negates Pham cycles, so +i/(8*m^6);
    # multiplying -2i gives +2/(8*m^6).
    den=8*8**6
    for a,(n,j) in D.items():
        for b,(l,k) in D.items():
            power=j+k+gamma[tuple(sorted(a))]+gamma[tuple(sorted(b))]
            if power%2:raise ValueError('coefficient ring')
            w=scale(ONE,2*n*l*2**(power//4))
            if power%4==2:w=mul(w,SQRT2)
            ab=a+b
            for x in ab:w=mul(w,DIFF[x])
            table=np.array([mul(w,z) for z in ROOT],dtype=np.int64)
            coeff+=table[(g[:,:5].astype(np.int32)@np.array(ab[:5],dtype=np.int32))%8]
    if np.any(coeff[:,1:]) or np.any(coeff[:,0]%den):raise ValueError('period integrality')
    v=coeff[:,0]//den
    G=v.reshape((8,)*5)
    if any(np.any(G.sum(axis=j)) for j in range(5)) or np.any(sum(np.roll(G,(j,)*5,axis=tuple(range(5))) for j in range(8))):raise ValueError('Pham relations')
    return v,{'degree':16,'ci_degrees':[2,2,4],'primitive_square':primitive,'full_square':320,'max_abs_period':int(np.max(np.abs(v))),
      'period_sha256':digest(v),'support':[list(a+b) for a in sorted(D) for b in sorted(D)],
      'block_determinant':[{'character':list(a),'integer_coefficient':n,'r_power':j} for a,(n,j) in sorted(D.items())]}

def orbit_word(v,word):
    g=labels(8,True).astype(np.int32)
    parity=1
    for j in reversed(word):
        if j<5:g[:,j]+=1
        elif j<10:
            k=j-5;g[:,[k,k+1]]=g[:,[k+1,k]];parity=-parity
        else:raise ValueError('word')
    return parity*v[((g[:,:5]-g[:,5:])%8)@np.array([4096,512,64,8,1])]

def run(cone):
    v,meta=exact_period();g=labels(8);ix=g[:,:5].astype(np.int32)@np.array([4096,512,64,8,1])
    surface,s=basis(8)
    if cone['rank']!=5701 or cone['surface']['basis_sha256']!=s['basis_sha256']:raise ValueError('baseline')
    R=Rank(2,len(g))
    for desc in cone['selected_descriptors']:
        if not R.add(descriptor_row(8,g,surface,desc)):raise ValueError('baseline dependence')
    if R.rank!=5701:raise ValueError('baseline rank')
    # BFS only over accepted quotient directions. Baseline is stable under the
    # automorphisms since it spans all cone generators modulo 2.
    q=deque();words=[]
    if R.add(v[ix]):q.append((v,[]));words.append([])
    G=labels(8,True).astype(np.int32)
    actions=[]
    for j in range(10):
        z=G.copy()
        if j<5:z[:,j]+=1
        else:k=j-5;z[:,[k,k+1]]=z[:,[k+1,k]]
        actions.append(((z[:,:5]-z[:,5:])%8)@np.array([4096,512,64,8,1]))
    while q and R.rank<5881:
        w,word=q.popleft()
        for j,idx in enumerate(actions):
            z=w[idx] # signs immaterial modulo 2
            if R.add(z[ix]):
                nw=word+[j];words.append(nw);q.append((z,nw))
            if R.rank==5881:break
    Q=LowRank(2,len(g));h=hashlib.sha256()
    for desc in cone['selected_descriptors']:
        if not Q.add(descriptor_row(8,g,surface,desc)):raise ValueError('baseline replay')
    for word in words:
        row=orbit_word(v,word)[ix]
        if not Q.add(row):raise ValueError('orbit replay')
        h.update(np.ascontiguousarray(row%2,dtype=np.uint8).tobytes())
    if Q.rank!=R.rank:raise ValueError('rank mismatch')
    return {'schema':'wst-hodge-octic-contact/v1','prime':2,'seed':meta,'baseline_rank':5701,'rank':R.rank,
      'orbit_gain':len(words),'orbit_words':words,'orbit_mod2_sha256':h.hexdigest(),'independent_rank_replay':True,
      'scope':'Exact explicit CI period computation using classical residue and Gamma formula, baseline general-degree cone transfer remains a premise.'}
if __name__=='__main__':
    import sys
    v,meta=exact_period();print(meta,flush=True)
    if len(sys.argv)>1:
        r=run(json.loads(Path(sys.argv[1]).read_bytes()));Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,separators=(',',':'))+'\n');print(r['rank'],r['orbit_gain'],flush=True)
