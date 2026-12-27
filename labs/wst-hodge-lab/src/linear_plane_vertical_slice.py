"""Exact intersection-theoretic linear-plane orbit certificate.

No period or residue matrix is an input. Classical clean excess intersection
and compatibility of the topological cycle class with intersection supply
the geometric interpretation; Python checks the ensuing finite identities.
"""
from itertools import product
from pathlib import Path
from collections import Counter
import json
import numpy as np

ROOT=np.array([(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)],dtype=np.int64)
G=np.array(list(product(range(6),repeat=3)),dtype=np.int64)

def matchings(items):
    if not items:
        yield ()
        return
    a=items[0]
    for b in items[1:]:
        for tail in matchings(tuple(x for x in items if x not in (a,b))):
            yield ((a,b),)+tail

def gram():
    # k equal phases => intersection P^(k-1), including empty k=0.
    k=(G[:,None,:]==G[None,:,:]).sum(axis=2)
    return np.array([0,1,-4,21],dtype=np.int64)[k]

def frequencies(pairing):
    for f in product(range(1,6),repeat=3):
        a=[0]*6
        for (i,j),v in zip(pairing,f):
            a[i]=v;a[j]=6-v
        yield tuple(a),f

def run():
    B=gram()
    # All 216 characters; compute both integral quadratic coordinates.
    chi=ROOT[(G@G.T)%6]
    eig=np.array([36 if not any(f) or all(f) else 0 for f in G],dtype=np.int64)
    if not np.array_equal(B@chi[:,:,0],chi[:,:,0]*eig) or not np.array_equal(B@chi[:,:,1],chi[:,:,1]*eig):
        raise ValueError("Fourier eigen-equations")
    # Primitive projection multiplies the Gram by 6 then subtracts J.
    # This clears the hyperplane-square denominator exactly.
    prim=6*B-1
    peig=np.array([216 if all(f) else 0 for f in G],dtype=np.int64)
    if not np.array_equal(prim@chi[:,:,0],chi[:,:,0]*peig) or not np.array_equal(prim@chi[:,:,1],chi[:,:,1]*peig):
        raise ValueError("primitive eigen-equations")
    # The coordinate coefficient vectors of z^<f,t> are integral cycles.
    # For an inverse pair choose one f. Their Gram is positive definite.
    blocks={}
    for f in product(range(1,6),repeat=3):
        neg=tuple((-x)%6 for x in f)
        if f>neg:continue
        V=ROOT[(G@np.array(f))%6].T
        if f==neg:V=V[:1]
        if np.any(V.sum(axis=1)):raise ValueError("primitive degree")
        J=V@B@V.T
        expected=[[7776]] if len(V)==1 else [[5184,-2592],[-2592,5184]]
        if J.tolist()!=expected:raise ValueError("integer Gram block")
        blocks[f]=expected
    # Check all cross-block pairings within the orbit independently.
    basis=np.concatenate([ROOT[(G@np.array(f))%6].T[:len(J)] for f,J in blocks.items()])
    direct=basis@B@basis.T;expected=np.zeros_like(direct);i=0
    for J in blocks.values():
        k=len(J);expected[i:i+k,i:i+k]=J;i+=k
    if not np.array_equal(direct,expected) or i!=125:raise ValueError("orbit rank")
    # Full diagonal character labels: each pairing has the same orbit
    # intersection form. Across different inverse-pairs orthogonality
    # follows from invariance of the actual pairing under the torus.
    pairs=list(matchings(tuple(range(6))))
    support={};chosen={};counts=[]
    for i,P in enumerate(pairs):
        new=0
        for a,f in frequencies(P):
            if sum(a)!=18:raise ValueError("Hodge type")
            if a not in support:new+=1
            support.setdefault(a,[]).append(i)
            neg=tuple((-x)%6 for x in a)
            if a<=neg:
                chosen.setdefault(a,{"matching":i,"frequency":list(f),
                    "rank":1 if a==neg else 2,
                    "gram":blocks[min(f,tuple((-x)%6 for x in f))]})
        counts.append(new)
    if len(support)!=1001 or sum(x["rank"] for x in chosen.values())!=1001:
        raise ValueError("linear Hodge rank")
    return {"schema":"wst-hodge-linear-plane-vertical-slice/v1",
        "phase_group_order":216,"matching_count":len(pairs),"plane_count":216*len(pairs),
        "intersection_by_equal_phases":[0,1,-4,21],
        "full_orbit_gram_rank":126,"primitive_orbit_gram_rank":125,
        "fourier_eigenvalue_histogram":dict(Counter(map(int,eig))),
        "primitive_scaled_eigenvalue_histogram":dict(Counter(map(int,peig))),
        "integral_block_count":len(blocks),"cross_block_matrix_entries_checked":int(direct.size),
        "primitive_all_pairings_rank_lower_bound":1001,"distinct_inverse_blocks":len(chosen),
        "new_characters_by_matching":counts,"matchings":pairs,
        "selected_blocks":[{"character":list(a),**v} for a,v in sorted(chosen.items())],
        "scope":"Classical geometric linear-plane lower bound from excess intersection and cup-product compatibility; arithmetic exact; no residue map or general Hodge theorem."}

if __name__=="__main__":
    import sys
    r=run();Path(sys.argv[1]).write_text(json.dumps(r,sort_keys=True,separators=(",",":"))+"\n")
    print({k:v for k,v in r.items() if k not in ("matchings","selected_blocks")})
