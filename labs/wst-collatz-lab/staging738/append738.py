import hashlib
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
p = LAB + "/STATE.md"
st = open(p, "rb").read()
pre = hashlib.sha256(st).hexdigest()
assert pre == "5c1cc3e649af203c1ed81cb2018c348c0ed222a270e7dcd3dfd7a60eb491193b", pre
assert st.count(b"Run 738") == 0
entry = """

## Run 738 - 2026-12-27 ~10:00 AM America/Whitehorse - PREFIX-36 RESIDUAL 198; STEP-14 GLOBAL A14 >= 23; ARGMIN MECHANISM = MINIMAL-A ATTAINMENT AT k* IN {34,37}

- prod4 coordination/dispatch/receipts only; heavy compute via k3s fleet dispatcher on vm1. Disk: /datastore2/xavi-wg/math = 52,096 MB (under 100 GB cap). wg-faiss corpus-index dir previously ABSENT; feed via this STATE.md ingest path.
- LANE: staging738 files (prefix36/step14/argmin/driver738) landed via host_command 512-byte base64 chunks (write-lane fallback; dev_rpc writes faulted in run 736/737 pattern, not retried); each file sha-verified via server-side digest file read back through dev_rpc read_file - all 4 sha-exact. Probe: STATE pre-append 550,276 B, sha 5c1cc3e6... (= run 737 post sha, cross-validated).
- RECEIPTS (all vm1.theblobinc.com, exit 0, status passed): prefix36 job wst-python-8082b8018f906be91de4, inv 8082b8018f906be91de49d05343c03b0, log sha256 15d6c810b7e3f89a46db484e04b66189f7133b299a4ae655a06138590835772b; step14 job wst-python-74a22be825a4074702d5, inv 74a22be825a4074702d57cb041f4e8db, log sha256 dc178f7f624d551eb37c369a569fb000fad6129494b90de9f20c9b92035d79c6; argmin job wst-python-f04d6ae3e9da00835a8f, inv f04d6ae3e9da00835a8f5b7ccd904f10, log sha256 9802ec449c3e819ed37ea18d2fa5f418be77456a06f82d998c3f490fca02674d.
- PREFIX-36: survivors_after_35=215 (= run 737 residual, cross-validated); excluded_at_36=17, all descend; residual_after_36=198; k* max 85; no_crossing=0.
- STEP-14: 2,186 qualifying (a1=1, non-descending through step 13), closed-form failures 0, 2,116 first-13 words. GLOBAL: max A14 nondesc 22, min A14 desc 23 -> descent at step 14 iff A14 >= 23 globally in range. Per-word nonuniform 209/2,116. Thresholds now A4>=7, A5>=8, A6>=10, A7>=12, A8>=13, A9>=15, A10>=16, A11>=18, A12>=20, A13>=21, A14>=23. Candidate descent_step14_closed is GLOBAL form only - Lean QUEUED as such.
- ARGMIN MECHANISM (headline): over stabilized classes to 1e6 with k*=34 (307 classes) and k*=37 (185 classes): min R_g/U_Q (U_Q rational) at k*=34 is 84244659018371145/48215861999407177 ~= 1.7472395084 at (63,34), word [1,1,1,1,1,4,1,2,1,1,2,1,1,1,2,3,1,1,2,1,2,1,1,1,1,1,3,1,1,1,4,2,2,4], A=54; at k*=37 min ratio is 3406774853135505375/1100931843921811423 ~= 3.0944466471 at (27,37) (also the min-margin class, margin 2305843009213693952/126176846412426125 ~= 18.275), A=59. STRUCTURAL OBSERVATION: both argmins attain the MINIMAL feasible A for their k*: crossing requires 2^A > 3^k, i.e. A >= floor(k*log2(3))+1; for k*=34 that floor is 54 (34*log2(3)=53.888...) and (63,34) has A=54 with excess A - k*log2(3) = 0.11127, the minimum excess in its k* class; for k*=37 the floor is 59 (37*log2(3)=58.643...) and (27,37) has A=59, excess 0.35639, also class-minimal. So in range the tightest dual-bound classes are exactly the minimal-A (best-convergent) classes - the P2 difficulty concentrates where D-P is smallest relative to scale, i.e. at the continued-fraction convergents of log2(3). CANDIDATE LEMMA (unproved): at fixed k*, R_g/U_Q is minimized at minimal A; if true, P2 reduces to the minimal-A convergent family. Computational evidence within stated bounds only.
- LEAN: smoke inv 80fee752... still unconfirmed/unreplayed (not resubmitted). Lean QUEUED steps 4-14 (steps 11-14 global form only).
- Verdict: CONDITIONAL - residual 215 -> 198, step-14 global constraint added, and the argmin mechanism identified as minimal-A attainment (candidate lemma named, not discharged); no universal hypothesis discharged. P1/P2 OPEN. NEXT: test the minimal-A candidate lemma across all k* in 10..40 (is the per-k* argmin always a minimal-A class?); prefix-37; step-15 global form.
"""
open(p, "ab").write(entry.encode())
st2 = open(p, "rb").read()
print("POST_SIZE", len(st2), "POST_SHA", hashlib.sha256(st2).hexdigest(), "RUN738_COUNT", st2.count(b"Run 738"))
