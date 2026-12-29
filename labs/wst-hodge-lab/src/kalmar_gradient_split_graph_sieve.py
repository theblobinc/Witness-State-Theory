"""Bounded splitting-graph sieve on the nonzero gradient-generated K3 sections."""
import argparse
from itertools import product
import json
from math import gcd
from pathlib import Path
from sympy import GF
from sympy.polys.rings import ring

def run(receipt, bound=2, prime=101):
    R,x=ring('x',GF(prime))
    maps=[v for v in product(range(-bound,bound+1),repeat=4)
          if v[0]*v[3]-v[1]*v[2] and gcd(*v)==1 and next(t for t in v if t)>0]
    results=[]
    for row in receipt['rows']:
        tab=row['slices'][1]['table']
        survivors=[]
        for a,b,c,d in maps:
            A=a*x+b; B=c*x+d
            f=sum(tab[i][k]*x**i*A**k*B**(4-k) for i in range(5) for k in range(5))
            # Over Qbar a polynomial is a scalar square iff all multiplicities
            # are even. Gauss lemma gives scalar times primitive integral square,
            # whose mod-p reduction is zero or a scalar square. Necessary only.
            if not f or all(e%2==0 for _,e in f.sqf_list()[1]):
                survivors.append([a,b,c,d])
        results.append({'degree_index':row['degree_index'],'maps':len(maps),'survivors':survivors})
    return {'schema':'wst-kalmar-gradient-split-graph-sieve/v1','prime':prime,
            'coefficient_bound':bound,'results':results,
            'scope':'primitive integer Mobius graphs modulo global sign, determinant nonzero; no exclusion of higher-degree curves or larger coefficients'}

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--input',type=Path,required=True)
    p.add_argument('--json-out',type=Path,required=True)
    a=p.parse_args()
    a.json_out.write_text(json.dumps(run(json.loads(a.input.read_text())),indent=2,sort_keys=True)+'\n')
