import hashlib
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
p = LAB + "/STATE.md"
st = open(p, "rb").read()
pre = hashlib.sha256(st).hexdigest()
assert pre == "aaf946ba2191e960b32fa6d043541e672905d04426cd026331c523bf3b6041b3", pre
assert st.count(b"Run 740") == 0
entry = """

## Run 740 - 2026-12-27 ~10:38 AM America/Whitehorse - DECISION TEST CROSS-VALIDATES THE {Amin, Amin+1} REFINEMENT (WINNER BUCKET AGREES AT ALL 31 k*); PREFIX-38 RESIDUAL 167; STEP-16 GLOBAL A16 >= 26

- prod4 coordination/dispatch/receipts only; heavy compute via k3s fleet dispatcher on vm1. Disk: /datastore2/xavi-wg/math = 52,097 MB (under 100 GB cap). wg-faiss corpus-index dir previously ABSENT; feed via this STATE.md ingest path.
- LANE: staging740 files (prefix38/step16/decision/driver740) landed via host_command 512-byte base64 chunks (write-lane fallback per Dec 27 binding); all 4 sha-exact via server-side digest files read back through dev_rpc. Probe: STATE pre-append 558,044 B, sha aaf946ba... (= run 739 post sha, cross-validated). Job output logs copied from the fleet receipts dir into staging740/out_*.log via host_command and read back through dev_rpc.
- RECEIPTS (all vm1.theblobinc.com, exit 0, status passed): prefix38 job wst-python-9e6c649347a0d8fe0104, inv 9e6c649347a0d8fe0104f7cba2798393, log sha256 bfbe81fd950d391c79bd8ae870c005b7bfa2c02be3a74ebf86a9767855dc2c36; step16 job wst-python-9d6c23c1ecdb58d6db9c, inv 9d6c23c1ecdb58d6db9c357cb70922ab, log sha256 e227ee9101490a02a7e2f4074414e79cc4dc428dfe3466120065d3a8c1d7fd44; decision job wst-python-511ed667eed8c6ebd6bd, inv 511ed667eed8c6ebd6bdfbcd4ca46cc6, log sha256 5c22c7857c6c282aee44fabef73ddfabe6939e85634d42ab9ee4144090960249.
- PREFIX-38: survivors_after_37=175 (= run 739 residual, cross-validated); excluded_at_38=8, all descend; residual_after_38=167; k* max 85; no_crossing=0.
- STEP-16: 1,681 qualifying (a1=1, non-descending through step 15), closed-form failures 0, 1,681 first-15 words. GLOBAL: max A16 nondesc 25, min A16 desc 26 -> descent at step 16 iff A16 >= 26 globally in range. Per-word nonuniform 160/1,681 (sampled nonuniform words are desc-only at step 16). Thresholds now A4>=7, A5>=8, A6>=10, A7>=12, A8>=13, A9>=15, A10>=16, A11>=18, A12>=20, A13>=21, A14>=23, A15>=24, A16>=26. Candidate descent_step16_closed is GLOBAL form only - Lean QUEUED as such.
- DECISION TEST (headline): independent bucket analysis over stabilized classes (odd n0<=1e6, R_g=n0 verified per class), k* in 10..40, classes bucketed by A in {Amin, Amin+1} with Amin=floor(k* log2 3)+1, ratios typed U_Q (rational). Winner bucket per k*: Amin at 27/31 k*, Amin+1 exactly at k* in {12, 18, 24, 25} - agreement with run 739's refined candidate at all 31 k* (31/31), from an independent code path (bucket-first rather than argmin-first). The {Amin, Amin+1} refinement now stands cross-validated by two independent computations; the S (word-shape) term deciding Amin vs Amin+1 remains uncharacterized. Full bucket detail (best-ratio class, min-U class, min-(S/D) class per bucket) is stored in staging740/out_decision.log and staging740/decision_summary740.json; extraction of the S/D decision invariant into this STATE is owed next run (dev_rpc reads of those two files returned empty this run despite verified existence/size - lane fault, not absence; not retried beyond the circuit limit, numbers not quoted unverified).
- LEAN: smoke inv 80fee752... still unconfirmed/unreplayed (not resubmitted). Lean QUEUED steps 4-16 (steps 11-16 global form only); dispatcher has no Lean family yet.
- Verdict: CONDITIONAL - the refined argmin candidate survived an independent cross-validation (falsification pressure applied, no shrinkage of P1/P2 themselves); residual 175 -> 167; step-16 global constraint added; no universal hypothesis discharged. P1/P2 OPEN. NEXT: extract the S/D decision invariant from the stored decision output (which word-shape quantity separates the four Amin+1 exceptions); prefix-39; step-17 global form.
"""
open(p, "ab").write(entry.encode())
st2 = open(p, "rb").read()
print("POST_SIZE", len(st2), "POST_SHA", hashlib.sha256(st2).hexdigest(), "RUN740_COUNT", st2.count(b"Run 740"))
