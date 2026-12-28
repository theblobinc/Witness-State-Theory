import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz770r"
os.makedirs(LAB+"/staging770", exist_ok=True)
shas={}
res={}
for f in ("result_prefix61.json","result_step39.json","result_resid770.json","result_sgr770.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging770/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging770/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging770/"+f).read())
pfx=json.loads(res["result_prefix61.json"]["stdout"])
stp=json.loads(res["result_step39.json"]["stdout"])
resid=json.loads(res["result_resid770.json"]["stdout"])
sgr=json.loads(res["result_sgr770.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 770 - 2026-12-27 5:53 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging770/carrier770r.py), runs 755r-769 precedent - fleet status/pod-query layer still failing; held fleet ids (755/756) and sgr754 inv 12fae363b156bd749addb05fe45e8c20 remain submitted-never-executed, NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix61=0, step39=0, resid770=0, sgr770=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads exactly.
- prefix61 (payload sha256 {res['result_prefix61.json']['payload_sha256']}; result staging770/result_prefix61.json sha256 {shas['result_prefix61.json']}): survivors_after_60 {pfx['survivors_after_60']}, excluded_at_61 {pfx['excluded_at_61']}, residual_after_61 {pfx['residual_after_61']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. No start crosses exactly at step 61; the residual set is unchanged (min residual k* is 63).
- step39 (payload sha256 {res['result_step39.json']['payload_sha256']}; result staging770/result_step39.json sha256 {shas['result_step39.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A39 nondesc {stp['global_max_A39_nondesc']} / global min A39 desc {stp['global_min_A39_desc']} -> A_39>={stp['global_min_A39_desc']} (nonuniform words {stp['nonuniform_count']}, all desc-only singletons). Thresholds now A_4>=7 ... A_39>={stp['global_min_A39_desc']}.
- resid770 (payload sha256 {res['result_resid770.json']['payload_sha256']}; result staging770/result_resid770.json sha256 {shas['result_resid770.json']}): the {resid['residual_count_kstar_gt_61']} residual starts (k*>61, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr770 P2 OPEN-CORE probe (payload sha256 {res['result_sgr770.json']['payload_sha256']}; result staging770/result_sgr770.json sha256 {shas['result_sgr770.json']}): per run 769's decoupling finding, this run characterized the moderate-k* extremal regime. All {sgr['verified']} distinct first-crossing classes with 20<=k*<=60 (n0<=100,001) verified by the direct modular realizer (failures {sgr['failures']}); all_descend {sgr['all_descend']}. Global min Rg/U_Q over the band = {sgr['global_min_ratio']:.6f}, attained ONLY by the (63,34) class; the second-lowest ratio in the whole band is 3.094 (k*=37, Rg=27 class). Band minima: 20-29: 17.375 (k*=28); 30-39: 1.747 (k*=34, the extremal); 40-49: 22.499 (k*=41); 50-60: 1211.04 (k*=51). FINDING: the P2 extremal is isolated - within 20<=k*<=60 the (63,34) class is the unique near-boundary class, separated from every other class by a factor >=1.77 in ratio; a P2 proof strategy can target the 30-39 band's small-gap structure (extremal gap_ratio (D-P)/P = 0.0802) rather than a uniform argument over all k*. Computational evidence only; no hypothesis discharged.
- Frontier: prefix residual {pfx['residual_after_61']}. Next: prefix-62 + step-40; P2 headline stays the (63,34) extremal class and its 30-39 band.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - staircase extended (A_39>=62), residual unchanged at 17 (no crossing at 61), and sgr770 isolated the P2 extremal class within the moderate band (unique min ratio 1.747, next 3.094), but no hypothesis was discharged; P1/P2 open. Third consecutive CONDITIONAL on the staircase line; the P2 extremal-class line is now the primary open-core attack.
- QUEUED: Lean steps 4-39 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
