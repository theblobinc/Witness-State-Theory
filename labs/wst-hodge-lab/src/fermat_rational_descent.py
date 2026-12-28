"""Exact rational Fermat fourfold character certificates and Delsarte invariants.

Shioda 1979, Theorems I, II and corollary are classical inputs.
No integral saturation or Lean geometric qualification is inferred.
"""
from collections import Counter, deque
from itertools import combinations, combinations_with_replacement, product
from math import factorial, gcd, prod
from delsarte_cover import certificate, chain

def units(m):
    return tuple(k for k in range(1,m) if gcd(k,m)==1)

def balanced(a,m,U):
    return all(0<x<m for x in a) and all(
        sum(k*x%m for x in a)==len(a)*m//2 for k in U)

def classification(a,m,U):
    for i,j in combinations(range(6),2):
        if a[i]+a[j]==m:
            b=tuple(a[k] for k in range(6) if k not in (i,j))
            assert balanced(b,m,U)
            return ("cone",(i,j),b,(a[i],a[j]))
    for I in combinations(range(6),3):
        if 0 not in I:continue
        J=tuple(i for i in range(6) if i not in I)
        b=tuple(a[i] for i in I); c=tuple(a[i] for i in J)
        s=(-sum(b))%m;t=(-sum(c))%m
        if s and t and balanced(b+(s,),m,U) and balanced(c+(t,),m,U):
            assert (s+t)%m==0
            return ("product",I,b+(s,),c+(t,))
    # Shioda II(c2), r=s=2: two curves, with a (1,1) tensor
    # on their product surface. Individual curve factors need not be Hodge.
    for I in combinations(range(6),3):
        if 0 not in I:continue
        J=tuple(i for i in range(6) if i not in I)
        b=tuple(a[i] for i in I);c=tuple(a[i] for i in J)
        if sum(b)%m==0:
            assert sum(c)%m==0
            return ("curve_product",I,b,c)
    return ("unresolved",)

def multiplicity(a):
    return factorial(6)//prod(factorial(v) for v in Counter(a).values())

def full(m):
    U=units(m);counts=Counter();types=[]
    # Nondecreasing first 5 entries; last is forced by the ordinary Hodge sum.
    for a in combinations_with_replacement(range(1,m),5):
        b=3*m-sum(a)
        if not a[-1]<=b<m:continue
        a=a+(b,)
        if not balanced(a,m,U):continue
        rec=classification(a,m,U);n=multiplicity(a)
        counts[rec[0]]+=n
        types.append({"character":a,"multiplicity":n,"witness":rec})
    return {"degree":m,"counts":dict(counts),"total":sum(counts.values()),
            "types":types}

def invariant_characters(c):
    m=c["fermat_degree"];Q=c["projective_torus_matrix"]
    n=len(Q);zero=(0,)*n
    seen={zero};q=deque([zero])
    while q:
        a=q.popleft()
        for g in Q: # generators of Q^T Z^n, represented as rows
            b=tuple((x+y)%m for x,y in zip(a,g))
            if b not in seen:seen.add(b);q.append(b)
    # Q has integral m*Q^-1, so index modulo m is determined by determinant.
    assert len(seen)*c["torus_degree"]==m**n
    return seen

def invariant(c):
    m=c["fermat_degree"];U=units(m);seen=invariant_characters(c)
    counts=Counter();types=Counter();primitive=0
    for a in seen:
        a=a+((-sum(a))%m,)
        if not all(a):continue
        primitive+=1
        if not balanced(a,m,U):continue
        # Permute for the geometric test, after filtering labelled invariance.
        b=tuple(sorted(a));kind=classification(b,m,U)[0]
        counts[kind]+=1;types[b]+=1
    return {"target_degree":c["target_degree"],"fermat_degree":m,
            "torus_degree":c["torus_degree"],"annihilator_size":len(seen),
            "primitive_invariant":primitive,"counts":dict(counts),
            "hodge_invariant":sum(counts.values()),
            "types":[{"character":a,"invariant_multiplicity":n,
                      "witness":classification(a,m,U)} for a,n in sorted(types.items())]}

def independent_full(m):
    """Independent labelled scan, using inequality for product conditions."""
    U=units(m);counts=Counter()
    pairs=list(combinations(range(6),2))
    splits=[I for I in combinations(range(6),3) if 0 in I]
    for a in product(range(1,m),repeat=5):
        b=(-sum(a))%m
        if not b:continue
        a=a+(b,);rows=[tuple(k*x%m for x in a) for k in U]
        if any(sum(row)!=3*m for row in rows):continue
        if any(a[i]+a[j]==m for i,j in pairs):counts["cone"]+=1
        elif any(all(m<sum(row[i] for i in I)<2*m for row in rows) for I in splits):
            counts["product"]+=1
        elif any(sum(a[i] for i in I)%m==0 for I in splits):counts["curve_product"]+=1
        else:counts["unresolved"]+=1
    return dict(counts)


def independent_invariant(c):
    """Exact direct membership using inverse transpose, independent of BFS."""
    from delsarte_cover import inverse
    from math import lcm
    m=c["fermat_degree"];Q=c["projective_torus_matrix"];U=units(m)
    R=inverse(list(map(list,zip(*Q))))
    den=lcm(*(x.denominator for row in R for x in row))
    R=[[int(x*den) for x in row] for row in R]
    counts=Counter()
    for a in product(range(1,m),repeat=5):
        b=(-sum(a))%m
        if not b:continue
        a=a+(b,)
        if not balanced(a,m,U):continue
        if any(sum(x*y for x,y in zip(row,a))%den for row in R):continue
        counts[classification(a,m,U)[0]]+=1
    return dict(counts)

def summary():
    import hashlib,json
    F=[full(m) for m in (6,10,12,14,15,18,20,21,24,27,30,33,36,42,45)]
    assert next(x for x in F if x["degree"]==12)["counts"]==independent_full(12)
    C=[invariant(certificate(chain(d))) for d in range(3,11)]
    assert C[1]["counts"]==independent_invariant(certificate(chain(4)))
    def compact(r,keep):
        t=r["types"];out={k:v for k,v in r.items() if k!="types"}
        out["type_count"]=len(t)
        out["type_sha256"]=hashlib.sha256(json.dumps(t,separators=(",",":"),sort_keys=True).encode()).hexdigest()
        if keep:out["types"]=t
        else:out["unresolved_first8"]=[x for x in t if x["witness"][0]=="unresolved"][:8]
        return out
    return {"schema":"wst-hodge-rational-descent/v1",
            "full":[compact(r,r["degree"] in (12,33)) if r["degree"]!=33 else
                    {**compact(r,False),"unresolved_types":[x for x in r["types"] if x["witness"][0]=="unresolved"]} for r in F],
            "chain":[compact(r,r["target_degree"] in (4,5,6)) for r in C],
            "degree12_independent_labelled_replay":True,
            "quartic_chain_independent_inverse_transpose_replay":True}

if __name__=="__main__":
    import json
    print(json.dumps(summary(),separators=(",",":"),sort_keys=True))
