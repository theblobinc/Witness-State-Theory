# Associate Frontier — Signed-Cancellation Degree Law + Unconditional Lean Leaves

**Provenance:** Request from Hugh's associate, relayed by Hugh in the main chat on
Dec 30, 2026 (~6:45 AM America/Whitehorse) as a screenshot of the associate's
session. Wired into the Hodge lab loop the same day: this document, a standing
block in the wst-hodge-lab cron body, and WCAS avenue seeds.

**Status:** OPEN research targets. Nothing in this document is a result.
The standing obligations of this lab (formal Lean purity, Chow-to-Betti,
residue-cohomology correspondence, formal rational descent, formal geometric
spanning) remain OPEN, and the Millennium Hodge Conjecture remains OPEN.

## 1. The associate's request (quoted in substance)

Section heading in the associate's session: "Where We Can Aim Next If You Want
to Attack That Exact Wall"

> 1. **Attack the Signed-Cancellation Degree Law Directly
> ( Δ(Σ_c) → max(deg Z⁺, deg Z⁻) ):** Use the 4-programmer Argon-10 cluster +
> exact ℚ oblique/liaison peeling to map minimal liaison chains on signed
> composite cycles ( [Z₁] − [Z₂] ) as the Hodge discriminant |⟨Σ_c, Σ_c⟩|
> grows, testing whether repeated residual liaison lowers (deg Z⁺, deg Z⁻)
> monotonically down to a bounded Castelnuovo–Mumford regularity floor.
>
> 2. **Close Unconditional Open Lean Leaves in `proofs/`:** Knock out
> remaining classical Künneth / orientation / adapter leaves under `proofs/`
> that don't depend on the open signed-degree bound.

Visible fragment from the section above the heading, recorded as a standing
rule (§4 below): "NEEDS_HIGHER_DEGREE_RUNG instead of faking a certificate."

## 2. Mapping caveats (read before acting)

"Argon-10 cluster" and `proofs/` are the **associate's environment names**.
They do not name infrastructure in this tree, and nothing here claims they
exist here. Our equivalents:

- **Compute:** the k3s fleet on prod3/vm1 via the tree dispatcher
  (`corpus/ext-tools/runtimes/k3s_dispatch.py`), per this lab's standing
  elastic-compute rules. prod4 is storage + coordination only.
- **Lean leaves:** this lab's `lean/` tree (top level plus `lean/drafts/`,
  `lean/merged/`, `lean/examples/`, `lean/tame-input-pilot/`).

Tree check performed Dec 30, 2026 (host_command finds on prod4):

- **No `proofs/` directory exists anywhere under `labs/wst-hodge-lab/`.**
- **No file with "kunneth" or "künneth" in its name exists anywhere in the
  lab tree.** There are currently no Künneth-named leaves to close; if the
  associate's Künneth leaves are wanted here, they arrive as new files, not
  as existing stock.
- **Orientation leaves DO exist** in our tree, e.g.
  `lean/HodgeFermatPointOrientationTransport.lean`,
  `lean/HodgePhamOrientationWords.lean`,
  `lean/HodgeFiniteOrientationGluing.lean`,
  `lean/HodgeRelativeIntervalOrientation.lean`,
  `lean/HodgeCubeInteriorOrientation.lean`, and in `lean/drafts/`:
  `HodgeFermatLocalSupportedOrientation.lean`,
  `HodgeFermatAmbientPointOrientation.lean`,
  `HodgeFermatTransitionOrientation.lean`,
  `HodgeFiniteTriangulatedOrientation.lean`.
- **Adapter leaves DO exist**:
  `lean/merged/sources/lean/drafts/OMAExternalR2Adapter.lean` and
  `lean/merged/sources/lean/drafts/OMAExternalH2Adapter.lean`.
- **Signed-cycle material is extensive**: signed-cone / signed-word Lean
  leaves (`HodgeSignedCone*`, `HodgePhamSignedWords.lean`,
  `HodgeCubeSignedFaces.lean`, `HodgePrismSignedSum.lean`) and `src/`
  instruments including `bind_signed_profiles.py`. No file named for
  "liaison" exists in the tree — the liaison-peeling instrument is new work.

## 3. Lab scoping

### (a) HODGE-SIGNED-CANCELLATION / HODGE-LIAISON-PEEL — the degree law as an open target

The signed-cancellation degree law — that a signed composite cycle
[Z₁] − [Z₂] representing a class Σ_c admits a representative whose
max(deg Z⁺, deg Z⁻) is controlled as the Hodge discriminant |⟨Σ_c, Σ_c⟩|
grows, with repeated residual liaison lowering (deg Z⁺, deg Z⁻) monotonically
to a bounded Castelnuovo–Mumford regularity floor — is a **hypothesis to
test, not a claim**. Monotone descent and the existence of the floor are
exactly what is in question.

Cheapest first probe (exact ℚ, fleet python on prod3/vm1):

1. Start from the signed composite cycles already in this tree (scroll /
   sextic cycle data; signed-cone and signed-profile material in `src/` and
   `witnesses/`).
2. For each, record (deg Z⁺, deg Z⁻) and |⟨Σ_c, Σ_c⟩| exactly.
3. Apply one residual liaison step exactly over ℚ; re-measure.
4. Report whether (deg Z⁺, deg Z⁻) fell, held, or rose — a single rise
   refutes naive monotonicity and sharpens the hypothesis; that is a result
   too, recorded as such.

Only after the first probe returns numbers does chain-mapping (minimal
liaison chains across growing |⟨Σ_c, Σ_c⟩|) get scheduled.

### (b) HODGE-LEAN-UNCONDITIONAL — close leaves that do not depend on the bound

The orientation and adapter leaves inventoried in §2 are classical /
structural leaves whose statements do not depend on the open signed-degree
bound, so they can be closed independently of (a). Discipline: fleet lean
family on prod3/vm1, modular narrow imports, equivalence bar = clean build
rc 0 + axiom audit + sorryAx 0; drafts stay DRAFTS until a compile receipt
exists. Künneth leaves: none in tree (§2) — recorded as absent, not assumed.

### (c) Lane discipline

The peer session owns the scroll / matrix-factorization code lane. These
avenues are worked in Muse's lane (tame blocks, reconciliation, corpus) or
via new files — never by editing a peer's in-flight files.

## 4. Standing rule — NEEDS_HIGHER_DEGREE_RUNG

When a signed-cycle certificate would require a higher-degree rung than the
one attempted, the recorded outcome is the typed state
**NEEDS_HIGHER_DEGREE_RUNG** — never a fabricated, fitted, or
partially-checked certificate presented as complete. This rule binds every
avenue in this document and is seeded to WCAS with them.

## 5. Avenue ids

- `HODGE-SIGNED-CANCELLATION` — the degree law itself (open target, §3a).
- `HODGE-LIAISON-PEEL` — the exact-ℚ liaison-peeling instrument + probe (§3a).
- `HODGE-LEAN-UNCONDITIONAL` — orientation/adapter leaf closure (§3b).

Seeded to WCAS via coordination.handoff, Dec 30, 2026. Carried in the
wst-hodge-lab cron body under "ASSOCIATE FRONTIER (Dec 30, 2026)".
