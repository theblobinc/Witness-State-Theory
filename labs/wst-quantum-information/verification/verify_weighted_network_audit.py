from fractions import Fraction as F
from dataclasses import replace
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_seam import WeightedSeam
from wsqit.weighted_network import Link,WeightedNetwork
from wsqit.weighted_network_audit import audit,compare_paths,rooted_cycles

def poly(es,point):
    return WeightedFunctionalPolygon(tuple(FunctionalVertex("channel",F(1),MultivariateWitness(e,point)) for e in es),"dihedral")

def mat(rows):
    return tuple(tuple(F(i) for i in r) for r in rows)

def link(k,a,b,faces,A,scale=1,offset=0):
    return Link(k,a,b,WeightedSeam(faces[a],faces[b],(1,2),(1,2),mat(A),F(scale),F(offset)))

def main():
    x,y=parameters(2)
    u,v,w=parameters(3)
    faces={"A":poly((x,y,x+y),(0,0)), "B":poly((w,v,u+w),(0,0,0))}
    ab=link("ab","A","B",faces,((1,0,0),(0,1,0)))
    ba=link("ba","B","A",faces,((1,0),(0,1),(0,0)))
    net=WeightedNetwork(tuple(faces.items()),(ab,ba))
    r=audit(net)
    assert len(r["cycles"])==4 and r["has_cycles"]
    assert not r["all_cycle_maps_identity"] and not r["all_cycle_germs_fixed"] and r["all_cycle_collapses_fixed"]
    rows={tuple((t["link"],t["port"]) for t in c["steps"]):c for c in r["cycles"]}
    assert rows[(("ab","A"),("ba","A"))]["identity_map"]
    q=rows[(("ba","A"),("ab","A"))]
    assert not q["identity_map"] and not q["loop_relation"]["functional_match"]
    # An acyclic graph is explicitly distinguished from tested cycles.
    empty=audit(WeightedNetwork(tuple(faces.items()),(ab,)))
    assert not empty["has_cycles"] and empty["cycles"]==[]
    # Parallel directed edges retain their separate semantic hop identities.
    alt=replace(ab,id="alt",seam=replace(ab.seam,scale=F(2)))
    n2=WeightedNetwork(tuple(faces.items()),(ab,alt,ba))
    assert len(rooted_cycles(n2))==8
    p=compare_paths(n2,(("ab","A"),),(("alt","A"),))
    assert not p["same_affine_map"] and not p["relation"]["functional_match"] and p["relation"]["collapse_match"]
    assert compare_paths(n2,(("ab","A"),),(("ab","A"),))["same_affine_map"]
    for kw in ({"max_cycles":1},{"max_expansions":1}):
        try: rooted_cycles(n2,**kw)
        except ValueError: pass
        else: raise AssertionError("budget must not yield partial success")
    try: compare_paths(n2,(("ab","A"),),(("ab","B"),))
    except ValueError: pass
    else: raise AssertionError("distinct endpoints")
    # Reindex both faces with all seam marks carried together.
    fs={k:replace(p,vertices=p.vertices[::-1]) for k,p in faces.items()}
    ls=tuple(replace(l,seam=replace(l.seam,source=fs[l.source],target=fs[l.target],
         source_edge=tuple(len(fs[l.source].vertices)+1-i for i in l.seam.source_edge),
         target_edge=tuple(len(fs[l.target].vertices)+1-i for i in l.seam.target_edge))) for l in (ab,ba))
    assert audit(WeightedNetwork(tuple(fs.items()),ls))==r
    print("PASS weighted rooted cycle audit: rectangular root asymmetry; parallel hops; route comparison; reindexing; bounded refusal")
if __name__=="__main__":
    main()
