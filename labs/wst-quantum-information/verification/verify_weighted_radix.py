from fractions import Fraction as F
import sympy as s
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_radix import Cell,normalize
from wsqit.multivariate_wire import _uw

def poly(e,point=(0,0)):
    return WeightedFunctionalPolygon(tuple(FunctionalVertex("digit",F(1),MultivariateWitness(v,point)) for v in (e,0,0)),"dihedral")

def main():
    x,y=parameters(2); point=(0,0)
    def expr(row,key): return _uw(row[key],point).expr
    r=normalize((Cell("hex",43,poly(84+86*x-1*y)),Cell("tri",7,poly(5+6*x+2*y)),Cell("square",11,poly(0))))
    a,b,c=r["cells"]
    assert expr(a,"digit")==41+42*y
    assert expr(a,"carry_out")==1+2*x-y
    assert expr(b,"digit")==6+x+y and expr(b,"carry_out")==x
    assert expr(c,"digit")==x and expr(c,"carry_out")==0
    assert _uw(r["overflow"],point).expr==0
    assert r["residual"]["type"]["kind"]=="identically-vanishing"
    # A final signed overflow is retained, not silently discarded.
    q=normalize((Cell("one",5,poly(-1-11*x)),))
    assert expr(q["cells"][0],"digit")==4+4*x
    assert _uw(q["overflow"],point).expr==-1-3*x
    # Coefficient-wise normal form differs from pointwise floor.
    q=normalize((Cell("one",5,poly(6*x)),))
    assert expr(q["cells"][0],"digit")==x
    # Canonical polygon symmetry must retain the complete trace.
    p=poly(84+x)
    from dataclasses import replace
    assert normalize((Cell("one",43,p),))==normalize((Cell("one",43,replace(p,vertices=p.vertices[::-1])),))
    for e in (x/2,1/(1+x),s.I*x):
        try: normalize((Cell("one",5,poly(e)),))
        except ValueError: pass
        else: raise AssertionError("unsupported coefficient profile")
    for lane in ((Cell("one",5,poly(x)),Cell("one",5,poly(x))),
                 (Cell("one",5,poly(x)),Cell("two",5,poly(x,(1,0))))):
        try: normalize(lane)
        except ValueError: pass
        else: raise AssertionError("lane identity/domain mismatch")
    print("PASS weighted radix: exact signed coefficient carry; overflow; typed residual; symmetry; domain and carrier rejection")

if __name__=="__main__":
    main()
