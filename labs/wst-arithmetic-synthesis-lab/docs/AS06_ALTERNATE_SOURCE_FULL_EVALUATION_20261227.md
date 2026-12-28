# AS06 alternate-source full evaluation (2026-12-27)

This follows the exact lemma in AS06_ALTERNATE_SOURCE_DEPENDENCY_SLICE_20261227.md. It is an isolated offline experiment, **not** an incumbent promotion or competition submission.

| Trace | Verified puzzles | Total instructions |
|---|---:|---:|
| Official baseline snapshot | 1,000 | 228,310 |
| Prior next-use cache candidate | 1,000 | 228,000 |
| Alternate-source dependency slice applied to cache | 1,000 | **227,394** |

606 instructions saved vs cache in 433 rows, 916 saved vs official baseline (0.4012%). No rows worsened. Tie rows retain original cache instructions, not arbitrary alternative sources. The earlier 10-row deterministic stride sample was 1,439→1,437 (2 improved). Full run elapsed 17.54s; each of the three traces on each puzzle independently passed the exact verifier. The four source hashes matched before and after. Candidate CSV was read back losslessly and its SHA256 rechecked. Neither incumbent nor prior cache was modified. Local candidate artifact intentionally excluded from version control. No claim of optimality.

SHA256 bindings:

- official baseline CSV: aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa
- puzzles CSV: b0c70d849eca078a0e1cf9a4f7b47fd40b7435663f6f84de6725f84724500428
- verifier: d37f103bbe266049ad516ba9973418d7ffd01119e37901b5eb003860c49e251f
- prior cache CSV: 7b865410158797ca26c046bf642e4cdb0cbabd5cbd1bc48caca320c949341dc0
- candidate CSV: 29f55e0198ded17a58323c44a2beb67c1cb18f47543f0770d3004e8cbddb09ea
- canonical candidate JSONL (compact [string id, program], sorted lexicographic id, one LF each): 84a4e7f6f58c2147e6482afccf915599232100ecf730550cb934b8bb2384c4ac

## Reproduce (read-only)

From a clean prize-lab checkout with matching pinned input files, supply the previously verified cache CSV as the first argument. The following script verifies all rows and emits aggregate results without modifying any file. Reproduce only on authorized data. The sample version traversed every 100th row in input CSV order.

```python
import csv,json,sys,hashlib
sys.path.insert(0,'src')
from verifier import verify_program as V
F=sys.argv[1]
assert hashlib.sha256(open(F,'rb').read()).hexdigest()=='7b865410158797ca26c046bf642e4cdb0cbabd5cbd1bc48caca320c949341dc0'
D={r['id']:r for r in csv.DictReader(open('data/puzzles.csv'))}
def sl(S,T,P):
 r=S+[None]*(48-len(S));w=[-1]*48;h=[];n=set();s=set(S)
 for i,(o,a,b,d) in enumerate(P):
  x,y=r[a],r[b];z={'+':x+y,'-':x-y,'*':x*y,'/':x//y}[o]
  h.append((r[:],w[:],z))
  if z in T and z not in s:n.add(i)
  s.add(z);r[d]=z;w[d]=i
 q=[]
 for i in reversed(range(len(P))):
  if i not in n:continue
  r,w,z=h[i];o,a,b,d=P[i];best=P[i];m={}
  def cost(a,b):return len({w[a],w[b]}-n-{-1})
  k=cost(a,b)
  for a,x in enumerate(r):
   if x is not None:m.setdefault(x,[]).append(a)
  for a,x in enumerate(r):
   if x is None or k==0:continue
   for o,y in [('+',z-x),('-',x-z),('*',z//x if z%x==0 else 0),('/',x//z if x%z==0 else 0)]:
    for b in m.get(y,[]):
     t=cost(a,b)
     if t<k:k=t;best=[o,a,b,d]
  n.update([w[best[1]],w[best[2]]]);q.append(best)
 return q[::-1]
A=list(csv.DictReader(open(F)));O={r['id']:r for r in csv.DictReader(open('results/submission_best.csv'))};tot=[0,0,0];imp=0;out=[]
assert len(D)==len(O)==len(A)==1000 and len({c['id'] for c in A})==1000
for C in A:
 p=D[C['id']];S=json.loads(p['starting_values']);T=json.loads(p['targets']);L=int(p['value_limit']);P=json.loads(C['program']);B=json.loads(O[C['id']]['program']);Q=sl(S,T,P)
 assert all(V(S,T,L,X)['valid'] for X in [B,P,Q]) and len(Q)<=len(P)
 if len(Q)==len(P):Q=P
 else:imp+=1
 tot=[x+len(y) for x,y in zip(tot,[B,P,Q])];out.append((C['id'],Q))
print(tot,imp,hashlib.sha256(''.join(json.dumps([i,q],separators=(',',':'))+'\n' for i,q in sorted(out)).encode()).hexdigest())

```

Expected output: [228310, 228000, 227394] 433 84a4e7f6f58c2147e6482afccf915599232100ecf730550cb934b8bb2384c4ac.
