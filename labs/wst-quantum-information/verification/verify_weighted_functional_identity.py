from fractions import Fraction as F
import sympy as s
from wsqit.multivariate_witness import MultivariateWitness, parameters
from wsqit.weighted_functional_identity import FunctionalVertex, WeightedFunctionalPolygon

def main():
    x,y=parameters(2)
    p=(0,0)
    def poly(es,profile="dihedral",point=p):
        return WeightedFunctionalPolygon(tuple(FunctionalVertex("channel",F(w),MultivariateWitness(e,point)) for w,e in zip((2,4,6),es)),profile)
    a=poly((x,y,x*y))
    for seq in (a.vertices,a.vertices[::-1]):
        for i in range(3):
            b=WeightedFunctionalPolygon(seq[i:]+seq[:i],"dihedral")
            assert a.compare(b)["same_witness"] and a.compare(b)["same_observable"]
    b=poly((3*x,0,x*y+F(2,3)*y-F(2,3)*x))
    # 2x+4y+6xy = 6x+6xy+4y-4x
    r=a.compare(b)
    assert r["same_observable"] and not r["same_witness"]
    assert r["residual"]["type"]["kind"]=="identically-vanishing"
    c=poly((0,0,0))
    r=a.compare(c)
    assert r["same_collapse"] and not r["same_observable"]
    assert r["residual"]["type"]["kind"]=="finite-vanishing"
    assert a.observable().zero_type().degree==1
    d=poly((x*x,0,0))
    assert d.observable().zero_type().degree==2
    assert d.observable().direction((0,1)).zero_type().kind=="identically-vanishing"
    e=poly((s.I*x,0,0))
    assert e.observable().expr==2*s.I*x
    for profile in ("anchored","cyclic"):
        q=poly((x,y,x*y),profile)
        assert q.signature()!=WeightedFunctionalPolygon(q.vertices[::-1],profile).signature()
    try:
        a.compare(poly((x,y,x*y),point=(1,0)))
    except ValueError:
        pass
    else:
        raise AssertionError("domain mismatch")
    print("PASS weighted functional identity: 6 orbit checks; germ and collapse collisions; directional order; complex carrier; domain")

if __name__=="__main__":
    main()
