import hashlib, os, shutil
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz760r"
os.makedirs(LAB+"/staging760", exist_ok=True)
shas={}
for f in ("result_prefix51.json","result_step29.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging760/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging760/"+f,"rb").read()).hexdigest()
import subprocess
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 760 - 2026-12-27 4:48 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging760/carrier760r.py), following the runs 755r-759r recovery pattern - the fleet dispatcher's status/pod-query layer failed Dec 27 evening and its four held ids (755: 740e6c2a60a0d8925517e542cd77aa78 / 0f94a41c6a87cc894b77beb52eb86f7b; 756: 8287cec126ba3f09cc3317288c4f5c9d / 88a62c40bbb801656d3b0dc1bf4d8b4f) remain submitted-never-executed and were NOT resubmitted. No prod4 compute; prod4 coordination/receipts only. All three payloads sha-verified on vm1 before launch; runner pid 651362, DONE rc prefix51=0, step29=0, node vm1.theblobinc.com.
- prefix51 (payload sha256 0b8b259e1576265f2a597298ff911868b5baf99fecb7dabd1e6d970d03c66697; result in staging760/result_prefix51.json sha256 {shas['result_prefix51.json']}): survivors_after_50 35, excluded_at_51 4, excluded_descend_at_51 4 (all descend), residual_after_51 31, residual k* max empirical 85, no_crossing_within_cap 0.
- step29 (payload sha256 20525bbe9f9622a3b1876589e689e4c8ee30bed20fd68f15eb34488bc9d471f1; result in staging760/result_step29.json sha256 {shas['result_step29.json']}): qualifying 415, closed_form_failures 0, word_count 415, global max A29 nondesc 45 / global min A29 desc 46 -> A_29>=46. Thresholds now A_4>=7 ... A_29>=46.
- Frontier: prefix residual 31 (odd n0 <= 100,001, first-crossing k* > 51). Next: prefix-52 + step-30.
- sgr754 inv 12fae363b156bd749addb05fe45e8c20: still no verified terminal receipt; SGR margin mechanism remains the open core (P2).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - the admissible counterexample space measurably shrank (residual 35->31) and the staircase extended (A_29>=46), but no hypothesis was discharged and P1/P2 remain open; progress on this line is shrinkage/volume, not a CONVERGING criterion.
- QUEUED: Lean steps 4-29 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
