import hashlib
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
p = LAB + "/STATE.md"
st = open(p, "rb").read()
pre = hashlib.sha256(st).hexdigest()
assert pre == "689ebeed21eaae35a979f1faf926a1f5085d3fc23cf9589b6d7dcfa8ea896bbc", pre
assert st.count(b"Run 731") == 0
entry = """

## Run 731 - 2026-12-27 ~06:23 AM America/Whitehorse - HDUAL HEADLINE ON RESIDUAL CLASS: R_g > U_Q FOR ALL 362, R_g = n0 IDENTICALLY; PREFIX-30 RESIDUAL 338; STEP-8 A8 >= 13

- coordination.sync healthy; no lab peer handoffs. prod4 coordination/dispatch/receipts only; heavy compute via k3s fleet dispatcher on vm1. Disk: /datastore2/xavi-wg/math = 52,079 MB (under 100 GB cap). LANE NOTE: dev_rpc faulted all run ("operation was not replayed", incl. reads); host_command lane carried staging (files sha/size-verified), driver launch and read-backs. Two early host_command attempts used a wrong argument shape (command instead of argv) and never executed; corrected shape verified by effect. wg-faiss: corpus-index dir ABSENT at /datastore2/xavi-wg/math/Witness-State-Theory/corpus-index (checked by driver731); no scored query this run - feed via this STATE.md ingest path.
- REDIRECT EXECUTED (verdict rule, runs 729+730 CONDITIONAL on prefix line): headline = exact-branch hdual / P2 core on the residual class; prefix-30 and step-8 supporting only.
- HDUAL-RESIDUAL (inv 6e34aacc45e1ed3cdf799a24a488e412): job wst-python-6e34aacc45e1ed3cdf79, node vm1.theblobinc.com, exit 0, passed, log sha256 730f40fed98834ac23edc07b2b1ddf0240e9b2494a07c8bcc4eabdc85aef0fe9. Class = odd n0 <= 100001 with first D>P crossing k* >= 30: count 362 (= run 730 residual, cross-validated), k* max 85. Exact R_g via the direct formula r = (D - S) * P^{-1} mod 2D (modulus 2^{A+1} = 2D, Lean 068/069 form), each R_g re-verified by re-running the engine on r and matching the word: word-verify failures 0, closed-form failures 0. Descent at crossing failures 0. U_Q typed rational S/(D-P): min margin R_g - U_Q = 2305843009213693952/126176846412426125 ~= 18.2747 at (n0=27, k*=37) - POSITIVE for all 362, so R_g > U_Q holds on the whole residual class (computational, bounded class; not a universal proof). Min ratio R_g/U_Q = 84244659018371145/48215861999407177 ~= 1.7472395084 at (63, 34) - exactly run 729's two-regime MID minimum, cross-validated. EXACT BRANCH = WHOLE CLASS: R_g = n0 for all 362 residual starts (exact_branch count 362, same argmin) - every residual start is the least genuine realizer of its own first-crossing word, so on this class the margin is n0 - U_Q identically.
- PREFIX-30 (inv ba9cad5b65dc3ffb41b13238d152ea36): job wst-python-ba9cad5b65dc3ffb41b1, vm1, exit 0, passed, log sha256 1c9d143e9b71a87cc2b2c621ecf26b68dfdead8bbddc5008e766f50efcacfb00. survivors_after_29=362 (= run 730 residual); excluded_at_30=24, all descend; residual_after_30=338; k* max 85; no_crossing=0.
- STEP-8 (inv 6b7be0c06db40c093a54d49c3aa485ba): job wst-python-6b7be0c06db40c093a54, vm1, exit 0, passed, log sha256 6679d0c323515f061133e2397a33859b2ebc8f7c473606bb2e27a4875b05eaee. 5,519 qualifying, closed form exact, 0 failures, 85 words; descent at step 8 iff A8 >= 13 uniformly (every word: max nondesc A8 12, min desc A8 13; verified prod4-side over all 85 words). Threshold sequence now: A4>=7, A5>=8, A6>=10, A7>=12, A8>=13. Candidate lemma descent_step8_closed - Lean QUEUED.
- LEAN SMOKE (inv 47af6e1d44650740705cc53a56a88be8): job wst-lean-47af6e1d44650740705c, exit 1, FAILED - DeadlineExceeded, "job failed before container termination", pod_states empty. Different signature from run 730's "pod query failed": the lean job now creates but does not start within deadline. Lean QUEUED: step4/5/6/7/8_closed. No prod4 compile.
- Verdict: CONDITIONAL - headline redirect executed and productive: dual-bound margin extracted exactly over the hardest residual class (min margin +18.27, no violations, R_g=n0 identity on the class), residual 362 -> 338, new uniform step-8 constraint; but all bounded computation, no universal hypothesis discharged. P1/P2 OPEN. Next: prefix-31; step-9; hdual margin dependence on k*/word shape over the wider separated-class set; Lean smoke retest (longer deadline) then descent_step4_closed.
"""
open(p, "ab").write(entry.encode())
st2 = open(p, "rb").read()
print("PRE", pre)
print("POST_SIZE", len(st2), "POST_SHA", hashlib.sha256(st2).hexdigest(), "RUN731_COUNT", st2.count(b"Run 731"))
