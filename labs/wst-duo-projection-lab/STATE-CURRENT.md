# DUO Projection Lab — CURRENT STATE

**This file is the lab's current-state head.** It states the verified
position in one place. The append-only ledger is `STATE.md` (through
step 607 / Rev 350, head v168) plus `STATE-LEDGER-SUPPLEMENT-20261227.md`
(post-607 entries, including the folded `STATE-CORRECTION-20261227.md`
content). History is never rewritten; this head is replaced at each
head install. Layout and restructure record: `RESTRUCTURE-20261227.md`.

Head basis: STATE v168 / step 607 / Rev 350 (Dec 25, 2026), audited
Dec 27, 2026. STATE.md sha256 at audit:
`00ef44adc4ec2d0800dd82a59aec6a1b9e4233300b314d7b24244b92473b8f68`
(955,894 B, 8,823 lines, byte-unchanged by the restructure).

## Verified position (one screen)

- **Proved core.** M(P,X,C) minimum-witness theory: fibre cost exactly
  ⌈log₂|fibre|⌉, attained by construction; supplementary-witness
  construction hits n − rank exactly; verified on thousands of exact
  random systems. Canonical choices overshoot the true minimum
  unboundedly (step 382: need 1 vs canonical n).
- **Temporal reconstruction is PROVED** — priority theorem step 120,
  general rank form step 128 (D_unresolved(k) = n − rank(O_k)), concrete
  Lean form steps 129–131; the A.3 RREF↔rank bridge CLOSED at step 448;
  the adopted-directive queue closed in full at step 451. Any older
  "not yet proved / bridge still open" line in the ledger is a
  historical step record (Rev 158 era), superseded by step 448.
- **Recursive refinement is built out, with one honest negative:**
  staged + reversible composition Lean-proved (007/008); finite checks
  8/8 within stated bounds (step 17); refinement engine 1,200 random
  finite cases, 0 failures (steps 452/452b, Rev 180); gain permanence
  proved (step 373); RecursiveRefinement.lean compiled axiom-free.
  **Greedy refinement is NOT optimal in general** — it matched the
  exhaustive optimum in 802/810 small cases (recorded negative result).
- **CE r3 ladder frontier: r3(80) cross-node VERIFIED** (Dec 27, 2026).
  r3(81)/(82) dispatched step 628 — receipts absent. r3(83)/(84)
  dispatched step 629 — outstanding. r3(77)/(78) absent; r3(71)-vm1 and
  r3(73)–(76) submitted-only (steps 624/625). Exceptional primes are
  divisors of λ, λ−1, λ+1.
- **Cross-lab inputs (attributed, not lab results).** WCAS Cartan
  ladder: Aₙ cyclic Z/(n+1), Dₙ parity split (odd n → Z/4, even n →
  Z/2×Z/2), verified through n=38; n=39 reported via WCAS runs 201/202.
  WCAS cancellation boundary: additions-only vs additions+subtractions
  minima for singleton targets diverge exactly at
  {31, 47, 62, 63, 71, 79, 93, 94, 95, 124, 126, 127} for n ≤ 128;
  n=127 saves 2 with ONE cancellation. Transport warning:
  additions-only minima are INADMISSIBLE as lower bounds in
  subtraction-admitting regimes (Prize calculator, DUO projection).
- **Open.** S54.1 five-axis source (ledger: UNRESOLVED; see node
  PROJ-S54); the Lie chapter's open Lean items (general-p DUO
  decomposition, Heisenberg isomorphism, reflection criteria,
  objectives A–D witness costs, quotient centre preimage, WL019–WL020);
  steps 608–620 deploy queue (dry-runs assembled in the goal workspace,
  deploy-split owed, in order behind Rev 350).

## Layout (post-restructure, Dec 27, 2026)

Root holds only charter/status documents. Step working artefacts live
in `steps/` (601 files: the duo_*.py drivers/probes/fixes/runs and
probe notes). Transfer segments live in `archive/transfer-chunks/`
(572 files: duoNNN_partK.txt + .b64 segments). dev_rpc backup copies
live in `archive/dev-rpc-backups/` (62 files). Unclear-home items are
in `archive/misc/` (3 files). Three chunk files referenced by
`results/step{497,498,505}_existence.txt` keep root symlinks into
`archive/transfer-chunks/`. `results/` (1,435 files), `lean/` (675),
`src/` (331), `releases/` (166 files, ~1.56 GB), `tests/` (308),
`manuscript/`, `references/`, `experiments/`, `figures/`,
`visualizer/`, `verification/` were already charter-shaped and are
unchanged. Full mapping: `RESTRUCTURE-20261227.md`.

## TECH TREE

Node format (generic, programme-liftable): every node carries **id**,
**statement**, **prerequisites**, **state** (witness classification:
Realized / Extendible / Unresolved / Inadmissible), **cheapest next
probe**, **assigned compute**, and **receipt** when Realized.
Roots: PROJ-ROOT-MINWIT (M(P,X,C) minimum-witness theory),
PROJ-ROOT-RECON (exact reconstruction), PROJ-ROOT-CELIE (CE / Lie
track), PROJ-ROOT-PAPER (white paper / release line).

### Realized

#### PROJ-MINWIT-CORE — minimum sufficient witness core
- statement: For (P,X,C), the minimum witness cost is exactly
  ⌈log₂|fibre|⌉ and is attained; a supplementary witness of size
  n − rank suffices and is minimal.
- prerequisites: none (root PROJ-ROOT-MINWIT).
- state: Realized.
- cheapest next probe: none (closed core; extensions are child nodes).
- assigned compute: none.
- receipt: STATE.md ledger (steps ≤ 607); GOAL.md theorem statements.

#### PROJ-MINWIT-CANON-NEG — canonical choices overshoot (negative)
- statement: Canonical witness choices overshoot the true minimum
  unboundedly (need 1 vs canonical n, step 382).
- prerequisites: PROJ-MINWIT-CORE.
- state: Realized (negative result).
- cheapest next probe: none.
- assigned compute: none.
- receipt: STATE.md step 382.

#### PROJ-RECON-TEMPORAL — temporal reconstruction theorem
- statement: D_unresolved(k) = n − rank(O_k): antitone, zero iff
  rank = n, stabilizes within n steps; supplement exact and minimal.
- prerequisites: PROJ-MINWIT-CORE.
- state: Realized.
- cheapest next probe: none.
- assigned compute: none.
- receipt: STATE.md steps 120, 128, 129–131; A.3 bridge closed step
  448; directive queue closed step 451.

#### PROJ-RECON-PATHIND — path independence / staged composition
- statement: Staged + reversible composition is path-independent
  (Lean 007/008); finite checks 8/8 PASS within stated bounds.
- prerequisites: PROJ-MINWIT-CORE.
- state: Realized.
- cheapest next probe: none.
- assigned compute: none.
- receipt: STATE.md steps 007/008, 17.

#### PROJ-RECON-REFINE — recursive refinement engine
- statement: Recursive refinement terminates with permanent gain;
  engine passes 1,200 random finite cases with 0 failures;
  RecursiveRefinement.lean compiled axiom-free (6 theorems).
- prerequisites: PROJ-RECON-PATHIND.
- state: Realized.
- cheapest next probe: none.
- assigned compute: none.
- receipt: STATE.md steps 373, 452/452b (Rev 180).

#### PROJ-RECON-GREEDY-NEG — greedy refinement not optimal (negative)
- statement: Greedy refinement matched the exhaustive optimum in only
  802/810 small cases; greedy is NOT optimal in general.
- prerequisites: PROJ-RECON-REFINE.
- state: Realized (negative result).
- cheapest next probe: none (recorded; do not re-litigate).
- assigned compute: none.
- receipt: STATE.md steps 452/452b records.

#### PROJ-CELIE-HE — [H,E] sole sl2@2 vs Heisenberg@2 witness
- statement: The [H,E] coefficient (2 vs 0) is the sole distinguishing
  witness between sl2@2 and Heisenberg@2.
- prerequisites: none (root PROJ-ROOT-CELIE).
- state: Realized.
- cheapest next probe: none.
- assigned compute: none.
- receipt: STATE.md ledger (Lie track, steps ≤ 607).

#### PROJ-LIE-WL-PROVED — Lie chapter proved registry items
- statement: WL001–WL002 alternation/skew criterion proved; WL003
  characteristic-2 counterexamples proved; WL006 sl2 relations over Z
  proved; WL008 DUO decomposition proved for p ∈ {2,3,5}.
- prerequisites: PROJ-ROOT-CELIE.
- state: Realized.
- cheapest next probe: none.
- assigned compute: none.
- receipt: manuscript/chapters/witnessed_lie_algebras.tex claim
  registry; lean/ + lean/WitnessedLie/.

#### PROJ-CE-R3-80 — CE r3 ladder through r3(80), cross-node verified
- statement: CE r3(79) and r3(80) SNF tables agree across prod3 and
  vm1 with identical log hashes; CE table d1 SNF (1,1,1,79,79),
  d2 (1,1,81) at r3(80).
- prerequisites: PROJ-ROOT-CELIE.
- state: Realized.
- cheapest next probe: none (frontier continues at PROJ-CE-R3-81).
- assigned compute: none.
- receipt: r3(79): prod3 job wst-python-b598f3c527ea14d0ce0c, vm1 job
  wst-python-43c651884ebe61685e84, log sha256
  f13bb9d56d36dcb8936d0f78379c233c0365b3ceaedfade34ad9c425a214e5f2.
  r3(80): prod3 job wst-python-666a79cdaf9778b15af9, vm1 job
  wst-python-e695b77d0421bf07b627, log sha256
  3b1e304524a0c84defd9d6e50f19f15a00b55333cd4589384ea19b77dfc53922.
  Goal-workspace records: step628/step629 fleet notes.

#### PROJ-XLAB-CARTAN — WCAS Cartan ladder input (attributed)
- statement: Aₙ SNF cyclic Z/(n+1); Dₙ parity split (odd n → Z/4,
  even n → Z/2×Z/2); verified through n=38 by WCAS; n=39 reported via
  WCAS runs 201/202. Attributed cross-lab input, NOT a lab result.
- prerequisites: none (received input).
- state: Realized (as received input).
- cheapest next probe: none for this lab; ladder extension is WCAS's
  lane (A39/D39 confirmation).
- assigned compute: none (WCAS lane).
- receipt: WCAS crosslab-evidence notes; STATE-LEDGER-SUPPLEMENT-
  20261227.md §3 (WCAS handoff as received).

#### PROJ-XLAB-CANCEL — WCAS cancellation-boundary input (attributed)
- statement: Additions-only vs additions+subtractions minima for
  singleton targets {n}, generators {1}, diverge exactly at
  {31, 47, 62, 63, 71, 79, 93, 94, 95, 124, 126, 127} for n ≤ 128
  (each saving 1, except n=127 saving 2 with one cancellation).
  Additions-only minima are inadmissible as lower bounds in
  cancellation-admitting regimes. Attributed input, NOT a lab result.
- prerequisites: none (received input).
- state: Realized (as received input).
- cheapest next probe: none for this lab (multi-target extension is
  WCAS's lane).
- assigned compute: none (WCAS lane).
- receipt: STATE-CORRECTION-20261227.md §3; supplement §3.

### Extendible

#### PROJ-DEPLOY-608 — step 608 head install
- statement: Deploy step 608 (Aut p=359 sampled structure, CE r3(55)
  table, monomial sl3 p=359) as the next ledger head after Rev 350.
- prerequisites: head v168 / Rev 350 in place (satisfied); dry-run
  assembled (goal workspace step608prod_dryrun.json).
- state: Extendible.
- cheapest next probe: execute the 608–620 deploy-split for step 608
  only, verify new head by read-back, then re-evaluate 609.
- assigned compute: prod4 bookkeeping lane only.
- receipt: —

#### PROJ-STATE-MERGE — fold supplement into STATE.md
- statement: At the next head install, fold
  STATE-LEDGER-SUPPLEMENT-20261227.md into STATE.md as the first
  post-607 ledger entries and retire the companion-file pattern.
- prerequisites: a working STATE.md write lane (appends were blocked
  through both lanes in the Dec 27 audit; companion files are the
  standing pattern until then).
- state: Extendible.
- cheapest next probe: one STATE.md append attempt per head install,
  verified by sha read-back; on non-execution, keep landing companion
  supplements — never park the ledger.
- assigned compute: prod4 bookkeeping lane only.
- receipt: —

### Unresolved

#### PROJ-DEPLOY-609 … PROJ-DEPLOY-620 — steps 609–620 head installs
- statement: Deploy steps 609–620 in order (each: lines A/B/C —
  automorphism structure, CE r3 table, monomial counts — assembled as
  dry-runs in the goal workspace, stepNNNprod_dryrun.json).
- prerequisites: PROJ-DEPLOY-608 for 609; each step's predecessor
  deployed for the next (strict chain; deploy-split owed).
- state: Unresolved (blocked on the chain head, not on evidence).
- cheapest next probe: per step, confirm predecessor head installed +
  line JSONs present in the goal workspace, then deploy.
- assigned compute: prod4 bookkeeping lane; line compute already
  receipted or fleet python on prod3/vm1.
- receipt: —

#### PROJ-CE-R3-81 / PROJ-CE-R3-82 — dispatched step 628, receipts absent
- statement: CE r3(81) and r3(82) tables, dispatched to prod3 + vm1
  at step 628; no receipts in the fleet receipts directory at audit.
- prerequisites: PROJ-CE-R3-80 (satisfied).
- state: Unresolved.
- cheapest next probe: glob ~/.local/state/wst-fleet/receipts by the
  20-hex prefixes of the original ids — NEVER resubmit.
  Ids: 81-prod3 c5b58354063cafeb608e18f806e6bbed, 81-vm1
  e2d098b6fe32635a7058f1bc60b426f4, 82-prod3
  0b3e9a5941fb28c771eeea1d08736cf3, 82-vm1
  62bacb0e109791bea7293caa4947e8a8.
- assigned compute: none until a receipt lands (read-only glob).
- receipt: —

#### PROJ-CE-R3-83 / PROJ-CE-R3-84 — dispatched step 629, outstanding
- statement: CE r3(83) and r3(84) tables, dispatched to prod3 + vm1
  at step 629 (local validation tables exist; NOT lab results).
- prerequisites: PROJ-CE-R3-80 (satisfied).
- state: Unresolved.
- cheapest next probe: receipt glob by 20-hex prefix — NEVER
  resubmit. Ids: 83-prod3 444851ee23d3ad9cca0e936234d6f535, 83-vm1
  511bb1522e376f4091d19cef8fb717ba, 84-prod3
  ca7ae94e9e48baa547a2a596b49ba381, 84-vm1
  be2ecdfb2b048276f7256c2bb65678b3.
- assigned compute: none until a receipt lands (read-only glob).
- receipt: —

#### PROJ-CE-R3-EARLY-GAPS — r3(71)-vm1, r3(73)–(76), r3(77)/(78)
- statement: Earlier ladder rungs whose receipts never landed:
  r3(71)-vm1 and r3(73)–(76) submitted-only (steps 624/625);
  r3(77)/(78) dispatched step 626, receipts ABSENT.
- prerequisites: PROJ-CE-R3-80 (satisfied; ladder verified past them).
- state: Unresolved.
- cheapest next probe: receipt glob under the original step 624–626
  ids; reconcile only under the original identities when fleet
  capacity allows — never a fresh resubmission.
- assigned compute: none until receipts land (read-only glob).
- receipt: —

#### PROJ-CE-R3-85P — extend the CE r3 ladder past r3(84)
- statement: Continue the CE r3 SNF ladder (r3(85), r3(86), …) with
  cross-node verification at each rung.
- prerequisites: PROJ-CE-R3-83, PROJ-CE-R3-84 receipts collected or
  reconciled.
- state: Unresolved.
- cheapest next probe: dispatch r3(85) to prod3 + vm1 (fleet python)
  once 83/84 resolve; compare log hashes cross-node.
- assigned compute: fleet python, prod3 + vm1.
- receipt: —

#### PROJ-S54 — S54.1 five-axis source reconciliation
- statement: STATE.md records the S54.1 five-axis source UNRESOLVED
  (no five-axis source in the lab's theory). A resolution record
  (goal workspace S54-RESOLUTION.md, steps 461/462, Dec 23, 2026)
  claims resolution as a checked, attributed external WST leaf: the
  five values are values on separate axes (epistemic / resolution /
  modal / relational / observation) of a product state, not members
  of one enumeration. The lab ledger and the resolution record
  disagree; neither has been reconciled in the ledger.
- prerequisites: none.
- state: Unresolved (named honestly; the step-461/462 record is
  reported, not ledger-receipted).
- cheapest next probe: reconcile references/ + the STATE.md S54.1
  line against the step-461/462 record; either promote to Realized
  as an attributed leaf in the ledger or record why not.
- assigned compute: prod4 reads only.
- receipt: —

#### PROJ-LIE-DUO-GENP — general-p DUO decomposition in Lean
- statement: DUO decomposition is formally proved for p ∈ {2,3,5}
  (WL008) and computationally verified in general; the general-p
  Lean proof is open.
- prerequisites: PROJ-LIE-WL-PROVED.
- state: Unresolved.
- cheapest next probe: draft the general-p Lean module from the
  p ∈ {2,3,5} pattern; compile via fleet lean.
- assigned compute: fleet lean (vm1 preferred).
- receipt: —

#### PROJ-LIE-HEIS-LEAN — Heisenberg isomorphism in Lean
- statement: The Heisenberg isomorphism is computationally verified;
  its Lean proof is open.
- prerequisites: PROJ-LIE-WL-PROVED.
- state: Unresolved.
- cheapest next probe: formalize the computational certificate as a
  Lean proof skeleton; compile via fleet lean.
- assigned compute: fleet lean (vm1 preferred).
- receipt: —

#### PROJ-LIE-4H — modified residual 4H, Lean targets WL019–WL020
- statement: The modified residual 4H is computationally verified;
  Lean targets WL019–WL020 are open.
- prerequisites: PROJ-LIE-WL-PROVED.
- state: Unresolved.
- cheapest next probe: draft WL019 from the computational record.
- assigned compute: fleet lean (vm1 preferred).
- receipt: —

#### PROJ-LIE-REFL — reflection criteria
- statement: Reflection criteria (Lie chapter open problem) —
  analytically open.
- prerequisites: PROJ-ROOT-CELIE.
- state: Unresolved.
- cheapest next probe: literature + wg-faiss scrub for reflection
  criteria in the DUO setting; record a no-hit explicitly.
- assigned compute: prod4 reads / corpus query only.
- receipt: —

#### PROJ-LIE-OBJAD — minimum-witness costs for objectives A–D
- statement: Minimum-witness costs for objectives A–D (Lie chapter
  open problem) are not yet computed.
- prerequisites: PROJ-MINWIT-CORE.
- state: Unresolved.
- cheapest next probe: run the M(P,X,C) machinery on the smallest
  objective-A instance; record the cost table seed.
- assigned compute: fleet python (prod3 or vm1).
- receipt: —

#### PROJ-LIE-CENTRE-PRE — quotient centre preimage in Lean
- statement: Quotient centre preimage in Lean (WL sequence
  continues) — open.
- prerequisites: PROJ-LIE-WL-PROVED.
- state: Unresolved.
- cheapest next probe: state the preimage lemma in Lean; compile
  the statement via fleet lean.
- assigned compute: fleet lean (vm1 preferred).
- receipt: —

#### PROJ-PAPER-STATUS — white paper / release status surfaces
- statement: manuscript/main.tex is a self-declared "Working draft
  (Rev 01 skeleton)"; its theorem index correctly cites step 448l,
  and its line-41 status concerns external benchmark results, not
  theory lines. CHANGELOG.md ends at Rev 06 (Dec 20, bootstrap era).
  Both surfaces understate the lab's Rev 350 position.
- prerequisites: none (root PROJ-ROOT-PAPER).
- state: Unresolved.
- cheapest next probe: at the next release, refresh main.tex status
  text and extend CHANGELOG.md from the ledger; path-check only
  until then (manuscript input chapters/witnessed_lie_algebras
  verified resolving at audit).
- assigned compute: prod4 bookkeeping lane only.
- receipt: —

---

*Head installed Dec 27, 2026 by the restructure run (Hugh's directive,
Dec 27, 2026 ~11:16 PM). Next head install: at step 608 deploy or the
PROJ-STATE-MERGE fold, whichever lands first.*
