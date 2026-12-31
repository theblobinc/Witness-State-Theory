# Component recovery along forward orbits and annular occupation moments
2026-12-31 | ChatGPT follow-up after independent density and rigidity reviews

## Inputs
Use ordinary positive Collatz T, B(a)={n:T^j(n)=a for some j>=0}, d_a=natural density B(a) from reported Valbuena ordinary proposition (existence only here). Tao + that existence gives q(M)->0, component natural densities d(C), and sum_C d(C)=1 by independently reviewed route. For exclusion of even a single divergent component, use reported predecessor positivity for at least one member of every component (choose an odd unit successor if necessary). No K_seed value, no Mazur almost-boundedness assumption, no stationary-law equivalence. All Valbuena inputs remain unqualified. This is distinct from the author's *weighted* raw occupation lower/excess theorem; we use ordinary unweighted d_a and positive moments.

## 1. Component mass recovery
For any a in an orbit-coalescence component C, B(T^j a) form an increasing sequence and union is C: by definition each start in C reaches a common forward point with a. Density continuity does not automatically follow from this union. Instead fix M. Every b in C with b<M has some common forward point with a; finitely many b, so choose J_M such that every such b reaches T^J_M a. All starts in C with orbit minimum <M then belong to B(T^J_M a). Hence C minus B(T^j a) is contained in E_M={n:min T^i(n)>=M} for j>=J_M. Therefore
0<=d(C)-d_{T^j a}<=q(M) for all j>=J_M.
Since q(M)->0, lim_j d_{T^j a}=d(C). The argument works for any forward orbit; in a periodic component density equals d(C) at each cycle point. In a nonperiodic component the orbit has no repetitions and tends to infinity (finite bounded sets cannot be visited infinitely often without a repetition). The recovered limit also holds along its odd accelerated subsequence. This is a true countable-to-finite approximation using tightness, not an unsupported exchange of density and infinite union.

## 2. Annular moment obstruction for divergence
Call a component divergent if its common forward tail is nonperiodic. Each such component has an odd accelerated orbit u_i with max upward step u_{i+1}=(3u_i+1)/2^{v2(3u_i+1)} <= (3u_i+1)/2. Odd successors are units mod3. For any integer R sufficiently large, first crossing of R on this tail has odd target a_R with R<=a_R<=(3R+1)/2; the crossing index tends to infinity as R->infinity. By component recovery, d_{a_R}->d(C). For different divergent components these selected targets are distinct.

For any real p>0 define the finite integer occupation moment
A_p(R)=sum_{R<=a<=(3R+1)/2, a odd, 3∤a} d_a^p.
For any finite family of divergent components, take R sufficiently large to select a distinct crossing target for each; liminf A_p(R)>= sum of their d(C)^p. Supremize over finite families:
liminf_{R->infinity} A_p(R) >= sum_{C divergent} d(C)^p.
For p=1 RHS is the entire natural density of divergent starts: by tightness the components' masses sum1, so any union of components has density equal to its summed mass (finite sums give lower bound, finite complement sums upper bound). For p>1 RHS is a summable higher moment of divergent component masses; for 0<p<1 the lower bound allowed infinity.

Consequences: if liminf A_p(R)=0 for any one p>0, every orbit is eventually periodic, because positivity makes any divergent component give a strictly positive term. It would suffice to prove this on an unbounded sequence of annuli; no effective rate or numerical floor is needed. A stronger sufficient condition is sup_{odd units a in band} d_a ->0 along an unbounded sequence (one selected target already contradicts divergence). The annular moment is an independent target, not a theorem that it decays; eventual periodicity does NOT automatically give that decay, because deep predecessor trees may carry large basin densities. In particular no reverse implication claimed. Nontrivial cycle exclusion remains separate. For p=1 one can also use a fixed-ratio band slightly above 3/2 diameter; no claim of optimal band width.

## 3. Analysis strategy and limits
Investigate unweighted band moments, especially p in (1,2), to avoid having to match the entire weighted occupation coefficient 1/log(4/3) of Valbuena's raw trace. Its reported stationary density L^p result is a Haar-space estimate, not an integer sampling estimate, and cannot be substituted for A_p. An actual bound on arithmetic d_a, or a comparison to certified integer trace moments with correct convention and cycle factors, is required. Do not infer A_p from finite-cutoff experiments (all positive starts in range are previously known convergent). This is a conditional criterion for the divergent part only, not a complete solution or a claim of novelty over existing literature.
