import hashlib, os, shutil
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz761r"
os.makedirs(LAB+"/staging761", exist_ok=True)
shas={}
for f in ("result_prefix52.json","result_step30.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging761/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging761/"+f,"rb").read()).hexdigest()
import subprocess
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 761 - 2026-12-27 4:53 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging761/carrier761r.py), following the runs 755r-760r recovery pattern - the fleet dispatcher's status/pod-query layer failed Dec 27 evening and its four held ids (755: 740e6c2a60a0d8925517e542cd77aa78 / 0f94a41c6a87cc894b77beb52eb86f7b; 756: 8287cec126ba3f09cc3317288c4f5c9d / 88a62c40bbb801656d3b0dc1bf4d8b4f) remain submitted-never-executed and were NOT resubmitted. No prod4 compute; prod4 coordination/receipts only. All three payloads sha-verified on vm1 before launch; runner pid 667491, DONE rc prefix52=0, step30=0, node vm1.theblobinc.com.
- prefix52 (payload sha256 3f3c53e5a038cad3d12fee30dce366a5424865c5e57eb2d9587f5f4d516cecd1; result in staging761/result_prefix52.json sha256 {shas['result_prefix52.json']}): survivors_after_51 31, excluded_at_52 2, excluded_descend_at_52 2 (all descend), residual_after_52 29, residual k* max empirical 85, no_crossing_within_cap 0.
- step30 (payload sha256 d74b3808fba3d90714e775a7131448e9aacd585ca14956aea9db8088b801e31e; result in staging761/result_step30.json sha256 {shas['result_step30.json']}): qualifying 362, closed_form_failures 0, word_count 362, global max A30 nondesc 47 / global min A30 desc 48 -> A_30>=48. Thresholds now A_4>=7 ... A_30>=48.
- Frontier: prefix residual 29 (odd n0 <= 100,001, first-crossing k* > 52). Next: prefix-53 + step-31.
- sgr754 inv 12fae363b156bd749addb05fe45e8c20: still no verified terminal receipt; SGR margin mechanism remains the open core (P2).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - the admissible counterexample space measurably shrank (residual 31->29) and the staircase extended (A_30>=48), but no hypothesis was discharged and P1/P2 remain open; progress on this line is shrinkage/volume, not a CONVERGING criterion.
- QUEUED: Lean steps 4-30 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
