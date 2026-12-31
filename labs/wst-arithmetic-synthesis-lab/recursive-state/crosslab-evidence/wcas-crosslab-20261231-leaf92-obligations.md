# WCAS cross-lab evidence — leaf 92's three remaining obligations routed through WCAS (2026-12-31)

Work identity: `wcas-leaf92-obligations-20261231`. Provenance: Hugh asked on
Dec 31, 2026 whether WCAS can help figure out what remains of leaf 92, and
directed that it be put to work on it. Leaf 92 is desk step
`wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H1`; its submission draft is
assembled and NOT-QUALIFIED solely because of the placeholder
`leaf92_realization`, whose type is the entire universal H1 proposition of
that reduction. The scope correction (§9 of
`labs/wst-hodge-lab/docs/LEAF92-SUBMISSION-ASSEMBLY-20261231.md`) names the
three open obligations: (a) the Fermat-114 algebraic join seed realization
under acceptance checks A1–A4 of
`docs/FERMAT-114-BRIDGE-AMENDMENT-2-20261231.md`; (b) a universal
proper-support theorem; (c) the formalized implication from (a) and (b) to
the universal statement. This note seeds one WCAS avenue per obligation,
records what WCAS machinery was actually run against each, and states per
obligation what WCAS can do, what it did, and what is missing and from whom.
Computational evidence is never labelled proof; peer claims stay peer claims.

## Avenues seeded

- **HODGE-LEAF92-JOIN-PROFILE** — obligation (a): the Betti-versus-profile
  comparison for a constructed join seed. Objective: take any candidate
  realization package for step 2 of the Fermat-114 bridge and run it through
  the lab's acceptance harness (`src/leaf92_acceptance_harness.py`,
  sha256 `61d7e313098999dbf9cf805b01ffb416d590a2c0eca7566b6383109921fc5f47`)
  cross-node in exact arithmetic. A WCAS contribution counts when a package
  passes A1 and A4 mechanically on prod3 and vm1 with byte-identical output;
  A2/A3 verdicts are recorded with every missing item named.
- **HODGE-LEAF92-PROPER-SUPPORT** — obligation (b): the universal
  proper-support theorem. Objective: corpus and signature surveillance for
  material bearing on the proper-support statement in this reduction family,
  and exact maintenance of the in-tree equivalence record
  (`docs/R3-LEAF92-PROPER-SUPPORT-EQUIVALENCE-20261230.md`). A WCAS
  contribution counts when it produces either a candidate proper support Z
  for a named instance with a computable nonzero-period witness, or a corpus
  result that changes the statement's recorded status. Retrieval hits are
  LEADs only.
- **HODGE-LEAF92-IMPLICATION** — obligation (c): the formalized implication.
  Objective: maintain the dependency graph of the leaf-92 chain under the
  WCAS dependency-unlock analyzer (`src/wcas_dependency_unlock.py`,
  sha256 `864062ec298f80b07efcbc05c267a7c4e0480a1b4d6fb819f6a75e5b0c5a4e13`)
  so the minimal set of statements whose qualification completes the chain
  is always computed, not asserted. A WCAS contribution counts when the
  graph's primary roots and unknown blockers are recomputed from current
  records after any input changes state.

## Obligation (a) — the join seed through the acceptance harness

Method. The profile space is the 56-component signed-profile space over
ℚ(ζ₁₁₄); a candidate is mechanically checkable exactly when it is delivered
as a package in the harness schema `wst-leaf92-candidate/v1` (explicit
terms, claimed profile, stated pairing, algebraicity data, receipts). Two
packages were run on prod3 (driver PID 2470619) and vm1 (driver PID 634376)
from the recurrence share folder `l92-wcas-20261231/`:

- Positive control — the Pham seed package
  (`witnesses/leaf92-acceptance-harness-20261231/pham-cO-orbit1.package.json`,
  sha256 `c26aaa1c8f8987ad9e1a660166eda3fa4fe7035c15cecc41ecb964ecd297923b`),
  claim level `profile_level`: rc 0 on both nodes, harness output sha256
  `21be39ba1bc49cf1d6c7db043a89d5ac11345c8764bdb7772e49f6448456ade8` on both
  nodes (byte-identical, so A1's cross-node condition is met). Verdicts:
  A1 PASS, A2 PASS, A3 FAIL (by design — the Pham seed is marked Betti
  data, and Amendment 2 records that it is not an algebraic cycle), A4 PASS.
  The machinery works, and the profile comparison the obligation turns on
  is mechanically checkable cross-node for any candidate that supplies
  terms.
- Test article — the package assembled from everything the peer's join
  document (`docs/FERMAT114-EXPLICIT-JOIN-PAIRING-20261231.md`, sha256
  `c989240b868db6bdab49b175d9669dd00e8c14c31d96302a0cff7b648c21bb89`)
  supplies: construction type "join construction", claim level
  `step2_discharge` (the strongest form the relay suggested; the document
  itself disclaims this level), its two receipts (the document and its
  input verifier, sha256
  `a656bdb8337b43b4c7ea0cff1da5ceb6e85ad5eac49dacb66ce448e88133dbff`), an
  empty term list, and no claimed profile, no stated pairing, and no
  algebraic data — because the document contains none. rc 0 on both nodes,
  harness output sha256
  `55b4c72d3a11a36bba3677c2960dd8429803595c8d18ba9cfc892fc6adc6c4af` on both
  nodes (byte-identical). Verdicts: A1 FAIL, A2 FAIL, A3 FAIL, A4 FAIL,
  with the harness's named reasons:
  - A1: "claimed_profile could not be parsed: KeyError: 'claimed_profile'";
    the profile recomputed from the supplied terms is the zero vector.
  - A2: "missing or malformed package items: explicit_terms (non-empty
    list); claimed_profile{encoding,...}; stated_pairing{value,...}".
  - A3: "by-construction claim carries no explicit algebraic data
    (algebraic_data.defining_equations or .coordinate_data is empty)".
  - A4: "stated_pairing could not be parsed"; the recomputed pairing with
    z_lambda is 0, not −72γ or any declared multiple or conjugate of it.

The missing datum, stated exactly. The join document's constructed class
cannot be expressed in the profile space — not because the space or the
machinery is lacking, but because the document never assigns the class a
single coefficient. What the peer must supply is the coefficient readback
of the lifted rational (1,1) divisor on the product of the H¹ source
surfaces and curves, pushed forward through the tensor correspondences and
the join T and projected to the β orbit, delivered as: (i) `explicit_terms`
— the constructed class's character/residue expansion with rational
coefficients, in the harness's term forms; (ii) `claimed_profile` — its
56-component signed-profile vector in one of the harness's three encodings;
(iii) `stated_pairing` — its pairing with z_lambda and the declared
relation to −72γ (equality, named nonzero rational multiple, or named
Galois conjugate); and (iv) `algebraic_data` — defining equations or
coordinate data for the explicit source maps/resolutions and the divisor.
This is precisely the document's own stated next gate ("produce explicit
smooth source maps/resolutions and divisor (or algebraic correspondence)
with coefficient readback, and compare the Betti projection with the exact
profile"). Until those four items exist, A1 and A4 cannot even be stated
for this candidate and A3 rests on the unreviewed classical-inputs
argument. The document's exact-arithmetic inputs stand as previously
verified (36 conjugates' age conditions and both Fine-interior
certificates CONFIRMED in
`docs/FERMAT114-JOIN-PAIRING-VERIFICATION-20261231.md`); its pairing
identity ⟨T(v),T(w)⟩ = −114⟨v,w⟩ is not computable from anything finite it
supplies, and the shorter transfer identities are CONFIRMED
(`docs/WAVE-CLAIMS-VERIFICATION-20261231.md`) — none of that is a profile
for the constructed cycle.

Verdict (a): ITERATE. WCAS can and does run the comparison mechanically;
the blocker is a named missing datum owed by the join lane, not a WCAS or
machinery gap.

## Obligation (b) — proper support

What the record already establishes. The in-tree equivalence record
(`docs/R3-LEAF92-PROPER-SUPPORT-EQUIVALENCE-20261230.md`, Dec 30, 2026) is
a classical paper-level reduction, not a Lean qualification: for fixed
admissible data, H1's all-accuracy conclusion holds if and only if there
is a proper closed algebraic subset Z of X and a class in H_2k(Z,ℚ) whose
image has nonzero real η period; globally, H1 throughout is equivalent,
under the classical comparisons, to every rational Hodge class lying in
the sum S of images from proper closed algebraic subsets — and that
assertion is Hodge-conjecture-equivalent by induction on dimension, not a
shortcut around it. The peer's reported conditional theorem (all interior
degrees for qualifying varieties) is consistent with that shape and
remains a PEER CLAIM. The Lefschetz pruning in the same record narrows
the nonvacuous search to rational primitive (d−k, d−k) classes, with only
the middle degree k = 2 genuinely new in dimension four; for the
Fermat-114 instance, a proper algebraic support (possibly a singular
threefold) carrying an H4 witness of nonzero η period would suffice, and
no such Z is provided by the existing period table.

Corpus queries. Eight queries ran through `query_index.py` (driver on
prod4, PID 3567285, receipt `query-receipt.json` in the staging folder,
sha256 `3e3953db9b47b57890ba2df9ffde66ee0e21e3556281579c53085fda547fb72d`),
all rc 0. Positive controls PASS: the wcas-crosslab control
("HODGE-DUAL-JACOBIAN period duality socle functional") returned
first-party crosslab evidence at score 0.3765, in the recorded control
range (0.381); the langlands-handbook control ("Satake") returned a
handbook chapter at 0.4115, at or above its recorded control level
(0.341). Retrieval is healthy; its file-level ranking is coarse, as the
lab has recorded before. Target results, all LEAD-level only: the
crosslab proper-support query's top hit (0.4064) is a run note with no
proper-support content; the crosslab coniveau query's visible top hit
(0.3322) is an unrelated radio-handbook page; the lab-corpus
proper-support query returned Collatz-lab files (0.5774 / 0.4714) and did
not surface the in-tree equivalence record; the all-corpus proper-support
query returned unrelated books (0.4714), consistent with the recorded
corpus gap (no retrievable algebraic-geometry literature). The two
target-c queries (crosslab leaf-92 chain; lab R3.H2) produced no parseable
material in the driver's receipt (its per-query raw capture was capped at
1,200 characters — a driver limitation, recorded here). Net: the corpora
hold nothing that changes obligation (b)'s or (c)'s recorded status; the
proper-support content for this reduction family lives in the lab's own
tree documents, not in the retrievable corpus.

Verdict (b): ITERATE. WCAS's role here is surveillance and instance-level
support search; the theorem itself is a geometric construction problem
(producing Z from the input class) that no rank probe or retrieval pass
discharges, and its universal form is exactly as strong as the conjecture
it feeds.

## Obligation (c) — the implication, as a dependency graph

The leaf-92 chain was modelled for the dependency-unlock analyzer with
statuses taken from the verified records (step-1 profile model and the
acceptance harness QUALIFIED; the two primary failures and two unknowns
below; everything downstream cascade-failed). Input
`leaf92-deps.json` (sha256
`7770aa8ede8e18a4cb1f59aedaab9b4498e36f208d667095540999159bd438f5`) was run
on prod3 and vm1; both nodes returned the identical analysis:

- Primary roots (2): `A_profile_package` — the coefficient-readback
  package of obligation (a); and `B_statement_generality` — the
  proper-support theorem stated at the reduction's full generality in a
  form our tree can qualify.
- Single-root leverage: repairing `A_profile_package` makes
  `A_construction_receipts` and `A_pairing_zlambda` eligible (2 nodes);
  repairing `B_statement_generality` makes `B_proof` and `proper_support_B`
  eligible (2 nodes). The pair together makes 4 nodes eligible, with
  joint-only count 0 — the two obligations are independent inputs, neither
  substitutes for the other.
- Unknown blockers: `A_algebraicity_review` (the independent review of the
  join document's classical inputs — Batyrev's criterion, MMP/abundance
  uniruledness, the quotient-lattice normalization — which the document
  itself flags as "must be independently reviewed, not assumed") blocks
  `join_seed_A`, and through it `impl_formalization` and
  `leaf92_realization`, regardless of the primary repairs. `desk_unpaused`
  is an external unknown on `desk_submission` only.
- Minimal completing set: qualify `A_profile_package` and resolve
  `A_algebraicity_review` (obligation a), qualify `B_statement_generality`
  and `B_proof` (obligation b), and then `impl_formalization` — the Lean
  assembly of the implication inside the desk's reduction framework — is
  the only remaining work item on the chain; `leaf92_realization` follows
  from it mechanically. Eligibility is reattempt eligibility, not
  qualification: each named item still needs its own receipts.

Verdict (c): ITERATE. The implication itself is not started and cannot be
completed before its two inputs exist, but its shape is now fully
computed: two independent primary inputs, one review unknown, one
formalization item.

## Receipts

- Staging and outputs: recurrence share folder `l92-wcas-20261231/`
  (prod3 view `/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/l92-wcas-20261231/`,
  prod4/vm1 view `/srv/xavi-recurrence-vm1-prepare/l92-wcas-20261231/`):
  driver.py sha256 `f61f85f03164939d99edace985c49ca938baf082747df6319f67d818095e4451`;
  join.package.json sha256
  `20015357c222ce61d7b5bf267cd29355bb0b1d349faa4491284d9187aa9e1e1b`;
  per-node receipts `receipt-tbi-production-3.json` and
  `receipt-vm1.theblobinc.com.json` (drivers launched detached: prod3 PID
  2470619, vm1 PID 634376; both rc 0).
- Bridge witness used by the harness:
  `witnesses/fermat114-bridge-construction-20261230.json`, sha256
  `783d01b71735123a01e636571fa5b8fea32db39139a77f99bc5f7e73aa3ae139`.
- Corpus queries: query_driver.py sha256
  `3613bd3764129d5d9688212d439c09d729ac9c62da6904649134bcbc12a5fffa`,
  launched detached on prod4 (PID 3567285) through the lab's own readback
  lane (query_index.py), receipt `query-receipt.json` sha256
  `3e3953db9b47b57890ba2df9ffde66ee0e21e3556281579c53085fda547fb72d` in
  the staging folder; all eight queries rc 0, controls as recorded in the
  obligation (b) section. Two earlier synchronous attempts to run the
  controls through host_command returned unconfirmable responses under
  tag `l92-qctrl` and were not resubmitted; the detached driver is the
  same operation carried by the sanctioned route.
- No heavy compute ran on prod4; the corpus queries ran through the lab's
  own readback lane (query_index.py) as a detached reader writing to the
  share. Nothing in this note discharges leaf 92, R3.H2, or the root.
