"""Exact complementary-matching defect and bounded certificate-search controls."""
from collections import Counter
from functools import lru_cache
from itertools import combinations_with_replacement
from math import gcd
import argparse, json, hashlib

def profile(m, word):
    if m < 2 or any(not 0 < a < m for a in word):
        raise ValueError("nonzero residues required")
    c=Counter(word)
    return tuple(c[a]-c[m-a] for a in range(1,(m+1)//2)), c[m//2]%2 if m%2==0 else 0

def defect(m, word):
    odd, parity=profile(m,word)
    return sum(map(abs,odd))+parity

def maximum_matching(m,word):
    # Independent exhaustive graph matching: vertices are distinct positions.
    @lru_cache(None)
    def solve(mask):
        if not mask:return 0
        first=(mask & -mask).bit_length()-1
        rest=mask^(1<<first)
        best=solve(rest)
        for j,b in enumerate(word):
            if (rest>>j)&1 and (word[first]+b)%m==0:
                best=max(best,1+solve(rest^(1<<j)))
        return best
    return solve((1<<len(word))-1)

def is_hodge(m,word):
    return len(word)%2==0 and all(
        sum(t*a%m for a in word)==len(word)//2*m
        for t in range(1,m) if gcd(t,m)==1)

def audit(frontier):
    checks=0
    for m in range(3,11):
        for length in range(7):
            for word in combinations_with_replacement(range(1,m),length):
                assert len(word)-2*maximum_matching(m,word)==defect(m,word)
                checks+=1
    rows=[]
    for r in frontier["records"]:
        m=r["degree"]; a=tuple(r["representative"])
        D=defect(m,a)
        assert is_hodge(m,a)
        assert len(a)-2*maximum_matching(m,a)==D
        stabilizations=0
        for x in range(1,m):
            assert profile(m,a+(x,m-x))==profile(m,a)
            stabilizations+=1
        for u in range(1,m):
            if gcd(u,m)==1:
                assert defect(m,tuple(u*x%m for x in a))==D
        for k in (2,3):
            assert defect(k*m,tuple(k*x for x in a))==D
        rows.append(dict(degree=m,word=list(a),defect=D,maximum_matching=(len(a)-D)//2,
                         hodge=True,one_pair_stabilizations=stabilizations,
                         distance_lower_bound_to_paired_terminal=(D+3)//4))
    return dict(schema="wst-fermat-clique-defect/v1",
                scope="Exact complementary matching and arithmetic lower bound only; no new geometric realization.",
                exhaustive_matching_cases=checks,frontier=rows,
                frontier_source_sha256=frontier.get("frontier_sha256"))

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--frontier",required=True)
    p.add_argument("--json-out")
    args=p.parse_args()
    with open(args.frontier,"rb") as f: raw=f.read()
    result=audit(json.loads(raw))
    result["input_file_sha256"]=hashlib.sha256(raw).hexdigest()
    out=json.dumps(result,indent=2,sort_keys=True)+"\n"
    if args.json_out:
        with open(args.json_out,"w") as f:f.write(out)
    else:print(out,end="")
if __name__=="__main__":main()
