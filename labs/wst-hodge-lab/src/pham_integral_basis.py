"""Integral presentation reduction for the sextic primitive Pham lattice.

Based on Looijenga, Cor. 2.2: after the five coordinate norm relations,
impose the diagonal norm. Only integral elementary row operations are
used. This is a presentation certificate, not a formal topological proof.
"""
from itertools import product
from pathlib import Path
import hashlib,json
import numpy as np

def sha(a):
    return hashlib.sha256(np.asarray(a,dtype='<i8').tobytes()).hexdigest()

def diagonal_relations(m=6,k=5):
    d=m-1; n=d**k
    powers=d**np.arange(k-1,-1,-1,dtype=np.int64)
    out=np.zeros((d**(k-1),n),dtype=np.int64)
    # N = sum (u_1...u_k)^t. Since u_i^m=1, N is fixed by
    # multiplication by the diagonal, so translates in the first k-1
    # coordinates generate every translate, integrally.
    for row,a in enumerate(product(range(d),repeat=k-1)):
        for t in range(m):
            b=tuple((x+t)%m for x in (*a,0))
            opts=[range(d) if x==d else (x,) for x in b]
            inds=np.array(list(product(*opts)),dtype=np.int64)@powers
            out[row,inds]+=(-1)**b.count(d)
    return out

def unit_reduce(raw):
    r=raw.copy(); piv=[]; steps=[]; at=0
    max_entry=int(np.max(np.abs(r)))
    for j in range(r.shape[1]):
        cand=np.flatnonzero(np.abs(r[at:,j])==1)
        if len(cand)==0:continue
        i=at+int(cand[0]);sign=int(r[i,j])
        r[[at,i]]=r[[i,at]];r[at]*=sign
        idx=np.flatnonzero(r[:,j]);idx=idx[idx!=at]
        # Conservative int64 proof bound for the row update.
        b=int(np.max(np.abs(r))) if len(idx) else 0
        if b+b*b>=2**63:raise OverflowError("unit row operation")
        r[idx]-=r[idx,j,None]*r[at]
        piv.append(j);steps.append([i,j,sign]);at+=1
        max_entry=max(max_entry,int(np.max(np.abs(r))))
        if at==len(r):break
    if np.any(r[at:]):raise ValueError("non-unit residual; no integral basis certified")
    if not np.array_equal(r[:at,piv],np.eye(at,dtype=np.int64)):
        raise ValueError("pivot block not identity")
    return r[:at],piv,steps,max_entry

def primitive_basis(m=6,k=5):
    raw=diagonal_relations(m,k)
    r,piv,steps,bound=unit_reduce(raw)
    free=sorted(set(range(raw.shape[1]))-set(piv))
    # Certificate explicitly expresses each omitted generator as integer
    # combination of retained generators. Verify raw equations vanish under
    # this map, independently of the elimination update order.
    expression=-r[:,free]
    if int(np.max(np.abs(raw)))*max(1,int(np.max(np.abs(expression))))*len(piv)>=2**63:
        raise OverflowError("relation residual")
    if np.any(raw[:,free]+raw[:,piv]@expression):
        raise ValueError("original relation not eliminated")
    expected=((m-1)**(k+1)+(m-1)*(-1)**(k+1))//m
    if len(free)!=expected:raise ValueError("primitive rank")
    return free,piv,expression,{"schema":"wst-hodge-pham-integral-basis/v1",
       "degree":m,"affine_variables":k,"relation_shape":list(raw.shape),
       "relation_sha256":sha(raw),"reduced_relation_sha256":sha(r),
       "expression_sha256":sha(expression),"relation_rank":len(piv),
       "primitive_rank":len(free),"max_intermediate_entry":bound,
       "max_expression_entry":int(np.max(np.abs(expression))),
       "expression_nonzero_count":int(np.count_nonzero(expression)),
       "pivot_steps":steps,"pivot_indices":piv,"free_indices":free,
       "original_relation_replay":True,
       "scope":"Integral quotient presentation via Looijenga Corollary 2.2; not a Lean proof of the topological comparison."}

def restrict(matrix,free,piv,expression):
    """Check all evaluations respect integral generator relations, then
    retain a true primitive basis and the independent full plane column."""
    x=np.asarray(matrix,dtype=np.int64)
    if x.ndim!=2 or x.shape[1]!=len(free)+len(piv)+1:
        raise ValueError("full evaluation dimensions")
    kept=x[:,free]
    if int(np.max(np.abs(x)))*max(1,int(np.max(np.abs(expression))))*len(free)>=2**63:
        raise OverflowError("period reconstruction")
    omitted=kept@expression.T
    if not np.array_equal(omitted,x[:,piv]):raise ValueError("Pham relation violation")
    return np.column_stack((kept,x[:,-1]))

def main(w):
    from explicit_spanning_replay import run as span
    import tempfile,subprocess
    from fourfold_cold_replay import elimination
    free,piv,expression,result=primitive_basis()
    def observe(base,full):
        reduced=restrict(full,free,piv,expression)
        with tempfile.TemporaryDirectory(prefix="wst-pham-basis-") as d:
            exe=Path(d)/"rank"
            subprocess.run(["g++","-O3","-std=c++17",str(Path(__file__).with_name("fourfold_rank_replay.cpp")),"-o",str(exe)],check=True)
            ranks={}
            for name,m,p in (("precone_mod2",reduced[:len(base)],2),
                             ("precone_mod3",reduced[:len(base)],3),
                             ("explicit_mod2",reduced,2),("explicit_mod3",reduced,3)):
                z=elimination(exe,m,p)
                ranks[name]={"rank":z["rank"],"ordered_minor_det":z["ordered_minor_det"],
                             "rows":z["rows"],"columns":z["columns"]}
            if [z["rank"] for z in ranks.values()]!=[1752,1707,1752,1752]:
                raise ValueError("basis rank mismatch")
        result.update({"full_homology_basis_rank":len(free)+1,
                       "full_matrix_shape":list(reduced.shape),"full_matrix_sha256":sha(reduced),
                       "omitted_evaluations_reconstructed":len(full)*len(piv),
                       "rank_replay":ranks})
    original=span(w,matrix_observer=observe)
    known=json.loads((w/"explicit-spanning-replay.json").read_bytes())
    if original!=known:raise ValueError("original certificate changed")
    result["original_full_matrix_sha256"]=original["full_sha256"]
    return result

if __name__=="__main__":
    import sys
    out=main(Path(sys.argv[1]))
    Path(sys.argv[2]).write_text(json.dumps(out,separators=(",",":"),sort_keys=True)+"\n")
    print({k:v for k,v in out.items() if k not in ("pivot_steps","pivot_indices","free_indices","rank_replay")})
    print({k:(r["rank"],r["ordered_minor_det"]) for k,r in out["rank_replay"].items()})
