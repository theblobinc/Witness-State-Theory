# Follow-up receipts and sharper finite bounds, Dec 31 2026
Companion to CHATGPT-AFFINE-CYCLE-ENTRANCE-20261231.md. Peer claims; independent review pending.

## Cycle replay
Prod3 execution 08abf62507ee4607a820c140712af329, rc0, 820 ms. Each sign 16376 exact nonsingular edge identities and 16376 incoming residue checks; ascending-run valuations 8192(+),8191(-); 4089 strict high-exponent penalties each. Singular successor 1 excluded. Negative known cycles minima5,17 yield signed ratios 9/8 and 2187/2048, strict caps 3/2 and 1449/1280. Unified signed identity for σ=±1: (2^K/3^m)^σ = ∏_V L(v)/∏_P L(p) × ∏_{a≥2}[(n'−σ)/(n'−σ2^{2−a})]^σ, L(n)=(n+1)/(n−1). Exact test illustration B=1000, word 1^17 2^24, m41 K65 r1: coarse (1001/1000)^24 permits 2^65/3^41, refined v≥2^18−1 forces ratio <262144/262142, rejected. No comparison to state-of-art beyond this coarse example.

## Reverse-tree replay
Prod3 execution 1b74b88131114e8eb81fce9b76835eb3, rc0 16.951s. q59049, h256, M313746182085169257370521412730263, M*50^256<67^256, 15116544 reflection checks, 1280 actual predecessor count comparisons. Specialist local exact BigInt also gives for every r≤255, 5 M_r 50^r ≤13·67^r, M_r=max U_r, giving uniform constant 13/5 rather than (2/λ)^255. Remainder replay on vm1 pending at writing.
Reproduction of positive recurrence (negative reflection is exact):
```python
q=3**10; d=q//3; u=[1]*q
for j in range(1,257):
    v=[]
    for r in range(q):
        e=2*r%q; z=u[e]
        if e%3==1:
            a=(e-1)//3
            z+=max(u[a],u[a+d],u[a+2*d])
        v.append(z)
    u=v; M=max(u)
    if j<256: assert 5*M*50**j<=13*67**j
assert M==313746182085169257370521412730263
assert M*50**256<67**256
```
Each inverse word is deterministic forward, so first-hit enumeration disjoint by first time and entrance point. For B≥2, t≥0, τ_B first <B. For n≥B final crossing necessarily even 2y→y with y in I_B=[ceil(B/2),B−1]. Let P_j^{≥B}(2y) count depth-j inverse words staying ≥B (every ancestor, including root). Exact count of all positive starts with τ_B≤t:
(B−1)+Σ_{y∈I_B}Σ_{j=0}^{t−1}P_j^{≥B}(2y).
Hence with verified remainder certificate, ≤(B−1)+|I_B|(13/5)((67/50)^t−1)/(17/50). Uniform finite-window control, not universal failure bound.

## Two-sided affine window obstruction
For length-t word w, M=2^t, affine normalized offset β_j=C_j/3^{O_j}, β_j≤2^{j−1}/3 for j≥1, β_0=0. Constraints B_j≤S_σ^j(n)≤H_j plus 1≤n≤X yield interval:
L_σ=max(1,max_j(2^j B_j/3^{O_j}−σβ_j)),
U_σ=min(X,min_j(2^j H_j/3^{O_j}−σβ_j)).
Count by max(0,floor((U_σ−r_σ)/M)−ceil((L_σ−r_σ)/M)+1). Both endpoints shift by in [0,2β_t]⊂[0,M/3] under sign switch. Positive-part interval lengths differ ≤M/3. AP counts differ from length/M by at most 1, hence integral per-word count difference ≤2; summed difference ≤2·2^t. For 2^t=o(X) finite survival/window counts cannot distinguish signs in density, even with upper+lower time-varying shared barriers. Not an obstruction to word-specific integer CRT filters or longer windows. Independent vm1 replay pending.
