# Bigraded homological witness signatures

Module: `wsqit/bigraded_signature.py` — profile
`wsqit-bigraded-signature/v1`. Suite:
`verification/verify_bigraded_signature.py`. Kernel:
`formal/BigradedSignature.lean` (concrete arithmetic certificates
only).

## Construction

The input is the explicit diagram record of
`wsqit/jones_polynomial.py` (crossings with signs, strand sequences
of over/under passages). Per crossing, the 0-resolution is the
smoothing carrying the A exponent in that module's Kauffman bracket
(pairing index 0 for a positive crossing, index 1 for a negative
one); the 1-resolution is the other smoothing. The cube of
resolutions has, at each state, the tensor power of
V = Q[1] ⊕ Q[X] over the state's loops (1 in quantum degree +1, X in
quantum degree −1; loops are the connected components of the arc
connections composed with the state's smoothing pairings). The
differential is the signed sum of saddle maps — multiplication
m(1,1) = 1, m(1,X) = m(X,1) = X, m(X,X) = 0 for a merge saddle, and
comultiplication Δ(1) = 1⊗X + X⊗1, Δ(X) = X⊗X for a split saddle —
with the standard cube sign. Homological degree i is the number of
1-resolutions and quantum degree j is i plus the label degree, so
every saddle preserves j and raises i by one. Homology is computed
exactly over Q by exact rational rank computations per bidegree.

## The witness and its collapse

The bigraded homology rank table is the witness: a typed object that
remembers in which homological and quantum degrees classes live.
Its graded Euler characteristic Σ (−1)^i y^j rank Kh^{i,j} is the
collapsed observable — a single Laurent polynomial that forgets the
bigrading. The record carries the two as distinct parts
(`homology` / `normalized_homology` versus `euler_terms` /
`normalized_euler_terms`) and never identifies them: the trefoil and
its mirror have distinct normalized witness tables
({(0,1), (0,3), (2,5), (3,9)} versus {(−3,−9), (−2,−5), (0,−3),
(0,−1)}, all ranks 1), so the witness detects the chirality of the
pair in a way no single collapsed number states. Writhe
normalization shifts (i, j) by (−n₋, n₊ − 2n₋); unnormalized and
normalized tables are likewise kept distinct.

## What is verified, and what is not

Gates (targeted suite, plus the preceding Jones, polygonal-linking
and twisted-homology regressions when run on prod4): d² = 0 exactly
over Q on all eight test diagrams; unknot {(0,−1), (0,1)};
two-component unlink {(0,−2), (0,0)×2, (0,2)} — the tensor square of
the unknot table; both R1 kinks normalize exactly to the unknot
table; the trefoil, mirror trefoil, and Hopf tables above; and the
graded Euler characteristic of the homology equals that of the chain
groups and equals the independent state sum
Σ_s (−1)^r y^r (y + y⁻¹)^{loops(s)} computed from the Jones module's
own loop counts — the chain-level identity that ties this
categorification to the bracket state sum of queue item 3, whose
decategorified shadow it is.

Limitations: homology is over Q only — no integral homology, hence
no torsion information, which is part of what a full Khovanov
witness would carry. The cube is exponential and diagrams are
capped at 10 crossings. The Euler characteristic here is stated as
the chain-level state sum in this module's resolution and grading
conventions; converting it to the Jones polynomial of queue item 3
in the standard variable requires the usual change of variables and
overall normalization, and is not asserted as a term identity in
this note. This is not full harness qualification.
