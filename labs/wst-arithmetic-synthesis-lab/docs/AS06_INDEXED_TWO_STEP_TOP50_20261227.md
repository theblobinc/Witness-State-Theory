# AS06 indexed two-step window: deterministic top-50 bound (2026-12-27)

This is a bounded follow-up to [two-step sample](AS06_TWO_STEP_WINDOW_SAMPLE_20261227.md), not another full single-worker search. In the previous inverse method, each candidate intermediate u incurs a separate lookup over up to R pre-window values. Instead form the same ordered list of legal candidate intermediates and destination/second-op witnesses; let U be their distinct positive bounded values. Generate every exact pair operation over the current **defined distinct values** once, retaining a deterministic first witness only when the output lies in U. This restricted index is O(R²) arithmetical evaluations and O(|U|) storage, with O(1) expected lookup per intermediate. The original direct one-op inverse query remains first. Choice of a different valid first witness is sound because it produces the same intermediate using the actual pre-state; sources are read before overwrite. The temporary destination and live-out proof are unchanged.

Each row gets at most 80 eligible solver calls, including direct queries. After exhaustion, copy the original remaining suffix using the established actual-prefix/live-out invariant. The 950 unselected rows are left identical. Deterministic top 50 longest rows (ties input CSV order). Strict shortening only; exact verifier for all inputs and outputs. The bound is work-unit based, not a wall-time promise or optimality certificate.

## Results

- Top five sample: 2648→2645, 3 saved across two rows, 400 eligible calls, 0.758s.
- Top 50 search with all 1000 exact verification: **226354→226273**, 81 instructions saved across 30 rows. 950 other programs identical. 4000 solver calls, all 50 selected rows hit cap. 9.637s execution.
- 2037 fewer instructions versus untouched official 228310 baseline. Source hashes unchanged before/after; isolated candidate CSV read back losslessly and independent byte hash confirmed. No promotion, external submission or full scan. Do not infer global score from sample.

| SHA256 binding | Digest |
|---|---|
| Official baseline | aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa |
| Puzzles | b0c70d849eca078a0e1cf9a4f7b47fd40b7435663f6f84de6725f84724500428 |
| Verifier | d37f103bbe266049ad516ba9973418d7ffd01119e37901b5eb003860c49e251f |
| 226354 input | 10474d21816e387bfbfb91efe2a4bf867e33e738089b19001bd885226cf4b6a5 |
| 226273 candidate CSV | 9a0e65138fa26d7c8f1f16dbffae3485efbc404ceaa6bd3cf6e7a52ec6fd809d |
| Canonical compact JSONL sorted string id [id,program], LF | 94201388e179d8be91ff8cb6adfe7e5c03a59931bf6c2a4163d10233cde70547 |

Private candidate omitted. Reproduce read-only in authorized prize-lab checkout with matching puzzle/verifier files and pinned input CSV (first argument). Prints aggregate results only, no candidate writes.

```python
import csv,json,sys,hashlib,math
sys.path.insert(0,'src')
from verifier import verify_program as V
F=sys.argv[1]
assert hashlib.sha256(open(F,'rb').read()).hexdigest()=='10474d21816e387bfbfb91efe2a4bf867e33e738089b19001bd885226cf4b6a5'
D={r['id']:r for r in csv.DictReader(open('data/puzzles.csv'))}
def calc(o,x,y):return {'+':x+y,'-':x-y,'*':x*y,'/':x//y}[o]
def pairs(z,x):return [('+',z-x),('-',x-z),('*',z//x if z%x==0 else 0),('/',x//z if x%z==0 else 0)]
def solve(A,z,d,B,L):
 m={x:i for i,x in enumerate(A) if x is not None}
 one=next(([o,a,m[y],d] for x,a in m.items() for o,y in pairs(z,x) if y in m),None)
 if one:return [one]
 ds=[d]+[i for i in range(48) if i!=d and i not in B]
 req=[]
 for x,r in m.items():
  e=next((j for j in ds if j!=r),None)
  if e is None:continue
  for o,u,rev in [('+',z-x,0),('-',z+x,0),('-',x-z,1),('*',z//x if z%x==0 else 0,0),('/',z*x,0),('/',x//z if x%z==0 else 0,1)]:
   if 0<u<=L:req.append((u,e,[o,r,e,d] if rev else [o,e,r,d]))
 for o,u in [('+',z//2 if z%2==0 else 0),('*',math.isqrt(z) if math.isqrt(z)**2==z else 0)]:
  if 0<u<=L:req.append((u,d,[o,d,d,d]))
 U={u for u,_,_ in req};W={}
 if not U:return None
 for x,a in m.items():
  for y,b in m.items():
   for o,v in [('+',x+y),('-',x-y),('*',x*y),('/',x//y if x%y==0 else 0)]:
    if v in U and v not in W:W[v]=[o,a,b]
 for u,e,last in req:
  if u in W:return [W[u]+[e],last]
 return None
def win(S,T,L,P,cap=80):
 R=S+[None]*(48-len(S));A=R[:];H=[R[:]];Z=[];B=[set() for _ in range(len(P)+1)]
 for o,a,b,d in P:
  z=calc(o,R[a],R[b]);R[d]=z;H.append(R[:]);Z.append(z)
 for i in reversed(range(len(P))):
  _,a,b,d=P[i];B[i]=(B[i+1]-{d})|{a,b}
 Q=[];i=0;seen=set(S);T=set(T);used=0
 while i<len(P):
  assert all(A[j]==H[i][j] for j in B[i])
  hit=False
  for k in ((4,3) if used<cap else ()):
   if used>=cap:break
   t=i+k
   if t>len(P):continue
   c=[j for j in B[t] if A[j]!=H[t][j]]
   need=(T&set(Z[i:t])-seen)|{H[t][j] for j in c}
   if len(c)>1 or len(need)>1:continue
   if not need:i=t;hit=True;break
   z=next(iter(need));d=c[0] if c else next((j for j in range(48) if j not in B[t]),None)
   if d is None:continue
   used+=1;sol=solve(A,z,d,B[t],L)
   if sol:
    for o,a,b,e in sol:
     A[e]=calc(o,A[a],A[b]);seen.add(A[e]);Q.append([o,a,b,e])
    i=t;hit=True;break
  if not hit:
   o,a,b,d=P[i];A[d]=calc(o,A[a],A[b]);seen.add(A[d]);Q.append(P[i]);i+=1
 assert T<=seen
 return Q,used
A=list(csv.DictReader(open(F)));assert len(A)==len(D)==len({c['id'] for c in A})==1000
top={c['id'] for c in sorted(A,key=lambda c:-len(json.loads(c['program'])))[:50]}
tot=[0,0];imp=0;out=[];used=0;cap=0
for C in A:
 p=D[C['id']];S=json.loads(p['starting_values']);T=json.loads(p['targets']);L=int(p['value_limit']);P=json.loads(C['program']);Q=P
 assert V(S,T,L,P)['valid']
 if C['id'] in top:
  Q,n=win(S,T,L,P);used+=n;cap+=n==80
 assert V(S,T,L,Q)['valid'] and len(Q)<=len(P)
 if len(Q)==len(P):Q=P
 else:imp+=1
 tot[0]+=len(P);tot[1]+=len(Q);out.append((C['id'],Q))
print(tot,imp,used,cap,hashlib.sha256(''.join(json.dumps([i,q],separators=(',',':'))+'\n' for i,q in sorted(out)).encode()).hexdigest())

```

Expected output: [226354, 226273] 30 4000 50 94201388e179d8be91ff8cb6adfe7e5c03a59931bf6c2a4163d10233cde70547.
