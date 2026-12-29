"""Exact arithmetic replay of the isogeny-product fourfold degree barrier.

The geometric hypotheses (NS intersection, nef intersection, Bezout) are
proved/classically justified in the companion note, not inferred from numbers.
"""
import argparse
import json
from math import isqrt

def prime(n):
    return n >= 2 and all(n % d for d in range(2,isqrt(n)+1))

def barrier(B):
    if type(B) is not int or B < 1:
        raise ValueError("positive integer equation bound required")
    ambient_degree = 216
    cap = ambient_degree * B**2
    threshold = cap**2 // 144
    ell = threshold + 1
    while not prime(ell):
        ell += 1
    # If detected, ell <= a*b <= (a+b)^2/4 and 6(a+b) <= deg Z.
    # Thus 144*ell <= deg(Z)^2, which contradicts the Bezout cap.
    assert 144*ell > cap**2
    minimum = isqrt(144*ell)
    minimum += int(minimum**2 < 144*ell)
    assert minimum > cap
    # An explicit higher degree detector is the graph times a P1.
    detector = 6*(ell+1)
    assert detector**2 >= 144*ell
    # NS graph: Gamma*F1=ell, Gamma*F2=1, Gamma^2=0,
    # delta=Gamma-F1-ell F2, delta^2=-2ell.
    gram = ((0,1,ell),(1,0,1),(ell,1,0))
    delta=(-1,-ell,1)
    dsq=sum(delta[i]*gram[i][j]*delta[j] for i in range(3) for j in range(3))
    assert dsq == -2*ell
    assert all(sum(delta[i]*gram[i][j] for i in range(3))==0 for j in (0,1))
    return dict(equation_bound=B,ambient_degree=ambient_degree,
                bezout_surface_degree_cap=cap,prime_isogeny_degree=ell,
                residual_square=-2*dsq,
                detector_degree_lower_bound=minimum,
                explicit_detector_degree=detector,
                explicit_detector_pairing=dsq,
                conclusion="no detector among supports cut out by equations of this bound")

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--bounds", nargs="+",type=int,default=[1,2,3,4,5,10])
    p.add_argument("--json-out")
    a=p.parse_args()
    out={"schema":"wst-hodge-isogeny-degree-barrier/v1",
         "scope":"Exact arithmetic implication from classical geometric hypotheses; not a Hodge counterexample.",
         "controls":[barrier(B) for B in a.bounds]}
    s=json.dumps(out,indent=2,sort_keys=True)+"\n"
    if a.json_out:
        with open(a.json_out,"w") as f:f.write(s)
    else:print(s,end="")
if __name__=="__main__":main()
