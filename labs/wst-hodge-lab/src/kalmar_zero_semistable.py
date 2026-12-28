"""Replay local charts and dual complex for zero-fiber semistable model.

The global geometric construction and equivariant weight argument are
paper-level, documented separately. Symbolic chart checks and edge tests
are exact; no numerical monodromy continuation is used.
"""
import argparse,json
from pathlib import Path
from itertools import combinations,product
import sympy as S
from kalmar_conductor_surface_family import table

def chart_checks():
    u,v,z,t,b,a,x,y,w,U,k,s,h=S.symbols('u v z t b a x y w U k s h')
    assert S.expand((u*v-z*t).subs({u:z*a,t:a*v},simultaneous=True))==0
    assert S.expand((u*v-z*t).subs({z:u*b,v:b*t},simultaneous=True))==0
    # With F a local unit, absorb it in (analytic) w/xy coordinates
    # or the coordinate normal to the central divisor. The factorization
    # itself is polynomial and the unit does not affect crossings.
    central=(w-x*y)*(w+x*y)
    assert S.expand(central.subs(w,u+x*y)-u*(u+2*x*y))==0
    assert S.expand((u*(u+2*x*y)).subs(u,x*U)-x*x*U*(U+2*y))==0
    assert S.expand((u*(u+2*x*y)).subs(x,u*a)-u*u*(1+2*a*y))==0
    # For the common edge, normalizing quadratic base change z=s² in
    # the multiplicity-two chart substitutes s=x*k. U and V independent
    # local coordinates after V=U+2y.
    assert S.expand((s*s-x*x*U*v).subs(s,x*k)-x*x*(k*k-U*v))==0
    # A1 resolution charts of k²=UV.
    assert S.expand((k*k-U*v).subs({U:u,k:u*h,v:u*h*h},simultaneous=True))==0
    assert S.expand((k*k-U*v).subs({v:u,k:u*h,U:u*h*h},simultaneous=True))==0
    assert S.expand((x*k).subs(k,u*h)-x*u*h)==0
    # Chart transition swaps h and 1/h, and both charts have three
    # transverse reduced coordinate divisors x*u*h=0.
    assert S.expand((u*h*h)*(1/h)-u*h)==0
    # In the other blowup chart s=u*k, quadratic base change
    # k²=1+2ay is nonsingular (simultaneous k=a=y=0 impossible).
    assert S.groebner([k*k-1-2*a*y,2*k,-2*y,-2*a],k,a,y).polys[0].as_expr()==1
    # s->-s yields k->-k, h->-h in A1 resolution charts.
    assert S.expand((k*k-U*v).subs(k,-k)-(k*k-U*v))==0
    return 12

def dual():
    # Octahedron = join of three two-point sets. The opposite pairs
    # are S+/S-, Ex0/Exinf, Ey0/Eyinf.
    groups=[['S+','S-'],['Ex0','Exinf'],['Ey0','Eyinf']]
    vertices=list(sum(groups,[]));F=[tuple(vertices.index(i) for i in f) for f in product(*groups)]
    E=sorted({tuple(sorted(e)) for f in F for e in combinations(f,2)})
    d1=S.zeros(len(vertices),len(E));d2=S.zeros(len(E),len(F))
    for n,(i,j) in enumerate(E): d1[i,n]=-1;d1[j,n]=1
    for n,(i,j,k) in enumerate(F):
        for e,sgn in [((j,k),1),((i,k),-1),((i,j),1)]:d2[E.index(e),n]=sgn
    assert d1*d2==S.zeros(len(vertices),len(F))
    assert all(sum(e in list(combinations(f,2)) for f in F)==2 for e in E)
    b=[len(vertices)-d1.rank(),len(E)-d1.rank()-d2.rank(),len(F)-d2.rank()]
    assert b==[1,0,1]
    # Each link is a square (connected 2-regular graph).
    for v in range(len(vertices)):
        link=[tuple(i for i in f if i!=v) for f in F if v in f]
        nodes=set(sum(link,()));assert len(link)==len(nodes)==4
        assert all(sum(i in e for e in link)==2 for i in nodes)
    return {'vertices':vertices,'edges':[[vertices[i] for i in e] for e in E],
            'faces':[[vertices[i] for i in f] for f in F],
            'counts':[6,12,8],'boundary_ranks':[d1.rank(),d2.rank()],
            'betti':b,'euler':6-12+8}

def edge_checks(p,q):
    T=table(p,q);X=S.symbols('X')
    edges=[S.Poly(sum(T[i][0]*X**i for i in range(5)),X),
           S.Poly(sum(T[i][4]*X**i for i in range(5)),X),
           S.Poly(sum(T[0][i]*X**i for i in range(5)),X),
           S.Poly(sum(T[4][i]*X**i for i in range(5)),X)]
    assert all(E.degree()==4 and E.TC()!=0 and S.gcd(E,E.diff()).degree()==0 for E in edges)
    corners=[T[i][j] for i,j in product([0,4],repeat=2)]
    assert all(corners)
    return {'primes':[p,q],'squarefree_edges':4,'edge_root_count':16,'nonzero_corners':4,
            'edge_coefficients':[[int(a) for a in reversed(E.all_coeffs())] for E in edges],
            'corner_coefficients':corners}

def weight_counts():
    # S+ (or S-) is the 16-point blowup of P1xP1; each Ex conic
    # bundle has two resolved reducible fibers of three components.
    # Ey are ruled; deck interchanges outer components of Ex fibers.
    rows=[('S+',18,18,0),('S-',2,2,0),('Ex0',6,4,2),('Exinf',6,4,2),
          ('Ey0',2,2,0),('Eyinf',2,2,0)]
    assert sum(x[1] for x in rows)==36 and sum(x[3] for x in rows)==4
    # Each resolved Ex degenerate fiber is a reduced chain of three
    # rational components; its total fiber pairs to zero with each.
    chain=S.Matrix([[-1,1,0],[1,-2,1],[0,1,-1]])
    assert chain*S.ones(3,1)==S.zeros(3,1)
    anti=S.Matrix([1,0,-1]);assert (anti.T*chain*anti)[0]==-2
    # Two fibers on each of two Ex surfaces are mutually disjoint.
    anti_gram=-2*S.eye(4)
    # All non-component pieces of the weight spectral sequence have
    # trivial deck action; Gr2^- comes just from component H²^-.
    # Type III weights of full H²: (1,20,1); ruling classes fixed.
    # On anti-invariant compact H²: (1,18,1); -1 eigenspace at
    # zero arises in weight 2 only, dim 4; other 16 dimensions +.
    return {'component_H2':[{'component':n,'b2':v,'base_change_plus':p,'base_change_minus':m} for n,v,p,m in rows],
            'minus_eigenspace_rational_intersection_gram':[list(map(int,anti_gram.row(i))) for i in range(4)],
            'rank20_weight_graded_dimensions':{'0':1,'2':18,'4':1},
            'rank20_original_zero_monodromy':{'plus_one_dimension':16,'minus_one_dimension':4,
                                             'jordan_blocks_plus_one':[3]+[1]*13,
                                             'jordan_blocks_minus_one':[1]*4,
                                             'unipotent_log_rank':2,'unipotent_log_square_rank':1,
                                             'unipotent_log_cube_zero':True,'base_change_degree':2},
            'finite_node_product_target':{'plus_one_dimension':4,'minus_one_dimension':16,
                                         'trace':-12,'determinant':1,
                                         'jordan_blocks_minus_one':[3]+[1]*13,
                                         'jordan_blocks_plus_one':[1]*4,
                                         'vanishing_cycle_span_lower_bound':16,'vanishing_cycle_gram_rank_range':[16,20],'span_nondegenerate':True}}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--pairs',default='2,3;2,5;2,7;2,11;2,19;3,7;3,19;5,7;5,11');p.add_argument('--json-out',type=Path,required=True);a=p.parse_args()
    out={'schema':'wst-kalmar-zero-semistable/v1','local_symbolic_chart_checks':chart_checks(),
         'dual_complex':dual(),'pencils':[edge_checks(*map(int,pair.split(','))) for pair in a.pairs.split(';')],
         'geometry_derived_weight_and_monodromy':weight_counts(),
         'scope':'exact local chart identities, edge checks and combinatorial homology; global semistable construction and equivariant weight spectral sequence are paper-level arguments, not a formal proof or explicit integral monodromy matrices'}
    a.json_out.write_text(json.dumps(out,sort_keys=True,separators=(',',':'))+'\n')
    print('nine edge certificates; dual complex',out['dual_complex']['counts'],'Betti',out['dual_complex']['betti'])
    print('zero monodromy geometry-derived',out['geometry_derived_weight_and_monodromy']['rank20_original_zero_monodromy'])
