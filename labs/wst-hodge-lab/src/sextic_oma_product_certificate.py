#!/usr/bin/env python3
"""Exact example-level OMA witness for a mixed sextic fourfold."""
import argparse
import json
from pathlib import Path
import sympy as s

def certify():
    x=s.symbols("x0:6")
    F=sum(x[i]**5*x[i+3]+x[i+3]**6 for i in range(3))+7*x[0]**4*x[4]*x[5]
    grad=[s.diff(F,v) for v in x]
    mod=lambda f:s.Poly(s.expand(f),*x,modulus=7).is_zero
    identities=[]
    # Over F_7, 5^-1=3 and 6^-1=6. Derive pure powers in J.
    for i in range(3):
        a,b=x[i],x[i+3]
        U,V=grad[i],grad[i+3]
        for lhs,rhs in [(a**9,a**4*V-18*b**4*U),(b**6,6*(b*V-3*a*U))]:
            if not mod(lhs-rhs):
                raise ArithmeticError("gradient identity failed")
            identities.append({"power":str(lhs),"jacobian_combination":str(rhs)})
    P={x[3]:0,x[4]:0,x[5]:0}
    if F.subs(P)!=0: raise ArithmeticError("plane not contained")
    S=s.expand(F.subs({x[4]:0,x[5]:0}))
    if S!=x[0]**5*x[3]+x[3]**6: raise ArithmeticError("section mismatch")
    if s.gcd(s.Poly(S,x[0],x[3]),s.Poly(s.diff(S,x[0]),x[0],x[3])).total_degree()!=1:
        # The common factor x3 is expected for derivative in x0.
        raise ArithmeticError("unexpected section factor")
    if s.gcd(s.gcd(S,s.diff(S,x[0])),s.diff(S,x[3]))!=1:
        raise ArithmeticError("section not reduced")
    Q=[x[0]**5+x[3]**5,x[1]**5+x[4]**5+7*x[0]**4*x[5],x[2]**5+x[5]**5]
    if s.expand(F-sum(x[i+3]*Q[i] for i in range(3)))!=0: raise ArithmeticError("decomposition failed")
    H=[v for i in range(3) for v in (x[i+3],Q[i])]
    determinant=s.Matrix(H).jacobian(x).det()
    assert determinant==125*x[0]**4*x[1]**4*x[2]**4
    d=6
    plane_square=d*d-3*d+3
    primitive_square=s.Rational(plane_square)-s.Rational(1,d)
    w=s.symbols("w0:2");t=s.Symbol("t")
    coeff=[s.expand(sum(x[i]*t**i for i in range(4))*(w[0]+w[1]*t)).coeff(t,j) for j in range(5)]
    return {"F":str(F),"smoothness":{"method":"pure powers in gradient ideal modulo 7; proper singular locus over Z then smooth over Qbar","prime":7,"identities":identities},
      "plane":{"equations":["x3","x4","x5"],"degree":1,"self_intersection":plane_square,"residue_determinant":str(determinant)},
      "linear_section":{"equations":["x4","x5"],"restricted_F":str(S),"degree":6,"dimension":2,"reduced":True},
      "primitive_class":"[P]-[S]/6","primitive_square":str(primitive_square),
      "product":{"support":"Segre(S x P^1) in P^11","dimension":3,"bound":4,"chain_degree":6,"detecting_forms":[str(v) for v in coeff],
      "pairing":"L([P]-[S]/6) for any cocycle L; normalize P^1 class to 1"},
      "scope":"classical example; no universal H1 or Lean proof"}

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--json-out",type=Path)
    a=p.parse_args()
    r=json.dumps(certify(),indent=2)+"\n"
    if a.json_out:a.json_out.write_text(r)
    else: print(r,end="")
