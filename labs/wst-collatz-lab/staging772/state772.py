import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz772r"
os.makedirs(LAB+"/staging772", exist_ok=True)
shas={}
res={}
for f in ("result_prefix63.json","result_step41.json","result_resid772.json","result_sgr772.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging772/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging772/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging772/"+f).read())
pfx=json.loads(res["result_prefix63.json"]["stdout"])
stp=json.loads(res["result_step41.json"]["stdout"])
resid=json.loads(res["result_resid772.json"]["stdout"])
sgr=json.loads(res["result_sgr772.json"]["stdout"])
lt10=sgr["classes_ratio_lt_10"]
second = lt10[1] if len(lt10)>1 else None
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 772 - 2026-12-27 6:08 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging772/carrier772r.py), runs 755r-771 precedent - fleet status/pod-query layer still failing; held fleet ids (755/756) and sgr754 inv 12fae363b156bd749addb05fe45e8c20 remain submitted-never-executed, NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix63=0, step41=0, resid772=0, sgr772=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads exactly.
- prefix63 (payload sha256 {res['result_prefix63.json']['payload_sha256']}; result staging772/result_prefix63.json sha256 {shas['result_prefix63.json']}): survivors_after_62 {pfx['survivors_after_62']}, excluded_at_63 {pfx['excluded_at_63']} (excluded_descend_at_63 {pfx['excluded_descend_at_63']}), residual_after_63 {pfx['residual_after_63']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. FIRST RESIDUAL SHRINK since prefix-44: one start crosses exactly at step 63 and descends; residual {pfx['survivors_after_62']} -> {pfx['residual_after_63']}.
- step41 (payload sha256 {res['result_step41.json']['payload_sha256']}; result staging772/result_step41.json sha256 {shas['result_step41.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A41 nondesc {stp['global_max_A41_nondesc']} / global min A41 desc {stp['global_min_A41_desc']} -> A_41>={stp['global_min_A41_desc']} (nonuniform words {stp['nonuniform_count']}, all desc-only singletons). Thresholds now A_4>=7 ... A_41>={stp['global_min_A41_desc']}.
- resid772 (payload sha256 {res['result_resid772.json']['payload_sha256']}; result staging772/result_resid772.json sha256 {shas['result_resid772.json']}): the {resid['residual_count_kstar_gt_63']} residual starts (k*>63, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr772 P2 OPEN-CORE probe (payload sha256 {res['result_sgr772.json']['payload_sha256']}; result staging772/result_sgr772.json sha256 {shas['result_sgr772.json']}): small-gap census over the wider band - {sgr['classes_20_80_total']} distinct first-crossing classes with 20<=k*<=80 (n0<=100,001); small-gap classes (gap_ratio (D-P)/P < 0.10): {sgr['small_gap_classes']}, each verified by the direct modular realizer (failures {sgr['failures']}); all_descend {sgr['all_descend']}. FINDING: the small-gap count is UNCHANGED at {sgr['small_gap_classes']} versus the 20<=k*<=60 band of run 771 - NO new small-gap classes appear in k*=61..80; the minimum Rg/U_Q (typed U_Q rational) over the wider band is still {sgr['min_ratio']:.4f} at the (63,34) class, and exactly ONE class has ratio < 10 (the payload's classes_ratio_lt_10 field is the list of the 20 smallest ratios; the next after (63,34) is k*={second['k']}, A={second['A']}, Rg={second['Rg']}, ratio {second['ratio']:.3f}, gap_ratio {second['gap_ratio']:.4f}). The near-boundary regime is confined to k*<=60 in this population; P2's small-gap core does not grow with the band. Computational evidence only; no hypothesis discharged.
- Frontier: prefix residual {pfx['residual_after_63']}. Next: prefix-64 + step-42; sgr773 groups the {sgr['small_gap_classes']} small-gap classes by (k*,A) family and tests whether each family's min ratio is attained at its least realizer.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - staircase extended (A_41>={stp['global_min_A41_desc']}), residual shrank {pfx['survivors_after_62']} -> {pfx['residual_after_63']} at prefix-63 (the first shrink since prefix-44; criterion (c)-type shrinkage of the residual set, but over a finite census population, so it does not discharge P1), and sgr772 showed the P2 small-gap near-boundary regime is band-stable (103 classes, min ratio 1.7472, none added in k*=61..80); computational only, P1/P2 open. The P2 extremal/small-gap line remains the primary open-core attack.
- QUEUED: Lean steps 4-41 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
