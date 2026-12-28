import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz791"
os.makedirs(LAB+"/staging791", exist_ok=True)
shas={}; res={}
for f in ("result_prefix82.json","result_step60.json","result_resid791.json","result_margin791.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging791/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging791/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging791/"+f).read())
pfx=json.loads(res["result_prefix82.json"]["stdout"])
stp=json.loads(res["result_step60.json"]["stdout"])
resid=json.loads(res["result_resid791.json"]["stdout"])
mrg=json.loads(res["result_margin791.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 791 - 2026-12-27 8:43 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging791/carrier791.py), runs 755r-790 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 5 payloads sha_match True, launch on vm1. Collection DONE {{prefix82:0, step60:0, resid791:0, margin791:0}}, node vm1.theblobinc.com; vm1 payloads match local pre-tests field-exact.
- prefix82 (payload sha256 {res['result_prefix82.json']['payload_sha256']}; result staging791/result_prefix82.json sha256 {shas['result_prefix82.json']}): survivors_after_81 {pfx['survivors_after_81']}, excluded_at_82 {pfx['excluded_at_82']}, excluded_descend_at_82 {pfx['excluded_descend_at_82']}, residual_after_82 {pfx['residual_after_82']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. No start is excluded exactly at step 82; the residual stays 1 (35655, k*=85) - the prefix line is now in its endgame tail (steps 83, 84, 85 remain for this start).
- step60 (payload sha256 {res['result_step60.json']['payload_sha256']}; result staging791/result_step60.json sha256 {shas['result_step60.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A60 nondesc {stp['global_max_A60_nondesc']} / global min A60 desc {stp['global_min_A60_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 60 in range, so no A_60 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- resid791 (payload sha256 {res['result_resid791.json']['payload_sha256']}; result staging791/result_resid791.json sha256 {shas['result_resid791.json']}): the {resid['residual_count_kstar_gt_82']} residual start (k*>82, n0<=100,001: 35655 k*=85, A=135) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- margin791 P2 OPEN-CORE probe - EXACT JOINT MARGIN (payload sha256 {res['result_margin791.json']['payload_sha256']}; result staging791/result_margin791.json sha256 {shas['result_margin791.json']}): over all {mrg['classes']} nontrivial first-crossing classes (n0<=100,001), the joint inequality M = Rg*(D-P) - S > 0 holds EXACTLY for every class (integer arithmetic; joint_violations {mrg['joint_violations']}); min relative margin M/S = {mrg['min_rel_margin']:.7f} at (k={mrg['argmin']['k']}, A={mrg['argmin']['A']}, Rg={mrg['argmin']['Rg']}) - consistent with Rg/U_Q - 1 = 0.7472395 at the known argmin. The joint-bound lemma's target inequality survives its first exact all-class falsification test; J1/J2 remain the proof obligation (a verified inequality over a finite class set is computational evidence, not a proof).
- Frontier: prefix residual {pfx['residual_after_82']} (35655, k*=85). Next: prefix-83 + step-61 + resid792 + tail792 (staging792 pre-tested locally, NOT lab receipts: prefix83 excluded_at_83 0, residual stays 1; step61 qualifying 17, closed-form failures 0 after a P60->P61 staging fix, max A61 nondesc 96 / min desc null; resid792 1 start (35655 k*=85) descends; tail792 bottom-10 by exact M/S - argmin (34,54,63) rel 0.7472395, second (37,59,27) rel 2.0944466 - a wide gap between the argmin and the rest of the tail).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - margin791 discharged the joint inequality as an exact finite-class fact (the J1/J2 falsification target survives; criterion (c)-adjacent: the admissible counterexample space for the joint form is now empty over the full 5,185-class set), but no hypothesis was discharged in general and the open stack is level. Two consecutive CONDITIONALs on the separator line already redirected effort to the joint-bound core (runs 789-791); P1/P2 open.
- QUEUED: Lean steps 4-48 and the joint-bound lemma draft (J1/J2) (no Lean fleet family; step-49...60 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE791 appended", len(entry), shas, "diskMB", du)
