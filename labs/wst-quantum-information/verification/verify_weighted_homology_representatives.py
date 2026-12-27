from fractions import Fraction as F
import sympy as s
from wsqit.weighted_homology_representatives import representatives,_degree,_solve,_matrices
from wsqit.weighted_cellular_homology import polyhedral
from wsqit.weighted_assembly import Assembly
from wsqit.weighted_network import WeightedNetwork,Link
from wsqit.weighted_seam import WeightedSeam
from wsqit.multivariate_wire import _uq
from verification.verify_weighted_cellular_homology import tetra,poly,I

def decode(v):return tuple(F(str(_uq(x))) for x in v)
def main():
    a=tetra("A");obj=Assembly((a,),())
    shell=representatives(obj,filled=False)
    assert [len(g["cycles"]) for g in shell["groups"]]==[1,0,1]
    z=decode(shell["groups"][2]["cycles"][0])
    r=representatives(obj,queries=((2,z),))
    assert not r["groups"][2]["cycles"]
    q=r["queries"][0]
    assert q["rationally_null_homologous"] and len(q["boundary_preimage"])==1
    sizes,D=_matrices(r["integral_homology"])
    assert D[3]*s.Matrix(decode(q["boundary_preimage"]))==s.Matrix(z)
    fs={k:poly(4) for k in "ABCD"}
    links=tuple(Link(k,a,b,WeightedSeam(fs[a],fs[b],(3,4),(2,1),I))
        for k,a,b in (("ab","A","B"),("bc","B","C"),("cd","C","D"),("da","D","A")))
    net=WeightedNetwork(tuple(fs.items()),links)
    r=representatives(net)
    assert [len(g["cycles"]) for g in r["groups"]]==[1,1,0]
    sizes,D=_matrices(r["integral_homology"])
    g=s.Matrix(decode(r["groups"][1]["cycles"][0]))
    u=s.Matrix([decode(r["groups"][1]["dual_cocycles"][0])])
    assert D[1]*g==s.zeros(sizes[0],1) and u*D[2]==s.zeros(1,sizes[2]) and u*g==s.ones(1,1)
    b=D[2][:,0];q=3*g+2*b
    r2=representatives(WeightedNetwork(tuple(reversed(tuple(fs.items()))),links[::-1]),queries=((1,tuple(q)),(1,tuple(b))))
    assert r2["groups"]==r["groups"]
    x,y=r2["queries"]
    assert decode(x["coordinates"])==(F(3),) and not x["rationally_null_homologous"]
    assert y["rationally_null_homologous"]
    assert D[2]*s.Matrix(decode(x["boundary_preimage"]))==2*b
    # Rationally null-homologous does not mean integrally null-homologous.
    G,U=_degree(s.zeros(1,1),s.Matrix([[2]]))
    assert G.cols==0 and U.rows==0 and _solve(s.Matrix([[2]]),s.ones(1,1))==s.Matrix([s.Rational(1,2)])
    try:representatives(net,queries=((1,tuple(int(i==0) for i in range(sizes[1]))),))
    except ValueError:pass
    else:raise AssertionError("noncycle accepted")
    print("PASS rational homology representatives: shell cycle and filled boundary; annulus dual pairing; exact boundary preimage; order invariance; torsion distinction; noncycle rejection")
if __name__=="__main__":main()
