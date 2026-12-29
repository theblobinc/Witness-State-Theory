#!/usr/bin/env python3
"""Tensor-gradient controls and typed dependency reconstruction for the universal Hodge target."""
import argparse,json
from pathlib import Path
import sympy as s
from kalmar_exclusion_pathfinder import reconstruct,digest

def gradient(f,v):return s.Matrix([s.diff(f,t) for t in v])

def jacobi(P,v):
    return all(s.expand(sum(P[i,l]*s.diff(P[j,k],v[l])+P[j,l]*s.diff(P[k,i],v[l])+P[k,l]*s.diff(P[i,j],v[l]) for l in range(len(v))))==0
               for i in range(len(v)) for j in range(i+1,len(v)) for k in range(j+1,len(v)))

def controls(table):
    x,y,w=s.symbols("x y w");v=(x,y,w)
    G=sum(table[i][j]*x**i*y**j for i in range(5) for j in range(5))
    H=w**2-G
    a,b,c=gradient(H,v)
    P=s.Matrix([[0,c,-b],[-c,0,a],[b,-a,0]])
    assert P.T==-P and jacobi(P,v)
    assert all(s.expand(i)==0 for i in P*gradient(H,v))
    assert s.expand(P[:2,:2].det()-4*w*w)==0
    U=P*gradient(x,v); V=P*gradient(y,v)
    # Negative control: polynomial Poisson tensor from commuting fields.
    X,Y,Z=s.symbols("X Y Z");z=(X,Y,Z)
    D=s.Matrix([1,Y,0]);E=s.Matrix([0,0,1]);N=D*E.T-E*D.T
    assert N.T==-N and jacobi(N,z)
    assert N*gradient(Z,z)==D and N*gradient(X,z)==-E
    assert N.extract([0,2],[0,2]).det()==1
    return {"positive":{"G":str(G),"H":str(H),"poisson_tensor":[[str(z) for z in row] for row in P.tolist()],
                        "casimir":"H","rank_two_patch":"w != 0","minor":"4*w**2",
                        "hamiltonian_fields":[[str(z) for z in u] for u in [U,V]],
                        "algebraic_fiber":"H=0; global K3 model from earlier smooth branch certificate"},
            "negative":{"tensor":[[str(z) for z in row] for row in N.tolist()],
                        "rank":2,"jacobi":True,"hamiltonian_fields":[list(map(str,D)),list(map(str,E))],
                        "leaf":"Y=exp(X), Z free","zariski_closure_dimension":3,
                        "scope":"Poisson tensor times polynomial gradients need not give algebraic leaves"}}

def dependencies():
    # Only reviewed classical algebraic implications are seeded; never a numerical or analogy claim.
    nodes={
      "fiber_component":"Independent rational first integrals at a smooth point give an algebraic fiber component of expected dimension.",
      "local_cycle_equations":"Every irreducible algebraic subvariety in smooth X admits such local rational equations generically.",
      "rational_separation":"Detection of every rational functional nonzero on target is equivalent to membership in a rational span.",
      "product_pairing":"Given a detected algebraic k-cycle, its product with P1 gives the degree 2k+2 pairing.",
      "projective_support":"Finite unions and Segre product give closed support of dimension <=k+1.",
      "resolution_lifting":"Classical Deligne weight-image lifting and Lefschetz (1,1) final support step.",
      "ordinary_slicing":"Classical support-lowering slicing and topology; Lean comparison not certified.",
      "middle_reduction":"Middle-dimensional HC on all even-dimensional smooth projective varieties implies rational HC.",
      "target_detector":"OPEN: for every target rational Hodge class and detecting functional, find rational first-integral fiber component with nonzero pairing.",
      "gradient_cycle_realization":"Every rational Hodge class is in the span of gradient fiber components.",
      "oma_H1_classical":"Classical universal OMA product witness.",
      "fixed_middle_HC":"Middle-dimensional rational HC on all smooth projective varieties.",
      "millennium_HC":"Full rational Millennium Hodge conjecture.",
      "oma_kernel_comparison":"OPEN: kernel-checked chain and geometric comparison to exact upstream definitions.",
      "oma_H1_kernel":"Kernel proof of actual OMA H1."}
    seeds=["fiber_component","local_cycle_equations","rational_separation","product_pairing","projective_support","resolution_lifting","ordinary_slicing","middle_reduction"]
    edges=[]
    def add(t,h):
        e={"premises":t,"conclusion":h,"cost":1};e["id"]=digest(e);edges.append(e)
    for v in seeds:add([],v)
    add(["target_detector","fiber_component","rational_separation"],"gradient_cycle_realization")
    add(["target_detector","fiber_component","product_pairing","projective_support"],"oma_H1_classical")
    add(["oma_H1_classical","ordinary_slicing","resolution_lifting","rational_separation"],"fixed_middle_HC")
    add(["gradient_cycle_realization"],"fixed_middle_HC")
    add(["fixed_middle_HC","middle_reduction"],"millennium_HC")
    add(["oma_H1_classical","oma_kernel_comparison"],"oma_H1_kernel")
    actual=reconstruct(edges)
    assert "millennium_HC" not in actual and "oma_H1_kernel" not in actual
    hypothetical=edges+[{"premises":[],"conclusion":"target_detector","cost":1,"id":"HYPOTHETICAL_NOT_EVIDENCE"}]
    conditional=reconstruct(hypothetical)
    assert "millennium_HC" in conditional and "oma_H1_kernel" not in conditional
    return {"nodes":[{"id":k,"statement":v,"status":"CLASSICAL_LEMMA" if k in seeds else "OPEN"} for k,v in nodes.items()],
            "hyperedges":edges,"actual_paths":actual,"hypothetical_paths_if_detector_proved":conditional,
            "universal_detector_open":True,"kernel_comparison_open":True,
            "scope":"classical implication map, not a kernel proof; hypothetical seed never imported as evidence"}

def run(path):
    data=json.loads(path.read_text());row=next(r for r in data["rows"] if r["degree_index"]==114)
    return {"schema":"wst-hodge-universal-gradient-bridge/v1","controls":controls(row["slices"][1]["table"]),
            "universal_dependencies":dependencies()}

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("--input",type=Path,required=True);p.add_argument("--json-out",type=Path,required=True);a=p.parse_args()
    a.json_out.write_text(json.dumps(run(a.input),indent=2)+"\n")
