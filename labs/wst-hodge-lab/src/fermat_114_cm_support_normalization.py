#!/usr/bin/env python3
"""Exact finite arithmetic for the normalized CM cross-divisor transfer.

This verifies the trace-basis conversion, normalizing CM endomorphism,
primitive/diagonal character projectors, and nonzero trace detection.
Algebraicity of the chosen geometric support correspondences is proved
separately at paper level; no numerical period or equation solver is used.
"""
import json
from math import gcd, lcm
import sympy as S

M = 114
A = (39,57,63,80,103)
B = (1,25,43,57,102)
U = [u for u in range(1,M) if gcd(u,M)==1]
XI = {6:-1,7:-1,9:1,12:1,13:-1,16:-1,18:1}


def run():
    z = S.symbols('z')
    phi = S.Poly(S.cyclotomic_poly(M,z),z,domain=S.QQ)
    d = phi.degree()
    pp = [S.Poly(z**j,z,domain=S.QQ).rem(phi) for j in range(M)]
    def col(p):
        return S.Matrix([p.nth(i) for i in range(d)])
    def mul_matrix(p):
        return S.Matrix.hstack(*(col((p*pp[j]).rem(phi)) for j in range(d)))
    xi = sum((c*(pp[j]-pp[-j]) for j,c in XI.items()),S.Poly(0,z,domain=S.QQ))
    xi_inv = xi.invert(phi)
    assert (xi * xi_inv).rem(phi) == pp[0]
    X = mul_matrix(xi)
    Xi = mul_matrix(xi_inv)
    assert Xi*X == X*Xi == S.eye(d)
    norm = int(X.det(method='domain-ge'))
    assert norm == 51104479969
    inv_den = lcm(*(int(c.q) for c in xi_inv.all_coeffs()))
    coeff = [int(inv_den*xi_inv.nth(i)) for i in range(d)]
    inverse_int = S.Poly(sum(c*z**i for i,c in enumerate(coeff)),z,domain=S.QQ)
    assert (xi * inverse_int).rem(phi) == S.Poly(inv_den,z,domain=S.QQ)
    # G identifies power-basis vectors with functionals via trace duality.
    ram = [sum(int(e*S.mobius(M//e)) for e in S.divisors(gcd(M,j))) for j in range(M)]
    G = S.Matrix(d,d,lambda i,j: ram[(i+j)%M])
    H = S.Matrix(d,d,lambda i,j:sum(c*(ram[(i+j+k)%M]-ram[(i+j-k)%M]) for k,c in XI.items()))
    assert H == G*X and H.T == H
    Gi = G.inv()
    # Cohomology tensor in trace-dual K-basis, rather than homology pairing.
    C = Gi*H*Gi
    assert C == X*Gi
    # Direct finite cyclic sum for equal embeddings.
    E = sum((col(pp[j])*col(pp[-j]).T for j in range(M)),S.zeros(d,d))/M
    assert E == Gi
    assert Xi*C == E
    # Rational trace detection and cohomology matrix ranks.
    # tr_K(multiply(x,y)) is G, so <G,E>=d.
    detector = sum(G[i,j]*E[i,j] for i in range(d) for j in range(d))
    assert detector == d == 36
    assert C.det(method='domain-ge') != 0
    assert E.det(method='domain-ge') != 0
    # In cyclotomic embeddings, multiplication of E at (u,v) equals 1 iff u=v.
    def evsum(k):
        return sum((col(pp[(j*k)%M]) for j in range(M)),S.zeros(d,1))
    for v in U:
        assert evsum(1-v) == (M*col(pp[0]) if v == 1 else S.zeros(d,1))
    # In each factor g generates the quotient by the character kernel.
    for a,g in ((A,(23,0,0,23)),(B,(1,0,0,0))):
        assert sum(a)%M==0
        assert sum(x*y for x,y in zip(a,g))%M == 1
    # Primitive projector on each quotient C_M is the rational Ramanujan average.
    for k in range(M):
        assert sum((ram[j]*col(pp[(j*k)%M]) for j in range(M)),S.zeros(d,1)) == (M*col(pp[0]) if gcd(k,M)==1 else S.zeros(d,1))
    # Check Hodge type, not only algebraic matching.
    ages = [[sum((u*a)%M for a in v)//M for u in U] for v in (A,B)]
    assert all(x+y==5 and x in (2,3) and y in (2,3) for x,y in zip(*ages))
    return {
      'schema':'wst-fermat-114-cm-support-normalization/v1', 'degree':M,'field_rank':d,
      'characters':[A,B],'units':U,'ages':ages,'cm_abelian_dimension':d//2,
      'xi_norm':norm,'xi_inverse_denominator':inv_den,'xi_inverse_numerators':coeff,
      'kernel_size_per_factor':M**3,'primitive_projector_denominator_per_factor':M**4,
      'diagonal_average_denominator':M,'normalized_tensor_trace':int(detector),
      'normalized_tensor_matrix_rank':d,'matched_embeddings':d,
      'checks':['xi_inverse', 'cross_form_trace_conversion', 'normalized_equality_to_cyclic_average',
                'nonzero_trace', 'cyclic_orthogonality', 'primitive_ramanujan', 'paired_hodge_types'],
      'scope':'Arithmetic only. Actual support cycle construction and algebraic retraction use classical geometric theorems, not kernel-verified varieties.'
    }

if __name__ == '__main__':
    print(json.dumps(run(),indent=2,sort_keys=True))
