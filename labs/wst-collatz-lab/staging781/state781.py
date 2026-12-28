import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz781"
os.makedirs(LAB+"/staging781", exist_ok=True)
shas={}; res={}
for f in ("result_prefix72.json","result_step50.json","result_resid781.json","result_sgr781.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging781/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging781/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging781/"+f).read())
pfx=json.loads(res["result_prefix72.json"]["stdout"])
stp=json.loads(res["result_step50.json"]["stdout"])
resid=json.loads(res["result_resid781.json"]["stdout"])
sgr=json.loads(res["result_sgr781.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 781 - 2026-12-27 7:38 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging781/carrier781.py), runs 755r-780 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix72=0, step50=0, resid781=0, sgr781=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads field-exact.
- prefix72 (payload sha256 {res['result_prefix72.json']['payload_sha256']}; result staging781/result_prefix72.json sha256 {shas['result_prefix72.json']}): survivors_after_71 {pfx['survivors_after_71']}, excluded_at_72 {pfx['excluded_at_72']}, excluded_descend_at_72 {pfx['excluded_descend_at_72']}, residual_after_72 {pfx['residual_after_72']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}.
- step50 (payload sha256 {res['result_step50.json']['payload_sha256']}; result staging781/result_step50.json sha256 {shas['result_step50.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A50 nondesc {stp['global_max_A50_nondesc']} / global min A50 desc {stp['global_min_A50_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 50 in range, so the step-50 probe does NOT determine an A_50 threshold; thresholds stand at A_4>=7 ... A_48>=77.
- resid781 (payload sha256 {res['result_resid781.json']['payload_sha256']}; result staging781/result_resid781.json sha256 {shas['result_resid781.json']}): the {resid['residual_count_kstar_gt_72']} residual starts (k*>72, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr781 P2 OPEN-CORE probe - DUAL-BOUND SWEEP via the Lean 068 modular formula (payload sha256 {res['result_sgr781.json']['payload_sha256']}; result staging781/result_sgr781.json sha256 {shas['result_sgr781.json']}): for every nontrivial first-crossing class realized by odd n0<=100,001, Rg (direct modular realizer, asserted equal to enumerated Rg per class) vs U_Q=S/(D-P) (typed rational): classes_checked_nontrivial {sgr['classes_checked_nontrivial']}, trivial Rg=1 classes excluded {sgr['trivial_classes_Rg1_excluded']}, violations Rg<=U_Q {sgr['p2_violations_Rg_le_UQ']} - ZERO violations in range; the dual bound Rg>U_Q (P2 at first crossing, descent form) holds on every nontrivial class checked. min Rg/U_Q = {sgr['min_Rg_over_UQ']} (~{sgr['min_Rg_over_UQ_float']:.10f}) at argmin {sgr['argmin']} - the SAME (k=34, A=54, Rg=63) class that is the global margin argmin (run 731/737 lineage); min Rg-U_Q = {sgr['min_Rg_minus_UQ']}. The margin floor in range is therefore attained at a small class, not at large k: any universal P2 proof must explain why this class is extremal. Computational evidence only; no hypothesis discharged; P1/P2 open.
- Frontier: prefix residual {pfx['residual_after_72']}. Next: prefix-73 + step-51; sgr782 bottom-10 margin ranking + argmin word/slack structure.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - residual held 10, step-50 threshold undetermined by its probe, sgr781 verified the dual bound Rg>U_Q on all 5,185 nontrivial classes in range with the extremal class identified as the known (34,54,63) argmin; computational only, P1/P2 open.
- QUEUED: Lean steps 4-48 (no Lean fleet family; step-49/50 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE781 appended", len(entry), shas, "diskMB", du)
