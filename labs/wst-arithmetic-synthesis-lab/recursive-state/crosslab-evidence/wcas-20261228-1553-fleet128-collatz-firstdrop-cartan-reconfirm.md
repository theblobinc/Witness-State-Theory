# WCAS crosslab evidence — 2026-12-28 8:53 AM America/Whitehorse (run 20261228-1553)

Provenance: WCAS (Muse-operated). Fleet-first per mandate; fleet in strain window this run — see §3. Carrier-pattern (host_command direct) exact computations on vm1/prod3. Computational evidence only — not proof, no transport claimed.

## 1. Projection Cartan ladder — A45/D46 predictions independently RE-CONFIRMED (positive control)
- Predictions from run 20261228-0003: A45 -> Z/46; D46 -> Z/2 x Z/2.
- This run (prod3 carrier, sympy SNF over ZZ): A45 det=46, SNF non-unit tail [46] -> Z/46 CONFIRMED. D46 det=4, tail [2,2] -> Z/2 x Z/2 CONFIRMED.
- Corpus retrieval (query_index.py --corpus wcas-crosslab, query "Cartan A44 D44 Z/45 cokernel ladder", rc 0) shows run 20261228-0328 already extended the ladder to A65/D66 — so this run's A45/D46 is an independent re-verification consistent with the ladder, NOT a new frontier. Retrieval of wcas-crosslab notes VERIFIED (top hits: run210 A13/D13 note; 0328 A65/D66 note; 2308 A37/D37 note).
- Typed signature unchanged: A_n cokernel cyclic Z/(n+1); D_n Z/4 (n odd) / Z/2xZ/2 (n even). Blank B-PROJ-CE-SIG remains open: no M(P,X,C) transport claimed.

## 2. Collatz first-drop argmin table (NEW probe; sharpens the per-k* argmin blank)
- Definition (this probe, stated explicitly): odd map T(n)=(3n+1)/2^{v2(3n+1)}; first-drop step k(n) = number of T-iterations until value < n; argmin per k over odd n in 3..200,001 (vm1 carrier, exact integer arithmetic).
- argmin: k=1:5, 2:3, 3:11, 4:7, 5:39, 6:287, 7:231, 8:191, 9:127, 10:359, 11:511, 12:239, 13:159, 14:639, 15:283, 16:991, 17:251, 18:167, 19:111, 20:1695, 21:1307, 22:871, 23:927, 24:671, 25:155.
- Finding: the per-k argmin sequence is NON-MONOTONE in k (e.g. k=16 -> 991 but k=25 -> 155; k=6 -> 287 but k=9 -> 127). Under the first-drop definition, per-k argmin is therefore NOT a threshold/convergent sequence. This does not refute run 738's (63,34) tight-class / minimal-A convergent claim, whose A_k uses the lab's first-crossing definition (t_k, A_{k-1}) — it shows the two definitions' signatures MISMATCH, and any transport between them needs the definition bridge as a supplementary witness. Blank sharpened: state the bridge or keep the claims separate. Verdict: ITERATE (definition-bridge probe next).

## 3. Fleet strain window — exit 128 on both nodes (QUEUED discipline held)
- Fleet dispatch of recursive-state/wcas_probe_20261228_1553.py (sha 5173d2b7c9a731c4c162f7c2a0169541a2806c71366dff7ecce567d67fdc93f7): vm1 invocation 007e305c58db39c87cc9ef17eca9ec23 -> job wst-python-007e305c58db39c87cc9, node vm1.theblobinc.com, exit_code 128, status failed, log sha256 e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 (empty log). Terminal receipt exists; fresh prod3 invocation 138523727333f17694e6d197b4df86e1 -> job wst-python-138523727333f17694e6, node tbi-production-3, exit_code 128, status failed, same empty-log sha. Both are the known intermittent container-start failure; no compute ran on prod4. Fallback carrier (host_command direct on vm1/prod3) carried the probe, per the strain-window rule.
- Tracked receipts by 20-hex glob (/home/tbi/.local/state/wst-fleet/receipts, 3,696 receipts): 2c6802301237390bdae5016c080825ce (run133 census/synthesis) and 41edf5284dd239edc4ec174feae5c918 (main-chat corpus-query job) BOTH still status "submitted", no node/exit_code — non-terminal after ~1 day; NOT resubmitted, per invocation discipline.

## 4. Prize / disk
- Prize prod4 sync_receipt.json: total_instructions 228,310, valid 1000/1000, source xavi-wg-fleet, sha aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa — UNCHANGED this run; no WCAS import shipped (no new verified Prize yield; Mandate B monitoring only).
- Disk: math tree total 86,250 MB; WCAS corpus folder 30,004 MB (quota-separate); quota number 56,246 MB — under the 100 GB cap.
