"""Replay recorded integral unit-row steps rather than search for pivots."""
from pathlib import Path
from itertools import product
import json
import numpy as np
from pham_integral_basis import diagonal_relations,sha

def replay(raw,steps):
    a=raw.copy();m,n=a.shape;prev=-1;adds=swaps=neg=0
    for k,step in enumerate(steps):
        if len(step)!=3:raise ValueError("step shape")
        i,j,s=step
        if not (k<=i<m and prev<j<n and s in (-1,1) and int(a[i,j])==s):
            raise ValueError("invalid unit pivot")
        if i!=k:a[[k,i]]=a[[i,k]];swaps+=1
        if s==-1:a[k]=-a[k];neg+=1
        coeff=a[:,j].copy();coeff[k]=0
        idx=np.flatnonzero(coeff)
        b=int(np.max(np.abs(a)))
        if b+b*b>=2**63:raise OverflowError("integer row replay")
        a[idx]-=coeff[idx,None]*a[k]
        adds+=len(idx);prev=j
    piv=[v[1] for v in steps]
    if np.any(a[len(steps):]) or not np.array_equal(a[:len(piv),piv],np.eye(len(piv),dtype=np.int64)):
        raise ValueError("terminal unit block")
    return a[:len(piv)],{"swaps":swaps,"negations":neg,"row_additions":adds}

def signature_check():
    # Primitive Griffiths/Jacobian character count, independently enumerate
    # exponent tuples e in 0..4; a=e+1. Degree 6q with q=0..4.
    h=[sum(sum(e)==6*q for e in product(range(5),repeat=6)) for q in range(5)]
    # Include the ambient h^2 (positive). HR sign for middle cohomology
    # on primitive H^{p,q} is (-1)^{p-q over 2} for n=4.
    positive=h[0]+h[2]+h[4]+1
    negative=h[1]+h[3]
    return {"primitive_hodge_numbers":h,"full_betti_rank":positive+negative,
            "positive":positive,"negative":negative,"determinant_sign":(-1)**negative}

def run(w):
    known=json.loads((Path(w)/"pham-integral-basis.json").read_bytes())
    raw=diagonal_relations()
    if sha(raw)!=known["relation_sha256"]:raise ValueError("relation binding")
    r,ops=replay(raw,known["pivot_steps"])
    if sha(r)!=known["reduced_relation_sha256"]:raise ValueError("terminal hash")
    expr=-r[:,known["free_indices"]]
    if sha(expr)!=known["expression_sha256"]:raise ValueError("expression binding")
    return {"schema":"wst-hodge-integer-row-interpreter/v1",
            "relation_sha256":sha(raw),"terminal_sha256":sha(r),
            "expression_sha256":sha(expr),"unit_pivots":len(r),**ops,
            "signature":signature_check(),
            "scope":"Exact replay of recorded integral operations; Hodge-Riemann and Pham identification classical."}
if __name__=="__main__":
    import sys
    r=run(sys.argv[1])
    Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,indent=2)+"\n")
    print(r)
