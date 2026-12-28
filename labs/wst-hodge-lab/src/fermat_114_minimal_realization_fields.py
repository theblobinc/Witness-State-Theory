"""Finite group and polynomial checks for sharp degree-114 realization
field degree constraints. The geometry and field-degree proofs are in
FERMAT_114_MINIMAL_REALIZATION_FIELDS.md. No algebraicity is assumed or
claimed by the finite check itself.
"""
import argparse
from collections import Counter
from itertools import combinations
from math import gcd,lcm
import json
import sympy as S

M=114
W={
 'beta':(39,80,109,5,108,1,43,103,82,25,32,57),
 'carrier':(39,57,63,80,103,1,25,43,57,102),
 'seed1':(1,7,78,79,86,91),
 'seed2':(1,13,43,72,103,110),
 'seed3':(1,13,43,80,102,103),
 'rho':(23,41,64,66,71,77)}
# (sign, 2-exponent, 3-exponent, 19-exponent) from the proved HD identities.
R={'beta':(0,34,78,38),'carrier':(0,22,78,38),
   'seed1':(1,100,3,38),'seed2':(1,22,51,38),
   'seed3':(1,22,39,38),'rho':(1,32,99,76)}

def compose(a,b):return tuple(a[b[i]] for i in range(len(a)))
def perm_pow(a,n):
    z=tuple(range(len(a)))
    for _ in range(n):z=compose(a,z)
    return z

def bit19(u):return int(pow(u%19,9,19)==18)
def sign_pair(u):return (int(u%3==2),bit19(u))
def subgroup_generated(gens,mul,identity):
    h={identity};q=[identity]
    while q:
        a=q.pop()
        for b in gens:
            c=mul(a,b)
            if c not in h:
                h.add(c);q.append(c)
    return h

def run():
    U=[u for u in range(1,M) if gcd(u,M)==1]
    assert len(U)==36
    assert all(len({tuple(u*a%M for a in w) for u in U})==36 for w in W.values())
    counts=Counter(sign_pair(u) for u in U)
    assert counts=={(0,0):9,(0,1):9,(1,0):9,(1,1):9}
    # x flips s only; y flips t only. The two roots alpha and beta=st/alpha
    # and their negatives have indexing [alpha,beta,-alpha,-beta].
    x=(1,2,3,0);y=(0,3,2,1);e=(0,1,2,3)
    D={compose(perm_pow(x,i),perm_pow(y,j)):(i%2,j) for i in range(4) for j in range(2)}
    # Under x^i*y^j the projected sign bits are (i mod2,j).
    assert len(D)==8
    assert compose(x,x)==(2,3,0,1)
    assert compose(y,y)==e
    assert perm_pow(compose(x,y),2)==e
    assert all(perm_pow(a,2)!=e for a,v in D.items() if v==(1,0))
    assert all(perm_pow(a,2)==e for a,v in D.items() if v in ((0,1),(1,1)))
    # Fiber product Gal(E_Theta/Q) with Gal(K/Q); check complete finite
    # 2-primary obstruction and construct order-18 complements over two
    # quadratic subfields.
    T=[(u,d) for u in U for d,v in D.items() if sign_pair(u)==v]
    assert len(T)==72
    def mul(a,b):return (a[0]*b[0]%M,compose(a[1],b[1]))
    E=(1,e);N={(1,d) for d,v in D.items() if v==(0,0)}
    assert len(N)==2 and N.issubset(T)
    two_torsion=[u for u in U if u*u%M==1]
    assert len(two_torsion)==4
    assert {sign_pair(u) for u in two_torsion}==set(counts)
    bad=next(u for u in two_torsion if sign_pair(u)==(1,0))
    assert all(mul(a,a)!=E for a in T if a[0]==bad)
    # A subgroup meeting N trivially injects into U. It cannot project to
    # all 2-torsion because it would have to lift bad as an involution.
    # Hence its order divides 18. Both stated candidates attain 18.
    Hs={(u,d) for u,d in T if d[0]==0} # fixes alpha
    xy=compose(x,y)
    Hst={(u,d) for u,d in T if d in (e,xy)}
    assert len(Hs)==len(Hst)==18
    for H in (Hs,Hst):
        assert H&N=={E} and all(mul(a,b) in H for a in H for b in H)
    assert {u for u,d in Hs}=={u for u in U if sign_pair(u)[0]==0}
    assert {u for u,d in Hst}=={u for u in U if sign_pair(u)[0]==sign_pair(u)[1]}
    z=S.Symbol('z')
    f1=z**4+6*z**2+57
    f2=z**4+12*z**2-192
    assert S.Poly(f1,z).is_irreducible and S.Poly(f2,z).is_irreducible
    # R_w radicands are squares in K via sign compatibility and odd fields
    # have degree 57 by earlier Frobenius receipts (all j_w exponents at
    # 229 are units). The joint odd rank statements follow prior note;
    # consistency of exponent space checked here.
    rows=[v[1:] for v in R.values()]
    assert all((b%3==0 and (c-2*a)%3==0 and c%19==0) for a,b,c in rows)
    assert all((a%2==0 and c%2==0 and b%2==sig) for sig,a,b,c in R.values())
    assert all(gcd(a,M)==1 for a in (85,61,7,31,43,41))
    # two mod-19 rows span and one mod-3 row nonzero
    assert any((a*d-b*c)%19 for a,b,_ in rows for c,d,_ in rows)
    assert any(a%3 for a,b,c in rows)
    pair_dets={f'{w},{v}':(a*d-b*c)%19
               for (w,(_,a,b,_)),(v,(_,c,d,_)) in combinations(R.items(),2)}
    assert [k for k,v in pair_dets.items() if not v]==['seed1,rho']
    rho_relative_exponent=71
    assert gcd(rho_relative_exponent,M)==1
    assert all((a*rho_relative_exponent-b)%57==0
               for a,b in zip(R['seed1'][1:],R['rho'][1:]))
    assert all(a%3 for a,b,c in rows)
    odd=3*19**2
    degree={'individual_kernel_over_K':114,'individual_kernel_over_Q':36*114,
        'joint_kernel_over_K':2*odd,'joint_kernel_over_Q':36*2*odd,
        'minimal_individual_class_field_over_Q':4*57,
        'minimal_joint_class_field_over_Q':4*odd}
    return dict(schema='wst-fermat-114-minimal-realization-fields/v1',
        square_root_convention='s=1+2*zeta_114^38,t=sqrt(-19)',
        quartic_fields=['Q(alpha),alpha^2=-3-4*s','Q(q),q^2=-6+2*s*t'],
        quartic_polynomials=[str(f1),str(f2)],quartic_irreducible_over_Q=True,
        exceptional_involution_mod114=bad,
        involution_lift_cannot_have_order2=True,
        cyclotomic_two_torsion=two_torsion,
        cyclotomic_sign_bit_fibers={str(k):v for k,v in counts.items()},
        quadratic_galois_group_order=len(T),quadratic_subgroup_bound=18,
        attaining_subgroups=[len(Hs),len(Hst)],
        minimal_field_intersections_with_K=['Q(sqrt(-3))','Q(sqrt(57))'],
        radicand_exponents=R,mod_19_pairwise_radical_determinants=pair_dets,
        rho_character_power_of_seed1=rho_relative_exponent,
        individual_odd_degree=57,joint_odd_degree=odd,
        joint_odd_radicals=['722^(1/3)','2^(1/19)','3^(1/19)'],
        degrees=degree,invariant_dimension_at_minimum_degree=2,
        scope='Exact finite group and polynomial arithmetic; full proof uses previously established Jacobi fields. Lower bounds hold for nonzero orbit classes, and sharpness for Tate vectors. Algebraic representatives conditional on algebraicity; no equations for cycles.')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--json-out');a=ap.parse_args()
    out=json.dumps(run(),indent=2,sort_keys=True)+'\n'
    if a.json_out:
        with open(a.json_out,'w') as f:f.write(out)
    else:print(out,end='')
