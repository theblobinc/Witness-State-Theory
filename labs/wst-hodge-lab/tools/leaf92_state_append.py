#!/usr/bin/env python3
"""Append the leaf-92 assembly pointer to the Hodge lab STATE.md exactly
once (work_id fermat114-leaf92-assembly-20261231) and verify by read-back."""
import hashlib

STATE = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-hodge-lab/STATE.md"
MARKER = "fermat114-leaf92-assembly-20261231"
SECTION = """
## Leaf-92 submission assembly — Dec 31, 2026 (work_id fermat114-leaf92-assembly-20261231)

Record: docs/LEAF92-SUBMISSION-ASSEMBLY-20261231.md (sha256 66d4ee1c102fa7fac2deacc2eb37d39a8cf27d09f6da692eda93714ecf158b2a). The submission-shaped draft for leaf 92 (step wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H1; statement constant OMA.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1.H1, defined as H1 in the parent reduction file, mirror sha 10645925cbe00c8bcfe0667c5627d7f208ffde6febab72e35edfe868c994f1fc) is landed at lean/drafts/HodgeLeaf92SubmissionDraft.lean (sha256 06072800e4506d8b4d41fcfa35fce14025bda0ecaa09b73b07fa30f66cb13514): desk shape (parent-reduction import, step comment, Credit @theblobinc), step 1 cited from the Pham/carrier seed records, and ONE named placeholder theorem leaf92_realization carrying the draft's single sorry for the open realization (Amendment 2 checks A1-A4). The statement is referenced by constant, never re-typed: the mechanical name diff against the source is EMPTY, and the elaboration-level identity check (example : <desk constant> := OMA.solution) compiled rc 0. Qualification driver: tools/leaf92_qualify.py (sha256 e3adff09fdd8b0bbcb6877f36f22ddb2a94b86c3b8b7c015d49e9b35c1fafe60) — stages the five ancestor modules sha-verified from the mirror (one disclosed device: the two-line contDiff_apply patch on R3_H2_R3, patched sha d173d7f248f67d842055b64b542c2bf1e7739e61cd1158e45ba64684d5a18e7b, statement-preserving per the R3-chain qualification record), compiles in wst-lean:v4.35.0, audits axioms, greps comment-stripped code. Draft run on prod3 (bundle leaf92-assembly-20261231/run-prod3b/ on the recurrence share): all ancestors and the candidate rc 0, candidate log's only warning is the placeholder sorry, audit shows sorryAx on exactly the placeholder and OMA.solution, verdict NOT-QUALIFIED with the placeholder as the sole reason — the pipeline is proven end to end. The vm1 leg is launched (run-vm1c/) and still in flight behind vm1's multi-lane podman load queue; its verdict.json is the one outstanding receipt. Nothing was submitted or claimed; the desk is paused. When the realization lands: replace the placeholder's proof, copy the file to the desk proof path, run the driver on both nodes — QUALIFIED is the submission-ready receipt.
"""

data = open(STATE, "rb").read()
count_before = data.count(MARKER.encode())
size_before = len(data)
if count_before == 0:
    with open(STATE, "a", encoding="utf-8") as f:
        f.write(SECTION)
    data = open(STATE, "rb").read()
print("marker_count_before:", count_before)
print("marker_count_after:", data.count(MARKER.encode()))
print("size_before:", size_before)
print("size_after:", len(data))
print("size_delta:", len(data) - size_before, "expected:", len(SECTION.encode()))
print("state_sha256:", hashlib.sha256(data).hexdigest())
