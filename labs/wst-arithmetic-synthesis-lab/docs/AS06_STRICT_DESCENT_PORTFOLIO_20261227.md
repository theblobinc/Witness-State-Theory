# AS06 bounded strict-descent portfolio (2026-12-27)

Combine the exact alternate-source dependency slice with the basic value-representative and target-liveness/next-use cache compactors. Given already verified program p, form a=slice(p), b=basic(a), q=next_use(a). Verify each a,b,q, take minimum instruction count among [p,a,b,q], using first listed on ties. Accept only strict shortening. Repeat at most three rounds per row and stop at first non-improvement. This invariant proves each accepted row remains valid and never gets longer, and strictly decreasing natural-number score precludes cycles. This is a bounded heuristic, not a complete search or proof of global optimality. In particular, retaining ties can miss beneficial neutral rewrites.

## Measured result

The pinned 1,000-puzzle prior alternate candidate scored 227,394. Its independent exact-verifier replay and every generated candidate passed. In 49.179 seconds, a bounded low-priority experiment yielded **226,434** instructions, saving 960 across 353 rows (1,876 vs the 228,310 pinned official baseline). Round gains 757, 173, 30; 24 rows improved at the round-3 cap and may admit further savings. A ten-row stride sample was 1437→1434. No row worsened. The candidate was serialized, read back losslessly and byte-hash rechecked. Source hashes unchanged before and after. Candidate artifact is private and omitted from this repository; no incumbent promotion or contest submission.

| Binding | SHA256 |
|---|---|
| Official baseline CSV | aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa |
| Puzzle data | b0c70d849eca078a0e1cf9a4f7b47fd40b7435663f6f84de6725f84724500428 |
| Verifier | d37f103bbe266049ad516ba9973418d7ffd01119e37901b5eb003860c49e251f |
| Prior alternate-source CSV | 29f55e0198ded17a58323c44a2beb67c1cb18f47543f0770d3004e8cbddb09ea |
| Portfolio candidate CSV | c85ac7409359d0483f9d758f0d57c4f271ade7ac6e98c9aba298324023834934 |
| Candidate canonical JSONL (sorted string id, compact [id,program], LF) | d52eb78b6e5d6c60fd064a2460eec5f08e5e921af33d50d36934693628fdea34 |

## Read-only reproduction

Run in the authorized prize-lab directory with the matching puzzle and verifier files and pinned prior alternate-source CSV as first argument. This reproduction prints only aggregate metrics; it does not write any file.

```python
import csv,json,sys,hashlib
sys.path.insert(0,'src')
from verifier import verify_program as V
F=sys.argv[1]
assert hashlib.sha256(open(F,'rb').read()).hexdigest()=='29f55e0198ded17a58323c44a2beb67c1cb18f47543f0770d3004e8cbddb09ea'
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
import collections
def caches(S,T,P):
 g=S+[None]*(48-len(S));a=g.copy();seen=set(S);tr=[];b=[]
 for o,u,v,d in P:
  x,y=g[u],g[v];z={'+':x+y,'-':x-y,'*':x*y,'/':x//y}[o]
  g[d]=z;tr.append((o,u,v,d,x,y,z,z in T-seen,g.copy()));seen.add(z)
  if z not in a:
   K={a.index(w) for w in g if w is not None and w!=z};e=next(j for j in range(48) if j not in K)
   b.append([o,a.index(x),a.index(y),e]);a[e]=z
 live=set();kept=[]
 for o,u,v,d,x,y,z,h,post in reversed(tr):
  if d in live or h:
   kept.append((o,x,y,z,{post[j] for j in live}));live.discard(d);live.update((u,v))
 kept.reverse();n=collections.defaultdict(collections.deque)
 for j,(_,x,y,_,_) in enumerate(kept):
  for w in {x,y}:n[w].append(j)
 a=S+[None]*(48-len(S));q=[]
 for j,(o,x,y,z,W) in enumerate(kept):
  for w in {x,y}:n[w].popleft()
  if z not in a:
   K={a.index(w) for w in W if w!=z}
   e=max((d for d in range(48) if d not in K),key=lambda d:(a[d] is None or a.count(a[d])>1,n[a[d]][0] if n[a[d]] else 10**9,-d))
   q.append([o,a.index(x),a.index(y),e]);a[e]=z
  assert W<=set(a)
 return b,q
def portfolio(S,T,L,P):
 T=set(T);p=P;steps=[]
 for _ in range(3):
  a=sl(S,T,p);b,q=caches(S,T,a)
  assert all(V(S,T,L,c)['valid'] for c in [a,b,q])
  r=min([p,a,b,q],key=len);steps.append(len(r))
  if len(r)==len(p):break
  p=r
 return p,steps
A=list(csv.DictReader(open(F)));assert len(A)==len(D)==len({c['id'] for c in A})==1000
tot=[0,0];imp=0;out=[];rounds=[0,0,0];cap=0
for C in A:
 p=D[C['id']];S=json.loads(p['starting_values']);T=json.loads(p['targets']);L=int(p['value_limit']);P=json.loads(C['program'])
 assert V(S,T,L,P)['valid']
 Q,steps=portfolio(S,T,L,P)
 assert V(S,T,L,Q)['valid'] and len(Q)<=len(P)
 prev=len(P)
 for j,s in enumerate(steps):
  rounds[j]+=prev-s;prev=s
 cap+=len(steps)==3 and steps[2]<steps[1]
 tot[0]+=len(P);tot[1]+=len(Q);imp+=len(Q)<len(P);out.append((C['id'],Q))
print(tot,imp,rounds,cap,hashlib.sha256(''.join(json.dumps([i,q],separators=(',',':'))+'\n' for i,q in sorted(out)).encode()).hexdigest())

```

Expected output: [227394, 226434] 353 [757, 173, 30] 24 d52eb78b6e5d6c60fd064a2460eec5f08e5e921af33d50d36934693628fdea34.

Next steps: owner/collector review of verified isolated candidates; future experimentation on capped rows only after checking current peer ownership and fresh source hashes.
