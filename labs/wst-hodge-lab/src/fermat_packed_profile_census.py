"""Exact packed-profile census, streaming by ordinary triple sum.

A full-unit residue profile is packed as a carry-free integer. Two
sorted triples L,D match iff their packed profiles are equal. Reflect
D to R=(m-D[2],m-D[1],m-D[0]); L+R is a sorted Hodge word iff
L[2]+D[2]<=m. The ordinary sum of L is at most floor(3m/2), and D
has that same sum. This streams one sum bucket at a time, preserving
the complete census with no hash collision or probabilistic filter.
"""
from collections import Counter, defaultdict
from concurrent.futures import ProcessPoolExecutor
from itertools import combinations
from math import gcd
from pathlib import Path
import argparse
import hashlib
import json
import sys

from fermat_rational_descent import units, multiplicity
from fermat_stable_rescue import orbit, rescue, chain_rescue
from verify_fermat_stable_rescue import verify

SPLITS = tuple(I for I in combinations(range(6),3) if 0 in I)


def packed_words(m):
    if m < 3:
        raise ValueError("m must be at least 3")
    U = tuple(u for u in units(m) if 2*u < m)
    bits = (3*m).bit_length()
    codes = [sum((u*x%m) << (bits*j) for j,u in enumerate(U))
             for x in range(m)]
    for total in range(3,3*m//2+1):
        groups = defaultdict(list)
        for a in range(max(1,total-2*(m-1)),min(m-1,total//3)+1):
            for b in range(max(a,total-a-(m-1)),min(m-1,(total-a)//2)+1):
                c = total-a-b
                groups[codes[a]+codes[b]+codes[c]].append((a,b,c))
        for pool in groups.values():
            for L in pool:
                for D in pool:
                    if L[-1]+D[-1]<=m:
                        yield L+(m-D[2],m-D[1],m-D[0])


def class_of(a,m,half_units):
    # The packed enumeration already establishes the Hodge conditions.
    for i in range(6):
        for j in range(i+1,6):
            if a[i]+a[j]==m:
                return "cone",False
    triples = [(a[i],a[j],a[k]) for i,j,k in SPLITS]
    zst = any(sum(t)%m==0 for t in triples)
    # The opposite triple has complementary residue sum. Both glued
    # surface words are Hodge iff each sum is strictly between m and 2m.
    for b in triples:
        if all(m < sum(u*x%m for x in b) < 2*m for u in half_units):
            return "product",not zst
    return ("curve_product",False) if zst else ("unresolved",True)


def census(m,max_lift=3):
    U=units(m)
    H=tuple(u for u in U if 2*u<m)
    counts=Counter()
    unresolved=Counter()
    indec=Counter()
    canonical={}
    ntypes=0
    for a in packed_words(m):
        ntypes+=1
        kind,is_indec=class_of(a,m,H)
        n=multiplicity(a)
        counts[kind]+=n
        if is_indec:
            rep=canonical.get(a)
            if rep is None:
                cc={tuple(sorted(u*x%m for x in a)) for u in U}
                rep=min(cc)
                canonical.update((b,rep) for b in cc)
            indec[rep]+=1
        if kind=="unresolved":
            assert is_indec
            unresolved[rep]+=n
    for a,n in indec.items():
        assert n==len({tuple(sorted(u*x%m for x in a)) for u in U})
    for a,n in unresolved.items():
        cc={tuple(sorted(u*x%m for x in a)) for u in U}
        assert n==sum(multiplicity(b) for b in cc)
    rows=[{"representative":a,"labelled_count":n,
           "rescue":rescue(a,m,max_lift) or chain_rescue(a,m)}
          for a,n in sorted(unresolved.items())]
    return {"degree":m,"hodge":sum(counts.values()),"multisets":ntypes,
            "baseline":dict(counts),"orbits":rows,
            "residual":sum(o["labelled_count"] for o in rows if o["rescue"] is None),
            "indec_multisets":sum(indec.values()),
            "indec_orbits":[{"representative":a,"multisets":n,
                             "primitive":gcd(m,*a)==1}
                            for a,n in sorted(indec.items())]}


def _job(arg):
    m,lift=arg
    return census(m,lift)


def parse_spec(spec):
    out=set()
    for piece in spec.split(","):
        if "-" in piece:
            a,b=map(int,piece.split("-"))
            out.update(range(a,b+1))
        else:
            out.add(int(piece))
    if not out or min(out)<3:
        raise ValueError("require degrees >=3")
    return sorted(out)


def compare_prior(rows,path):
    raw=Path(path).read_bytes()
    expected={d["degree"]:d for d in json.loads(raw)["degrees"]}
    count=0
    for row in rows:
        p=expected.get(row["degree"])
        if p is None:continue
        assert {k:row[k] for k in p}==p, ("prior mismatch",row["degree"])
        count+=1
    return {"degree_records":count,"sha256":hashlib.sha256(raw).hexdigest()}


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--degrees",required=True)
    p.add_argument("--odd-only",action="store_true")
    p.add_argument("--workers",type=int,default=1)
    p.add_argument("--max-lift",type=int,default=3)
    p.add_argument("--compare-prior")
    p.add_argument("--json-out",type=Path,required=True)
    args=p.parse_args()
    degrees=parse_spec(args.degrees)
    if args.odd_only:degrees=[m for m in degrees if m%2]
    if args.workers<1 or args.max_lift<1 or not degrees:p.error("invalid worker, lift, or degree selection")
    rows=[]
    with ProcessPoolExecutor(max_workers=args.workers) as pool:
        for row in pool.map(_job,((m,args.max_lift) for m in degrees)):
            rows.append(row)
            print(f"m={row['degree']} hodge={row['hodge']} indec={len(row['indec_orbits'])} residual={row['residual']}",file=sys.stderr,flush=True)
    result={"schema":"wst-hodge-packed-profile-census/v1","max_lift":args.max_lift,"degrees":rows}
    result=json.loads(json.dumps(result))
    result["verification"]=verify(result)
    if args.compare_prior:
        result["prior_comparison"]=compare_prior(result["degrees"],args.compare_prior)
    args.json_out.write_text(json.dumps(result,sort_keys=True,separators=(",",":"))+"\n")


if __name__=="__main__":
    main()
