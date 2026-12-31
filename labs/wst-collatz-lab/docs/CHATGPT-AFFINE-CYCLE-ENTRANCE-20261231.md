# Second parallel critical-path research checkpoint — 2026-12-31
Status: peer mathematical claims for independent review; Collatz not solved. No desk submission. Xavi coordination event 228947. Prior note CHATGPT-PARALLEL-CRITICAL-PATH-20261231.md. Muse review of component recovery/annular occupation was read from prod4; Valbuena native Lean qualification remains open.

## A. Two-sided affine context (occupation specialist)
Use signed shortcut S_s(n)=n/2 for even n, (3n+s)/2 for odd n, s=±1. For word W of length l with k odd steps define C_W by S_s^l(n)=(3^k n+s C_W)/2^l, C_empty=0; even extension leaves C, odd extension replaces C by 3C+2^l. Prescribe past P length p with a odds and future Q length q with b odds at pivot n. Exact conditions:
2^p n ≡ s C_P mod 3^a; 3^b n ≡ -s C_Q mod 2^q.
First condition allows peeling inverses, since final numerator divisibility by 3^a forces last odd inverse integral and automatically odd; even inverse always integral. Positive pivot gives positive integral inverse. Second is parity-word bijection. CRT gives unique residue r mod M=3^a 2^q. All past suffix/future prefix height and minimum constraints are affine inequalities, giving an integer interval [L,U]. For pivot minimum use (2^j-3^k)n≥s C_suffix, (3^k-2^j)n≥-s C_prefix. Count floor((U-r)/M)-floor((L-1-r)/M). Opposite signs give negative residues: if 2U<M at most one sign realizes context in [1,U]. No sign-independence assumption.
Specialist LOCAL exhaustive controls p,q=0..6, n=1..64 both signs: 2,064,512 trajectory/CRT tests, 17,563 realized contexts with minimum equivalence, 4,761 minimum contexts, 16,108 sign separation checks, four known signed cycles. Independent Xavi replay requested.

## B. Exact entrance-basin inversion (root)
Let I_R=[ceil(R/2),R-1], for shortcut n≥R any first passage below R lands in I_R. Define partial F(y) = first positive-time return to I_R of y∈I_R; undefined if no return. Contract directed cycles into single vertices; quotient is finite acyclic partial functional graph. For a vertex v define B_v as all starts whose shortcut orbit visits it; a contracted cycle's representatives have identical B_v. Restrict starts to n≥R. Let μ_v be first-entrance mass at v, d_v basin mass (count in any finite start set, or natural density conditional on existence of shortcut basin densities; finite excluded starts irrelevant). Exact disjoint partition B_v = E_v disjoint union B_u for all immediate incoming u→v in quotient: each orbit reaching v either enters there or has unique immediately preceding quotient vertex, and acyclicity prevents double entry. Thus μ_v=d_v−Σ_{u→v}d_u. For any E of quotient vertices:
μ(E)=Σ_{v∈E,F(v) not in E}d_v−Σ_{u∉E,F(u)∈E}d_u,
undefined F counted as exit. This is exact, including cycle contraction. For true bad entrance endpoints, μ(E_bad)=q(r)−q(R); a union of contracted blocks containing bad or finitely censored endpoints gives an upper bound. Do not infer computability of full return graph (nonreturn may require an infinite argument) or assume ordinary even-target basin density equals shortcut density. Finite confirmed return edges can support conservative upper estimates, with cycle ambiguity handled explicitly. Exact flux removes overlap but no asymptotic estimate yet.
Prod3 replay execution 1539081f001942108e4d79c6277adbf2, rc 0; n≤8192, R=8,16,...,1024, 8 censoring windows. +:1084 checks; -:1076 checks, 8 vertices collapsed. Largest raw overcount + R512 t0 raw 57638 vs exact 7681; - R256 t0 raw 29295 vs exact 7937. This is reduction in raw count, not a convergence-rate result.
Replay code:
```python
from collections import Counter
def traj(n,s):
 seen=set(); out=[]
 while n not in seen:
  seen.add(n);out.append(n);n=(3*n+s)//2 if n%2 else n//2
  assert len(out)<10000
 return out,n
N=8192
for s in (1,-1):
 paths={n:traj(n,s)[0] for n in range(1,N+1)}
 checks=0; largest=(0,None); cycleblocks=0
 for R in (8,16,32,64,128,256,512,1024):
  I=set(range((R+1)//2,R))
  F={}
  for y in I:
   path,repeat=traj(y,s)
   ret=next((z for z in path[1:] if z<R),repeat if repeat<R else None)
   if ret is not None and ret in I:F[y]=ret
  # return to the band itself, not arbitrary values below R
  F={}
  for y in I:
   path,repeat=traj(y,s)
   ret=next((z for z in path[1:] if z in I),repeat if repeat in I else None)
   if ret is not None:F[y]=ret
  block={y:y for y in I}
  for y in I:
   a=y;seen=[]
   while a in F and a not in seen:
    seen.append(a);a=F[a]
   if a in seen:
    cyc=seen[seen.index(a):];root=min(cyc)
    for z in cyc:block[z]=root
  V=set(block.values());cycleblocks+=len(I)-len(V)
  edges={block[y]:block[z] for y,z in F.items() if block[y]!=block[z]}
  d=Counter();mu=Counter()
  for n in range(R,N+1):
   visits=[z for z in paths[n] if z in I]
   for v in set(block[z] for z in visits):d[v]+=1
   if visits:mu[block[visits[0]]]+=1
  incoming=Counter()
  for u,v in edges.items():incoming[v]+=d[u]
  for v in V:
   assert d[v]==mu[v]+incoming[v],(s,R,v,d[v],mu[v],incoming[v])
   checks+=1
  for t in (0,1,2,4,8,16,32,64):
   E={block[y] for y in I if 1 not in paths[y][:t+1]}
   exact=sum(mu[v] for v in E)
   flux=sum(d[v] for v in E if edges.get(v) not in E)-sum(d[u] for u,v in edges.items() if u not in E and v in E)
   raw=sum(d[v] for v in E)
   assert exact==flux and exact<=raw,(s,R,t,exact,flux,raw)
   checks+=1
   if raw-exact>largest[0]:largest=(raw-exact,(R,t,raw,exact))
 print('sign',s,'checks',checks,'cycleblocks_collapsed',cycleblocks,'max_overcount',largest)

```

## C. Odd-cycle valley product (cycle specialist)
Positive odd-only cycle with n_i>1, a_i=v2(3n_i+1), n'= (3n+1)/2^a, m odd steps, K=Σa. Let L(n)=ln((n+1)/(n-1)). Ascending a=1: log(1+1/(3n))=log(1+1/n)-log(1+1/n'). Descending a≥2: same log =log(1-1/n)-log(1-1/n')-log(1+(1-2^{2-a})/(n'-1)). Sum around cycle:
K ln 2 - m ln 3 = Σ_valley L(v)-Σ_peak L(p)-Σ_{a≥2} ln(1+(1-2^{2-a})/(n'-1)).
All dropped peak and descent penalties nonnegative. Every valley v is odd 3-unit and v≡3 mod 4, hence v≡7 or 11 mod 12. Its incoming descent exponent b is even≥2 if v≡7 mod12, odd≥3 if ≡11. Combining incoming penalty with valley factor yields (v+1)/(v−2^{2-b}), ≤(v+1)/(v−1) or ≤2(v+1)/(2v−1), respectively. For r distinct valleys ≥B, 1<2^K/3^m<product of r largest such factors from the two progressions. Strictness comes from positive peak log. Exact rational rejection, no logs needed. Refine by outgoing ascending run length u≥1: v2(v+1)=u+1 from n_j+1=3^j(v+1)/2^j; hence v≡2^{u+1}−1 mod2^{u+2}. Filter candidates per (u,incoming b parity) and use separate top-products. Known local-minima methods exist; no priority/novelty claim or universal exclusion. Need signed finite controls and comparison against existing W7 cycle gates.

## D. Uniform reverse-tree window obstruction (transport specialist)
For modulus q=3^10, U_0(r)=1; U_{h+1}(r)=U_h(2r)+indicator(2r≡s mod3) max_{z:3z≡2r−s mod q}U_h(z) (all indices reduced mod q). Positive inverse odd branch requires integrality and positivity; ignoring positivity only enlarges upper bound. Induction bounds depth-h reverse words for any target with residue r. Opposite signs reflect r→−r. Specialist exact JS BigInt finite DP k=10,h=256 yields max M=313746182085169257370521412730263, M*50^256<67^256. Therefore depth t=256m+r ≤M^m2^r ≤(2/(67/50))^255(67/50)^t. Number of positive starts hitting below integer B by t is ≤(B−1)Σ_{j=0}^t M^{floor(j/256)}2^{j mod256}, hence O(B 1.34^t). For B(X)≤X^β, t=floor(c ln X), density zero if β+c ln 1.34<1; fixed B permits c<3.41682208. This is an obstruction to using short-window convergence measurements, not an asymptotic upper bound on failure or proof of either sign. Independent prod3 replay pending at checkpoint.
Additional affine lower-barrier coupling: c_j/3^{O_j}=β_j≤2^{j−1}/3, monotone in j. For fixed parity word w, shift positive-start to a negative-start by minimal Δ in residue difference mod2^t with Δ≥2β_t; Δ<4·2^t/3 ensures every negative iterate ≥positive on that word. Conversely shift negative→positive by minimum nonnegative residue difference <2^t. Injective by word; difference in survival counts at cutoff X bounded by ceil(4·2^t/3) uniformly in time-varying lower barriers. Thus sub-full-period windows (2^t=o(X)) cannot asymptotically distinguish signs by lower-barrier survival. Review edge cases t=0, empty word.

## Next
Independent review of exact statements, signed controls, replay on prod3/vm1 and source dependency audit. Merge affine filter into W7 only after checking overlap; attempt uniform bounds on entrance-flux or annular max, not further fixed-residue searches. Valbuena remains unqualified. Coordination event was recorded but learning admission was withheld (xavi_wg_admission_unavailable), so no claim of WCAS production learning admission.
