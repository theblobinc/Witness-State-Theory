import hashlib, os, shutil
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz757r"
os.makedirs(LAB+"/staging757", exist_ok=True)
shas={}
for f in ("result_prefix48.json","result_step26.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging757/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging757/"+f,"rb").read()).hexdigest()
entry=f"""
## Run 757 - 2026-12-27 4:13 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging757/carrier757r.py), following the runs 755r/756r recovery pattern - the fleet dispatcher's status/pod-query layer failed Dec 27 evening and its four held ids (755: 740e6c2a60a0d8925517e542cd77aa78 / 0f94a41c6a87cc894b77beb52eb86f7b; 756: 8287cec126ba3f09cc3317288c4f5c9d / 88a62c40bbb801656d3b0dc1bf4d8b4f) remain submitted-never-executed and were NOT resubmitted. No prod4 compute; prod4 coordination/receipts only. All three payloads sha-verified on vm1 before launch; runner pid 536343, DONE rc prefix48=0, step26=0, node vm1.theblobinc.com.
- prefix48 (payload sha256 a31c78f8e85234cc142dde9ac15a2311f80565f1e8b9a062ae4f143fdb0dfc9c; result in staging757/result_prefix48.json sha256 {shas['result_prefix48.json']}): survivors_after_47 49, excluded_at_48 3, excluded_descend_at_48 3 (all descend), residual_after_48 46, residual k* max empirical 85, no_crossing_within_cap 0.
- step26 (payload sha256 b460e0d11dc86ce9011cf91c42570c05b9518964fefde8558251c253dd07c559; result in staging757/result_step26.json sha256 {shas['result_step26.json']}): qualifying 573, closed_form_failures 0, word_count 573, global max A26 nondesc 41 / global min A26 desc 42 -> A_26>=42. WCAS envelope prediction CONFIRMED (4th consecutive: A_24>=39, A_25>=40, A_26>=42). Thresholds now A_4>=7 ... A_26>=42; next WCAS prediction A_27>=43.
- Frontier: prefix residual 46 (odd n0 <= 100,001, first-crossing k* > 48). Next: prefix-49 + step-27.
- sgr754 inv 12fae363b156bd749addb05fe45e8c20: still no verified terminal receipt; SGR margin mechanism remains the open core (P2).
- Disk /datastore2/xavi-wg/math = 52,834 MB (under 100 GB cap).
- Verdict: CONDITIONAL - the admissible counterexample space measurably shrank (residual 49->46) and the staircase extended with the WCAS envelope confirmed a 4th consecutive time, but no hypothesis was discharged and P1/P2 remain open; progress on this line is shrinkage/volume, not a CONVERGING criterion.
- QUEUED: Lean steps 4-26 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas)
