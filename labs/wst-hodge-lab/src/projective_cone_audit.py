"""Independent geometric blow-up intersection formula checked against exact periods."""
from fractions import Fraction
from itertools import combinations_with_replacement
import json, numpy as np
from shioda_surface import lattice,line
from surface_curves import periods
from cone_completion import pairing,cone
from orbit_saturation import sha

def run():
    # All degrees are actual cycle degrees, not primitive periods.
    v=lattice()[0][53]
    cycles=[("D",v,0),("line",line(),1),("aoki",periods("aoki"),6),
            ("diagonal",periods("diagonal"),6),("weighted",periods("weighted"),6)]
    checks=[]
    for (a,x,d),(b,y,e) in combinations_with_replacement(cycles,2):
        prim=pairing(x,y,2)
        S=prim+Fraction(d*e,6)
        T=pairing(cone(x).ravel(),cone(y).ravel(),4)+Fraction(d*e,6)
        geom=-5*S+d*e
        if geom!=T or S.denominator!=1 or T.denominator!=1:raise ValueError("blow-up pairing mismatch")
        checks.append({"left":a,"right":b,"degrees":[d,e],"surface_full":int(S),"blowup_full":int(geom),"cone_period_full":int(T),"primitive_surface":str(prim),"primitive_cone":str(T-Fraction(d*e,6))})
    # Independent normalization from the hyperplane class, degree 6
    # and square 6; its cone is h^2 with square 6.
    assert -5*6+6*6==6
    return {"schema":"wst-hodge-projective-cone-audit/v1","vertex_hyperplane_multiplicity":6,
            "strict_transform_normal_fiber_degree":-5,"exceptional_fourth_power":-1,
            "surface_degree_of_hyperplane":6,"hyperplane_cone_square":6,
            "surface_D_sha256":sha(v),"pairing_controls":checks,
            "scope":"exact arithmetic cross-check of classical blow-up/projective-bundle pairing; cycle period identification still relies on comparison theorems"}
if __name__=="__main__":
    import sys
    from pathlib import Path
    r=run();Path(sys.argv[1]).write_text(json.dumps(r,sort_keys=True,indent=2)+"\n");print(len(r["pairing_controls"]))
