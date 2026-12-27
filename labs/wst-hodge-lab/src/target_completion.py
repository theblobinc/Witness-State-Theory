"""Iterated exact 3-saturation of the original basis and completion of geometric targets."""
import hashlib,json
from pathlib import Path
import numpy as np
from geometric_targets import dependencies
from orbit_saturation import Rank,sha

def run(m,g,known,first):
    original=m.copy();n=len(m);coef=np.eye(n,dtype=np.int64);den=1;rounds=[]
    for step in range(1,8):
        rel=dependencies(m)
        if not rel:break
        # Each dependency is supported on its own dependent row and earlier
        # independent rows. Simultaneous replacement is triangular of
        # determinant ±3^(-number of replacements).
        ids=[int(np.flatnonzero(c)[-1]) for c in rel]
        if len(set(ids))!=len(ids):raise ValueError("nontriangular replacement")
        if any(abs(int(c[i]))!=1 or any(c[j] for j in ids if j!=i) for c,i in zip(rel,ids)):
            raise ValueError("dependency pivot")
        new=m.copy();newcoef=3*coef
        bound=3*n*int(np.max(np.abs(coef)))
        if bound>=2**63:raise OverflowError("coefficient")
        for c,i in zip(rel,ids):
            j=np.flatnonzero(c);v=np.sum(m[j]*c[j,None],axis=0)
            if np.any(v%3):raise ValueError("nonintegral lift")
            new[i]=v//3
            newcoef[i]=np.sum(coef[j]*c[j,None],axis=0)
        m=new;coef=newcoef;den*=3
        rounds.append({"round":step,"replacements":len(rel),"denominator":den,"max_abs_coefficient":int(np.max(np.abs(coef)))})
        print("LIFT",rounds[-1],flush=True)
    else:raise ValueError("round cap")
    if sum(r["replacements"] for r in rounds)!=606:raise ValueError("saturation valuation disagrees")
    if len(dependencies(m)):raise ValueError("not 3 saturated")
    rank=Rank(3,m.shape[1])
    for r in known:rank.add(r)
    initial=rank.rank
    if initial!=1227:raise ValueError("known span")
    out=[]
    for rec in first:
        c=np.zeros(n,dtype=np.int64)
        for i,v in rec["numerator_terms"]:c[i]=v
        j=np.flatnonzero(c);v=np.sum(original[j]*c[j,None],axis=0)
        if np.any(v%3) or sha(v//3)!=rec["period_sha256"] or not rank.add(v//3):
            raise ValueError("first target replay")
        out.append(rec)
    first_count=len(out);print("REPLAY",first_count,rank.rank,flush=True)
    for i,(c,r) in enumerate(zip(coef,m)):
        degree=int(c@g[:,-1])
        if degree%den:raise ValueError("degree")
        c=c.copy();r=r.copy()
        if degree%(6*den)==0:
            correction=(n-1,degree//(6*den))
        else:correction=(0,degree//den)
        c[correction[0]]-=den*correction[1]
        r-=correction[1]*original[correction[0]]
        if not rank.add(r):continue
        j=np.flatnonzero(c)
        if len(j)*int(np.max(np.abs(c)))>=2**63:raise OverflowError("period lift")
        v=np.sum(original[j]*c[j,None],axis=0)
        if not np.array_equal(v,den*r) or int(c@g[:,-1]):raise ValueError("primitive target")
        bound=len(j)**2*int(np.max(np.abs(c)))**2*int(np.max(np.abs(g)))
        if bound>=2**63:
            a=c[j].astype(object);sq=int(a@g[np.ix_(j,j)].astype(object)@a)
        else:sq=int(c[j]@g[np.ix_(j,j)]@c[j])
        if sq<=0 or sq%den**2:raise ValueError("norm")
        # Reduce common 3-adic factors to give the smallest denominator.
        divisor=den
        while divisor>1 and not np.any(c%3):c//=3;divisor//=3
        out.append({"primitive_square":sq//den**2,"term_count":len(j),"numerator_terms":[[int(j0),int(c[j0])] for j0 in np.flatnonzero(c)],"divisor":divisor,"period_sha256":sha(r)})
        if rank.rank==n:break
    if rank.rank!=n or len(out)!=n-initial:raise ValueError("target completion")
    result={"schema":"wst-hodge-complete-geometric-targets/v1","original_matrix_sha256":sha(original),"gram_sha256":sha(g),"closed_family_matrix_sha256":sha(known),"lift_rounds":rounds,
            "lifted_basis_sha256":sha(m),"initial_target_count":first_count,"complete_target_count":len(out),"rank_with_targets":rank.rank,"known_family_rank":initial,
            "divisor_counts":{str(d):sum(x["divisor"]==d for x in out) for d in sorted({x["divisor"] for x in out})},
            "target_list_sha256":hashlib.sha256(json.dumps(out,separators=(",",":"),sort_keys=True).encode()).hexdigest(),
            "scope":"complete basis of mod-3 target quotient for five orbit families, assuming ambient integral comparison; no proof of integral algebraicity"}
    return result,out

if __name__=="__main__":
    import sys
    m,g,k=[np.load(x,allow_pickle=False) for x in sys.argv[1:4]]
    first=json.loads(Path(sys.argv[4]).read_bytes())
    r,s=run(m,g,k,first)
    Path(sys.argv[5]).write_text(json.dumps(r,indent=2,sort_keys=True)+"\n")
    Path(sys.argv[6]).write_text(json.dumps(s,separators=(",",":"),sort_keys=True)+"\n")
    print(r,flush=True)
