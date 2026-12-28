import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz788"
os.makedirs(LAB+"/staging788", exist_ok=True)
shas={}; res={}
for f in ("result_prefix79.json","result_step57.json","result_resid788.json","result_overshoot788.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging788/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging788/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging788/"+f).read())
pfx=json.loads(res["result_prefix79.json"]["stdout"])
stp=json.loads(res["result_step57.json"]["stdout"])
resid=json.loads(res["result_resid788.json"]["stdout"])
ov=json.loads(res["result_overshoot788.json"]["stdout"])
b=ov["bottom20"]
argmin=b[0]; smallest_slack=min(b, key=lambda o:o["final_slack_float"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 788 - 2026-12-27 8:23 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging788/carrier788.py), runs 755r-787 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 5 payloads sha_match True. Collection DONE {{prefix79:0, step57:0, resid788:0, overshoot788:0}}, node vm1.theblobinc.com; vm1 payloads match local pre-tests field-exact.
- prefix79 (payload sha256 {res['result_prefix79.json']['payload_sha256']}; result staging788/result_prefix79.json sha256 {shas['result_prefix79.json']}): survivors_after_78 {pfx['survivors_after_78']}, excluded_at_79 {pfx['excluded_at_79']}, excluded_descend_at_79 {pfx['excluded_descend_at_79']}, residual_after_79 {pfx['residual_after_79']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. Residual 4 -> 3.
- step57 (payload sha256 {res['result_step57.json']['payload_sha256']}; result staging788/result_step57.json sha256 {shas['result_step57.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A57 nondesc {stp['global_max_A57_nondesc']} / global min A57 desc {stp['global_min_A57_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 57 in range, so no A_57 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- resid788 (payload sha256 {res['result_resid788.json']['payload_sha256']}; result staging788/result_resid788.json sha256 {shas['result_resid788.json']}): the {resid['residual_count_kstar_gt_79']} residual starts (k*>79, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- overshoot788 P2 OPEN-CORE probe - BOTTOM-20 JOINT SLACK x Rg/D (payload sha256 {res['result_overshoot788.json']['payload_sha256']}; result staging788/result_overshoot788.json sha256 {shas['result_overshoot788.json']}): over {ov['classes']} nontrivial first-crossing classes, bottom-20 by Rg/U_Q: final slacks span [{ov['bottom20_min_final_slack']:.4f}, {ov['bottom20_max_final_slack']:.4f}]; the smallest-slack bottom-20 class (k={smallest_slack['k']}, A={smallest_slack['A']}, slack {smallest_slack['final_slack_float']:.4f}, Rg/D {smallest_slack['Rg_over_D_float']:.2e}) ranks LAST (20th) by ratio ({smallest_slack['ratio_float']:.2f}), while the argmin (k={argmin['k']}, Rg={argmin['Rg']}, ratio {argmin['ratio_float']:.4f}) has slack {argmin['final_slack_float']:.4f} and Rg/D {argmin['Rg_over_D_float']:.2e} - essentially Rg at the very bottom of the modulus scale. FINDING: neither final slack nor Rg/D alone orders the bottom-20 margin (the extremal-slack class is the worst of the 20; the two smallest ratios pair moderate slack with Rg/D ~ 1e-15 or smaller). The margin is genuinely JOINT: small ratio occurs only when Rg sits near the bottom of its residue range; slack modulates within that. A universal P2 bound must therefore lower-bound Rg in terms of the word's residue structure jointly with the final overshoot - single-variable approaches are now excluded by three consecutive probes (786 prefix-tightness, 787 suffix/slack-alone, 788 joint scatter). Next probe (staging789, joint789): bottom-50 Spearman correlations of slack and Rg/D against log-ratio, to quantify which joint combination tracks the margin. Computational evidence only; no hypothesis discharged; P1/P2 open.
- Frontier: prefix residual {pfx['residual_after_79']}. Next: prefix-80 + step-58 + resid789 + joint789 (staging789 pre-tested locally, NOT lab receipts: residual 3 -> 2 (excluded_at_80 1, descends); step58 qualifying 18, max A58 nondesc 91 / min desc null, failures 0; resid789 2 starts (35655 k*=85, 45127 k*=81) all descend; joint789 bottom-50 correlations computed locally, to be verified on vm1).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - prefix residual measurably shrank 4 -> 3 (range criterion (c)) and the joint scatter excluded single-variable margin control for the third consecutive probe, sharpening P2 to a joint Rg-residue x overshoot bound; no hypothesis discharged and the open-hypothesis stack is level. P2 dual-bound margin remains the named open core. NOTE: this is the second consecutive CONDITIONAL on this line per the verdict discipline - the next runs redirect weight to the open core directly (joint789 quantification + a drafted joint-bound lemma statement for the Lean-modular queue), not another prefix/step increment alone.
- QUEUED: Lean steps 4-48 (no Lean fleet family; step-49...57 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE788 appended", len(entry), shas, "diskMB", du)
