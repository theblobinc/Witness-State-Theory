import hashlib
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
p = LAB + "/STATE.md"
st = open(p, "rb").read()
pre = hashlib.sha256(st).hexdigest()
assert pre == "db0c4adbe6f9485583216e8ba1e7848f5b28d25f7897ce6ea0f87fffe5c29dbb", pre
assert st.count(b"Run 739") == 0
entry = """

## Run 739 - 2026-12-27 ~10:13 AM America/Whitehorse - MINIMAL-A CANDIDATE LEMMA REFUTED AS STATED, REFINED TO A IN {Amin, Amin+1} (27/31 EXACT, 4 EXCEPTIONS ALL AT Amin+1); PREFIX-37 RESIDUAL 175; STEP-15 GLOBAL A15 >= 24

- prod4 coordination/dispatch/receipts only; heavy compute via k3s fleet dispatcher on vm1. Disk: /datastore2/xavi-wg/math = 52,097 MB (under 100 GB cap). wg-faiss corpus-index dir previously ABSENT; feed via this STATE.md ingest path.
- LANE: staging739 files (prefix37/step15/minA/driver739) landed via host_command 512-byte base64 chunks (write-lane fallback per Dec 27 binding); all 4 sha-exact via server-side digest files read back through dev_rpc. Probe: STATE pre-append 553,967 B, sha db0c4adb... (= run 738 post sha, cross-validated). Job output logs copied from the fleet receipts dir into staging739/out_*.log via host_command and read back through dev_rpc (direct dev_rpc read of the receipts home path faults 'not replayed' - verified non-execution, routed around, not retried).
- RECEIPTS (all vm1.theblobinc.com, exit 0, status passed): prefix37 job wst-python-a7baf94191e8313140f9, inv a7baf94191e8313140f9c8703274e3e2, log sha256 db568fe4266ea5ada28e3211166b0949ce1271dd9d731d5b53a221f7bdaf8134; step15 job wst-python-1480c38080912a0bd9cf, inv 1480c38080912a0bd9cffa9759199cc1, log sha256 5df2b75f087d75eff278d179a701c0eb435ab69f9d74ac69b1e522bb426aa8da; minA job wst-python-59db827573452e779175, inv 59db827573452e779175746b14ca78a3, log sha256 6b3175e21ecf6350e79ad8caa836792ea2373ac6fcf0075a4db7ac5fd63fc03c.
- PREFIX-37: survivors_after_36=198 (= run 738 residual, cross-validated); excluded_at_37=23, all descend; residual_after_37=175; k* max 85; no_crossing=0.
- STEP-15: 1,977 qualifying (a1=1, non-descending through step 14), closed-form failures 0, 1,970 first-14 words. GLOBAL: max A15 nondesc 23, min A15 desc 24 -> descent at step 15 iff A15 >= 24 globally in range. Per-word nonuniform 296/1,970. Thresholds now A4>=7, A5>=8, A6>=10, A7>=12, A8>=13, A9>=15, A10>=16, A11>=18, A12>=20, A13>=21, A14>=23, A15>=24. Candidate descent_step15_closed is GLOBAL form only - Lean QUEUED as such.
- MINIMAL-A LEMMA TEST (headline): per-k* argmin of R_g/U_Q (U_Q rational) over stabilized classes (R_g = n0 verified per class) for all k* in 10..40 (31 values present in range to 1e6). Run 738's candidate lemma (argmin always at minimal feasible A = floor(k* log2 3)+1 = class-minimal A) is REFUTED as stated: it holds exactly at 27/31 k*, with exceptions k* in {12, 18, 24, 25} where the argmin sits at A = Amin+1: k*=12 argmin (239, A=21, ratio_UQ 410.3696) vs best-at-Amin ratio 624.8923; k*=18 argmin (167, A=30, 143.4436) vs 480.8287; k*=24 argmin (671, A=40, 777.3541) vs 2436.3530; k*=25 argmin (155, A=41, 74.5437) vs 312.4932. REFINED CANDIDATE (unproved): at fixed k*, the argmin of R_g/U_Q always lies in {Amin, Amin+1} - true at all 31 tested k*, and the Amin+1 exceptions still beat every Amin class by a wide margin, so near-minimal A remains necessary for tightness but Amin alone is not sufficient to locate the argmin; the S (word-shape) term decides between Amin and Amin+1. Cross-validation: k*=34 (307 classes, argmin (63,34) ratio 84244659018371145/48215861999407177 ~= 1.7472395084, A=54=Amin) and k*=37 (185 classes, argmin (27,37) ratio ~= 3.0944466471, A=59=Amin) reproduce run 738 exactly. Computational evidence within stated bounds only; ratios typed U_Q throughout.
- LEAN: smoke inv 80fee752... still unconfirmed/unreplayed (not resubmitted). Lean QUEUED steps 4-15 (steps 11-15 global form only); dispatcher has no Lean family yet.
- Verdict: CONDITIONAL - a candidate lemma was tested and refuted in its strong form (a genuine falsification, criterion-level progress on the P2 attack shape), refined to the {Amin, Amin+1} form; residual 198 -> 175; step-15 global constraint added; no universal hypothesis discharged. P1/P2 OPEN. NEXT: characterize the Amin vs Amin+1 decision (which word-shape invariant of S decides it, starting with the four exception classes); prefix-38; step-16 global form.
"""
open(p, "ab").write(entry.encode())
st2 = open(p, "rb").read()
print("POST_SIZE", len(st2), "POST_SHA", hashlib.sha256(st2).hexdigest(), "RUN739_COUNT", st2.count(b"Run 739"))
