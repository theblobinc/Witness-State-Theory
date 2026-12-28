"""Exact prime-pair Kalmár rational generating functions, tied to seed conductors.

The bivariate formal power series is rational (unlike the Dirichlet series):
K_pq(x,y)=(1-p*x)(1-q*y)/(2(1-p*x)(1-q*y)-(1-x)(1-y)).
No Fermat correspondence is implied by sharing a factor of a conductor.
"""
from itertools import combinations
from functools import lru_cache
from pathlib import Path
import argparse,json
from kalmar_k3_toric_period import direct_smoothness,period_jet

def phi_power(p,i):return 1 if i==0 else (p-1)*p**(i-1)

def table(p,q,N=4):
    @lru_cache(None)
    def k(i,j):
        if i==j==0:return 1
        return sum(phi_power(p,a)*phi_power(q,b)*k(i-a,j-b)
                   for a in range(i+1) for b in range(j+1) if a or b)
    C=[[k(i,j) for j in range(N+1)] for i in range(N+1)]
    # Independently verify D*K=N in the entire rectangular truncation.
    D={(0,0):1,(1,0):1-2*p,(0,1):1-2*q,(1,1):2*p*q-1}
    num={(0,0):1,(1,0):-p,(0,1):-q,(1,1):p*q}
    for i in range(N+1):
        for j in range(N+1):
            assert sum(c*C[i-a][j-b] for (a,b),c in D.items() if i>=a and j>=b)==num.get((i,j),0)
    return C

def prime_factors(m):
    p=2;out=[]
    while p*p<=m:
        if m%p==0:
            out.append(p)
            while m%p==0:m//=p
        p+=1
    if m>1:out.append(m)
    return out

def run(terms=12):
    seed=[70,110,114,168];by={}
    for m in seed:
        for p,q in combinations(prime_factors(m),2):
            by.setdefault((p,q),[]).append(m)
    rows=[]
    for (p,q),degrees in sorted(by.items()):
        C=table(p,q)
        try:
            checks=direct_smoothness(C);status='all_four_charts_bezout_verified'
        except AssertionError:
            checks=0;status='sufficient_bezout_test_inconclusive'
        M,jet=period_jet(C,terms)
        rows.append({'primes':[p,q],'seed_degrees':degrees,'table':C,'M':M,
                     'smoothness_status':status,'verified_charts':checks,
                     'normalized_period_jet':jet})
        print(p,q,status,flush=True)
    return {'schema':'wst-hodge-kalmar-conductor-surfaces/v1',
            'rational_exponent_series':'(1-p*x)(1-q*y)/(2*(1-p*x)*(1-q*y)-(1-x)*(1-y))',
            'recurrence_verification_grid':[5,5],'rows':rows,
            'scope':'prime-pair candidate indexing only; no certified matching Fermat character or PF identity'}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--terms',type=int,default=12);p.add_argument('--json-out',type=Path,required=True);a=p.parse_args()
    a.json_out.write_text(json.dumps(run(a.terms),sort_keys=True,separators=(',',':'))+'\n')
