"""Literal independent checks of small integer surface exchanges."""
from collections import Counter
from itertools import combinations_with_replacement
from pathlib import Path
import argparse,json
from fermat_surface_exchange_lattice import surfaces,Lattice
from fermat_rational_descent import units,balanced
from fermat_stable_rescue import base

def verify(m,a,s,left,right,conditional):
    U=units(m);A=Counter(a);B=Counter(s)
    assert len(a)==len(s)==6 and balanced(a,m,U) and balanced(s,m,U)
    assert len(left)==len(right)
    for C,qs in [(A,left),(B,right)]:
        for q in qs:
            assert len(q)==4 and balanced(q,m,U)
            C.update(q)
    assert A==B
    assert conditional or base(s,m,U)[0]!='unresolved'
    return dict(degree=m,word=a,terminal=s,left_surfaces=left,right_surfaces=right,
                conditional_on_terminal_algebraicity=conditional,surface_factors=len(left),
                arithmetic_verified=True)

def run():
    for m in range(3,19):
        assert set(surfaces(m))=={w for w in combinations_with_replacement(range(1,m),4) if balanced(w,m,units(m))}
    seeds=[
      verify(110,(1,31,55,71,81,91),(1,24,62,71,81,91),
             [(24,48,62,86)],[(31,48,55,86)],True),
      verify(114,(1,13,43,80,102,103),(1,7,78,79,86,91),
             [(22,26,79,101),(23,36,78,91),(7,64,71,86)],
             [(22,23,80,103),(13,43,71,101),(26,36,64,102)],True),
      verify(114,(1,13,43,72,103,110),(1,13,43,80,102,103),
             [(4,42,80,102)],[(4,42,72,110)],True)]
    control=verify(66,(2,8,32,44,50,62),(2,8,32,41,50,65),
             [(1,25,41,65)],[(1,25,44,62)],False)
    c=Lattice(66).certificate(control['word'],control['terminal'])
    assert c is not None
    return {'schema':'wst-hodge-surface-exchange-short-witness/v1',
            'surface_enumeration_exhaustive_controls':list(range(3,19)),
            'positive_control':control,'conditional_exchanges':seeds,
            'remaining_seed_representatives':[
              [70,[1,20,24,42,61,62]],[110,[1,24,62,71,81,91]],
              [114,[1,7,78,79,86,91]],[168,[1,25,79,121,127,151]]],
            'imprimitive_dependency':{'degree':140,'source_degree':70,'scale':2},
            'scope':'integer surface-multiset equalities; geometric use conditional on iterated rational Shioda join and algebraic-dual contraction'}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--json-out',type=Path,required=True);a=p.parse_args()
    r=run();a.json_out.write_text(json.dumps(r,sort_keys=True,separators=(',',':'))+'\n')
    print('16 exhaustive controls, 1 known positive control, 3 conditional exchanges')
