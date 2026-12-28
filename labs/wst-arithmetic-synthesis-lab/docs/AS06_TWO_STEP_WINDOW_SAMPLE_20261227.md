# AS06 bounded two-step pre-window synthesis (2026-12-27)

Extend [forward live-out window replacement](AS06_FORWARD_LIVE_OUT_WINDOW_20261227.md) from 2/3→0/1 operations to 3/4→0/1/2. Preserve its actual prefix register state A and conservative original live-out boundary B, plus all new target output obligations. Restrict viable windows to at most one mismatched live-out register C and at most one distinct required value z (the union of the mismatch value and newly uncovered target outputs).

If direct one-step synthesis fails, for each current operand x, enumerate potential intermediate u from the inverse equations for z=u+x, u-x, x-u, u*x, u/x, x/u: respectively z-x, z+x, x-z, z/x (exact), zx, x/z (exact). Also try u+u=z and u*u=z (exact square root). Require 0<u≤value limit and one exact instruction on current A producing u. Choose temporary destination e either final destination d or a non-live-out register, excluding the selected partner x register; first instruction reads before overwriting. Its result is then available for the second exact instruction yielding z. A repeated-operand second instruction can use the temporary twice. This enumerates a restricted feasible family, not all two-op register programs.

**Soundness.** At most one live-out value differs; writing the final required value to its designated destination repairs it. All other live-out registers remain unchanged since e is either d or non-live-out; when C is empty both destinations are non-live-out. The partner is not clobbered by the first op. Both outputs meet positivity/bound and arithmetic legality; the second covers any missing required target. Other target coverage cannot be lost. Forward invariant from the earlier window theorem provides exact composition and the verifier checks every trace. Strict shortening and deterministic scan only; no global optimality claim.

## Bounded measured sample

Input was the previously exact-verified 226354 candidate (SHA256 10474d21816e387bfbfb91efe2a4bf867e33e738089b19001bd885226cf4b6a5). Ten stride-100 rows plus five longest rows: **4082→4058**, 24 instructions saved across 7 sample rows, all 15 original and output programs pass exact verifier. Per sample row gains 5,0,0,0,0,1,0,0,0,0,8,3,1,3,3. This is sample evidence only. The full low-priority run exceeded its intended time budget and was terminated without a result receipt. No full candidate, no score extrapolation, no incumbent changes/submission. Do not repeat full scan until bounded implementation or appropriately dispatched compute is qualified.

An independent alternate-target-witness experiment (last birth or dependency-closure greedy mark rather than forced first birth) had no gain on 30 exact sample rows (11694→11694), so that branch was not extended.

## Reproduce sample only

Run from authorized prize-lab checkout with the exact pinned input CSV as first argument, matching puzzle hash b0c70d849eca078a0e1cf9a4f7b47fd40b7435663f6f84de6725f84724500428 and verifier hash d37f103bbe266049ad516ba9973418d7ffd01119e37901b5eb003860c49e251f. The script is read-only and outputs aggregate sample metrics. Inverse enumeration is bounded by register count, but repeatedly testing candidate intermediates in every eligible window can be expensive; optimize before a full evaluation.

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
 cache={}
 def find(v):
  if not 0<v<=L:return None
  if v not in cache:
   cache[v]=next(([o,a,m[y]] for x,a in m.items() for o,y in pairs(v,x) if y in m),None)
  return cache[v]
 one=find(z)
 if one:return [one+[d]]
 ds=[d]+[i for i in range(48) if i!=d and i not in B]
 for x,r in m.items():
  cand=[('+',z-x,0),('-',z+x,0),('-',x-z,1),('*',z//x if z%x==0 else 0,0),('/',z*x,0),('/',x//z if x%z==0 else 0,1)]
  e=next((j for j in ds if j!=r),None)
  if e is None:continue
  for o,u,rev in cand:
   first=find(u)
   if first:return [first+[e],[o,r,e,d] if rev else [o,e,r,d]]
 for o,u in [('+',z//2 if z%2==0 else 0),('*',math.isqrt(z) if math.isqrt(z)**2==z else 0)]:
  first=find(u)
  if first:return [first+[d],[o,d,d,d]]
 return None
def win(S,T,L,P):
 R=S+[None]*(48-len(S));A=R[:];H=[R[:]];Z=[];B=[set() for _ in range(len(P)+1)]
 for o,a,b,d in P:
  z=calc(o,R[a],R[b]);R[d]=z;H.append(R[:]);Z.append(z)
 for i in reversed(range(len(P))):
  _,a,b,d=P[i];B[i]=(B[i+1]-{d})|{a,b}
 Q=[];i=0;seen=set(S);T=set(T)
 while i<len(P):
  assert all(A[j]==H[i][j] for j in B[i])
  hit=False
  for k in (4,3):
   t=i+k
   if t>len(P):continue
   c=[j for j in B[t] if A[j]!=H[t][j]]
   need=(T&set(Z[i:t])-seen)|{H[t][j] for j in c}
   if len(c)>1 or len(need)>1:continue
   if not need:i=t;hit=True;break
   z=next(iter(need));d=c[0] if c else next((j for j in range(48) if j not in B[t]),None)
   if d is None:continue
   sol=solve(A,z,d,B[t],L)
   if sol:
    for o,a,b,e in sol:
     A[e]=calc(o,A[a],A[b]);seen.add(A[e]);Q.append([o,a,b,e])
    i=t;hit=True;break
  if not hit:
   o,a,b,d=P[i];A[d]=calc(o,A[a],A[b]);seen.add(A[d]);Q.append(P[i]);i+=1
 assert T<=seen
 return Q
A=list(csv.DictReader(open(F)));A=A[::100]+sorted(A,key=lambda c:-len(json.loads(c['program'])))[:5];tot=[0,0];diff=[]
for C in A:
 p=D[C['id']];S=json.loads(p['starting_values']);T=json.loads(p['targets']);L=int(p['value_limit']);P=json.loads(C['program']);Q=win(S,T,L,P)
 assert all(V(S,T,L,X)['valid'] for X in [P,Q]);tot[0]+=len(P);tot[1]+=len(Q);diff.append(len(P)-len(Q))
print(tot,diff)

```
