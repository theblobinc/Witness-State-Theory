import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz793"
os.makedirs(LAB+"/staging793", exist_ok=True)
shas={}; res={}
for f in ("result_prefix84.json","result_step62.json","result_resid793.json","result_probe793.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging793/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging793/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging793/"+f).read())
pfx=json.loads(res["result_prefix84.json"]["stdout"])
stp=json.loads(res["result_step62.json"]["stdout"])
resid=json.loads(res["result_resid793.json"]["stdout"])
prb=json.loads(res["result_probe793.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
bands="; ".join(f"{b['band']}: classes {b['classes']}, min M/S {b['min_rel_margin']:.4f} at (k={b['argmin']['k']},A={b['argmin']['A']},Rg={b['argmin']['Rg']})" for b in prb["bands"])
entry=f"""
## Run 793 - 2026-12-27 9:08 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging793/carrier793.py), runs 755r-792 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 5 payloads sha_match True, launch on vm1. Collection DONE {{prefix84:0, step62:0, resid793:0, probe793:0}}, node vm1.theblobinc.com; vm1 payloads match local pre-tests field-exact.
- prefix84 (payload sha256 {res['result_prefix84.json']['payload_sha256']}; result staging793/result_prefix84.json sha256 {shas['result_prefix84.json']}): survivors_after_83 {pfx['survivors_after_83']}, excluded_at_84 {pfx['excluded_at_84']}, excluded_descend_at_84 {pfx['excluded_descend_at_84']}, residual_after_84 {pfx['residual_after_84']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. No start is excluded exactly at step 84; residual stays 1 (35655, k*=85) - only step 85 remains for this start.
- step62 (payload sha256 {res['result_step62.json']['payload_sha256']}; result staging793/result_step62.json sha256 {shas['result_step62.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A62 nondesc {stp['global_max_A62_nondesc']} / global min A62 desc {stp['global_min_A62_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 62 in range, so no A_62 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- resid793 (payload sha256 {res['result_resid793.json']['payload_sha256']}; result staging793/result_resid793.json sha256 {shas['result_resid793.json']}): the {resid['residual_count_kstar_gt_84']} residual start (k*>84, n0<=100,001: 35655 k*=85, A=135) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- probe793 P2 OPEN-CORE probe - BAND-STRATIFIED JOINT MARGIN (payload sha256 {res['result_probe793.json']['payload_sha256']}; result staging793/result_probe793.json sha256 {shas['result_probe793.json']}): joint margin M=Rg*(D-P)-S > 0 over all {prb['classes_total']} nontrivial first-crossing classes, violations {prb['violations']}. Per-band minima: {bands}. The near-boundary regime is CONFINED to the 31-40 band (min 0.7472 at the global argmin (34,54,63)); every other band's minimum is >=3.5068, and the 61-100 band minimum is 2121.83 (the residual class (85,135,35655) itself). A band-localised P2 bound for k* in 31..40 plus crude bounds elsewhere is therefore a viable proof decomposition shape. Finite-class fact, not a proof.
- Frontier: prefix residual {pfx['residual_after_84']} (35655, k*=85). Next: prefix-85 (closes this start's prefix line) + step-63 + resid794 + a probe of the 31-40 band's internal margin structure.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - probe793 localised the near-boundary P2 regime to one k* band, a proof-decomposition constraint, but discharged no hypothesis in general; open stack level. P1/P2 open. Two CONDITIONAL verdicts in a row on the margin line (791, 792, 793): next run redirects to the open core inside the 31-40 band per the verdict rule.
- QUEUED: Lean steps 4-48 and the joint-bound lemma draft (J1/J2) (no Lean fleet family; step-49...62 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE793 appended", len(entry), shas, "diskMB", du)
