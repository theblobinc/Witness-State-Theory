# GLN → WCAS integration map (Dec 30, 2026)

How the batch-1 ported/qualified GLN material connects to WCAS's live
blanks/avenues and the sibling labs. Matches are named; non-matches are
recorded as no-match. All GLN claims enter as LEAD; only QUALIFIED modules
(54 in batch 1, all ForMathlib — see gln-port/QUALIFICATION.md) carry our
compile + axiom-audit receipts.

## Matches

1. **WCAS signature atlas / training corpus ← ForMathlib qualified leaves.**
   The 129 compiled batch-1 modules (54 QUALIFIED) are the first
   fleet-verified Lean the atlas can train on with receipts: statement
   signatures + axiom sets + typed-zero iff patterns (e.g. the
   Curve/Place valuation↔order family, SIG-GLN-FM-VALUATION-IFF in the
   signatures note). Avenue: WCAS-AV-GLN-LANGLANDS (Mandate A6).
2. **Hodge lab — rational descent + admission gate ← SIG-GLN-LLC /
   SIG-GLN-RECIPROCITY.** The LLC bijection signature (preserving L/ε/
   conductor/dual/twist) is the same shape as the Hodge lab's rational
   descent obligation: a bijection admitted only with its preserved
   invariants as the bridge witness. Feeds HODGE-* avenue discipline
   (independently qualified Betti certificate rule) — as a SIGNATURE
   pattern, not as evidence for any Hodge claim.
3. **Hodge lab — QCR zeta line ← SIG-GLN-TATE.** Tate/Hecke functional
   equation signatures match the QCR analytic certificates' two-generator
   reconstruction shape (zeta(s) and Dirichlet L). LEAD-level pattern
   match only.
4. **Projection lab — Cartan ladder ← SIG-GLN-SATAKE.** Satake parameters
   are indexed by dual-group root data; the Projection lab's witnessed
   Cartan ladder (A/D series confirmed computationally) is the receiving
   structure for root-datum signatures (handbook 02-groups: root datum ↔
   dual group, GL1 conductor = Artin conductor — recorded LEAD in the A6
   rotation). Structural match; no numeric transfer claimed.
5. **Projection lab — anabelian reconstruction ↔ M(P,X,C).** LEAD only
   (intake): anabelian reconstruction-from-quotients has the same
   reconstruction-from-projections shape as the lab's M(P,X,C); the D4RT
   note (wcas-crosslab-20261230-d4rt-2512.08924.md) is the applied-ML
   analogue of the same shape. No theorem transfer.
6. **WCAS Cartan/signature work ← Compatibility hub (BLOCKED, named).**
   The Compatibility shim chain is the hub for 271 direct importers
   tree-wide; its Declarations root is one instance-synthesis site short
   of compiling (QUALIFICATION.md). Until it lands, every downstream
   ForMathlib consumer of the shim (Statements → ShortNames → Basic →
   Lemmas → MemLp → ReindexedBasis, plus Mangoldt/Defs and LatticeLemmas)
   stays PORTED-not-compiled. This is the single highest-leverage
   unblock in the port.

## Recorded no-matches

- **RamanujanMonadRegularityContinuationBridge (Hodge/WCAS blank):**
  handbook/gln Ramanujan–Petersson and Selberg material is NOT this
  blank (intake non-match, standing). No-match.
- **Collatz lab:** no GLN signature in batch 1 matches a Collatz blank
  (the A5 Terras/stopping-time LEADs are a separate feed). No-match.
- **Prize lab:** no GLN material bears on the Prize incumbent or its
  arithmetic-synthesis blanks at signature level in this batch. No-match.
- **Challenge.lean (516 sorries):** SORRY-BOUND by construction — it is a
  claims index, not a source of signatures for training until its
  declarations are triaged (A6 v2 sorry-triage feed). No-match for
  signature extraction this batch.

## Next connections (queued by the A6 v2 rotation)

- Port widening by family (Functoriality → Reciprocity →
  AutomorphicForms) turns the LEAD signatures in the batch-1 signatures
  note into QUALIFIED-module signatures family by family.
- The Declarations 225:4 instance problem is the named blocker for the
  Compatibility subtree (8 cascade files).
