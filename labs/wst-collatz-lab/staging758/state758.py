import hashlib, os, shutil
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz758r"
os.makedirs(LAB+"/staging758", exist_ok=True)
shas={}
for f in ("result_prefix49.json","result_step27.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging758/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging758/"+f,"rb").read()).hexdigest()
import subprocess
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 758 - 2026-12-27 4:23 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging758/carrier758r.py), following the runs 755r-757r recovery pattern - the fleet dispatcher's status/pod-query layer failed Dec 27 evening and its four held ids (755: 740e6c2a60a0d8925517e542cd77aa78 / 0f94a41c6a87cc894b77beb52eb86f7b; 756: 8287cec126ba3f09cc3317288c4f5c9d / 88a62c40bbb801656d3b0dc1bf4d8b4f) remain submitted-never-executed and were NOT resubmitted. No prod4 compute; prod4 coordination/receipts only. All three payloads sha-verified on vm1 before launch; runner pid 575025, DONE rc prefix49=0, step27=0, node vm1.theblobinc.com.
- prefix49 (payload sha256 3117af4536c506440330597bdcc99376e2159c71e28b008f36afd9c0d1ee93ae; result in staging758/result_prefix49.json sha256 {shas['result_prefix49.json']}): survivors_after_48 46, excluded_at_49 7, excluded_descend_at_49 7 (all descend), residual_after_49 39, residual k* max empirical 85, no_crossing_within_cap 0.
- step27 (payload sha256 4713d0055df397e5b10700f20b09e18919bd994568957cfab4a2244783f4aed0; result in staging758/result_step27.json sha256 {shas['result_step27.json']}): qualifying 532, closed_form_failures 0, word_count 532, global max A27 nondesc 42 / global min A27 desc 43 -> A_27>=43. WCAS envelope prediction CONFIRMED (5th consecutive: A_24>=39, A_25>=40, A_26>=42, A_27>=43). Thresholds now A_4>=7 ... A_27>=43.
- Frontier: prefix residual 39 (odd n0 <= 100,001, first-crossing k* > 49). Next: prefix-50 + step-28.
- sgr754 inv 12fae363b156bd749addb05fe45e8c20: still no verified terminal receipt; SGR margin mechanism remains the open core (P2).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - the admissible counterexample space measurably shrank (residual 46->39) and the staircase extended with the WCAS envelope confirmed a 5th consecutive time, but no hypothesis was discharged and P1/P2 remain open; progress on this line is shrinkage/volume, not a CONVERGING criterion.
- QUEUED: Lean steps 4-27 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
