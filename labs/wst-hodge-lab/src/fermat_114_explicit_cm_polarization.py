#!/usr/bin/env python3
"""Exact certificate for explicit polarized CM tori associated with the 114 carrier.

All matrix arithmetic and root-sign checks are over integers or rationals.
The abelian-variety and Poincare-line-bundle conclusions use the Riemann
bilinear relations and Appell--Humbert theorem, not a kernel-checked theorem
of algebraic geometry. No maps to the Fermat quotient supports are claimed.
"""
import json
from math import gcd
from itertools import product
import sympy as S

M=114
A=(39,57,63,80,103)
B=(1,25,43,57,102)
U=[u for u in range(1,M) if gcd(u,M)==1]
UA=[u for u in U if sum(u*x%M for x in A)==2*M]
UB=[u for u in U if sum(u*x%M for x in B)==2*M]

def encode_mat(M):
    return [[int(v) for v in row] for row in M.tolist()]

def run():
    z,t=S.symbols('z t')
    P=S.Poly(S.cyclotomic_poly(M,z),z)
    d=P.degree()
    assert d==36 and len(UA)==len(UB)==18
    assert sorted(M-u for u in UA)==UB
    pp=S.Poly(t**18+t**17-18*t**16-18*t**15+134*t**14+134*t**13-531*t**12-531*t**11+1198*t**10+1198*t**9-1519*t**8-1519*t**7+989*t**6+989*t**5-265*t**4-265*t**3+20*t**2+20*t+1,t)
    assert S.expand(z**18*pp.as_expr().subs(t,z+z**-1))==P.as_expr()
    # Distinct intervals: sign change and degree 18 guarantee one root per interval.
    # Ranges are arranged increasingly, so 2cos(2pi u/114), u in U∩[1,57),
    # appears in reverse order by elementary cosine monotonicity.
    bounds=[(-199,-198),(-196,-195),(-181,-180),(-171,-170),(-144,-143),
            (-128,-127),(-91,-90),(-71,-70),(-28,-27),(-6,-5),
            (38,39),(59,60),(118,119),(150,151),(164,165),
            (185,186),(192,193),(199,200)]
    bounds=[(S.Rational(a,100),S.Rational(b,100)) for a,b in bounds]
    assert len(bounds)==18 and all(a<b for a,b in bounds) and all(bounds[i][1]<bounds[i+1][0] for i in range(17))
    assert all(pp.eval(a)*pp.eval(b)<0 for a,b in bounds)
    # Sparse coefficients proposed by a numerical integer optimizer, but
    # all claims below are checked by independent exact arithmetic.
    coeff={6:-1,7:-1,9:1,12:1,13:-1,16:-1,18:1}
    h=S.Poly(sum(c*S.chebyshevu(j-1,t/2) for j,c in coeff.items()),t)
    def interval_eval(poly,a,b):
        lo=hi=S.Rational(0)
        for c in poly.all_coeffs():
            p=[lo*a,lo*b,hi*a,hi*b]
            lo,hi=min(p)+c,max(p)+c
        return lo,hi
    refined=[]
    for a,b in bounds:
        for _ in range(42):
            c=(a+b)/2
            if pp.eval(a)*pp.eval(c)<0:
                b=c
            else:
                a=c
        assert pp.eval(a)*pp.eval(b)<0
        refined.append((a,b))
    signs={}
    for u,(a,b) in zip(reversed([u for u in U if u<M//2]),refined):
        lo,hi=interval_eval(h,a,b)
        assert lo*hi>0
        hp=S.sign(lo)
        assert (hp==1)==(u in UA)
        signs[u]=int(hp)
        signs[M-u]=-int(hp)
    assert sorted(u for u in U if signs[u]==1)==UA
    # polynomial reduction of Laurent powers and xi in the monomial basis.
    zp=[S.Poly(S.rem(z**j,P.as_expr(),z),z) for j in range(M)]
    def reduce_laurent(a):
        out=S.Poly(0,z)
        for term in S.Add.make_args(S.expand(a)):
            c,powr=term.as_coeff_exponent(z)
            out+=zp[int(powr)%M].mul_ground(c)
        return out
    xi=reduce_laurent((z-z**-1)*h.as_expr().subs(t,z+z**-1))
    conjugate=lambda a:reduce_laurent(a.as_expr().subs(z,z**-1))
    assert conjugate(xi)==-xi
    ram=[sum(int(dd*S.mobius(M//dd)) for dd in S.divisors(gcd(M,j))) for j in range(M)]
    def trace_xi_times_power(k):
        return sum(int(c)*ram[(j[0]+k)%M] for j,c in xi.terms())
    E=S.Matrix(d,d,lambda i,j:trace_xi_times_power(i-j))
    N=S.Matrix(d,d,lambda i,j:trace_xi_times_power(i+j))
    J=S.Matrix.hstack(*(S.Matrix([int(zp[(-j)%M].nth(i)) for i in range(d)]) for j in range(d)))
    assert E.T==-E and E.det(method="domain-ge")!=0 and N.T==N and E*J==N
    assert J*J==S.eye(d) and J.T*(-E)*J==E and abs(J.det(method="domain-ge"))==1
    det=int(E.det(method="domain-ge"))
    # The determinant of multiplication by xi is its field norm (nonzero).
    X=S.Matrix.hstack(*(S.Matrix([int((xi*zp[j]).rem(P).nth(i)) for i in range(d)]) for j in range(d)))
    norm=int(X.det(method="domain-ge"))
    assert norm!=0
    assert abs(det)==abs(norm*int(S.discriminant(P.as_expr(),z)))
    return {
        'schema':'wst-fermat-114-explicit-cm-polarization/v1',
        'degree':M,'field_degree':d,'abelian_dimension':18,'cm_type_A':UA,'cm_type_B':UB,
        'real_subfield_polynomial':str(pp.as_expr()),'root_brackets':[[str(a),str(b)] for a,b in bounds],
        'sparse_xi_coefficients':coeff,'h_polynomial':str(h.as_expr()),'refined_root_brackets':[[str(a),str(b)] for a,b in refined],'xi_coefficients':[int(xi.nth(j)) for j in range(d)],
        'embedding_imaginary_signs':{str(u):signs[u] for u in U},
        'riemann_form_A':encode_mat(E),'riemann_form_B':encode_mat(-E),
        'lattice_conjugation_J':encode_mat(J),'cross_trace_form':encode_mat(N),
        'polarization_determinant':str(det),
        'xi_field_norm':str(norm),
        'checks':{
            'signs':True,'integral_alternating_nondegenerate':True,
            'conjugation_polarized_isomorphism':True,'cross_trace_nondegenerate':True,
            'arithmetic_only':True
        },
        'scope':'Explicit polarized CM tori and a cross line bundle as mathematical objects via Riemann/Appell-Humbert; no equations for abelian variety models, no correspondences to the Fermat supports, no kernel-verified algebraic geometry.'
    }
if __name__=='__main__':
    print(json.dumps(run(),sort_keys=True,separators=(',',':')))
