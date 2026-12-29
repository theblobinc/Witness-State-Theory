#!/usr/bin/env python3
"""Exact support equations for the kit sextic's primitive plane product.

Classical intersection-theory conclusions are separate from the polynomial checks.
No universal target class or OMA singular-chain witness is claimed.
"""
import argparse
import itertools
import json
from pathlib import Path
import sympy as s

def certify():
    I=s.I
    a,b,c,d,e,f=s.symbols("u0 v0 u1 v1 u2 v2")
    x=(a,b,c,d,e,f)
    blocks=[u**6+v**6+lam*(v-I*u)*u**5 for u,v,lam in zip(x[::2],x[1::2],(1,2,3))]
    F=s.expand(sum(blocks))
    P={b:I*a,d:I*c,f:I*e}
    S={d:I*c,f:I*e}
    B=s.expand(blocks[0])
    assert s.expand(F.subs(P))==0
    assert s.expand(F.subs(S)-B)==0
    assert s.expand(B.subs(b,I*a))==0
    t=s.Symbol('t')
    polynomial=s.Poly(B.subs({a:1,b:t}),t,extension=I)
    assert s.gcd(polynomial,polynomial.diff()).degree()==0
    assert polynomial.LC()==1 and polynomial.degree()==6
    # Two independent hyperplanes cut the fourfold in the reduced degree-six surface.
    # Each root of B gives one plane; none is the chart at infinity.
    factors=s.factor_list(polynomial.as_expr(),extension=I)
    assert s.expand(s.prod(p**k for p,k in factors[1])*factors[0]-polynomial.as_expr())==0
    assert any(s.expand(p-(t-I))==0 for p,k in factors[1])
    # Explicit Segre support equations in P^11; flatten (i,j) as 2*i+j.
    z=s.Matrix(6,2,lambda i,j:s.Symbol(f"z{i}{j}"))
    w=s.symbols("w0:2")
    minors=[s.expand(z[i,0]*z[j,1]-z[i,1]*z[j,0]) for i,j in itertools.combinations(range(6),2)]
    linear=[z[i,j]-I*z[i-1,j] for i in (3,5) for j in range(2)]
    sextics=[B.subs({a:z[0,j],b:z[1,j]},simultaneous=True) for j in range(2)]
    plane_linear=[z[1,j]-I*z[0,j] for j in range(2)]
    sub={z[i,j]:x[i]*w[j] for i in range(6) for j in range(2)}
    for m in minors: assert s.expand(m.subs(sub,simultaneous=True))==0
    for m in linear: assert s.expand(m.subs(sub,simultaneous=True).subs(S))==0
    for j,m in enumerate(sextics): assert s.expand(m.subs(sub,simultaneous=True)-w[j]**6*B)==0
    for m in plane_linear: assert s.expand(m.subs(sub,simultaneous=True).subs(P))==0
    # Exact rank-one inverse on all 12 affine charts. On z[i,j] != 0, normalize
    # one coordinate of w to one and use column j as x. The minors imply z=xw.
    chart_checks=[]
    for i,j in itertools.product(range(6),range(2)):
        for k,l in itertools.product(range(6),range(2)):
            numerator=s.expand(z[i,j]*z[k,l]-z[k,j]*z[i,l])
            if i==k or j==l: assert numerator==0
            else:
                m=z[min(i,k),0]*z[max(i,k),1]-z[min(i,k),1]*z[max(i,k),0]
                assert numerator in (s.expand(m),s.expand(-m))
        chart_checks.append(f"z{i}{j} != 0")
    # The actual OMA SmallSupport definition asks for k+1 avoiding hyperplanes.
    # Restrict to the four free coordinates x[0], x[1], x[2], x[4] on S.
    free=(0,1,2,4)
    convolution=[sum(z[free[i],j] for i in range(4) for j in range(2) if i+j==k) for k in range(5)]
    prod=s.expand(sum(x[free[i]]*t**i for i in range(4))*(w[0]+w[1]*t))
    for k,L in enumerate(convolution):
        assert s.expand(L.subs(sub,simultaneous=True)-prod.coeff(t,k))==0
    h2_square=s.Integer(6); plane_square=s.Integer(21)
    gram=s.Matrix([[plane_square,1],[1,h2_square]])
    v=s.Matrix([1,-s.Rational(1,6)])
    assert (v.T*gram*s.Matrix([0,1]))[0]==0
    pairing=(v.T*gram*v)[0]
    assert pairing==s.Rational(125,6)
    return {
        "schema":"wst-hodge-kit-primitive-segre/v1",
        "field":"Q(i)",
        "F":str(F),
        "plane":{"equations":[str(b-I*a),str(d-I*c),str(f-I*e)]},
        "linear_section":{"equations":[str(d-I*c),str(f-I*e)],"residual_binary_sextic":str(B),"degree":6,"over_Qi_factors":[[str(p),k] for p,k in factors[1]],"squarefree":True,"contains_plane":True,"dimension":2},
        "segre_support":{"ambient":"P^11","rank_one_minors":list(map(str,minors)),"linear_equations":list(map(str,linear)),"sextic_equations":list(map(str,sextics)),"plane_additional_equations":list(map(str,plane_linear)),"inverse_charts_replayed":chart_checks,"dimension":3,"support_bound":4,"oma_small_support_hyperplanes":list(map(str,convolution)),"avoidance_argument":"On the Segre support each hyperplane evaluates to a coefficient of A(t)B(t), with A(t) the four free coordinates of a nonzero base vector and B(t) the nonzero parameter vector. The product is nonzero over C[t]. Hence the five hyperplanes have no common projective point."},
        "classical_intersection":{"basis":["[P]","h^2"],"gram":[[21,1],[1,6]],"primitive_cycle":"([P] - [S]/6) x P^1","primitive_coordinates":["1","-1/6"],"primitive_hyperplane_pairing":"0","primitive_self_pairing":str(pairing),"normalized_line_evaluation":"1","product_pairing":str(pairing)},
        "scope":"Exact defining equations and rank-one chart identities; standard projective and intersection theory yield the example-level rational cycle. No OMA singular-chain or universal target witness is established."
    }

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("--json-out",required=True,type=Path);a=p.parse_args()
    a.json_out.write_text(json.dumps(certify(),indent=2)+"\n")
