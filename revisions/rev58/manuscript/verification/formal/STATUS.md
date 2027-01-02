# Formalization status

**Current status (reconciled 2026-12-11, Rev 36 item F3).** All five
formal sources are **compiled and verified** under the current pin —
Lean 4.35.0, Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679 — on
prod4: toolchain-port job 20261210T033607Z-b5aaab4099 and the Rev 16
release-gate recompile job 20261210T044945Z-a052a65705 both recorded
exit code 0 for every source, and the sources are byte-identical since
that gate (`release_manifest.json`: `"lean_compiled": true`;
`verification/environment.txt` carries the same pin). The per-source
paragraphs below that describe a source as "uncompiled and unverified"
or "drafted and uncompiled" are the pre-compilation drafting notes of
Rev 13/Rev 14, retained as history; they are superseded by the
compilation receipts at the end of this file (the first compilation,
under the superseded pin Lean 4.19.0 / Mathlib c44e0c8ee63c, was job
20261210T001610Z-c086d14676). No status statement elsewhere in the book
should be read as claiming the sources are uncompiled.

`WitnessCore.lean` is a first Lean 4/Mathlib formalization source for the
algebraic transport, quotient and projection statements. It is not a claim
of compiled verification. The release environment does not contain Lean,
Lake or Mathlib, so the source is **uncompiled and unverified**. It may need
minor elaboration or library-compatibility fixes. There are no `sorry`
placeholders or extra asserted axioms in this source; this does not substitute
for running the kernel. The contraction and closed-range results are proved
in the manuscript but are not formalized here. Full BRST/string theory is
outside this formal source.

To validate in a configured Mathlib project, copy the file into the project
and run `lake env lean WitnessCore.lean`. Archive the compiler version, exact
Mathlib commit, output, and exit status before promoting the formal status.

`WireKernel.lean` supplies a dependency-light typed semantic admission fragment
and transport theorem; it deliberately does not formalize ASCII tokenization,
the bijective offset grammar, the continuum proof, or the full BRST complex.
It is also **uncompiled and unverified**. The `lean-toolchain` file pins a
candidate compiler for this standalone source, not a Mathlib commit for the
larger `WitnessCore.lean`. A local executable search found no Lean or Lake;
a toolchain retrieval probe to GitHub failed with DNS resolution failure.
Run `lean WireKernel.lean` with the pinned toolchain and retain the output
before changing its status. The separate Mathlib-dependent file still needs
a compatible, pinned Mathlib project.

`ZeroTypeKernel.lean` (added in Rev 14, Tier Z4) formalizes the zero-type
core of Sections 11.1.3-11.1.4: the finite zero type (integer order,
nonzero rational leading coefficient) with its product, reciprocal,
nonzero-scale and square type maps; the many-to-one witness for
multiplication and the sign-loss witness for squaring; the full zero
type (finite / identically zero / flat) with the collapse map as a
partial value and the proof that distinct types collapse to 0; and a
soundness theorem (Proposition 11.1b, kernel form) for typed
expressions over an abstract germ carrier, relative to stated
germ-operation hypotheses. It is **drafted and uncompiled**: it was
written in an environment with no Lean or Lake, has had hand
type-level reasoning only, and may need minor elaboration fixes on
first compilation, as `CompositionKernel.lean` did. Compilation in the
pinned Mathlib project on prod4 is queued; no kernel-verification
claim is made for it until a compilation receipt is recorded.

`CompositionKernel.lean` adds candidate rational interval addition,
nonnegative multiplication, intersection and strict-upper-exclusion soundness
lemmas for Chapter 11. It is Mathlib-dependent, not an ASCII parser or an
analytic-leaf proof. The composition executable is Python; no Lean result
is claimed. Neither Lean nor Lake is installed in the release environment.
To validate, run `lake env lean CompositionKernel.lean` in a pinned Mathlib
project and retain the compiler output. The proof-assistant status remains
**uncompiled and unverified** until an actual compilation succeeds.

`GeneralCompositionKernel.lean` (added in Rev 14, Tier T1.2) is the
general-sign counterpart of `CompositionKernel.lean`: it defines the
interval operations and soundness lemmas for every rule of the
registered general graph fragment (addition, corner-extrema
multiplication over arbitrary signs, sign-cased square, reciprocal
with zero excluded, intersection, positive transport scaling,
exact-rational singleton, conjunction as pairing), plus a graph-level
soundness theorem (Proposition 11.1, kernel form) by induction on a
validity predicate that carries the checker's per-node side
conditions. It is **drafted and uncompiled**: written in an
environment with no Lean or Lake, hand type-level reasoning only; the
reciprocal lemma names for the negative half-line and the
`nlinarith` corner arguments in the multiplication and square proofs
are flagged in the text (Section 11.1.8) as the first things to
re-check at first compilation. Compilation of all formal sources in
the pinned Mathlib project on prod4 is queued; no
kernel-verification claim is made until a compilation receipt is
recorded. Tier T1.2 is complete exactly when that pinned pass
succeeds for all formal sources.

## Compilation receipt (2026-12-09, prod4)

All five formal sources compile with exit code 0 in the pinned
project on prod4 (Lean 4.19.0, Mathlib c44e0c8ee63c): bounded job
20261210T001610Z-c086d14676 printed WitnessCore=0, WireKernel=0,
CompositionKernel=0, ZeroTypeKernel=0, GeneralCompositionKernel=0.
This supersedes the "uncompiled and unverified" status paragraphs
above for WitnessCore, WireKernel and CompositionKernel, and the
"drafted and uncompiled" paragraphs for ZeroTypeKernel and
GeneralCompositionKernel: all five are now compiled and verified in
the pinned environment. The CompositionKernel result includes the
Rev 14 line-26 patch (Tier T0.1). ZeroTypeKernel needed one fix
round (named-implicit `Germ` annotations on the expression
evaluators); GeneralCompositionKernel needed three fix rounds
(corner-chain multiplication proof replacing the failed `nlinarith`
attempt, sign-cased square proof, the iff form of
`one_div_le_one_div_of_neg`, and the `Valid` induction case
binding). Per-file compiler logs are on prod4 at
/datastore2/xavi-wg/math/wst-rev13/proj/rev14formal/*.log.

## Rev 15 extension receipt (2026-12-09, prod4)

ZeroTypeKernel.lean was extended for Tier T3.7 (Section 11.1.9):
powF and compF type maps with component lemmas, powF at n = 2 proved
to recover squareF, and pow/comp expression nodes added to the typed
fragment, so expr_sound (Proposition 11.1b, kernel form) covers the
extended fragment. The extended source (12,575 bytes, sha256
bc8e0e6f3b24bd05b47c836d4b7603addfffad539cf7a38fe9ae740404e13d77)
was uploaded to prod4 and compiled in the pinned project (Lean
4.19.0, Mathlib c44e0c8ee63c) by bounded job
20261210T025234Z-9018398e5e, which exited rc 0 with ZT_RC=0 — no fix
round was needed. Per Hugh's 2026-12-09 19:48 MST toolchain decision
(roadmap item T3.10), all formal sources are to be ported to Lean
4.35.0 + Mathlib 56a00585 before the Rev 15 release gate; this
receipt is under the current pin.

## Toolchain port receipt — T3.10 (2026-12-09, prod4)

All five formal sources were ported from Lean 4.19.0 / Mathlib
c44e0c8ee63c to Lean 4.35.0 / Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679
(the lsernau/grh-lean pin, read from the cloned grh-lean lake-manifest.json
on prod4) in the side tree /datastore2/xavi-wg/math/wst435/proj435; the
4.19.0 project stayed intact and authoritative until this build went green.
One port fix was needed: `le_or_lt` (removed in current Mathlib) replaced
by `le_or_gt` at seven sites in GeneralCompositionKernel.lean. Final clean
compile, bounded job 20261210T033607Z-b5aaab4099 (sources tarball sha256
fde7c70445fa184c04a685f870338809885f0065210aff895407b236215fbb6c):
WitnessCore=0, WireKernel=0, CompositionKernel=0, ZeroTypeKernel=0,
GeneralCompositionKernel=0. The pin in verification/environment.txt and
the formal/lean-toolchain file are switched to the new toolchain with
this receipt; Rev 15's release gate runs on Lean 4.35.0.

## Rev 16 extension receipt (2026-12-09, prod4)

ZeroTypeKernel.lean was extended for Tier T4.1 (Section 11.6.8): a new
EnclosedReal section formalises the enclosure algebra of Definition
11.5a -- the EncReal structure (rational endpoints with lo <= hi),
Contains, meet under an explicit overlap hypothesis with meet_contains,
the canonical 2 pi enclosures (coarse [666/106, 710/113], fine
[207986/33102, 208696/33215]) with enc_fine_refines_coarse and
enc_fine_width_lt, and enc_two_pi_disjoint_four_pi (the 2 pi and 4 pi
coarse enclosures are disjoint, so c is registered per named
background). The extended file (14,960 bytes, sha256
29e80ab573d719fe1b5ad1f3542cc1abc1bbe498fbb94bbb866ff5f4f2ae6744)
compiled rc 0 in the proj435 project under Lean 4.35.0 / Mathlib
56a005855ea17e0b0958f73ec801ae140b0a1679, bounded job
20261210T041607Z-e9f2844148, no fix round needed. The Python suite for
the extension (verify_enclosed_c.py, 113 checks) still awaits its
declared-environment rerun at the Rev 16 release gate.

## Rev 16 release-gate receipt (2026-12-09, prod4)

At the Rev 16 release gate, all five formal sources were recompiled in
the proj435 project under Lean 4.35.0 / Mathlib
56a005855ea17e0b0958f73ec801ae140b0a1679 from the Rev 16 working copy
(formal16.tar.gz, 10,349 bytes, sha256
e05af8acf937bd9672da0c7bf4c05dd13d5b1545e25aac9c922871efd9833e67):
bounded job 20261210T044945Z-a052a65705 exited rc 0 with WitnessCore=0,
WireKernel=0, CompositionKernel=0, ZeroTypeKernel=0,
GeneralCompositionKernel=0. No fix round was needed. All forty-two
Python suites also passed in the declared environment at this gate
(jobs 20261210T044559Z-d0d0154f5e and 20261210T044845Z-14149716d6), and
Chapters 8, 9 and 11 were rebuilt with XeLaTeX rc 0 and 0 errors (job
20261210T045406Z-717d93b60b).

## Rev 17 release gate receipt (2026-12-09)
Rev 17 made no changes to the formal sources: rev17/work/formal is byte-identical
to the Rev 16 release tree, whose five sources compiled rc 0 under Lean 4.35.0 /
Mathlib 56a00585 on prod4 (job 20261210T044945Z-a052a65705). Rev 17 gate receipts:
48/48 suites rc 0 in the declared environment (jobs 20261210T054224Z-ec53a8f956 /
20261210T054555Z-db402d8215); XeLaTeX rc 0, 0 errors, Ch 8 = 20 pp, Ch 9 = 10 pp,
Ch 11 = 51 pp (job 20261210T054930Z-e8772eddcb); front matter job
20261210T060341Z-86b8b9c74e rc 0.

## Rev 18 release gate receipt (2026-12-09/10)
Rev 18 made no changes to the formal sources: rev18/work/formal is byte-identical
to the Rev 17 release tree, whose five sources compiled rc 0 under Lean 4.35.0 /
Mathlib 56a00585 on prod4 (job 20261210T044945Z-a052a65705). Rev 18 gate receipts:
54/54 suites rc 0 in the declared environment (jobs 20261210T063901Z-5e5e1fc734 /
20261210T064412Z-8b17a2a0dd); XeLaTeX rc 0, 0 errors, Ch 8 = 20 pp, Ch 9 = 10 pp,
Ch 11 = 59 pp (job 20261210T070057Z-3a371b1754); front matter job
20261210T072958Z-3fcb705fdc rc 0.

## Rev 19 release gate receipt (2026-12-10)
Rev 19 made no changes to the formal sources: rev19/work/formal is byte-identical
to the Rev 18 release tree, whose five sources compiled rc 0 under Lean 4.35.0 /
Mathlib 56a00585 on prod4 (job 20261210T044945Z-a052a65705). Rev 19 gate receipts:
60/60 suites rc 0 in the declared environment (jobs 20261210T084551Z-cb5bbcedd5 /
20261210T085443Z-6a07255f9c); XeLaTeX rc 0, 0 errors, Ch 8 = 21 pp, Ch 9 = 10 pp,
Ch 11 = 67 pp (job 20261210T090401Z-165780a03c; first attempt job
20261210T090043Z-2657a0b5dd failed Ch 11 with one error — the §11.6.17 heading's
\(\alpha\) in the moving argument — fixed with \texorpdfstring and rebuilt clean);
front matter job 20261210T090942Z-5671215e45 rc 0.

## Rev 20 release gate receipt (2026-12-10)
Rev 20 made no changes to the formal sources: rev20/work/formal is byte-identical
to the Rev 19 release tree, whose five sources compiled rc 0 under Lean 4.35.0 /
Mathlib 56a00585 on prod4 (job 20261210T044945Z-a052a65705). Rev 20 gate receipts:
66/66 suites rc 0 in the declared environment (job 20261210T095105Z-53884b8a70 and
its summary job); XeLaTeX rc 0, 0 errors, Ch 8 = 22 pp, Ch 9 = 10 pp,
Ch 11 = 75 pp (job 20261210T100713Z-f28307aca5; first attempt job
20261210T100405Z-41051857d6 failed Ch 11 with one error — the §11.6.20 heading's
\(\alpha\) in the moving argument — fixed with \texorpdfstring and rebuilt clean);
front matter job 20261210T102509Z-54248800e0 rc 0.

## Rev 21 release gate receipt (2026-12-10)
Rev 21 made no changes to the formal sources: rev21/work/formal is byte-identical
to the Rev 20 release tree, whose five sources compiled rc 0 under Lean 4.35.0 /
Mathlib 56a00585 on prod4 (job 20261210T044945Z-a052a65705). Rev 21 gate receipts:
72/72 suites rc 0 in the declared environment (job 20261210T111345Z-74fa2707c5,
SHA=515362b72b7bbc85, PODMAN_RC=0; summary job 20261210T112521Z-d1f80be87a:
ENV=3.13.15 1.14.0 1.3.0 2.3.5, PYEXIT_N=144, PYEXIT_NONZERO=0); XeLaTeX rc 0,
0 errors, Ch 8 = 22 pp, Ch 9 = 10 pp, Ch 11 = 83 pp (job
20261210T112653Z-86b76a99df); front matter job 20261210T115132Z-1880b37e27 rc 0.

## Rev 22 gate receipt (2026-12-10)

The five Lean sources in this revision are byte-identical to the Rev 21
release tree, which compiled rc 0 under Lean 4.35.0 / Mathlib 56a00585
(job 20261210T044945Z-a052a65705) — carried-over evidence for identical
sources, not a new compile. All 78 verification suites passed rc 0 in the
declared environment on prod4 (job 20261210T123735Z-595edabc40).
Chapters 8, 9 and 11 were rebuilt with XeLaTeX rc 0, 0 errors
(job 20261210T125152Z-3fdf0687aa).

## Rev 23 gate receipt (2026-12-10)

The five Lean sources in this revision are byte-identical to the Rev 22
release tree, which compiled rc 0 under Lean 4.35.0 / Mathlib 56a00585
(job 20261210T044945Z-a052a65705) — carried-over evidence for identical
sources, not a new compile. All 84 verification suites passed rc 0 in the
declared environment on prod4 (job 20261210T143207Z-544a83568d;
summary job 20261210T144343Z-971d9e9e84: ENV=3.13.15 1.14.0 1.3.0 2.3.5,
NEW_N=84, NEW_NONZERO=0). Chapters 8, 9 and 11 were rebuilt with XeLaTeX
rc 0, 0 errors (job 20261210T145058Z-bc7c1ca072; Ch 8 = 24 pp, Ch 9 = 10 pp,
Ch 11 = 100 pp); one stray \qed in \u00a711.6.31's proof was removed from the
typesetting source at the gate after the first build (job
20261210T144730Z-ec67325fc1) flagged it as the sole error. Front matter
job 20261210T145553Z-7869611e19 rc 0.

## Rev 40 extension receipt (2026-12-12, prod4) — T29.4

`VirasoroBRSTKernel.lean` (added in Rev 40, Tier T29.4) formalizes the
free theory's algebra layer: the Virasoro relation as a hypothesis on
abstract mode operators, with the proved consequences — the central
coefficient c/12 (m^3 − m) vanishing at m ∈ {−1, 0, 1}, the L_0 grading
commutator [L_0, L_n] = −n • L_n with no central contribution, and the
weight-shifting lemma (L_n maps an L_0-eigenvector of weight k to one
of weight k − n) — and BRST nilpotency for an abstract differential Q
(boundaries are cycles; cohomological equivalence is an equivalence
relation; being a cycle descends to cohomology classes). The source
(7,030 bytes, sha256
70a6da689caf3d9f764a606864fefa0bc52cfab98612193cecd14d3c8801a453)
was uploaded to prod4 and compiled in the pinned project proj435
(Lean 4.35.0, Mathlib 56a00585) by bounded job
20261212T161617Z-b8a7335aaa, which exited rc 0 with VB_RC=0 (only
unused-section-variable linter warnings). The formal layer is now six
sources. A full six-source recompile is a Rev 40 release-gate step.

## Rev 44 extension receipt (2026-12-14, prod4) — T33.4

`CollapseTowerKernel.lean` (added in Rev 44, Tier T33.4) formalizes the
counting core of the general n-node collapse theorem (Proposition
11.3q): factorial products of multiplicity profiles, the generic fibre
n!, the fibre/function/record counts in division-free multiplicative
form under explicit divisibility hypotheses, and the channel-blindness
count prod_j (s_j + 1); and the finite multiplicity correction of the
parameterized spectral-tower theorem (Proposition 11.6aj): a
perturbation list adds exactly its sum to zeta_O(0), and a single
perturbation multiplies the determinant factor by f^Delta with
composition additive in the exponent. The source (7,334 bytes, sha256
0a82d8c0debfb01f64ba94de64a17fceb97fc8a1c751458a8ecd5523f8c10cec)
was uploaded to prod4 and compiled in the pinned project proj435
(Lean 4.35.0, Mathlib 56a00585) by bounded job
20261214T104508Z-dc25b8f42d, which exited rc 0 with CT_RC=0 and the
server-side SHA prefix matching the local source — no fix round was
needed. The formal layer is now seven sources. A full seven-source
recompile is a Rev 44 release-gate step.

**Rev 58 T48.0 Lean modularization (2026-12-24).** The six Mathlib-dependent
kernels now open with the narrowed `import Mathlib.Tactic` (no blanket
`import Mathlib`); `WireKernel.lean` keeps `import Std`. The formal tree
carries its own Lake project (`lakefile.toml`, Mathlib pinned at
56a005855ea17e0b0958f73ec801ae140b0a1679, `lean-toolchain` v4.35.0).
Equivalence gate vs the Rev 57 baseline receipts, run on prod4 in the
pinned proj435 project (jobs 20261225T034454Z-ec0ac1a306 baseline,
20261225T034637Z-bf63bd4d05 modular, 20261225T034807Z-b2139eba1a diff):
all 7 kernels compile rc 0 on both sides; axiom audit over all 86
theorems (gen_axiom_audit.py) — AUDIT_DIFF_FILES 0, reports 86 = 86,
sorryAx 0 on both sides; build time 79.8 s (blanket) -> 48.7 s
(narrowed). T48.0 reaches BUILT by the equivalence standard.
