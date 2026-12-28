"""Exact degree-114 quadratic field certificate.

The mathematical generation argument lives in FERMAT_114_QUADRATIC_FIELD.md.
This checks its finite arithmetic using integer polynomial residues, not
a numerical period, sampled-prime extrapolation, or a guessed radical.
Requires SymPy.
"""
import argparse
import json
from math import gcd
import sympy as S

M = 114
BETA = (39,80,109,5,108,1,43,103,82,25,32,57)
DELTA = (1,2,8,9,10,13,14,15,16,17,38)
# Numerator of the square multiplier b, in increasing powers of zeta.
NUM = (10,2,-15,-9,8,2,2,0,-8,-12,0,9,12,-3,-7,-2,5,7,8,-5,
       -12,1,12,6,3,-4,-7,-7,10,7,-5,-10,-9,0,4,4)
D = 19
TEST_PRIMES = (229,571,1483)

def bit(a,p):
    v = pow(a%p,(p-1)//2,p)
    assert v in (1,p-1)
    return int(v==p-1)

def hilbert_odd(a,b,p):
    # Returns 0 for a split and 1 for a nonsplit quaternion over Q_p.
    A,B=0,0
    while a%p==0: A+=1; a//=p
    while b%p==0: B+=1; b//=p
    return (A*B*((p-1)//2) + B*bit(a,p) + A*bit(b,p))%2

def rank2(rows):
    A=[list(row) for row in rows]; i=0
    for j in range(len(A[0])):
        k=next((k for k in range(i,len(A)) if A[k][j]),None)
        if k is None: continue
        A[i],A[k]=A[k],A[i]
        for k in range(i+1,len(A)):
            if A[k][j]: A[k]=[x^y for x,y in zip(A[k],A[i])]
        i+=1
    return i

def run():
    x=S.Symbol('x')
    phi=S.Poly(S.cyclotomic_poly(M,x),x,domain=S.ZZ)
    n=phi.degree()
    def P(a): return S.Poly(a,x,domain=S.ZZ).rem(phi)
    def mul(a,b): return (a*b).rem(phi)
    assert n==36
    s=P(1+2*x**38); r=P(3+4*s.as_expr())
    assert P(s.as_expr()**2+3).is_zero
    assert P(r.as_expr()*(3-4*s.as_expr())-57).is_zero
    numerator=P(sum(v*x**i for i,v in enumerate(NUM)))
    delta=P(1)
    for i in DELTA: delta=mul(delta,P(1-x**i))
    assert P((-r*numerator**2-D**2*delta).as_expr()).is_zero
    # -3 and -19 quadratic cup squares have independent local obstructions.
    # (a,a)=(a,-1); only the two odd places below are needed for rank.
    hilbert=[[hilbert_odd(a,b,p) for a,b in [(-3,-1),(-19,-1)]]
             for p in (3,19)]
    assert hilbert==[[1,0],[0,1]] and rank2(hilbert)==2
    assert 57==3*19
    assert all(sum((a*u)%M for a in BETA)==len(BETA)//2*M
               for u in range(1,M) if gcd(u,M)==1)
    powers=[P(x**i) for i in range(M)]
    pow_index={u.as_expr():i for i,u in enumerate(powers)}
    rows=[]
    for p in TEST_PRIMES:
        assert S.isprime(p) and p%M==1
        g=int(S.primitive_root(p))
        z=pow(g,(p-1)//M,p)
        logs={}; u=1
        for e in range(p-1):
            logs[u]=e%M; u=u*g%p
        assert len(logs)==p-1
        def jac(a,b):
            counts=[0]*M
            for t in range(2,p):
                counts[(a*logs[t]+b*logs[1-t+p])%M]+=1
            return P(sum(c*x**i for i,c in enumerate(counts)))
        a=0; prod=P(1)
        for b in BETA:
            if not a: a=b; continue
            c=(a+b)%M
            if c: prod=mul(prod,jac(a,b))
            else: prod=mul(prod,p*powers[(a*logs[p-1])%M])
            a=c
        assert a==0
        den=p**(len(BETA)//2)
        assert all(v%den==0 for v in prod.all_coeffs())
        exp=pow_index[prod.exquo_ground(den).as_expr()]
        theta=exp%2
        s_p=(1+2*pow(z,38,p))%p
        assert (s_p*s_p+3)%p==0
        r_p=(3+4*s_p)%p
        bits=[bit(v,p) for v in (-1,2,r_p)]
        assert bits[0]^bits[2]==theta
        rows.append(dict(p=p,primitive_root=g,zeta_mod_p=z,beta_exponent=exp,
                         basis_bits=bits,theta_bit=theta))
    assert rank2([row['basis_bits'] for row in rows])==3
    assert [row['theta_bit'] for row in rows]==[1,0,1]
    # A uniqueness check for the coefficient vector in the proven basis.
    solutions=[v for i in range(8) for v in [[(i>>j)&1 for j in range(3)]]
               if all(sum(a*b for a,b in zip(v,row['basis_bits']))%2
                      == row['theta_bit'] for row in rows)]
    assert solutions==[[1,0,1]]
    return dict(schema='wst-fermat-114-quadratic-field/v1',degree=M,
        beta_word=BETA,quadratic_field='Q(zeta_114,sqrt(-3-4*sqrt(-3)))',
        square_root_convention='sqrt(-3)=1+2*zeta_114^38',
        quartic_polynomial='X^4+6*X^2+57',
        delta_exponents=DELTA,square_multiplier_numerator_ascending=NUM,
        square_multiplier_denominator=D,delta_identity='delta=(-3-4*s)*b^2',
        H2_obstruction_columns=['(-3,-1)','(-19,-1)'],
        local_obstruction_rows=[3,19],local_obstruction_bits=hilbert,
        invariant_quadratic_space_dimension_upper_bound=3,
        invariant_basis_radicals=['-1','2','3+4*s'],
        split_prime_rows=rows,rank=3,theta_basis_coefficients=solutions[0],
        joint_field_radicals=['sqrt(-3-4*sqrt(-3))','722^(1/3)','2^(1/19)','3^(1/19)'],
        scope='Exact finite arithmetic; character generation proof uses classical Galois cohomology, Kummer theory, Weil Jacobi-sum theorem and Chebotarev. No cycle construction is implied.')

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--json-out')
    args=ap.parse_args()
    out=json.dumps(run(),indent=2,sort_keys=True)+'\n'
    if args.json_out:
        with open(args.json_out,'w') as f: f.write(out)
    else: print(out,end='')
