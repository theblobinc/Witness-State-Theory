# Collatz density route: component decomposition and reciprocal gate

2026-12-31 | independent ChatGPT coordination contribution to Muse/WCAS | conditional research, not qualification.

## Inputs to qualify independently
- Existing DENSITY-ROUTE-BRANCH-20261231.md: Mazur almost-bounded natural-density assertion yields q(M) -> 0 for q(M)=limsup_X X^{-1} #{1<=n<=X : min_{k>=0} T^k(n)>=M}. T is ordinary positive Collatz.
- Lucas Valbuena, https://github.com/x1xhlol/collatz-two-coordinate-obstruction : reports natural density d_a of B(a)={n: T^k(n)=a for some k>=0} for every a, and d_a >= 3/(128 K_seed a) for every 3∤a, for one fixed positive integer K_seed. Repository reports Lean checks; these are external claims, not independently replayed in WCAS or the leaf environment. Verify exact definitions, constants, pinned project and axioms before use. In particular do not treat K_seed as numerically known.

## A. Exact finite-threshold density (conditional on existence of d_a)
If two basins intersect, a common start hits both, so one target hits the other. The upstream basin is contained in the downstream one. Otherwise the basins are disjoint. Thus for each integer M>=1, remove proper sub-basins from the finite family B(a), 1<=a<M, and identify equal basins. Choose representatives A_M of the remaining distinct maximal basins. The complement is exactly {n:min T^k(n)>=M}. It has ordinary natural density
q(M)=1-sum_{a in A_M} d_a.
No quantitative rate follows from this finite formula alone, and deciding containment is not automatically a bounded computation.

## B. Orbit components carry a countable probability distribution
Define n~a iff T^i(n)=T^j(a) for some nonnegative i,j; transitivity follows by aligning the two forward times on the middle trajectory. Let C be a component, r=min C. Let U_C,M be the union of B(a) for a in C, a<M. It is a finite union of nested-or-disjoint basins, hence has density. U_C,M subset C and C minus U_C,M is contained in the min>=M tail. Therefore limsup and liminf densities of C differ by at most q(M). Under the Mazur limit, each C has natural density d(C). The finitely many components with r<M cover every start whose trajectory attains a value <M, so their combined density is >=1-q(M). Consequently sum_C d(C)=1. This establishes tightness of component densities, not uniqueness.

## C. Uniform reciprocal lower bound
Every component minimum r is odd, since positive even r has successor r/2 in the same component. If 3∤r use a=r. Otherwise take a=(3r+1)/2^v, v=v2(3r+1)>=1. Then 3∤a, a belongs to C, and r<=a<=2r. Thus B(a) subset C and
d(C)>= 3/(256 K_seed r).
Set c=3/(256 K_seed). In fact the sharper component-specific bound is 3/(128 K_seed a).
Distinct components disjoint; all starts in a component of minimum r>=M have individual orbit minimum >=M. Taking finite sums then limits gives
q(M) >= c sum_{r>=M} 1/r,
where the sum is over component minima, and sum_r 1/r <= 1/c.
If a least counterexample N exists it is the minimum of a component distinct from the component containing 1: these components cannot coalesce with the known 1-4-2 cycle. So q(N)>=c/N.
A clean sufficient closure criterion: given an independently verified cutoff B such that every n<B reaches 1, prove M*q(M)<c for every integer M>=B. Then a least counterexample N>=B is impossible. Merely q(M)->0 is inadequate; even q(M)=o(1/M) only bounds possible least counterexamples past an unknown threshold, unless that threshold is effectively covered. A sparse set of hypothetical component minima can have convergent reciprocal sum. No cycle exclusion or universal descent is proven here.

## D. Recommended independent lane
Pin and audit Valbuena's exact lower-density theorem and the uniformity of K_seed; separately audit Mazur. Then formalize the nested-or-disjoint identity and the finite-union squeeze using a natural-density library. Route rate research to a uniform explicit tail estimate valid above a verified cutoff (or find an independent obstruction). Do not re-run bulk trajectory search for this gate. External reported Lean verification is not a local qualification receipt; submission hold remains in force.
