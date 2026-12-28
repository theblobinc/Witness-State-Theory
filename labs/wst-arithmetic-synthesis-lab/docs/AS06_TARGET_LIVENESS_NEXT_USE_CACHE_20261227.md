# AS-06: target-sensitive backwards liveness and next-use caching

## Construction

This extends the whole-trace representative compactor by preserving only values
needed by a target-preserving backward slice and using spare slots as a cache.
It is intended for the success condition of the exact arithmetic verifier:
positive integers within the puzzle limit, exact division, both sources read
before destination overwrite, equal sources allowed, and targets credited
permanently when produced. No fixed final register layout is required.

Replay the valid original trace using exact integers. Mark each first original
production of a required target not already present initially. Record original
operand and result values and the register state after each instruction.
Traverse the trace backwards, initially with no live registers. Keep an
instruction if it writes a currently live register or is marked as a first
target production. For a kept instruction, record the distinct original
values in live-after registers, remove destination from the live set, and add
the sources; for a removed instruction leave the live set unchanged. Standard
backward dependence induction shows that the kept trace has all operands
defined with the original values and retains every first target production.
The last condition is essential: a target write can be dead as a register
assignment but still needed for permanent coverage.

Now process the kept trace forward, maintaining physical representatives of
all distinct logical live values. When result z is already represented, skip
the write; its target coverage is already present. Otherwise emit the operation
on the physical operand representatives and choose an overwrite destination
outside the representatives for distinct live-after values other than z.
There are at most R−1 such values: if the logical destination is live after,
z occupies one of at most R distinct live values; if not live after, one
register is outside the live set. The candidate can therefore preserve all
required representatives, even if the overwritten destination is a source.
This induction establishes legality and coverage without matching original
register identity. It produces no more operations than the sliced trace.
Unlike the earlier compactor, it need not preserve values irrelevant to target
coverage.

Among admissible overwrite slots, prefer undefined or duplicate-value slots,
then the value with the farthest next use as an operand in the fixed kept
trace, with deterministic index tie-breaking. The latter is a cache heuristic,
not a claim of optimal cache scheduling. Eviction policy does not affect the
soundness proof. Full original/candidate verifier replay is mandatory.

## Bounded independent check

Same target-count-sorted ten deciles used in the prior ten-puzzle evaluation,
incumbent snapshot SHA-256
`aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa`.
All ten originals and all ten candidates passed the exact verifier. Initial
2755 instructions; backward slice alone retained 2755; next-use cache yielded
2752. One improvement: a 389-step program became 386 steps. The previous
whole-state compactor gave 2753 on this sample. This is a three-instruction
sample gain, one more than the previous heuristic; neither the full 1000-puzzle
gain nor the optimized incumbent is inferred.

## Reproduction (read-only, exact integers)

Supply the authorized incumbent CSV, scored puzzle CSV, and verifier Python
source as command-line arguments. The script prints aggregate counts only;
it does not export candidates or write files. Run using Python `-B`.

```python
# SPDX-License-Identifier: MIT
import csv, json, io, hashlib, sys, collections
from pathlib import Path
from importlib.util import spec_from_file_location, module_from_spec
source, data, verifier = map(Path, sys.argv[1:4])
raw = source.read_bytes()
assert hashlib.sha256(raw).hexdigest() == "aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa"
spec = spec_from_file_location("exact_verifier", verifier)
mod = module_from_spec(spec)
spec.loader.exec_module(mod)
V = mod.verify_program
P = {r['id']: r for r in csv.DictReader(io.StringIO(raw.decode()))}
D = sorted(csv.DictReader(io.StringIO(data.read_text())),
           key=lambda r: (len(json.loads(r['targets'])), r['id']))
assert len(D) == 1000 and set(P) == {r['id'] for r in D}
ans = []
for k in range(10):
    r = D[k*999//9]; i = r['id']
    S = json.loads(r['starting_values'])
    T = set(json.loads(r['targets']))
    L = int(r['value_limit'])
    p = json.loads(P[i]['program'])
    assert V(S,T,L,p)['valid']
    g = S+[None]*(48-len(S)); seen = set(S); tr = []
    for o,u,v,d in p:
        x,y = g[u],g[v]
        z = {'+':lambda:x+y,'-':lambda:x-y,
             '*':lambda:x*y,'/':lambda:x//y}[o]()
        g[d]=z
        tr.append((o,u,v,d,x,y,z,z in T-seen,g.copy()))
        seen.add(z)
    live=set(); kept=[]
    for o,u,v,d,x,y,z,b,post in reversed(tr):
        if d in live or b:
            kept.append((o,x,y,z,{post[j] for j in live}))
            live.discard(d); live.update((u,v))
    kept.reverse()
    n=collections.defaultdict(collections.deque)
    for j,(_,x,y,_,_) in enumerate(kept):
        for w in {x,y}: n[w].append(j)
    a=S+[None]*(48-len(S)); q=[]
    for j,(o,x,y,z,W) in enumerate(kept):
        for w in {x,y}: n[w].popleft()
        if z not in a:
            K={a.index(w) for w in W if w!=z}
            e=max((d for d in range(48) if d not in K),
                  key=lambda d:(a[d] is None or a.count(a[d])>1,
                                n[a[d]][0] if n[a[d]] else 10**9,-d))
            q.append([o,a.index(x),a.index(y),e]); a[e]=z
        assert W<=set(a)
    assert V(S,T,L,q)['valid'] and len(q)<=len(p)
    ans.append((len(p),len(kept),len(q)))
total=tuple(map(sum,zip(*ans)))
assert total==(2755,2755,2752)
print(total)
```

Independent exact replay establishes validity on this sample. No live campaign,
incumbent, or submission changes follow from the result.
