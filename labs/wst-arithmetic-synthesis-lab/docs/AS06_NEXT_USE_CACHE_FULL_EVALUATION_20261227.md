# AS-06 full target-liveness / next-use cache evaluation

The algorithms in [whole-trace compaction](AS06_VALUE_REPRESENTATIVE_TRACE_COMPACTION_20261227.md)
and [target liveness / next-use cache](AS06_TARGET_LIVENESS_NEXT_USE_CACHE_20261227.md)
were evaluated together in one read-only exact-integer pass. Each of the 1,000
original, basic-compacted, and cache-compacted programs passed the existing
exact verifier. The best-of candidate chooses the shorter verified program for
each puzzle, choosing basic on ties.

| Variant | Instruction sum | Improved puzzles vs original |
|---|---:|---:|
| Original | 228310 | 0 |
| Backward slice only (size diagnostic) | 228310 | 0 |
| Basic compactor | 228262 | 43 |
| Target-liveness + next-use cache | 228000 | 177 |
| Best of verified basic/cache per row | 228000 | 177 |

The cache saved 310 instructions versus original, 262 beyond basic. Because
best-of total equals cache total, the cache did not worsen any row relative to
basic on this snapshot. This is measured behavior, not a dominance theorem
for the cache heuristic. Basic candidate digest exactly matches the earlier
full evaluation.

SHA-256 bindings, canonical candidate JSONL with sorted ID rows of
`[id,program]`, compact separators and final LF:

| Input/output | SHA-256 |
|---|---|
| Incumbent snapshot | aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa |
| Puzzle data | b0c70d849eca078a0e1cf9a4f7b47fd40b7435663f6f84de6725f84724500428 |
| Exact verifier | d37f103bbe266049ad516ba9973418d7ffd01119e37901b5eb003860c49e251f |
| Basic | 00082e5427ddd7012da7f01c967adb89a1c975298fe43c31bd1b26be06e03c51 |
| Cache | 1eb1de709e91f9e240fe618c883685eec48d1033a8bf77eb5096b63a5a36f453 |
| Best (ties basic) | 1ac16ced1dad9ff9b6c6093f74586deb154e5c317825378a12af152c32d798a7 |

Source bytes were unchanged at readback. Candidate programs existed only in
memory; no candidate was persisted, promoted, or submitted. No puzzle data or
candidate programs are included here.

## Reproduction

Provide authorized source CSV, scored puzzle CSV, and verifier source as three
arguments; use Python `-B`. The script writes no files and prints aggregate
statistics only. It enforces the input hashes, compares all variants with the
exact verifier, and verifies output digests.

```python
# SPDX-License-Identifier: MIT
import csv,json,io,hashlib,sys,collections
from pathlib import Path
from importlib.util import spec_from_file_location,module_from_spec
H=lambda b:hashlib.sha256(b).hexdigest()
f,dp,vp=map(Path,sys.argv[1:4])
raw,data=f.read_bytes(),dp.read_bytes()
assert H(raw)=="aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa"
assert H(data)=="b0c70d849eca078a0e1cf9a4f7b47fd40b7435663f6f84de6725f84724500428"
assert H(vp.read_bytes())=="d37f103bbe266049ad516ba9973418d7ffd01119e37901b5eb003860c49e251f"
spec=spec_from_file_location("exact_verifier",vp)
mod=module_from_spec(spec);spec.loader.exec_module(mod);V=mod.verify_program
P={r['id']:r for r in csv.DictReader(io.StringIO(raw.decode()))}
D={r['id']:r for r in csv.DictReader(io.StringIO(data.decode()))}
assert len(P)==1000 and P.keys()==D.keys()
tot=[0]*5;cnt=[0]*3;ds=[hashlib.sha256() for _ in range(3)]
for i in sorted(P):
    r=D[i];S=json.loads(r['starting_values']);T=set(json.loads(r['targets']))
    L=int(r['value_limit']);p=json.loads(P[i]['program'])
    assert V(S,T,L,p)['valid']
    g=S+[None]*(48-len(S));a=g.copy();seen=set(S);tr=[];b=[]
    for o,u,v,d in p:
        x,y=g[u],g[v]
        z={'+':lambda:x+y,'-':lambda:x-y,'*':lambda:x*y,'/':lambda:x//y}[o]()
        g[d]=z;tr.append((o,u,v,d,x,y,z,z in T-seen,g.copy()));seen.add(z)
        if z not in a:
            K={a.index(w) for w in g if w is not None and w!=z}
            e=next(j for j in range(48) if j not in K)
            b.append([o,a.index(x),a.index(y),e]);a[e]=z
    live=set();kept=[]
    for o,u,v,d,x,y,z,h,post in reversed(tr):
        if d in live or h:
            kept.append((o,x,y,z,{post[j] for j in live}))
            live.discard(d);live.update((u,v))
    kept.reverse();n=collections.defaultdict(collections.deque)
    for j,(_,x,y,_,_) in enumerate(kept):
        for w in {x,y}:n[w].append(j)
    a=S+[None]*(48-len(S));q=[]
    for j,(o,x,y,z,W) in enumerate(kept):
        for w in {x,y}:n[w].popleft()
        if z not in a:
            K={a.index(w) for w in W if w!=z}
            e=max((d for d in range(48) if d not in K),
                key=lambda d:(a[d] is None or a.count(a[d])>1,
                              n[a[d]][0] if n[a[d]] else 10**9,-d))
            q.append([o,a.index(x),a.index(y),e]);a[e]=z
        assert W<=set(a)
    assert V(S,T,L,b)['valid'] and V(S,T,L,q)['valid']
    best=min((b,q),key=len)
    tot=[x+y for x,y in zip(tot,map(len,[p,kept,b,q,best]))]
    for j,v in enumerate([b,q,best]):
        cnt[j]+=len(v)<len(p)
        ds[j].update((json.dumps([i,v],separators=(',',':'))+'\n').encode())
assert H(f.read_bytes())==H(raw)
assert tot==[228310,228310,228262,228000,228000]
assert cnt==[43,177,177]
assert [d.hexdigest() for d in ds]==[
    "00082e5427ddd7012da7f01c967adb89a1c975298fe43c31bd1b26be06e03c51",
    "1eb1de709e91f9e240fe618c883685eec48d1033a8bf77eb5096b63a5a36f453",
    "1ac16ced1dad9ff9b6c6093f74586deb154e5c317825378a12af152c32d798a7"]
print(tot,cnt,[d.hexdigest() for d in ds])
```

The exact verifier and collector remain authoritative; subsequent candidate
promotion requires current owner/collector coordination and a fresh snapshot.
