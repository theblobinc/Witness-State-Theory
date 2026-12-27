"""Compare signed plane/Pham evaluations via local topological intersections.

Degtyarev–Shimada Theorem 2.2 and Lemma 3.3 supply the classical
geometric formula. No sign or phase is fitted to the period matrix.
"""
from collections import Counter
from itertools import product
from pathlib import Path
import hashlib,json
import numpy as np
from plane_cross_matching import BASE,MATCHINGS,PHASES,consistent_components

# independent label enumeration, coordinate 5 fixed
LABELS=np.array(list(product(range(6),repeat=5)),dtype=np.int64)
P6=np.array([1296,216,36,6,1],dtype=np.int64)
FULL=np.column_stack((LABELS,np.zeros(len(LABELS),dtype=np.int64)))
AFFINE=np.array(list(product(range(5),repeat=5)),dtype=np.int64)
AFFINE_INDEX=AFFINE@P6

def side(e):
    e=np.asarray(e)%12
    return (e==1).astype(np.int64)-(e==11).astype(np.int64)

def geometric_row(m,phase,labels=FULL):
    """Equations x_i=mu^(2t+1) x_j, class S_minus in chart x_5=1.

    Orient pairs as x_k=beta*x_j; the first pair starts with 5.
    The permutation sign is in the ordered affine coordinates 0..4.
    """
    fixed=None
    others=[]
    for (i,j),t in zip(m,phase):
        e=2*t+1
        if j==5: fixed=(j,i,e)
        elif i==5: fixed=(i,j,-e)
        else: others.append((i,j,-e))
    if fixed is None: raise ValueError("no chart pair")
    order=[fixed[1]]+[x for i,j,_ in others for x in (i,j)]
    if sorted(order)!=list(range(5)): raise ValueError("invalid matching")
    sign=(-1)**sum(order[i]>order[j] for i in range(5) for j in range(i+1,5))
    out=np.full(len(labels),sign,dtype=np.int64)
    for i,j,e in [fixed]+others:
        out*=side(e+2*(labels[:,i]-labels[:,j]))
    return out

def descriptor(p,s):
    """Convert residue pullback descriptor into actual plane equations.

    This formula follows from x_i=mu*zeta^(s_j-s_i)*x_j after
    inverse permutation. Reverse an edge by inverting its odd root.
    """
    flat=np.argsort(p)
    s=np.r_[np.asarray(s,dtype=np.int64),0]
    pairs=[]
    for i,j in zip(flat[::2],flat[1::2]):
        t=int((s[j]-s[i])%6)
        if i>j: i,j,t=j,i,(-t-1)%6
        pairs.append(((int(i),int(j)),t))
    pairs.sort()
    return tuple(m for m,t in pairs),tuple(t for m,t in pairs)

def residue_descriptor(m,phase):
    p=np.argsort(sum(m,()))
    s=np.zeros(6,dtype=np.int64)
    for (i,j),t in zip(m,phase):s[i]=-t
    return p,(s[:5]-s[5])%6

def all_planes():
    from fourfold_cold_replay import seed,transform
    residues=seed("linear")
    h=hashlib.sha256()
    histogram=Counter()
    for m in MATCHINGS:
        for phase in PHASES:
            row=geometric_row(m,phase)
            p,s=residue_descriptor(m,phase)
            if descriptor(p,s)!=(m,phase):raise ValueError("descriptor roundtrip")
            other=transform(residues,LABELS,p,s)
            if not np.array_equal(row,other):raise ValueError((m,phase))
            vals,counts=np.unique(row,return_counts=True)
            if dict(zip(vals,counts))!={-1:144,0:7488,1:144}:
                raise ValueError("support distribution")
            histogram.update({int(k):int(v) for k,v in zip(vals,counts)})
            h.update(row.astype("i1").tobytes())
    return {"planes":len(MATCHINGS)*len(PHASES),"entries":len(MATCHINGS)*len(PHASES)*len(LABELS),
            "value_counts":dict(histogram),"row_sha256_int8":h.hexdigest()}

def get(w,name):return json.loads((w/(name+".json")).read_bytes())

def bind_minors(w,manifest):
    """Compare the linear-cycle subset against source-bound signed minors."""
    from fourfold_cold_replay import shift
    from explicit_spanning_replay import reconstruct
    from pham_integral_basis import sha
    basis=get(w,"translate-basis-certificate")
    ambient=get(w,"pham-integral-basis")
    _,raw,_=reconstruct(w)
    free=ambient["free_indices"]
    full=np.column_stack((raw[:,free],raw[:,-1]))
    if list(full.shape)!=ambient["full_matrix_shape"] or sha(full)!=ambient["full_matrix_sha256"]:
        raise ValueError("signed source matrix hash")
    # Match actual row ordering of the independent reconstruction.
    desc=[(g["family"],g["permutation"],t) for g in basis["groups"] for t in g["translate_indices"]]
    desc.append(("h2",None,None))
    for name in ("orbit-enlargement","orbit-closure-3","new-family-search","contact-conic-search"):
        r=get(w,name)
        desc.extend((d["family"],d["permutation"],d["translate_index"])
                    for d in r.get("added_cycles",r.get("additional_rows",[])))
    plane=descriptor(desc[0][1],shift(desc[0][2]))
    actual={}
    for i,(kind,p,t) in enumerate(desc):
        if kind!="linear":continue
        m,phase=descriptor(p,shift(t))
        k=consistent_components(m,phase,*plane)
        pp=(1-(-5)**k)//6
        row=np.r_[geometric_row(m,phase)[AFFINE_INDEX],pp]
        if not np.array_equal(row,raw[i]):raise ValueError(("raw signed plane",i))
        actual[i]=row[np.r_[free,3125]]
    results={}
    for p in (2,3):
        sel=ambient["rank_replay"][f"explicit_mod{p}"]
        ix,jx=sel["rows"],sel["columns"]
        minor=full[np.ix_(ix,jx)]
        meta=manifest[str(p)]
        if sha(full)!=meta["source_matrix_sha256"] or sha(minor)!=meta["exact_minor_sha256"]:
            raise ValueError("exact signed minor hash")
        selected=[(i,k) for k,i in enumerate(ix) if i in actual]
        for i,k in selected:
            if not np.array_equal(actual[i][jx],minor[k]):raise ValueError(("minor plane",p,i))
        results[str(p)]={"selected_plane_rows":len(selected),"signed_entries":len(selected)*len(jx),
                         "exact_minor_sha256":sha(minor),
                         "includes_reference_plane_column":2605 in jx,
                         "selected_row_positions":[k for i,k in selected]}
    return {"source_matrix_sha256":sha(full),"source_matrix_shape":list(full.shape),
            "linear_rows_in_source":len(actual),"raw_linear_entries":len(actual)*3126,
            "primitive_plus_plane_entries":len(actual)*2606,"minor_comparisons":results}

def run(w,manifest_path):
    return {"schema":"wst-hodge-signed-plane-pham-comparison/v1",
            "full_orbit":all_planes(),
            "signed_input_binding":bind_minors(w,json.loads(manifest_path.read_bytes())),
            "scope":"Classical Degtyarev-Shimada oriented local intersection theorem; exact independent signed replay. Nonlinear cycles and Lean geometry remain open."}

if __name__=="__main__":
    import sys
    r=run(Path(sys.argv[1]),Path(sys.argv[2]))
    Path(sys.argv[3]).write_text(json.dumps(r,indent=2,sort_keys=True)+"\n")
    print({k:v for k,v in r["signed_input_binding"].items() if k!="minor_comparisons"})
    print(r["full_orbit"])
    print({p:{k:v for k,v in v.items() if k!="selected_row_positions"} for p,v in r["signed_input_binding"]["minor_comparisons"].items()})
