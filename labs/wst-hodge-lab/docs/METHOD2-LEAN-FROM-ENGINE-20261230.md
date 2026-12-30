# Method 2 — Lean-Checked Proofs from Engine Output (Finite Data Only)

**Date:** Dec 30, 2026
**Prepared by:** tbi / Muse (WST Hodge lab), executing Method 2 of the three methods offered to Patrick Kelava on Dec 30, 2026 (Method 1: `docs/SYMMETRY-STUDY-20261230.md`; Method 3: `docs/METHOD3-FINITE-CLASSES-20261230.md`). Hugh's directive of Dec 30, 2026, 2:31 PM: all of the Hodge work is ours to do, so we built the demonstration ourselves instead of waiting for a choice.

**Headline:** the pipeline from engine-style certificate output to Lean-kernel-checked proof **works, and is demonstrated end-to-end on real certificate data**: two entry identities of the FU43 scroll matrix factorization — one off-diagonal vanishing and one diagonal entry equal to the quartic F — are now theorems of a Lean module in this tree, compiled clean on the fleet toolchain (Lean 4.35.0) with axiom audit showing only the standard axioms and **sorryAx absent**. What this certifies is *finite data only*. §5 states exactly which step to the geometric claim remains unbridged, and why no amount of this pipeline bridges it.

---

## 1. What "engine output" is, and what it would take

The v5 engine (Method 1, §5) emits **no Lean proofs**. Its certificates are integer/rational data, verified inside its own orchestrator by exact rational arithmetic (python-flint). For output of that shape to become Lean-checked proofs, five things are needed — this is the concrete answer to "what would it take":

1. **A stable, hash-pinned serialization** of the certificate data, so that "the data Lean checked" and "the data the engine produced" are provably the same bytes. *Status: exists for the scroll MF data* — `witnesses/scroll-mf-matrices.json`, sha256 `e9e3d99230ab2944ad0398925c716ffb01b97661a2a11b470966aabc614bb0ad`, schema `scroll-mf-matrices/v1`, seed 555. For engine output generally, this is a schema the engine side would have to emit (upstream change, Patrick's lane); everything downstream of it is ours and now exists.
2. **Independent exact recomputation outside Lean**, so the transcription target is known-good before Lean ever sees it. *Status: done this run* (§2).
3. **A mechanical transcription** from the serialization into Lean terms — generated code, never hand-typed numbers, so the only trust assumption is the generator + the source hash. *Status: built this run* (§3).
4. **A Lean proof per finite identity** by exact computation inside Lean (here: `ring` normalization over `MvPolynomial (Fin 6) ℚ`), compiled on the fleet Lean toolchain with narrowed imports. *Status: demonstrated* (§4).
5. **An axiom audit** (`#print axioms`) showing only `propext`, `Classical.choice`, `Quot.sound` and no `sorryAx`. *Status: passed* (§4).

Steps 1–5 are a *pipeline*, not a one-off: any future certificate serialized in the same schema can be fed through 2–5 mechanically. That is the sense in which engine output can, from now on, become Lean-checked proofs — for its finite content.

## 2. Independent recomputation (our instruments, this run)

Before transcribing anything, we recomputed the FU43 certificate in full with our own exact-arithmetic code (stdlib Python `Fraction` polynomial arithmetic, run on prod3; script `mfcheck.py`, sha256 `25b6a897d2a6392656490c901e49cfb4a3cb35b69df77d9efee764727dd52e08`, working set on the recurrence share under `m23/`):

- **A·B = B·A** — all 81 entries, exact over ℚ: **True**
- **Every diagonal entry of A·B equals the same quartic F** — **True**; F has **99 terms**, homogeneous of degree 4
- **Every off-diagonal entry of A·B is zero** — **True**

So the FU43 verdict (AB = BA = F·I₉, determinant certificate c = 1) is re-verified by an independent computation in this run, not merely cited. Entry costs (Σₖ #terms(Aᵢₖ)·#terms(Bₖⱼ)) were computed to choose the demonstration entries: cheapest off-diagonal entry (0,6) at cost 2; cheapest diagonal entry (5,5) at cost 130.

## 3. The transcription

A generator (`gen_lean.py`, run on prod3 against the extracted entry data, `chosen.json` sha256 `951282850c1a5aed00716d40c46087176b7f6e732494cf9125eb0d97dbea4069`) emits each chosen entry identity as a Lean theorem whose statement is the explicit sum of products of the transcribed entries of A and B, in `MvPolynomial (Fin 6) ℚ`, with F's 99 terms written out for the diagonal identity. Two transcription lessons, recorded because they will recur for every future certificate:

- **Coefficients must be ring numerals, not `MvPolynomial.C` of a rational literal.** With `C (-1)`, `C 1`, … the `ring` tactic treated `C 1` as an atom, failed to simplify `C 1 ^ 2`, and left a residual goal (`C (-1) * X 5 * C 1 * X 4 + X 5 * C 1 ^ 2 * X 4 = 0`). With coefficients written as numerals of the polynomial ring itself, `ring` closes the goals. (All coefficients in this certificate are integers — the generator asserts denominator 1 and would have flagged any fraction.)
- **`set_option` placement and budgets:** options must follow the imports; the diagonal identity needs `maxHeartbeats 8000000` and a raised `maxRecDepth` (both set at file scope in the module).

## 4. The demonstration module and its receipts

**Module:** `lean/Method2ScrollMFEntry.lean` (this tree), sha256 `bc9e80f22710f1488284c0909a079d3913c080c909bff15bc022e120a5d1dc81`, 41,527 bytes. Imports are narrowed (`Mathlib.Algebra.MvPolynomial.Basic`, `Mathlib.Tactic.Ring` — no blanket `import Mathlib`). It contains exactly two theorems:

- `WST.Hodge.scrollMF_offdiag_0_6` — the (0,6) entry of A·B, as an explicit sum of nine products of transcribed quadrics in `MvPolynomial (Fin 6) ℚ`, equals 0. Proof: `by ring`.
- `WST.Hodge.scrollMF_diag_5_5` — the (5,5) entry of A·B equals F, both sides explicit (F = 99 terms). Proof: `by ring`.

**Compile receipt:** fleet Lean image `docker.io/library/wst-lean:v4.35.0` (Lean version 4.35.0, commit eb6cafb7290e; Mathlib in-image at `/opt/mathlib`) run as a podman container on **prod3** (never prod4), container `f0c5464e4484…`, **exit code 0**, wall time ≈ 8–9 minutes (essentially all of it the diagonal entry's `ring` normalization). Compiler output consisted solely of the two axiom-audit lines:

```
'WST.Hodge.scrollMF_offdiag_0_6' depends on axioms: [propext, Classical.choice, Quot.sound]
'WST.Hodge.scrollMF_diag_5_5'  depends on axioms: [propext, Classical.choice, Quot.sound]
```

No errors, no warnings of substance, **no `sorryAx`** — both theorems are fully proved by Lean's kernel from the transcribed data. Two earlier attempts are part of the record: the `C`-coefficient version failed at `ring` with the residual goal quoted in §3 (and its `#print axioms` line showed `sorryAx`, the standard signature of a failed proof — that version was discarded, never landed), and a `set_option`-placement error (`invalid 'import' command`) was caught and fixed before the successful run.

**Scaling, honestly:** the full identity A·B = B·A = F·I₉ is 162 entry identities (81 per product). We proved 2, chosen as the cheapest off-diagonal and the cheapest diagonal. The remaining 160 are the same mechanical generation with larger `ring` costs (the diagonal took minutes at cost 130; costlier entries will take longer, and each should be its own module compiled as a parallel fleet job). Nothing conceptual blocks completing all 162; it is compute scheduling, and it is queued behind the fleet-Lean qualification work. Even all 162 would still be *finite data* — see §5.

## 5. The unbridged step — stated exactly

The Lean module proves: *for these explicit polynomials over ℚ in six variables, these two polynomial identities hold.* The geometric claims in the FU43/FU44 line are of a different kind: that F is the seed-555 quartic; that (A, B) is a matrix factorization of F whose cokernel is the claimed sheaf on the scroll; that the pairing value Q(P,P) = 16 places the class in the Jacobian / makes the Hodge class algebraic. **None of those follow from the polynomial identities**, in Lean or anywhere else, until the following exist as Lean theorems:

1. Lean *definitions* of the geometric objects (the quartic, the scroll, the sheaf, the cycle class) in the same formal system — Mathlib has no rational-Hodge / cycle-class apparatus for this; the lab's own obligation stack (Q4 Chow-to-Betti, Q5 residue-cohomology, Q7 Lean purity) is precisely this missing layer.
2. A Lean *theorem* of the form "a matrix factorization with these membership certificates yields an algebraic class with the stated pairing" — a proof in algebraic geometry, formalized. The engine cannot emit it; it is not finite data.
3. A *provenance theorem* connecting the transcribed numbers to the geometric objects of (1) — in our pipeline this link is currently carried by the sha256 of the certificate file plus the mechanical generator (§3), which is sound engineering provenance, but it is not itself a Lean proof, and we do not present it as one.

Until (1)–(3) exist, the correct statement of what Method 2 delivers is: **the finite, computational content of an engine-style certificate can be promoted, mechanically and completely, to Lean-kernel-checked theorems — and the promotion stops exactly at the boundary where the claim stops being finite.** Everything past that boundary is the formalization programme (Q4/Q5/Q7/Q8), which is measured in formalization work, not in engine runs or compile time.

## 6. Provenance

- Certificate source: `witnesses/scroll-mf-matrices.json`, sha256 `e9e3d99230ab…` (re-verified this run against the share copy used for extraction).
- Independent recomputation: `mfcheck.py` (sha `25b6a897d2…`), run on prod3, full AB = BA = F·I₉ verified in exact ℚ arithmetic this run (§2).
- Generator: `gen_lean.py`; entry data: `chosen.json` (sha `951282850c…`). Working set preserved on the recurrence share under `m23/`.
- Module: `lean/Method2ScrollMFEntry.lean`, sha256 `bc9e80f22710f1488284c0909a079d3913c080c909bff15bc022e120a5d1dc81`.
- Compile: podman on prod3, image `wst-lean:v4.35.0`, container `f0c5464e4484…`, exit 0; axiom audits as quoted in §4.
- No upstream code was executed at any point; upstream material was read as text only. All computation is our own.

*Upstream repositories © their authors, used read-only under their own terms; this report and the module are Us's work, released under MIT like the rest of the programme's output.*
