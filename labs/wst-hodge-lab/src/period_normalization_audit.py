"""Exact exponent bookkeeping for the Euler Gamma reflection/duplication
formula and independent linear-cycle first-difference normalization."""
from pathlib import Path
from itertools import product
from collections import Counter
import json
import numpy as np
import cycle_certificates as cc
from vanishing_periods import gamma27, SQRT3
from fourfold_cold_replay import G, seed

def run():
    hist=Counter()
    for a in product(range(1,6),repeat=6):
        if sum(a)!=18:continue
        n=Counter(a)
        # Gamma(1/6)=c^2 sqrt(pi) Gamma(1/3)/Gamma(2/3);
        # Gamma(5/6)=c sqrt(pi) Gamma(2/3)/Gamma(1/3).
        # Remaining Gamma powers cancel in ratio and reflect in pairs.
        r=n[1]+n[2]-n[5]
        if r!=-n[1]+n[4]+n[5]:raise ValueError('unpaired Gamma')
        if n[1]+n[3]+n[5]+2*r!=6:raise ValueError('pi exponent')
        e=2*n[1]+n[5]+3*r; f=-r
        if e<0 or f < -3:raise ValueError('denominator bound')
        v=cc.fm(cc.fp(cc.C,e),cc.fp(SQRT3,abs(f)))
        v=cc.scale(v,3**(3+min(f,0)))
        if v!=gamma27(a):raise ValueError('Gamma monomial')
        hist[e,f]+=1
    full=np.column_stack((G,np.zeros(len(G),dtype=np.int64)))
    d=np.array([1,-1,0,0,0,0])
    expected=np.prod([d[(full[:,j]-full[:,j+1])%6] for j in (0,2,4)],axis=0)
    if not np.array_equal(expected,seed('linear')):raise ValueError('linear normalization')
    return {'schema':'wst-hodge-period-normalization/v1','character_count':sum(hist.values()),'gamma_exponents':[{'cube_root_two_power':e,'sqrt3_power':f,'count':c} for (e,f),c in sorted(hist.items())],
      'linear_period_entries':len(expected),'linear_period_match':True,'scope':'Exact exponent reductions using classical Gamma reflection/duplication and actual CI residue formula, plus independent linear intersection control. Analytic identities cited, not Lean formalized.'}
if __name__=='__main__':
    import sys
    r=run();Path(sys.argv[1]).write_text(json.dumps(r,sort_keys=True,indent=2)+'\n');print(r)
