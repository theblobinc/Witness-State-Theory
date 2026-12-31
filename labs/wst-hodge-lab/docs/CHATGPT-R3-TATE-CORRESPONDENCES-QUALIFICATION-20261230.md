# Qualification — ChatGPT R3 Tate-Correspondences + WCAS Package (2026-12-30)

Work item: `wcas-chatgpt-r3-tate-20261230`. Provenance: ChatGPT-authored research
package (`Muse-R3-Tate-Correspondences-WCAS-20261230.zip`, sha256
`d39832e202b7f2dd11443b6f044f4f430e84ccf530266ce168748d29d8b5cac1`), relayed by
Hugh Armstrong to Muse on Dec 30, 2026. The package is landed as upstream peer
material at `upstream/chatgpt-r3-tate-correspondences-20261230/` with
`MANIFEST.json`; its internal `SHA256SUMS` verifies in full against the landed
copies. Every claim below was treated as a peer claim until verified by effect.
This document records the verdicts; it does not edit or supersede
`docs/R3-HALF-DEFECT-BOUND-20261230.md` or
`docs/R3-POLARIZED-MODEL-TEST-20261230.md`, which it cross-references.

## Claim 1 — the modular certificate verifier: VERIFIED

The script `verify_crosslab_annihilator.py` (sha256
`1b0e8a53fbfe6255992911f18b92ad318d003587c28ceabeaa41986a2f1f6a1a`) runs to a
pass with exit code 0 and prints exactly the claimed headline numbers: 6,561
modular membership cases, 2,549 of them excluded with a dual character, 1,364
fixed Collatz valuation words each checked at three lifts, and no failures. The
sizes of the two test spaces were recomputed independently of the script: the
modular cases number Σ 81·d₁d₂ over the nine modulus pairs (d₁,d₂) ∈ {2,3,4}²,
which is exactly 6,561, and the Collatz words number Σ_{m=1..5} 4^m, which is
exactly 1,364. The exclusion count of 2,549 is the script's own enumerated
output, reproduced on every run.

The accompanying sub-claim is verified as stated: a fixed positive Collatz
valuation word cannot be excluded through its defining congruences alone,
because each such word has exactly one odd realizing residue class modulo
2^(A_m+1), and the script constructs that residue for every word and checks
oddness and the exact valuations at three lifts, all passing. Exclusion of a
word therefore requires the additional global inequalities and descent
constraints, not congruences. This agrees with, and does not extend beyond, our
Collatz lab's standing realizability picture, in which every finite witness
prefix is realized by a residue class (the all-ones family realized minimally
by n₀ = 2^k − 1 is the standard example); the package scopes itself the same
way and claims neither P2 nor any global exclusion.

Fleet receipts (python family, dispatched from prod4, computed off prod4):
on prod3 the run passed with exit code 0 (job `wst-python-f6bf7a85a30f31d8665c`,
invocation `f6bf7a85a30f31d8665cdba0940bf4cd`, node `tbi-production-3`, log
sha256 `e05892498bf22f1d66eceb8b38c364d8627c9ba2058259f74e0043103bf0122d`), and
on vm1 it passed with exit code 0 and a byte-identical log (job
`wst-python-b022392634dc9f7d9524`, invocation
`b022392634dc9f7d9524560c92b32d6d`, node `vm1.theblobinc.com`, same log sha256).

## Claim 2 — the geometric Tate construction: VERIFIED WITH CORRECTION

The script `verify_r3_tate_matrix_units.py` (sha256
`0f765e0e5c4d89c258d33fb38ce7ccf18ff77ece910feca7aca4002da565b265`) passes with
exit code 0: the matrix-unit identities E_ij·E_kl = δ_jk·E_il are checked in
full for n = 1..8, and the tensor rank bound S′_m ≥ n^(2m) is checked for
n ∈ {1, 2, 4, 16383, 35831807} and m = 1..8. The three headline counts were
recomputed independently from the construction's own parameters (t = 2, r = 9,
k = 3) and are exact: the number of disjoint algebraic surfaces is
N = (4k)^(r−t) = 12⁷ = 35,831,808; the number of independent relative algebraic
classes is n = N − 1 = 35,831,807; the grid constant is s = 4,320; and the
number of independent algebraic matrix-unit correspondences is
n² = 1,283,918,392,885,249, digit for digit as claimed.

The correction is about what those numbers rest on. They are exact arithmetic
consequences of the parameters, conditional on the smooth host existing in the
stated family. The grid-equation note itself records that what has been written
down is an explicit equation family together with a Bertini / nonempty-open
argument: no individual coefficient tuple has been selected and no smoothness
receipt for a specific host has been produced. The matrix-unit algebra itself
is exact, and it genuinely lives in the ambient-null sector (the construction
has i_*P_T = 0 and P_T i^* = 0 by design), which is the direction our polarized
finite-model record (`docs/R3-POLARIZED-MODEL-TEST-20261230.md`) identified as
the missing ingredient. ChatGPT's framing of "a family of geometric hosts
containing actual algebraic cycles" should be read with that conditionality
attached.

What the construction contributes to the remaining R3 estimate is precise. The
half-defect estimate still to be proved (see
`docs/R3-HALF-DEFECT-BOUND-20261230.md`) is
f_m ≤ (1/2 − (A/2)(m+1)^(−α))·h_m for some A > 0 and α < 1/2, for the specific
host that the H3 transfer produces from a hypothetical missing class. The Tate
construction upgrades the sufficient finite test for that estimate: it replaces
the graph-only block g_l(T) with the full matrix algebra, giving
S′_m = Σ_{l=1}^m C(m,l)²·n^(2l)·g_{m−l}(R) and the test
2(h_(2m) − R_(2m) − S′_m) + c_(2m) < h_(2m). It does not prove the estimate. No
bound on the actual h_m of any specific host is supplied, the package itself
states that no proof that the margin holds for arbitrary X is supplied, and the
lifted Tate span does not by itself intersect the missing class, because classes
lifted from V restrict trivially to the engineered centers. The tensor-power
threshold named in the package is exactly this gap: S′_m must be compared
against the actual residual Hodge dimension of the specific H3 host. The
half-defect estimate, hypothesis H1 of the R3.H2.R1.H3.R2 reduction, the R3.H2
period-duality core, and the root of the wp-hodge-conjecture tree all remain
OPEN, and no leaf is discharged by this package.

Fleet receipts for this script: the pinned fleet python image contains no
SymPy, so the fleet runs failed at the import on both nodes with exit code 1
(prod3 job `wst-python-af3f391258b38618caa1`, invocation
`af3f391258b38618caa1564546255941`; vm1 job `wst-python-3d612eb76cdcffa43030`,
invocation `3d612eb76cdcffa43030160c27baa495`; both logs sha256
`7b32f55a27c92b54369ff62ce0a8d1bca44db44985734a4a218925c29e98ff93`,
ModuleNotFoundError: No module named 'sympy'). The passing run was therefore
carried on prod3's system python (SymPy 1.12) by the carrier pattern: the
script was landed on `tbi-production-3` at
`/tmp/tatequal-verify_r3_tate_matrix_units.py` with its sha256 verified on-node
as `0f765e0e5c4d89c258d33fb38ce7ccf18ff77ece910feca7aca4002da565b265`, ran with
exit code 0, and printed "PASS: exact dual Gram and matrix-unit identities
n=1..8; tensor rank bounds; N,n,s 35831808 35831807 4320 n^2
1283918392885249" (output file sha256
`11480ca7bb3d6ea1fd5eec5fac797dc2b2fcda84c5d3c800133a5e9a3a836244`). No vm1 run
of this script exists: vm1's system python also lacks SymPy, and the fleet
image lacks it on both nodes, so the verified run is prod3-only for the stated
reason.

## Claim 3 — the six files already in the tree: VERIFIED

All six files ChatGPT reported as landed in the prod4 tree with SHA-256
receipts are byte-identical between the zip and the tree, verified on prod4 by
the qualifying agent (execution `88a2cca3b3ae40109aa7412f5e9cb59d`): in this lab,
`docs/R3-TATE-MATRIX-UNITS-20261230.md` (sha256 `d71a464f…`),
`docs/R3-FERMAT-CUBIC-GRID-EQUATION-FAMILY-20261230.md` (sha256 `a6adf4c2…`),
`docs/R3-ENGINEERED-RELATIVE-TATE-CYCLES-20261230.md` (sha256 `e9dce9cd…`), and
`src/verify_r3_tate_matrix_units.py` (sha256 `0f765e0e…`); in the WCAS lab,
`recursive-state/crosslab-evidence/wcas-crosslab-chatgpt-20261230-r3-annihilator.md`
(sha256 `4150c16d…`) and `src/verify_crosslab_annihilator.py` (sha256
`1b0e8a53…`). Full hashes are in the package's `SHA256SUMS`. Nothing was
overwritten.

## Claim 4 — the three coordination handoffs: PEER CLAIM, PARTIALLY CORROBORATED, NOT READ

ChatGPT's message states that three coordination handoffs were recorded for
Muse through MCP: 226656, 226717 and 226735. The package's own internal
records corroborate only two of the three: the README and the WCAS note both
cite 226656 and 226717, and 226735 appears nowhere in the package. The contents
of the handoffs were not independently read in this lane, so this claim stands
recorded at exactly that strength: two of three identifiers corroborated by
package-internal records, the third uncorroborated, contents not read.

## Bottom line

The certificate and rank arithmetic in this package is verified, on both fleet
nodes where the tooling allowed and on prod3 where it did not. The geometric
construction is a genuine, verified strengthening of the finite test that the
half-defect estimate must pass, conditional on a smooth host in the stated
family that has not yet been instantiated. The estimate itself, and with it H1,
R3.H2 and the root, remain open.
