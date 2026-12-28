import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz789"
os.makedirs(LAB+"/staging789", exist_ok=True)
shas={}; res={}
for f in ("result_prefix80.json","result_step58.json","result_resid789.json","result_joint789.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging789/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging789/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging789/"+f).read())
pfx=json.loads(res["result_prefix80.json"]["stdout"])
stp=json.loads(res["result_step58.json"]["stdout"])
resid=json.loads(res["result_resid789.json"]["stdout"])
jnt=json.loads(res["result_joint789.json"]["stdout"])
b=jnt["bottom50"]; argmin=b[0]
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 789 - 2026-12-27 8:28 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging789/carrier789.py), runs 755r-788 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 5 payloads sha_match True, launch pid 1548134 on vm1. Collection DONE {{prefix80:0, step58:0, resid789:0, joint789:0}}, node vm1.theblobinc.com; vm1 payloads match local pre-tests field-exact.
- prefix80 (payload sha256 {res['result_prefix80.json']['payload_sha256']}; result staging789/result_prefix80.json sha256 {shas['result_prefix80.json']}): survivors_after_79 {pfx['survivors_after_79']}, excluded_at_80 {pfx['excluded_at_80']}, excluded_descend_at_80 {pfx['excluded_descend_at_80']}, residual_after_80 {pfx['residual_after_80']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. Residual 3 -> 2.
- step58 (payload sha256 {res['result_step58.json']['payload_sha256']}; result staging789/result_step58.json sha256 {shas['result_step58.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A58 nondesc {stp['global_max_A58_nondesc']} / global min A58 desc {stp['global_min_A58_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 58 in range, so no A_58 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- resid789 (payload sha256 {res['result_resid789.json']['payload_sha256']}; result staging789/result_resid789.json sha256 {shas['result_resid789.json']}): the {resid['residual_count_kstar_gt_80']} residual starts (k*>80, n0<=100,001: 35655 k*=85, 45127 k*=81) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- joint789 P2 OPEN-CORE probe - BOTTOM-50 JOINT CONTROL (payload sha256 {res['result_joint789.json']['payload_sha256']}; result staging789/result_joint789.json sha256 {shas['result_joint789.json']}): over {jnt['classes']} nontrivial first-crossing classes, bottom-50 by Rg/U_Q: Spearman(final slack, log-ratio) = {jnt['spearman_slack_vs_logratio']:.4f}, Spearman(Rg/D, log-ratio) = {jnt['spearman_RgOverD_vs_logratio']:.4f}; bottom-50 final slacks span [{jnt['bottom50_min_final_slack']:.4f}, {jnt['bottom50_max_final_slack']:.4f}]; argmin unchanged (k={argmin['k']}, A={argmin['A']}, Rg={argmin['Rg']}, ratio {argmin['ratio_float']:.4f}). FINDING: in the extremal tail NEITHER slack nor Rg/D rank-tracks the margin (both Spearman < 0.15) - the tail is not a monotone slice of either variable; the joint bound must be a genuine two-variable inequality, not a rank consequence of one factor. JOINT-BOUND LEMMA DRAFTED this run (staging789/joint-bound-lemma-draft-789.md, local mirror in goal hidden_files): target Rg*(D-P) > S for every genuine first-crossing word, decomposed into (J1) residue-position lower bound from P*Rg = D-S (mod 2D) plus prefix constraints 2^{{A_j}} <= 3^j (j<k), and (J2) overshoot comparison (D-P)*f(word) > S. Draft is a STATEMENT for the Lean-modular queue with falsification-first discipline - NOT proved, NOT a lab result. Classification: conjecture/unresolved.
- Frontier: prefix residual {pfx['residual_after_80']} (35655, 45127). Next: prefix-81 + step-59 + resid790 + jointall790 (staging790 pre-tested locally, NOT lab receipts: residual 2 -> 1 (only 35655 remains); step59 qualifying 18, max A59 nondesc 93 / min desc null, failures 0; resid790 1 start (35655 k*=85) descends; jointall790 ALL-class Spearman(slack)=0.848 vs tail 0.144 - slack controls the bulk but not the extremal tail, sharpening where J1/J2 must bite).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - prefix residual measurably shrank 3 -> 2 (criterion (c)) and joint789 quantified the tail's non-monotonicity in both candidate variables while the joint-bound lemma was drafted as the redirect required after two consecutive CONDITIONALs; no hypothesis discharged and the open-hypothesis stack is level. P1/P2 open; P2 dual-bound margin (now in joint-bound J1/J2 form) remains the named open core.
- QUEUED: Lean steps 4-48 and the joint-bound lemma draft (J1/J2) (no Lean fleet family; step-49...58 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE789 appended", len(entry), shas, "diskMB", du)
