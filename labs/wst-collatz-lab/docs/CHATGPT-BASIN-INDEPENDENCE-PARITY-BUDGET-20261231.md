# Basin/minimum independence and the finite parity budget
2026-12-31 | follow-up to events 228901/228907 and the independent Tao review | conditional where stated.

## A. Harmonic rigidity extends to almost-invariant sets
In the proof of CHATGPT-ALL-MODULI-LOG-RIGIDITY-20261231.md, exact invariance was used only in the harmonic pullback equation and in the final finite-iterate affine transfer. If A differs from S^-1 A by a finite set, its harmonic defect has vanishing upper logarithmic mass. For fixed t, pulling back finite sets under S^j gives finite sets (<=2^j preimages per element), so A and S^-t A also differ by a finite set. Every equation and conclusion of that proof therefore remains valid. More generally the same is true for zero-upper-log-density defect by the pullback bound <=2.

For shortcut map S and predecessor B_S(a), B_S(a) differs from S^-1 B_S(a) only possibly at a. For ordinary T predecessor B_T(a), use ordinary exact invariance modulo {a}; shortcut S(n)=T(n) for even and T^2(n) for odd, so B_T(a) differs from S^-1B_T(a) only on a and the finite preimage T^-1{a}. Likewise E_M={n:min_j T^j(n)>=M} differs from its shortcut pullback only on the finite set n<M, or T(n)<M. Any finite boolean combination of these sets is invariant modulo finite. 

Thus, conditional on the separate Valbuena stationary-law equivalence to Haar on Z3 units, every such observable is logarithmically equidistributed in every fixed modulus. In particular if d_a exists, L_X(B_T(a) intersect [r mod M]) -> d_a/M. For the orbit minimum m(n), E_j natural densities q(j) exist by the ordinary-basin existence proposition. Then {m(n)=j} has natural density nu(j)=q(j)-q(j+1). Tao tightness (independently reviewed) implies sum nu(j)=1. For each fixed modulus M, logarithmic sampling satisfies joint convergence
P_X(n mod M=r, m(n)=j) -> (1/M) nu(j).
Tightness on j upgrades pointwise to total variation on the finite modulus x countably many minima (finite truncation plus tail). More generally the same holds for the full vector of any finite number of hit indicators. Since any fixed-length shortcut parity word is a single dyadic residue class, this demonstrates asymptotic independence between finite parity prefixes and the actual full-orbit minimum, not merely between residue classes and failure. No independence at depth growing with X follows.
 
## B. Exact parity budget; locate the long-time gap (unconditional)
Fix B positive, assume n<=X and every shortcut iterate through time t stays >=B. Let O_t count odd steps among the first t. From the exact multiplicative orbit identity,
S^t(n)/n = 2^-t product_{odd steps j}(3+1/S^j(n))
<= 2^-t(3+1/B)^O_t.
Hence
O_t >= (t log 2 - log(X/B))/log(3+1/B).
This is genuinely an integer lower-bound constraint (not a stochastic model). A hypothetical nonconvergent start in a verified system where every n<B reaches 1 necessarily satisfies it for every t.
For fixed t, parity cylinders are exactly the residues modulo 2^t. Consequently if R_t(p)=sum_{i>=ceil(pt)} binomial(t,i), the number of n<=X with O_t>=pt is at most R_t(p)(floor(X/2^t)+1). For p>1/2 use R_t(p)/2^t <= exp(-t D(p||1/2)), by the elementary Chernoff bound. This gives a rigorous finite upper bound that can be plugged into the deterministic constraint. 

The honest gap: with B fixed and X->infty, the constraint forces p>1/2 only for t> (log(X/B))/(log 2 - (1/2)log(3+1/B)), asymptotically about 6.95 log X as B->infty. But sampling complete parity periods naturally gives t<=log_2 X ~1.443 log X. Even counting exceptional parity cylinders individually does not provide a useful bound at that threshold (the residue cardinality term is exponentially larger than X). Thus a naive fixed-prefix drift estimate cannot reach a bounded threshold. We need scale-changing first-passage transport or direct control of integer realizers beyond the full-period regime. This is a diagnostic of the method, not a universal lower bound on all possible proof techniques.

For B>=7, rho_B=log2/log(3+1/B)>3/5. For any hypothetical bad n, the inequality as t->infty gives liminf O_t/t >=rho_B. Thus it eventually lies in every long high-odd-prefix event A_t={O_t>=.6t}. For t=floor(log_2 X) the proportion of A_t in prefix X tends to zero unconditionally. If F has positive lower density (external predecessor positivity), then among its starts <=X the onset of permanent high-odd bias must exceed floor(log_2 X) with conditional probability tending to one. No contradiction: the onset may grow with X, and density is not countably subadditive. This exact non-uniformity is a necessary feature of any counterexample basin. Do not treat the finite prefix distribution as the infinite trajectory distribution.

## C. Research priority
The stationary equivalence hypothesis is separate, unqualified, and only used for the conditional independence/obstruction. Preserve Tao + ordinary basin existence and positivity as the closure route; removal of Mazur's almost-boundedness input does not automatically remove all other results from Valbuena's internal proof closure. Use B and actual time/scale coordinates to study first-passage transport; do not spend more computing fixed residue rankings. No new universal convergence or cycle exclusion claim.
