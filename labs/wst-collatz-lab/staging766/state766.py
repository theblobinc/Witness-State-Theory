import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz766r"
os.makedirs(LAB+"/staging766", exist_ok=True)
shas={}
res={}
for f in ("result_prefix57.json","result_step35.json","result_extremal766.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging766/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging766/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging766/"+f).read())
ext=json.loads(res["result_extremal766.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 766 - 2026-12-27 5:23 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging766/carrier766r.py), runs 755r-765r precedent - fleet status/pod-query layer still failing; held fleet ids (755/756) and sgr754 inv 12fae363b156bd749addb05fe45e8c20 remain submitted-never-executed, NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; runner pid 789169, DONE rc prefix57=0, step35=0, extremal766=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads exactly.
- prefix57 (payload sha256 a7b883b924749951db17437042734667d43b04875f2d381a78c1d39efe11e031; result staging766/result_prefix57.json sha256 {shas['result_prefix57.json']}): survivors_after_56 21, excluded_at_57 1, excluded_descend_at_57 1, residual_after_57 20, residual k* max empirical 85, no_crossing_within_cap 0.
- step35 (payload sha256 ea552ec747cd1ab51096760f017a07d7d8c238a4739b51cceb3bbbad614c6e5d; result staging766/result_step35.json sha256 {shas['result_step35.json']}): qualifying 232, closed_form_failures 0, word_count 232, global max A35 nondesc 55 / global min A35 desc 56 -> A_35>=56. Thresholds now A_4>=7 ... A_35>=56.
- extremal766 P2 probe (payload sha256 1b34429ff1f8d115be9e68bb484cf810808b337c3edccc361fa1eb3468cc2b31; result staging766/result_extremal766.json sha256 {shas['result_extremal766.json']}): re-verified all 5,186 first-crossing classes at n0<=100,001 (5,186/5,186, 0 failures): ratios_below_2_count={ext['ratios_below_2_count']}, ratios_below_3_count={ext['ratios_below_3_count']} - the (63, k*=34, A=54) class at ratio 1.7472395084299632 is the ONLY class below 3; second-smallest ratio {ext['bottom10_by_ratio'][1]['ratio']}. Extremal isolation confirmed and strengthened vs run 765.
- Frontier: prefix residual 20. Next: prefix-58 + step-36; P2 headline stays extremal-class characterization.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - shrinkage (21->20), staircase (A_35>=56), extremal isolation strengthened, no hypothesis discharged; P1/P2 open.
- QUEUED: Lean steps 4-35 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
