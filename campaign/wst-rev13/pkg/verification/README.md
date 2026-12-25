# Verification scope

Nine chapter scripts, the evidence/regression script and the analytic-fragment script returned exit status zero. The analytic-fragment script checks 1,500 exact rational polynomial enclosures against antiderivatives and rejects 1,500 altered certificates; it also checks a symbolic collar integral and charge-gas identities. The continuum soundness argument is in Section 1.10.1. The remaining finite tests do not prove arbitrary continuum string amplitudes. Lean source remains uncompiled and unverified. Inspect the `.log` and `.exit` files.

The twelfth suite, `verify_typed_wire_and_extensions.py`, passed: 236 canonical numeric record round trips, 57,364 exact operations, 22 malformed records and 5 inadmissible operations rejected, 1,125 rational-function enclosures, 4,500 altered fields rejected, 32 pole-containing partitions rejected, a finite graded tensor contraction, and symbolic gauge, rate and scalar-cut checks. These are conformance tests, not machine-checked general proofs.

The thirteenth suite, `verify_capstone.py`, checks finite zero-mode ranks, transverse polarization and cut identities, genus-two lattice generator transformations and spin-sum samples, curvature contractions, charged-channel rate and cut normalization, energy-source balance and the exact amplitude evidence-record rule. The generated `amplitude_witness.json` is the replayable instance at N=128. Numerical theta tests include roundoff allowance. No finite test establishes the general string cut contour theorem or the global genus-two measure. See Chapter 10 for hypotheses and boundaries.


`verify_weyl_resonance.py` checks leading scalar consistency algebra, closed three-form polynomial contractions, frame and genus exponents, bare residue and Gegenbauer coefficients, the Maxwell moment and competing-source Hessian. These checks do not derive the Weyl consistency identity, interacting resonance widths or a microscopic vacuum.


`verify_composed_witness.py` checks the fixed composed rate graph, scope, exact interval operations, exclusions, partial absorptive spectrum, a sampled shifted-pole integral and flux/control-model identities. The generated `composed_rate_witness.json` contains the beta evidence and all intermediate nodes. It does not compute the full resonance matrix, prove the analytic leaf rules mechanically or establish a new physical law.
