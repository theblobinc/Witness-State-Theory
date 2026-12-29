# OMA three follow-up modules: import-preserving repair (2026-12-29)

## Provenance

The three exact user-supplied inputs are preserved as separate archives in `witnesses/`, with file and archive SHA-256 digests in `oma-dec29b-original-manifest.json`. These archives are not proof attestations. Repaired or unchanged source files retain the original names under `lean/drafts/`.

The five predecessor OMA files are separately compiled with original imports from the previous source archive manifest (`oma-dec29-complete-input-manifest.json`). The original root declaration contains `sorry`; none of the audited follow-up theorem conclusions may depend on `sorryAx` or custom axioms.

## Changes

- **H1.R1**: original source passes unchanged. The theorem is a three-premise reduction (Segre smoothness, two Tate direction existence, complementary test bound). Its proof does not discharge the three premises.
- **H33**: original actual-import replay reports six errors. Repairs update `ker_comp` arguments, the orientation of the submodule dimension equality, the explicit dimension parameter, complement product equivalences, the projection and coercion calculations, and namespace resolution; replace deprecated `push_neg` and add an explicit axiom audit. The theorem `OMA.solution` and predecessor import are unchanged. The theorem constructs a finite-dimensional perfect pairing from a rank bound; it does not build a geometric pairing.
- **H2.R1**: original actual-import replay reports 30 errors. The repairs address the Boolean-word operator identities, dependent residual-fibre maps and finite cardinality proofs, quotient rank-nullity, coordinate transport, elaboration of let-bound Hodge data and the rank detector. The declared H1/H2 geometric premises and the main theorem signature are preserved verbatim. The reduction depends on the two-Tate Künneth dimension identity and geometric lowering/slant pairing realization. These are not proved by finite algebra.

## Reproduction

Use the real pinned Lean 4.35.0 project rather than concatenating the source bodies:

```bash
cd /datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-hodge-lab
python3 src/replay_oma_dec29b.py \
  --project /datastore2/xavi-wg/math/Witness-State-Theory/campaign/wst435/proj435 \
  --lake /home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lake \
  --receipt witnesses/oma-dec29b-canonical-replay.json
```

The script checks source hashes for exact archived predecessor modules, compiles the imported modules separately in a temporary directory, then checks the three canonical sources and their named theorem axiom listings. It exits nonzero when any imported module, follow-up build, or axiom audit fails. The root remains admitted, and the new conditional reductions are not a proof of the Hodge conjecture.
