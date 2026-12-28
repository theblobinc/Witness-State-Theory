import hashlib, os, shutil
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz762r"
os.makedirs(LAB+"/staging762", exist_ok=True)
shas={}
for f in ("result_prefix53.json","result_step31.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging762/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging762/"+f,"rb").read()).hexdigest()
import subprocess
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 762 - 2026-12-27 4:58 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging762/carrier762r.py), following the runs 755r-761r recovery pattern - the fleet dispatcher's status/pod-query layer failed Dec 27 evening and its four held ids (755: 740e6c2a60a0d8925517e542cd77aa78 / 0f94a41c6a87cc894b77beb52eb86f7b; 756: 8287cec126ba3f09cc3317288c4f5c9d / 88a62c40bbb801656d3b0dc1bf4d8b4f) remain submitted-never-executed and were NOT resubmitted. No prod4 compute; prod4 coordination/receipts only. All three payloads sha-verified on vm1 before launch; runner pid 681933, DONE rc prefix53=0, step31=0, node vm1.theblobinc.com. Local pre-test matched the vm1 payloads exactly.
- prefix53 (payload sha256 eb57d8a156583e52a39947806363782a8e52b40303cc737bf133c318feb154fe; result in staging762/result_prefix53.json sha256 {shas['result_prefix53.json']}): survivors_after_52 29, excluded_at_53 0, excluded_descend_at_53 0, residual_after_53 29, residual k* max empirical 85, no_crossing_within_cap 0. NOTE: no odd start <= 100,001 has first crossing exactly at k*=53 - the exclusion branch at depth 53 is UNEXERCISED (per review-80 classification), not a shrinkage; the residual's next crossing depth is > 53.
- step31 (payload sha256 630b9087b514ff9922161edf0e09250aaeba9d830a7d390b88604363a2a0dde6; result in staging762/result_step31.json sha256 {shas['result_step31.json']}): qualifying 338, closed_form_failures 0, word_count 338, global max A31 nondesc 49 / global min A31 desc 50 -> A_31>=50. Thresholds now A_4>=7 ... A_31>=50. (nonuniform_count 20 is the singleton-word artifact noted in earlier runs; global separation 49/50 is clean.)
- Frontier: prefix residual 29 (odd n0 <= 100,001, first-crossing k* > 53). Next: prefix-54 + step-32.
- sgr754 inv 12fae363b156bd749addb05fe45e8c20: still no verified terminal receipt; SGR margin mechanism remains the open core (P2).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - the staircase extended (A_31>=50) but the prefix residual did not shrink this step (exclusion branch UNEXERCISED at k*=53) and no hypothesis was discharged; P1/P2 remain open.
- QUEUED: Lean steps 4-31 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
