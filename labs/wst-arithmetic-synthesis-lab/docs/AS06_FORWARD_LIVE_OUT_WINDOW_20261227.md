# AS06 forward live-out-safe local window replacement (2026-12-27)

This transformation is distinct from the alternate-source dependency slice and the converged strict-descent portfolio. In the Elf Calculator model, given a legal trace of positive bounded integers, permanent target coverage, operands read before overwrite, and no final physical-register assignment constraints, try replacement of two or three consecutive original instructions by zero or one exact instruction.

Record original register state H_i and output z_i, and compute original boundary liveness B_n=empty, B_i=(B_{i+1} minus {dest_i}) union {src1_i,src2_i}. This conservatively assumes every remaining original instruction may be copied unchanged. During a forward walk maintain actual current registers A, actual covered targets, and invariant A=H_i on B_i. For window [i,t), compute the set C of live-out registers where A differs from H_t; compute N as the union of original window target outputs not already covered and the required H_t values of C. If |C|>1 or |N|>1, do not replace. If both empty, skip the window. Else choose the sole target/result z in N, destination the sole mismatch register (or any non-live-out register if none), find exact operation over **actual pre-window** A producing z. If no such operation, copy the next original instruction. Greedy length-three first, then length-two, deterministic register order.

**Proof.** A one-write replacement corrects every live-out discrepancy (at most one) while preserving all other live-out values and produces the sole missing target value, if any. By construction zero-write replacements need no change or new births. Copying the next original instruction reads equal operands by the B_i invariant, yields the original output, and preserves all B_{i+1} values. The original boundary state is therefore maintained on every conservative live set and all original required target births remain covered. Composition remains valid even when subsequent replacements read dead registers: the actual prefix state is simulated, not assumed equal to original on dead registers. Output positivity/bounds follow from reproducing an original output or live-out value; still check exact verifier and serialization limits for every candidate.

**Strict example beyond alternate-source slicing.** Start [3,2,1], target 6. Original r0=3+2=5; r0=5+1=6. The pre-second state lacks 3 and therefore the alternate-source slice must retain the producer of 5. Direct pre-window replacement r0=3*2=6 (also 3+3) is one instruction and valid. Independent exact toy check passed.

## Measured evaluation

A deterministic stride-100 sample of 10 rows: 1434→1434, all valid. Targeted sample of 20 longest programs: 10269→10260, 9 saved across 6 rows, all valid. Full pinned one-pass run: **226429→226355**, 74 saved across 65 rows; independently verified all 1,000 input and output programs. 10.05s, no worsening. This is 1955 instructions below the untouched official 228310 baseline. Source hashes matched before and after, output CSV readback lossless and byte-hash rechecked. Private data/candidate omitted; no promotion or submission; no claim of global optimum.

| SHA256 binding | Digest |
|---|---|
| Official baseline CSV | aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa |
| Puzzle CSV | b0c70d849eca078a0e1cf9a4f7b47fd40b7435663f6f84de6725f84724500428 |
| Exact verifier | d37f103bbe266049ad516ba9973418d7ffd01119e37901b5eb003860c49e251f |
| Pinned 226429 candidate | 74b85e6b32f6ea8453022e18e1671f72222b6d695752bcb9c36d33198a1ec8a8 |
| New 226355 CSV | 87c7e15b62679fa2091d088adf53c2fbcd762c7257c944e90129557abcfd1151 |
| Canonical compact JSONL sorted string id [id,program] LF | 90e87e8b037f7fac00f50060f6d81adf5065b41def60416a178b48545510f532 |

## Read-only reproduction

Run in authorized Prize lab data checkout; provide pinned 226429 candidate CSV as first argument. This script verifies outputs and emits aggregates only, does not create or change files.

```python
import csv,json,sys,hashlib
sys.path.insert(0,'src')
from verifier import verify_program as V
F=sys.argv[1]
assert hashlib.sha256(open(F,'rb').read()).hexdigest()=='74b85e6b32f6ea8453022e18e1671f72222b6d695752bcb9c36d33198a1ec8a8'
D={r['id']:r for r in csv.DictReader(open('data/puzzles.csv'))}
def calc(o,x,y):return {'+':x+y,'-':x-y,'*':x*y,'/':x//y}[o]
def win(S,T,P):
 R=S+[None]*(48-len(S));A=R[:];H=[R[:]];Z=[];B=[set() for _ in range(len(P)+1)]
 for o,a,b,d in P:
  z=calc(o,R[a],R[b]);R[d]=z;H.append(R[:]);Z.append(z)
 for i in reversed(range(len(P))):
  _,a,b,d=P[i];B[i]=(B[i+1]-{d})|{a,b}
 Q=[];i=0;seen=set(S);T=set(T)
 while i<len(P):
  assert all(A[j]==H[i][j] for j in B[i])
  hit=False
  for k in (3,2):
   t=i+k
   if t>len(P):continue
   c=[j for j in B[t] if A[j]!=H[t][j]]
   need=(T&set(Z[i:t])-seen)|{H[t][j] for j in c}
   if len(c)>1 or len(need)>1:continue
   if not need:i=t;hit=True;break
   z=next(iter(need));d=c[0] if c else next((j for j in range(48) if j not in B[t]),None)
   if d is None:continue
   m={x:j for j,x in enumerate(A) if x is not None}
   for a,x in enumerate(A):
    if x is None:continue
    for o,y in [('+',z-x),('-',x-z),('*',z//x if z%x==0 else 0),('/',x//z if x%z==0 else 0)]:
     if y in m:
      Q.append([o,a,m[y],d]);A[d]=z;seen.add(z);i=t;hit=True;break
    if hit:break
   if hit:break
  if not hit:
   o,a,b,d=P[i];A[d]=calc(o,A[a],A[b]);seen.add(A[d]);Q.append(P[i]);i+=1
 assert T<=seen
 return Q
A=list(csv.DictReader(open(F)));assert len(A)==len(D)==len({c['id'] for c in A})==1000
tot=[0,0];imp=0;out=[]
for C in A:
 p=D[C['id']];S=json.loads(p['starting_values']);T=json.loads(p['targets']);L=int(p['value_limit']);P=json.loads(C['program']);Q=win(S,T,P)
 assert all(V(S,T,L,X)['valid'] for X in [P,Q]) and len(Q)<=len(P)
 if len(Q)==len(P):Q=P
 else:imp+=1
 tot[0]+=len(P);tot[1]+=len(Q);out.append((C['id'],Q))
print(tot,imp,hashlib.sha256(''.join(json.dumps([i,q],separators=(',',':'))+'\n' for i,q in sorted(out)).encode()).hexdigest())

```

Expected [226429, 226355] 65 90e87e8b037f7fac00f50060f6d81adf5065b41def60416a178b48545510f532.
