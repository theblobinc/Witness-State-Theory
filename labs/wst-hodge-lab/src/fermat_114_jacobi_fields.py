"""Exact normalized Jacobi-sum field arithmetic for degree 114.

Hasse--Davenport relation is verified by integer multiset arithmetic.
Finite evaluations use Z[X]/Phi_114 and no numerical complex periods.
Class field conclusions and geometric descent use the accompanying proof.
"""
from collections import Counter
from itertools import combinations
from math import gcd
from functools import lru_cache
import argparse, json
import sympy as S
M=114
BETA=(39,80,109,5,108,1,43,103,82,25,32,57)
CARRIER=(39,57,63,80,103,1,25,43,57,102)
WORDS={
    'beta':BETA,'carrier':CARRIER,
    'seed1':(1,7,78,79,86,91),
    'seed2':(1,13,43,72,103,110),
    'seed3':(1,13,43,80,102,103),
    'rho':(23,41,64,66,71,77)}
UNITS=[u for u in range(1,M) if gcd(u,M)==1]
DOUBLE=[(2,a)for a in (1,3,13,15,25,30,37,43,46,49,51,52)]+[(3,a)for a in (1,4,5,25,27)]+[(19,2)]
BRIDGES={
    'carrier':(1,[(2,6)]),
    'seed1':(31,[(2,21),(3,7)]),
    'seed2':(1,[(2,6),(3,34),(3,13)]),
    'seed3':(1,[(2,6),(3,13)]),
    'rho':(35,[(2,9),(3,3)])}
DELTA_EXPONENTS=(1,2,8,9,10,13,14,15,16,17,38)

def hodge(w):
    return len(w)%2==0 and all(a in range(1,M) for a in w) and all(sum(u*a%M for a in w)==len(w)//2*M for u in UNITS)

def standard(d,a):
    assert d in (2,3,19) and d*a%M
    w=[(a+j*M//d)%M for j in range(d)]+[(-d*a)%M]+([57] if d==2 else [])
    assert hodge(w)
    return w

def relation(target,base,standards):
    # Formal equality of multisets after addition/deletion of signed pairs.
    left=Counter(base+[a for d,b in standards for a in standard(d,b)])
    left.subtract(target)
    assert all(left[x]==left[M-x] for x in range(1,57)) and left[57]%2==0
    pairs=[(x,left[x]) for x in range(1,57) if left[x]]
    if left[57]:pairs.append((57,left[57]//2))
    # For ordinary Gauss sums G(a)G(-a)=chi^a(-1)*q.
    # HD for odd d: standard multiplier chi(d)^(-d*a)*chi(-1)^(d*a).
    # For d=2 extra half word changes the sign exponent to 57 (mod 2).
    e={p:-sum(d*a for d,a in standards if d==p) for p in (2,3,19)}
    sig=(sum(57 if d==2 else d*a for d,a in standards)-sum(x*n for x,n in pairs))%2
    return {'signed_pairs_excess':pairs,'relative_exponents':e,'relative_sign':sig}

def rank_mod(a,p):
    a=[[x%p for x in row] for row in a];r=0
    for j in range(len(a[0])):
        k=next((k for k in range(r,len(a)) if a[k][j]),None)
        if k is None:continue
        a[k],a[r]=a[r],a[k]
        v=pow(a[r][j],-1,p);a[r]=[v*x%p for x in a[r]]
        for k in range(r+1,len(a)):
            v=a[k][j];a[k]=[(x-v*y)%p for x,y in zip(a[k],a[r])]
        r+=1
    return r

def run(bound):
    assert all(hodge(w) for w in WORDS.values())
    dbl=relation(list(BETA)*2,[],DOUBLE)
    assert dbl['relative_exponents']=={2:-730,3:-186,19:-38} and dbl['relative_sign']==0
    # beta / Kummer(R_beta) is quadratic; even exponents make Kummer(R_beta) odd order.
    beta_r={2:34,3:78,19:38}
    assert all((2*beta_r[p]-dbl['relative_exponents'][p])%M==0 for p in beta_r)
    relations={}
    fields={'beta':{'radicand_exponents':beta_r,'radicand_sign':0}}
    for name,(u,standards) in BRIDGES.items():
        rel=relation(WORDS[name],[(a*u)%M for a in BETA],standards)
        rel.update(unit=u,standards=standards);relations[name]=rel
        e={p:(beta_r[p]*u+rel['relative_exponents'][p])%M for p in beta_r}
        sign=rel['relative_sign']
        assert e[2]%2==e[19]%2==0 and e[3]%2==sign # sqrt(-3) in K
        fields[name]={'radicand_exponents':e,'radicand_sign':sign}
    # Kummer radicands square in K, so use 57th roots. Mod 3 all lie on
    # line (1,0,2), mod 19 all lie in plane (x,y,0).
    rad_rows=[[f['radicand_exponents'][p]for p in (2,3,19)]for f in fields.values()]
    assert all(r[1]%3==0 and (r[2]-2*r[0])%3==0 and r[2]%19==0 for r in rad_rows)
    assert [rank_mod(rad_rows,p)for p in (3,19)]==[1,2]
    x=S.symbols('x');P=S.Poly(S.cyclotomic_poly(M,x),x);D=P.degree()
    powers=[]
    for i in range(M):
        r=S.Poly(x**i,x).rem(P);powers.append(tuple(int(r.nth(j))for j in range(D)))
    def reduce_coeffs(a):
        r=[0]*D
        for i,c in enumerate(a):
            if c:
                for j,b in enumerate(powers[i%M]):
                    r[j]+=b*c
        return r
    def mul(a,b):
        c=[0]*(2*D-1)
        for i,u in enumerate(a):
            for j,v in enumerate(b):
                c[i+j]+=u*v
        return reduce_coeffs(c)
    rows=[];delta_tests=0
    for p in S.primerange(3,bound):
        if p%M!=1:continue
        g=int(S.primitive_root(p)); log=[-1]*p;i=1
        for e in range(p-1):
            log[i]=e%M;i=i*g%p
        @lru_cache(None)
        def jac(a,b):
            counts=[0]*M
            for t in range(2,p):
                counts[(a*log[t]+b*log[(1-t)%p])%M]+=1
            return reduce_coeffs(counts)
        def eigen(w):
            a=0;r=[1]+[0]*(D-1)
            for b in w:
                if not a:a=b;continue
                c=(a+b)%M
                if c:r=mul(r,jac(a,b))
                else:r=mul(r,[z*p for z in powers[a*log[p-1]%M]])
                a=c
            assert a==0
            den=p**(len(w)//2)
            assert all(i%den==0 for i in r)
            return powers.index(tuple(i//den for i in r))
        exponents={name:eigen(w) for name,w in WORDS.items()}
        theta=exponents['beta']%2
        for name,F in fields.items():
            pred=(57*theta+sum(k*log[prime]for prime,k in F['radicand_exponents'].items())+F['radicand_sign']*log[p-1])%M
            assert pred==exponents[name]
        # Explicit radical candidate for the quadratic part, finite test only.
        z=pow(g,(p-1)//M,p)
        for u in UNITS:
            t=pow(z,u,p);v=1
            for a in DELTA_EXPONENTS:v=v*(1-pow(t,a,p))%p
            assert v and pow(v,(p-1)//2,p)==(p-1 if theta else 1)
            delta_tests+=1
        rows.append({'p':int(p),'primitive_root':g,'log_2_3_19_minus1':[log[i]for i in (2,3,19,p-1)],'normalized_exponents':exponents,'theta':theta})
    assert [r['p']for r in rows[:3]]==[229,457,571]
    assert all(gcd(e,M)==1 for e in rows[0]['normalized_exponents'].values())
    ranks=[rank_mod([list(r['normalized_exponents'].values())for r in rows[:3]],p)for p in (2,3,19)]
    assert ranks==[1,1,2]
    distinct=[]
    for a,b in combinations(('beta','carrier','seed1','seed2','seed3'),2):
        assert not any(all(r['normalized_exponents'][a]*u%M==r['normalized_exponents'][b] for r in rows[:3])for u in UNITS)
        distinct.append([a,b])
    return dict(schema='wst-fermat-114-jacobi-fields/v1',degree=M,K_polynomial=str(P.as_expr()),K_degree=D,ray_modulus_integer=M*M,
        double_beta={'standards':DOUBLE,**dbl},bridge_relations=relations,fields=fields,split_primes=rows,
        individual_kernel_degree_over_K=M,individual_field_degree_over_Q=M*D,
        joint_primary_ranks=ranks,joint_field_degree_over_K=2*3*19*19,joint_field_degree_over_Q=D*2*3*19*19,
        joint_odd_field_radicals=['722^(1/3)','2^(1/19)','3^(1/19)'],distinct_kernel_pairs_checked=distinct,
        quadratic_candidate={'exponents':DELTA_EXPONENTS,'tests':delta_tests,'status':'finite congruence match only; not proven equal to theta class field'},
        scope='Finite arithmetic + HD and Weil/class-field theorems as documented. Field is kernel of normalized Jacobi character over K; cycle descent conditional on geometric algebraicity proof. No final cycle equations or explicit polynomial for theta supplied.')
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--bound',type=int,default=10000);args=ap.parse_args()
    print(json.dumps(run(args.bound),sort_keys=True,indent=2))
