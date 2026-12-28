import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz771r"
os.makedirs(LAB+"/staging771", exist_ok=True)
shas={}
res={}
for f in ("result_prefix62.json","result_step40.json","result_resid771.json","result_sgr771.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging771/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging771/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging771/"+f).read())
pfx=json.loads(res["result_prefix62.json"]["stdout"])
stp=json.loads(res["result_step40.json"]["stdout"])
resid=json.loads(res["result_resid771.json"]["stdout"])
sgr=json.loads(res["result_sgr771.json"]["stdout"])
gs=sgr["gap_sweep"]
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 771 - 2026-12-27 6:15 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging771/carrier771r.py), runs 755r-770 precedent - fleet status/pod-query layer still failing; held fleet ids (755/756) and sgr754 inv 12fae363b156bd749addb05fe45e8c20 remain submitted-never-executed, NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix62=0, step40=0, resid771=0, sgr771=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads exactly.
- prefix62 (payload sha256 {res['result_prefix62.json']['payload_sha256']}; result staging771/result_prefix62.json sha256 {shas['result_prefix62.json']}): survivors_after_61 {pfx['survivors_after_61']}, excluded_at_62 {pfx['excluded_at_62']}, residual_after_62 {pfx['residual_after_62']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. No start crosses exactly at step 62 either; the residual set is unchanged (min residual k* is 63, so prefix-63 is the first step that can shrink it).
- step40 (payload sha256 {res['result_step40.json']['payload_sha256']}; result staging771/result_step40.json sha256 {shas['result_step40.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A40 nondesc {stp['global_max_A40_nondesc']} / global min A40 desc {stp['global_min_A40_desc']} -> A_40>={stp['global_min_A40_desc']} (nonuniform words {stp['nonuniform_count']}, all desc-only singletons). Thresholds now A_4>=7 ... A_40>={stp['global_min_A40_desc']}.
- resid771 (payload sha256 {res['result_resid771.json']['payload_sha256']}; result staging771/result_resid771.json sha256 {shas['result_resid771.json']}): the {resid['residual_count_kstar_gt_62']} residual starts (k*>62, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr771 P2 OPEN-CORE probe (payload sha256 {res['result_sgr771.json']['payload_sha256']}; result staging771/result_sgr771.json sha256 {shas['result_sgr771.json']}): gap-threshold two-regime sweep over all {sgr['verified']} distinct first-crossing classes with 20<=k*<=60 (n0<=100,001), verified by the direct modular realizer (failures {sgr['failures']}); all_descend {sgr['all_descend']}. Minimum Rg/U_Q (typed U_Q rational) among classes with gap_ratio (D-P)/P >= g: g=0.0: {gs['0.0']['min_ratio']:.4f} (k*=34, Rg=63, count {gs['0.0']['count']}); g=0.05: {gs['0.05']['min_ratio']:.4f} (count {gs['0.05']['count']}); g=0.10: {gs['0.1']['min_ratio']:.4f} (k*=37, Rg=27, count {gs['0.1']['count']}); g=0.30: {gs['0.3']['min_ratio']:.4f} (k*=35, Rg=31, count {gs['0.3']['count']}); g=0.50: {gs['0.5']['min_ratio']:.4f} (k*=28, Rg=91, count {gs['0.5']['count']}); g=1.0: {gs['1.0']['min_ratio']:.4f} (count {gs['1.0']['count']}). FINDING: the two-regime separation is QUANTITATIVE and steep - every class with gap_ratio >= 0.10 has Rg/U_Q >= 3.094, and gap_ratio >= 0.50 forces Rg/U_Q >= 17.375; the near-boundary regime is exactly the small-gap classes (103 of 1066 have gap_ratio < 0.10). Within band 30-39 the eight smallest-gap classes ALL share (k*=34, A=54, gap_ratio 0.08018) - the same (D,P) convergent pair - with Rg ranging 63 to 28,399 and only Rg=63 near the boundary (ratio 1.747; next in that (D,P) family 116.2). So P2 splits cleanly: large-gap regime by an envelope bound on Rg/U_Q in terms of gap_ratio, small-gap regime reduced to the convergent (D,P) families where Rg is the variable. Computational evidence only; no hypothesis discharged.
- Frontier: prefix residual {pfx['residual_after_62']}. Next: prefix-63 (first step that can shrink the residual) + step-41; sgr772 extends the small-gap census to 20<=k*<=80 to test whether any wider-band small-gap class approaches the boundary.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - staircase extended (A_40>=64), residual unchanged at 17, and sgr771 quantified the two-regime P2 separation (min ratio 1.747 -> 3.094 -> 6.42 -> 17.375 as the gap threshold rises 0 -> 0.10 -> 0.30 -> 0.50), a constraint-shaped result over the full moderate band, but it is computational over n0<=100,001 and discharges no hypothesis; P1/P2 open. The P2 extremal/small-gap line remains the primary open-core attack per the run-770 redirect.
- QUEUED: Lean steps 4-40 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
