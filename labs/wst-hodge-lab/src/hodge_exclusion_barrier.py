#!/usr/bin/env python3
"""Exact distance barrier for an already certified rational candidate span."""
import json
from pathlib import Path
import argparse
import sympy as s
from hodge_primitive_residual import analyze

def barrier(spec):
    r=analyze(spec)
    n=s.Rational(r["residual_norm"])
    return {"residual":r["residual"],"functional":r["separating_functional"],
            "minimum_squared_distance":str(n),"strict_uniform_separation":bool(n>0),
            "scope":"For candidates in the supplied span, or in the kernel of the certified separating functional, in a positive definite rational pairing. Does not exclude other algebraic cycles."}

def controls():
    x,y=s.symbols("x y",real=True)
    f=1+x*x+(1+x*x-y)**2
    assert f.subs({x:0,y:1})==1
    # For fixed y=5, the monic equation in t=1+x^2 has discriminant 21.
    t=s.symbols("t")
    disc=s.discriminant((t-5)**2-t,t)
    assert disc==21 and not s.integer_nthroot(int(disc),2)[1]
    # Exact geometric example: H^4 pairings on span of h^2 and a plane P
    # on the smooth mixed sextic. Positive definite Gram, det 125.
    spec={"signed_pairing":[[6,1],[1,21]],"known_cycle_vectors":[[1,0]],"target":[0,1]}
    b=barrier(spec)
    assert b["minimum_squared_distance"]=="125/6"
    return {"real_uniform_control":{"polynomial":str(f),"minimum":1,"attained_at":[0,1]},
            "fixed_y_5":{"rational_solution":False,"discriminant":str(disc),"real_solutions_exist":True},
            "sextic_plane_vs_hyperplane_span":b}

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--json-out",type=Path)
    a=p.parse_args()
    r=json.dumps(controls(),indent=2)+"\n"
    if a.json_out:a.json_out.write_text(r)
    else:print(r,end="")
