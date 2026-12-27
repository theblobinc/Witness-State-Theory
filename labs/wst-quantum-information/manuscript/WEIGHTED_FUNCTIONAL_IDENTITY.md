# Weighted functional polygon identity

A modern WSQIT extension motivated by the original APM weighted polygon and symmetry review. No legacy implementation is imported. Each ordered vertex couples a label, exact rational weight, and regular multivariate germ over Q(i), with a common ordered real-parameter reference point. Center and offset are rational. The observable is O = c - delta + sum_i w_i f_i. Construct the sum before canonicalizing to avoid intermediate-order-dependent degree limits.

The existing anchored, cyclic and dihedral profiles act on complete vertex records, not independently on coefficients or functions. Canonical bytes retain the reference point, profile, paired records, exact numerator/denominator and homogeneous leading type. Native WST scalar wire encoding is inherited from the current multivariate wire module. A content digest is not a proof of collision-free identity. This profile does not yet expose a decoder or authenticate external records.

Three separate relations:
1. Canonical witness identity: identical full canonical bytes.
2. Functional observable equality: the difference germ is identically vanishing.
3. Collapse equality: values at the shared reference point agree.

For weights (2,4,6), germs (x,y,xy) and (3x,0,xy+2y/3-2x/3) produce the same observable 2x+4y+6xy while remaining distinct witnesses. Comparing this observable with the identically vanishing germ at (0,0) instead yields equal collapse but a first-order residual. The direction (0,1) annihilates the second-order germ 2x^2 identically. Conventional numerals in these formulas denote decoded arithmetic, not native DUO wire tokens.

Proof boundary: finite-sum reindexing preserves the observable in the commutative additive group. The existing scalar Lean results establish elementary examples, not formal certification of this functional implementation. The targeted Python gate checks six orbit actions, exact functional equality and collapse-only collisions, directional order, Gaussian rational coefficients, and domain mismatch. Inherits degree and parameter limits from MultivariateWitness. No claim of physical chemistry, general analytic germs, or mesh/edge transport invariance. APM reference files remain unchanged.

Run: PYTHONPATH=. python3 verification/verify_weighted_functional_identity.py
