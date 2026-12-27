from fractions import Fraction as F
from math import lcm
import sympy as s
from wsqit.weighted_twisted_homology import twisted,polynomial_map
from wsqit.weighted_homology_representatives import representatives,_matrices
from wsqit.weighted_cellular_homology import polygonal,polyhedral
from wsqit.weighted_assembly import Assembly
from wsqit.weighted_network import WeightedNetwork,Link
from wsqit.weighted_seam import WeightedSeam
from wsqit.multivariate_wire import _uq
from wsqit.wst_scalar import unpack
from verification.verify_weighted_cellular_homology import tetra,poly,I

def mat(M):return tuple(tuple(v for v in row) for row in M.tolist())
def beta(r):return tuple(unpack(g["betti"],"Z") for g in r["twisted"]["groups"])
def rejects(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid coefficient system")
def main():
    fs={k:poly(4) for k in "ABCD"}
    links=tuple(Link(k,a,b,WeightedSeam(fs[a],fs[b],(3,4),(2,1),I))
        for k,a,b in (("ab","A","B"),("bc","B","C"),("cd","C","D"),("da","D","A")))
    net=WeightedNetwork(tuple(fs.items()),links)
    ordinary=representatives(net)
    keys=[tuple(e[0]) for e in ordinary["integral_homology"]["basis"][1]]
    vals=[F(str(_uq(v))) for v in ordinary["groups"][1]["dual_cocycles"][0]]
    den=lcm(*(v.denominator for v in vals));weights=[int(v*den) for v in vals]
    assert any(weights)
    identity=tuple((k,((1,),)) for k in keys)
    r=twisted(net,identity)
    assert beta(r)==(1,1,0)
    maps=tuple((k,((F(2)**w,),)) for k,w in zip(keys,weights))
    r=twisted(net,maps)
    assert r["status"]=="flat" and beta(r)==(0,0,0)
    assert twisted(WeightedNetwork(tuple(reversed(tuple(fs.items()))),links[::-1]),maps[::-1])==r
    maps2=tuple((k,((F(2)**w,0),(0,1))) for k,w in zip(keys,weights))
    assert beta(twisted(net,maps2,2))==(1,1,0)
    # Actual polynomial difference and augmented affine maps as fibers.
    P=s.Matrix(polynomial_map(((1,0),(0,1)),(0,0),scale=2))
    assert P==2*s.eye(3)
    assert beta(twisted(net,tuple((k,mat(P**w)) for k,w in zip(keys,weights)),3))==(0,0,0)
    A=s.Matrix(polynomial_map(((1,0),(0,1)),(0,0),offset=1,augmented=True))
    assert A.shape==(4,4) and A[0,3]==1
    assert beta(twisted(net,tuple((k,mat(A**w)) for k,w in zip(keys,weights)),4))==(3,3,0)
    rejects(lambda:polynomial_map(((1,0),(0,1)),(0,0),scale=0))
    rejects(lambda:polynomial_map(((1,0),(0,1)),(0,0),offset=1))
    # Change local bases independently. Exact noncommuting edge maps are
    # flat and preserve ordinary rank-two homology.
    sizes,D=_matrices(ordinary["integral_homology"])
    gauge=[s.Matrix([[1,i+1],[0,1]]) if i%2 else s.Matrix([[1,0],[i+1,1]]) for i in range(sizes[0])]
    gs=[]
    for j,k in enumerate(keys):
        u=next(i for i in range(sizes[0]) if D[1][i,j]==-1)
        v=next(i for i in range(sizes[0]) if D[1][i,j]==1)
        gs.append((k,mat(gauge[v]*gauge[u].inv())))
    assert beta(twisted(net,tuple(gs),2))==(2,2,0)
    bad=list(identity);bad[0]=(keys[0],((2,),))
    r=twisted(net,tuple(bad))
    assert r["status"]=="nonflat" and r["twisted"] is None
    assert any(not f["flat"] for f in r["face_holonomies"])
    rejects(lambda:twisted(net,identity[:-1]))
    rejects(lambda:twisted(net,((keys[0],((0,),)),)+identity[1:]))
    cell=Assembly((tetra("T"),),())
    sh=polyhedral(cell,filled=False)
    assert beta(twisted(cell,tuple((tuple(e[0]),((1,),)) for e in sh["basis"][1])))==(1,0,1)
    print("PASS twisted homology: flatness and curvature rejection; annulus monodromy; polynomial and affine fibers; gauge changes; shell; singular map rejection")
if __name__=="__main__":main()
