import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz790"
os.makedirs(LAB+"/staging790", exist_ok=True)
shas={}; res={}
for f in ("result_prefix81.json","result_step59.json","result_resid790.json","result_jointall790.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging790/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging790/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging790/"+f).read())
pfx=json.loads(res["result_prefix81.json"]["stdout"])
stp=json.loads(res["result_step59.json"]["stdout"])
resid=json.loads(res["result_resid790.json"]["stdout"])
jnt=json.loads(res["result_jointall790.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 790 - 2026-12-27 8:33 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging790/carrier790.py), runs 755r-789 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: first pass landed prefix81/step59/resid790 sha_match True then hit a local file-list defect (joint790.py vs jointall790.py, carrier rename artifact); list fixed, carrier rerun - all 5 payloads sha_match True, launch pid 1593072 on vm1. Collection DONE {{prefix81:0, step59:0, resid790:0, jointall790:0}}, node vm1.theblobinc.com; vm1 payloads match local pre-tests field-exact.
- prefix81 (payload sha256 {res['result_prefix81.json']['payload_sha256']}; result staging790/result_prefix81.json sha256 {shas['result_prefix81.json']}): survivors_after_80 {pfx['survivors_after_80']}, excluded_at_81 {pfx['excluded_at_81']}, excluded_descend_at_81 {pfx['excluded_descend_at_81']}, residual_after_81 {pfx['residual_after_81']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. Residual 2 -> 1 (only 35655 remains).
- step59 (payload sha256 {res['result_step59.json']['payload_sha256']}; result staging790/result_step59.json sha256 {shas['result_step59.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A59 nondesc {stp['global_max_A59_nondesc']} / global min A59 desc {stp['global_min_A59_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 59 in range, so no A_59 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- resid790 (payload sha256 {res['result_resid790.json']['payload_sha256']}; result staging790/result_resid790.json sha256 {shas['result_resid790.json']}): the {resid['residual_count_kstar_gt_81']} residual start (k*>81, n0<=100,001: 35655 k*=85, A=135) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- jointall790 P2 OPEN-CORE probe - ALL-CLASS JOINT CONTROL (payload sha256 {res['result_jointall790.json']['payload_sha256']}; result staging790/result_jointall790.json sha256 {shas['result_jointall790.json']}): over {jnt['classes']} nontrivial first-crossing classes: Spearman(final slack, log-ratio) = {jnt['spearman_slack_all']:.4f}, Spearman(Rg/D, log-ratio) = {jnt['spearman_RgD_all']:.4f}, Spearman(slack*log10(D/Rg), log-ratio) = {jnt['spearman_prod_all']:.4f}; min ratio {jnt['min_ratio']:.7f} (argmin unchanged (34,54,63)). FINDING: slack rank-tracks the margin in the BULK (0.848) but NOT in the extremal tail (run 789 bottom-50: 0.144), and Rg/D tracks it nowhere (0.065 all / 0.030 tail); the product statistic is intermediate (0.376). The joint-bound lemma's J1/J2 must therefore bite exactly in the tail regime where slack control fails - the bulk/tail split is now quantified on both sides.
- Frontier: prefix residual {pfx['residual_after_81']} (35655, k*=85). Next: prefix-82 + step-60 + resid791 + margin791 (staging791 pre-tested locally, NOT lab receipts: prefix82 excluded_at_82 0, residual stays 1; step60 qualifying 17, closed-form failures 0 after an ns-index staging fix, max A60 nondesc 94 / min desc null; resid791 1 start (35655 k*=85) descends; margin791 exact joint margin M=Rg*(D-P)-S > 0 for all 5,185 classes, 0 violations, min M/S = 0.7472395 at (k=34, A=54, Rg=63) - the joint inequality holds exactly on the full class set, falsification target for J1/J2 survives its first exact test).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - prefix residual measurably shrank 2 -> 1 (criterion (c)) and jointall790 completed the bulk-vs-tail quantification the joint-bound lemma needs; no hypothesis discharged and the open-hypothesis stack is level. P1/P2 open; P2 in joint-bound J1/J2 form remains the named open core, with margin791 as its next falsification probe.
- QUEUED: Lean steps 4-48 and the joint-bound lemma draft (J1/J2) (no Lean fleet family; step-49...59 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE790 appended", len(entry), shas, "diskMB", du)
