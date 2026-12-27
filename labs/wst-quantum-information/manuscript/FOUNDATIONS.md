# Foundations and verification boundaries
W=(D,x,A,~,O,Pi), following WST Rev39 chapter 9 section 9.1. D specifies Hilbert space dimensions, basis and coefficient carrier; x is a density matrix; A requires Hermiticity, positive semidefiniteness and trace one; equivalence is density operator equality in a fixed basis; O is a declared observable; Pi stores evidence with scope and method.
Pure kets differing by global phase induce the same density matrix. Do not quotient relative phase or distinct correlated states. Composite systems use ordered tensor factors (big endian). Partial trace is an observable collapse: Bell plus/minus share both local marginals but have opposite XX correlations.
Pauli strings form an orthogonal basis: rho = 2^-n sum_P Tr(rho P) P. Full coordinates reconstruct rho in exact mathematics; floating implementation is approximate. The 3D display is not injective and polygon adjacency is layout, not physical coupling. A qubit is the ordinary Bloch ball; general qudit admissibility is not a Euclidean ball.
Kraus maps are CPTP when sum K†K=I; implemented numerical checks are approximate. POVM probabilities are Tr(rho E); no measurement update is claimed. Negativity detects NPT entanglement, not all entanglement. Entropy uses log base 2. Dense scaling is exponential.
Exact codec stores rational real/imaginary components, dimensions and basis; canonical decode/encode checks do not establish physical validity. Formal scope: Lean proves abstract codec transport and a finite label counterexample only; subsequent tasks should prove matrix-level Bell, trace, positivity and channel claims in Mathlib.
## Roadmap
1. Matrix-level Lean formalization and exact algebraic carrier for sqrt(2).
2. Measurement instruments, Choi matrices, stabilizer circuits and recovery.
3. Sparse/tensor-network implementations, independent cross-checks and resource benchmarks.
4. Variable-dimensional geometry with explicit incidence and projection contracts.
5. Experimental validation and comparison against established quantum toolkits.
