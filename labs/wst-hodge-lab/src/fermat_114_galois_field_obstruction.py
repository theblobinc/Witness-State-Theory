#!/usr/bin/env python3
"""Exact group checks supplementing the degree-114 Jacobi field theorem."""
import json, math, argparse
from itertools import product
M=114
def compose(a,b):return tuple(a[b[i]] for i in range(len(a)))
def inverse(a):return tuple(a.index(i) for i in range(len(a)))
def comm(a,b):return compose(compose(compose(a,b),inverse(a)),inverse(b))
def sign(u):return (int(u%3==2),int(pow(u%19,9,19)==18))
def run():
    U=[u for u in range(1,M) if math.gcd(u,M)==1]
    assert len(U)==36
    x=(1,2,3,0);y=(0,3,2,1);e=(0,1,2,3);z=compose(x,x)
    assert comm(x,y)==z and z!=e and compose(z,z)==e
    u=next(a for a in U if sign(a)==(1,0))
    v=next(a for a in U if sign(a)==(0,1))
    assert sign(M-1)==(1,1)
    kernel=[a for a in U if a%57==1]
    assert kernel==[1]
    assert len({(-2*k)%57 for k in range(57)})==57
    assert len({((-2*a)%3,(-2*b)%19,(-2*c)%19) for a,b,c in product(range(3),range(19),range(19))})==1083
    return {'schema':'wst-fermat-114-galois-field-obstruction/v1',
      'cyclotomic_group_order':len(U),'dihedral_commutator':list(z),
      'sign_flip_lifts_mod114':[u,v],'odd_action_kernel':kernel,
      'complex_conjugation_translation_commutator_surjective':True,
      'individual_full_field_degree':36*2*57,'joint_full_field_degree':36*2*1083,
      'scope':'Finite group arithmetic conditional on prior explicit Jacobi fields; field-of-definition obstruction, not a nonalgebraicity proof.'}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--json-out');a=p.parse_args();s=json.dumps(run(),indent=2,sort_keys=True)+'\n'
    if a.json_out:open(a.json_out,'w').write(s)
    else:print(s,end='')
