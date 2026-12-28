import hashlib, os, shutil
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz759r"
os.makedirs(LAB+"/staging759", exist_ok=True)
shas={}
for f in ("result_prefix50.json","result_step28.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging759/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging759/"+f,"rb").read()).hexdigest()
import subprocess
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 759 - 2026-12-27 4:28 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging759/carrier759r.py), following the runs 755r-758r recovery pattern - the fleet dispatcher's status/pod-query layer failed Dec 27 evening and its four held ids (755: 740e6c2a60a0d8925517e542cd77aa78 / 0f94a41c6a87cc894b77beb52eb86f7b; 756: 8287cec126ba3f09cc3317288c4f5c9d / 88a62c40bbb801656d3b0dc1bf4d8b4f) remain submitted-never-executed and were NOT resubmitted. No prod4 compute; prod4 coordination/receipts only. All three payloads sha-verified on vm1 before launch; runner pid 591747, DONE rc prefix50=0, step28=0, node vm1.theblobinc.com.
- prefix50 (payload sha256 5da5be38aa5809e245119d84817ac89dcff3dd5e88806481a2b8b3f7546d860a; result in staging759/result_prefix50.json sha256 {shas['result_prefix50.json']}): survivors_after_49 39, excluded_at_50 4, excluded_descend_at_50 4 (all descend), residual_after_50 35, residual k* max empirical 85, no_crossing_within_cap 0.
- step28 (payload sha256 afd42e36d2537877dfc208b88bc5b0f31a0930648abbd58a8446624f93afd09c; result in staging759/result_step28.json sha256 {shas['result_step28.json']}): qualifying 452, closed_form_failures 0, word_count 452, global max A28 nondesc 44 / global min A28 desc 45 -> A_28>=45. Thresholds now A_4>=7 ... A_28>=45.
- Frontier: prefix residual 35 (odd n0 <= 100,001, first-crossing k* > 50). Next: prefix-51 + step-29.
- sgr754 inv 12fae363b156bd749addb05fe45e8c20: still no verified terminal receipt; SGR margin mechanism remains the open core (P2).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - the admissible counterexample space measurably shrank (residual 39->35) and the staircase extended (A_28>=45), but no hypothesis was discharged and P1/P2 remain open; progress on this line is shrinkage/volume, not a CONVERGING criterion.
- QUEUED: Lean steps 4-28 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
