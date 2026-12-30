# ROADMAP — WST Collatz lab

The lab is continuous: finishing a stage opens the next. Advance the highest
stage with an open item each run.

## Stage 0 — Bootstrap
- [x] Lab tree, charter README, ROADMAP, STATE
- [x] Witness engine v1 (src/collatz_witness.py)
- [x] Realizability module (src/realizability.py)
- [x] Smoke suite passing rc 0 (receipts in STATE.md)

## Stage 1 — Census
- Witness statistics over odd n in widening ranges: witness-sequence
  distributions, average-witness behaviour vs log2(3), first-descent steps.
  Each census a witnessed dataset with provenance, stored in the lab tree.

## Stage 2 — Admissibility
- Arithmetic constraints on witness sequences: which prefixes are
  Realized / FiniteOnly / Inadmissible; the 2-adic boundary made precise;
  cycle-exclusion constraints in witness form.

## Stage 3 — Descent
- Attack the target theorem's components: conditions under which a
  non-descending run of length k forces congruences that bound k for
  fixed n_0.

## Stage 4 — Formalization
- The lab's own Lean side tree (same toolchain pins as the main project,
  separate tree): descent-equivalence lemma, all-ones impossibility lemma,
  engine-correctness statements as they become provable.

## Cross-cutting
- Use the duo_* modules from the wst-memory-stack copy where they fit
  (relative sequence, rotating modulus, sequence ambiguity, schedule
  identifiability, law stability, evidence chain, segmentation admission);
  record in STATE.md which were used and how they behaved.


## PRIMARY CAMPAIGN (adopted 2026-12-20 ~07:44 PCT) — Recursive Minimum Realizers

Supersedes the stage emphasis above where they differ (stages remain as
background). Full directive: goal hidden_files/minimum-realizer-campaign-
directive-2026-12-20.md; research document: docs/MINIMUM_REALIZERS.md.

- [x] Campaign written into STATE/ROADMAP; research document created (run 29)
- [x] Census 002 metric corrected: nondesc_max is last_ge (run 29)
- [ ] §2 Terminal semantics in Lean (block 027; directive slot 026 already
      used by descent_above_threshold026 — no renumbering)
- [x] §3 Direct modular lifting engine + cross-validation vs exhaustive
      (src/minimum_realizer.py, data/minreal_001_summary.json)
- [ ] §3 Lean 028 endpoint shift, 029 unique extension coefficient (PROVE
      the recurrence, do not assume it from tests)
- [ ] §4 Monotonicity R(W_{k+1}) >= R(W_k), lift classes (Lean 027/030)
- [ ] §5 Infinite realizability: bounded R iff stabilization (Lean 031/032)
- [ ] §6 Mixed witness families, systematic (minreal campaign, begun)
- [ ] §7 Periodic block theorem in Lean (033 expanding, 035 contracting)
- [ ] §8/§9 Dual-bound R vs U feasibility criterion (Lean 036-038)
- [ ] §10 tau_W = tau_D hard direction + Terras/Lagarias literature check
- [ ] §11 Typed-zero semantics in Lean (obligation, not a result)
