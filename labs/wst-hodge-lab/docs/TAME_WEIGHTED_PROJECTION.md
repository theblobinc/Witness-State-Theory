# Weighted translate evaluation bridge

Let R be the ground ring and K an R-algebra, V an R-module, T_u the action on source classes, and P an R-linear evaluation into K. Suppose P(T_u v)=χ(u)P(v). For ground coefficients c_u, linearity gives
$$
 P\left(\sum_u c_u T_u v\right)=\left(\sum_u c_u\chi(u)\right)P(v).
$$
Here the coefficient on the right is mapped to K via the algebra map.

For the paired F4 character, c_u is the ground trace of d ψ(u), with ψ the inverse character. Under the trace expansion c_u maps to d ψ(u)+d² ψ(u)². Thus its effect on a projection is multiplication by
$$
 d\sum_u\psi(u)\chi(u)+d^2\sum_u\psi(u)^2\chi(u).
$$
At the representative character the two sums are respectively 1 and 0; at the conjugate they are 0 and 1; off the pair both vanish. This yields diagonal identity with coefficient d, conjugate identity with coefficient d², and exact cross-block zero. In the split F3 case, or the trivial F2 case, the normalized weight sum is directly 1 or 0. The previously qualified trace-dual multiplication-entry lemma converts representative output to the actual ground probe entries.

This is an algebraic adapter from action covariance and orthogonality to the premises of HodgeTamePackedAssembly. It does not assume an extension-field dimension count. The concrete F4 encoding must still be connected to the algebra instance, the five-axis character orthogonality instantiated and the actual geometric action bound. Compilation receipts apply only to the generic statements, not concrete rank blocks or geometry.

## Qualification

VM1 Lean 4.35.0 returned rc 0 in 4.799 seconds on the corrected import. All five declarations use only standard axioms; source and olean hashes were re-read independently. See [receipt](../witnesses/lean-tame-weighted-projection-qualification.json). No additional concrete rank or source-input block is counted.
