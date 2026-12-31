# H3 transfer-output finite probes — the m=1 chain tuple at the smallest host parameters

Work_id: `hodge-q7-h3-transfer-probes-20261230` (queue item Q7 of
`docs/BACKEND-WORK-QUEUE-20261230.md`). Date: Dec 30, 2026.

Scope: finite instances only. This record constructs the m=1 chain
tuple of H1's host family at the smallest host parameter t = 1 for
every host the tree's data makes constructible, evaluates the m=1
gate f_1 = 0 in each case, and records precisely why t >= 2 is not
constructible from tree inputs. NO general transfer proof is claimed
or implied; nothing here discharges H1, any leaf, R3.H2, or the root.
All identifications are at the level of the classical dictionary of
`docs/R3-HALF-DEFECT-BOUND-20261230.md` §1 (W = middle rational Hodge
classes; bA = ambient-bounding classes; bY = 0 in homology; S =
classes supported on SmallSupport subsets), the same flagged input the
source-side instantiation of
`docs/R3-HALF-DEFECT-F1-GATES-FERMAT114-20261230.md` §2.2 used. The
shell's chain-level finranks are formal objects (Chain groups are
finitely supported functions on simplices of HSpace) and are not
directly computable; the dictionary level is the level at which every
finite computation in this line has been done.

## 1. Feasibility scope

H1 (reduction `wp-hodge-conjecture.R3.H2.R1.H3.R2`, read at source)
quantifies over t > 0, the ambient A = sg(E, 4t+1) with E the Fermat
cubic curve, and smooth projective Y ⊆ A of dimension 2t; z(m) is the
tuple p at the m-th Segre powers with degree parameters (2mt, mt).
The smallest case is t = 1: A = E^5 Segre-embedded in ℙ^242
(N = 3^5 − 1 = 242), Y a smooth projective surface, and z(1) is taken
at (d, k) = (2, 1) in Chain 2.

The hosts constructible exactly from tree data at t = 1 are the
images of E^2 in E^5 under the embeddings the Fermat cubic's own
arithmetic supplies: E has complex multiplication by
K = ℚ(ζ_3) (End⁰(E) = K; the automorphism (x : y : z) ↦ (ζ_3 x : y : z)
preserves z_0^3 + z_1^3 + z_2^3 = 0), so the group homomorphisms
E^2 → E^5 are exactly the 5×2 matrices over K, and every such matrix
of K-rank 2 with an injective first pair of rows is a closed
embedding of the abelian surface E^2. Three representatives are
probed (§3), plus one degenerate control. Any other smooth projective
surface in E^5 (a K3 surface, a surface of general type, an elliptic
surface) would require equations and a Hodge lattice that no tree
document supplies; those hosts are recorded as not constructible
here, with the missing input being the surface itself.

At t >= 2 the item is NOT CONSTRUCTIBLE from tree inputs, for a
definitional reason, not a computational one: the probe would need a
specific smooth projective 4-fold Y ⊆ E^9 together with its rational
(2,2)-Hodge lattice and its support filtration (which (2,2) classes
are supported on subsets of dimension <= 2), and no such object
exists in the tree — the H3 transfer output for the Fermat-114 class,
which is what would supply it, is exactly the missing datum named in
the f1-gates record §2.1. The two mechanisms that decide t = 1 (§3)
both fail at t = 2 in general: (C1) fails because the middle classes
of a 4-fold are (2,2) classes, not divisor classes, so Lefschetz
(1,1) does not apply; (C2) becomes the Hodge-type content itself,
because a (2,2) class is not in general supported on a surface inside
Y. The ambient character spaces at t = 2 are small (dim H_4(E^9) =
C(18,4) = 3060); the obstruction is the absence of Y, not size.

## 2. The exact model

Rational (1,1) classes on E^n are exactly the Hermitian n×n matrices
over K (ℚ-dimension n^2): dim H_2(E^n; ℚ) = C(2n, 2), the (1,1) part
has ℚ-dimension n^2, and ρ(E) = 1, ρ(E^2) = 4 in this model, matching
the Néron–Severi ranks of the Fermat cubic and its square. For an
embedding Φ: E^2 → E^5 given by a 5×2 matrix M over K, the pullback
on (1,1) classes is H ↦ M* H M (conjugate transpose over K), and

    dim (W ⊓ bA) = dim NS(E^2) ⊗ ℚ − rank_ℚ(Φ* on Hermitian classes) = 4 − rank,

because i_* α = 0 holds exactly when α annihilates the image of Φ*
under the nondegenerate Poincaré pairing, and pullback preserves
Hodge type, so only the (1,1) part of H^2(E^5) (ℚ-dimension 25)
pairs with W.

For S: SmallSupport N k Z (statement module, read at source) is
ProjAlg Z together with complex dimension <= k. At k = 1 the
small-support subsets of a surface Y are its curves and points, so
the homology image of S contains the fundamental class of every
curve in Y — in particular every divisor class, since a divisor on a
surface is a curve. On Y = E^2 the four classes F_1 (fibre of the
first projection), F_2 (fibre of the second), Δ (the diagonal), and
Γ_ζ (the graph of multiplication by ζ_3, an automorphism of E) are
fundamental classes of curves; their exact ℚ-span is computed in §3.

The m=1 gate of H1 is 2 f_1 + c_1 < h_1 with h_1 − c_1 = 1
identically (f1-gates record §3), i.e. the gate is f_1 = 0.

## 3. Results (exact, cross-node byte-identical)

Script `results/h3-transfer-m1-probes-compute-20261230.py`, run on
prod3 and vm1; outputs byte-identical, sha256
`1e8827c426e4d0620637ae5db7beb01f9e35f5dee2fa076d1560e788947d69dc`,
landed as `results/h3-transfer-m1-probes-20261230.json`. No prod4
compute.

Per case (M = the 5×2 matrix over K defining Φ: E^2 → E^5):

| case | embedding | K-rank of M | rank_ℚ Φ* on (1,1) | dim (W ⊓ bA) |
|---|---|---|---|---|
| A_coordinate | (x, y) ↦ (x, y, 0, 0, 0) | 2 | 4 | 0 |
| B_addition_graph | (x, y) ↦ (x, y, x+y, 0, 0) | 2 | 4 | 0 |
| C_cm_twisted_graph | (x, y) ↦ (x, y, ζ_3 x, ζ_3^2 y, x+y) | 2 | 4 | 0 |
| D_control_degenerate | (x, y) ↦ (x+y, x+y, 0, 0, 0) | 1 | 1 | 3 |

Cases A, B, C are admissible hosts (M of K-rank 2, first two rows the
identity, so Φ is a closed embedding and Y = E^2 is smooth
projective of dimension 2 in E^5). In each, Φ* is surjective onto the
(1,1) classes of Y, the pushforward i_* is injective on NS(Y) ⊗ ℚ,
and dim (W ⊓ bA) = 0, so f_1 = 0 by the bA side alone. Case D is a
control, not a host: its image is a curve, it fails the dimension
requirement of H1, and it is recorded because the machinery detects
it — pullback rank 1 and a 3-dimensional kernel — showing the rank
computation is not vacuously returning the surjective answer.

S-side, on the same hosts: the four curve classes F_1, F_2, Δ, Γ_ζ
have exact ℚ-span of rank 4 = dim NS(E^2) ⊗ ℚ, so the homology image
of S equals the homology image of W, and the image of W ⊓ bA in the
quotient by bY ⊔ S is zero for the second, independent reason that
every W class is a divisor class and every divisor is supported on a
1-dimensional (SmallSupport, k = 1) subset.

The m=1 tuple at t = 1, all admissible cases: h_1 = 4 (the middle
rational Hodge dimension of E^2), u_0 = 1, u_1 = h_1 − 2 u_0 = 2
(nonnegative, so the host's h-sequence is admissible through m = 1),
c_1 = u_1 + u_0 = 3, f_1 = 0, and the gate reads 2·0 + 3 = 3 < 4:
the m=1 gate HOLDS at t = 1 for every constructible host, by two
independent mechanisms.

## 4. What this does and does not say

This is the audit's classical t = 1 claim (f1-gates record §4: f_1 = 0
is forced in the classical t = 1 case by (C1) + (C2)) turned from a
citation into a computation on the constructible hosts: (C1) is
Lefschetz (1,1) at dim Y = 2, and (C2) is automatic at k = 1 because
divisors are 1-dimensional supports — the S-side rank computation
above is exactly that automaticity, verified rather than asserted.
The specification is sharpened in one place: whatever host the H3
transfer uses for the Fermat-114 exceptional class, if it uses t = 1
then its m=1 gate is already discharged by this mechanism and the
transfer's remaining content sits at m >= 2 or at the shell's chain
level; if it uses t >= 2, the host itself is the missing input and
must be produced explicitly, since neither t = 1 mechanism is
available there. The named missing datum of the f1-gates record §2.1
— the specific (t, Y) the transfer chooses for this class — remains
missing: these probes cover the t = 1 stratum of the host family,
they do not identify the transfer's host. H1, H3, every leaf, R3.H2,
and the root remain open and untouched.

## 5. Receipts

- Compute script: `results/h3-transfer-m1-probes-compute-20261230.py`,
  sha256 `85b78ca751a44038032c5570e16eac2f3b56e1735305313e4e767f4b6c6ab13f`
  (stdlib only, exact ℚ(ζ_3) arithmetic; recurrence-share copy under
  `q7-h3-probes-20261230/`).
- Results: `results/h3-transfer-m1-probes-20261230.json`, sha256
  `1e8827c426e4d0620637ae5db7beb01f9e35f5dee2fa076d1560e788947d69dc`,
  byte-identical on prod3 and vm1.
- Queue: item Q7 of `docs/BACKEND-WORK-QUEUE-20261230.md`, claimed
  2026-12-30 23:32 -0700, marked DONE on completion.
