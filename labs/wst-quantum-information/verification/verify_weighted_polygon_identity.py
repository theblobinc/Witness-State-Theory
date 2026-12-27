"""Deterministic orbit, collision and carrier checks for weighted polygon witnesses."""
from fractions import Fraction as F
from itertools import product
from wsqit.weighted_polygon_identity import Vertex, WeightedPolygon, orbit
from wsqit.wst_scalar import unpack

def polygon(weights, values, profile):
    return WeightedPolygon(tuple(Vertex("coefficient", F(w), F(v)) for w,v in zip(weights,values)),profile)

def main():
    rotations=0
    for n in range(3,9):
        for values in product((0,1), repeat=n):
            for profile in ("anchored","cyclic","dihedral"):
                p=polygon(range(2,2*n+1,2),values,profile)
                for v in orbit(p.vertices,profile):
                    q=WeightedPolygon(v,profile)
                    assert q.observable()==p.observable()
                    assert q.canonical_bytes()==p.canonical_bytes()
                    rotations+=1
    p=polygon((2,4,6),(1,1,0),"dihedral")
    q=polygon((2,4,6),(0,0,1),"dihedral")
    comparison=p.compare(q)
    assert comparison["same_observable"] and not comparison["same_witness"]
    assert unpack(comparison["observable_residual"],"Q")==F(0)
    assert "ADD_ID:Q" in comparison["observable_residual"]
    # Independent reindexing of just the value sequence changes the observable.
    r=polygon((2,4,6),(0,1,1),"dihedral")
    assert p.observable()!=r.observable()
    # An orientation-sensitive record retains reflection and anchor distinctions.
    for profile in ("anchored","cyclic"):
        p=polygon((2,4,6),(1,0,1),profile)
        q=WeightedPolygon(p.vertices[::-1],profile)
        assert p.observable()==q.observable() and p.signature()!=q.signature()
    # Distinguish actual typed identity from unsupported or absent information.
    try:
        Vertex("coefficient",F(2),None)
    except ValueError:
        pass
    else:
        raise AssertionError("absent is not rational identity")
    print("PASS weighted polygon identity:",rotations,"orbit checks; collision, anchor and carrier checks")

if __name__=="__main__":
    main()
