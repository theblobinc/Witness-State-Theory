import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz780"
os.makedirs(LAB+"/staging780", exist_ok=True)
shas={}; res={}
for f in ("result_prefix71.json","result_step49.json","result_resid780.json","result_sgr780.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging780/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging780/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging780/"+f).read())
pfx=json.loads(res["result_prefix71.json"]["stdout"])
stp=json.loads(res["result_step49.json"]["stdout"])
resid=json.loads(res["result_resid780.json"]["stdout"])
sgr=json.loads(res["result_sgr780.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 780 - 2026-12-27 7:28 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging780/carrier780.py), runs 755r-779 precedent - fleet pod layer still failing fleet-wide (exit-128 receipts, WCAS run 1853); held fleet ids NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix71=0, step49=0, resid780=0, sgr780=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads field-exact.
- prefix71 (payload sha256 {res['result_prefix71.json']['payload_sha256']}; result staging780/result_prefix71.json sha256 {shas['result_prefix71.json']}): survivors_after_70 {pfx['survivors_after_70']}, excluded_at_71 {pfx['excluded_at_71']}, excluded_descend_at_71 {pfx['excluded_descend_at_71']}, residual_after_71 {pfx['residual_after_71']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}.
- step49 (payload sha256 {res['result_step49.json']['payload_sha256']}; result staging780/result_step49.json sha256 {shas['result_step49.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A49 nondesc {stp['global_max_A49_nondesc']} / global min A49 desc {stp['global_min_A49_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 49 in range, so the step-49 probe does NOT determine an A_49 threshold; thresholds stand at A_4>=7 ... A_48>=77. (WCAS floor identity predicts A_floor(49)=78 if a descending-at-49 class exists beyond range; not a lab receipt.)
- resid780 (payload sha256 {res['result_resid780.json']['payload_sha256']}; result staging780/result_resid780.json sha256 {shas['result_resid780.json']}): the {resid['residual_count_kstar_gt_71']} residual starts (k*>71, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr780 P2 OPEN-CORE probe - ANALYTIC PIVOT per run-779 redirect (payload sha256 {res['result_sgr780.json']['payload_sha256']}; result staging780/result_sgr780.json sha256 {shas['result_sgr780.json']}): the direct modular realizer of Lean 068, r=(D-S)*P^-1 mod 2D (D=2^A, P=3^k), computed for every first-crossing class realized by odd n0<=100,001: classes_checked {sgr['classes_checked']}, formula_mismatches {sgr['formula_mismatches']} - the closed form reproduces the enumerated least genuine realizer Rg on every class in range, computational verification of the Lean 068 formula at census scale. min Rg/(2D) = {sgr['min_Rg_over_2D']} (~{sgr['min_Rg_over_2D_float']:.3e}) at argmin {sgr['argmin']} - the least realizer can be an arbitrarily small fraction of its modulus at large k, so no modulus-scale lower bound on Rg exists in general; P2's Rg>U_Q must come from the joint (S,D,P) structure, not from Rg size alone. Next probe (sgr781): with Rg now available in closed form for all classes, test the dual bound directly - Rg vs U_Q=S/(D-P) over all 5,186 classes, min ratio and argmin. Computational evidence only; no hypothesis discharged.
- Frontier: prefix residual {pfx['residual_after_71']}. Next: prefix-72 + step-50; sgr781 dual-bound sweep via the modular formula.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - residual held 10, step-49 threshold undetermined by its probe (no descending-at-49 class in range), sgr780 verified the Lean 068 modular-realizer formula on 5,186/5,186 classes and showed Rg/(2D) has no positive floor; computational only, P1/P2 open. The sgr line changed method per the redirect rule (separator hunt -> analytic route), so this is not a third CONDITIONAL on the same line.
- QUEUED: Lean steps 4-48 (no Lean fleet family; step-49 threshold undetermined, not queued as a value).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
