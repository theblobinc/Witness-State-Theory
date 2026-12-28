"""Exact Hodge-theoretic direct K3 factor gate for unresolved fourfold seeds.

For each zero-free split of a Hodge six-tuple into triple + triple,
adjoin opposite connectors to produce two surface characters.
Normalize conductor M by gcd. A rational character block is the
cyclotomic field K=Q(zeta_M) with Hodge types indexed by units.
If S stabilizes the type function, K splits as |S| copies of the
simple Hodge structure on F=K^S; the latter has dimension phi(M)/|S|.
Indeed End_Q(F) = direct sum F*sigma over Gal(F/Q), and the Hodge
endomorphisms are exactly terms preserving the type function.
Its stabilizer is trivial, so End_HS(F)=F; polarizable semisimplicity
implies simplicity. A nonzero Hodge map between this simple block
and a projective K3's H^2 requires rank<=21 and h20<=1 (and h20>0
for a non-Tate simple block). In fact the transcendental rational
Hodge structure of a projective K3 is simple (h20=1 and no rational
(1,1) class by Lefschetz); hence a nonzero map to/from this block
forces an isomorphism with T(K3), and Picard rank =22-simple_rank.
Passing is necessary only: no map or
algebraic correspondence is constructed. This does not rule out
higher tensor constructions or a different geometric approach.
"""
import argparse,json
from itertools import combinations
from math import gcd
from pathlib import Path

def signature(m,a):
    g=gcd(m,*a); M=m//g
    a=[x//g for x in a]
    U=[t for t in range(1,M) if gcd(t,M)==1]
    w={t:sum(t*x%M for x in a)//M for t in U}
    assert all(sum(t*x%M for x in a)%M==0 for t in U)
    S=[v for v in U if all(w[t]==w[t*v%M] for t in U)]
    assert len(U)%len(S)==0
    h=[sum(x==i for x in w.values())//len(S) for i in (1,2,3)]
    assert sum(h)==len(U)//len(S) and h[0]==h[2]
    return dict(conductor=M,phi=len(U),stabilizer=S,
                simple_rank=sum(h),hodge_numbers=h,
                necessary_k3_gate=(sum(h)<=21 and h[0]==1),
                forced_k3_picard_rank=(22-sum(h) if sum(h)<=21 and h[0]==1 else None))

def check(m,a):
    U=[t for t in range(1,m) if gcd(t,m)==1]
    assert all(sum(t*x%m for x in a)==3*m for t in U)
    rows=[]
    for ii in combinations(range(6),3):
        if 0 not in ii:continue
        B=[a[i] for i in ii]; C=[a[i] for i in range(6) if i not in ii]
        b=-sum(B)%m
        if b==0:
            rows.append(dict(indices=ii,zero_sum_triple=True))
            continue
        B+=[b];C+=[m-b]
        assert all(sum(t*x%m for x in B)+sum(t*x%m for x in C)==4*m for t in U)
        left,right=signature(m,B),signature(m,C)
        assert left['hodge_numbers']==right['hodge_numbers']
        assert left['simple_rank']==right['simple_rank']
        rows.append(dict(indices=ii,left=B,right=C,left_type=left,right_type=right))
    return dict(degree=m,representative=a,splits=rows,
                passing_splits=sum(r.get('left_type',{}).get('necessary_k3_gate',False) for r in rows),
                minimum_simple_rank=min((r['left_type']['simple_rank'] for r in rows if 'left_type' in r),default=0))

def main(path):
    rows=json.loads(path.read_text())
    result=[check(r['degree'],r['representative']) for r in rows]
    return dict(schema='wst-fermat-seed-k3-rank-gate/v1',rows=result,
                scope='Necessary rational Hodge-type and rank gate only; no cycle, period match or geometric realization claimed.')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('frontier',type=Path);a=p.parse_args()
    print(json.dumps(main(a.frontier),indent=2,sort_keys=True))
