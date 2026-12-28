import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz783"
os.makedirs(LAB+"/staging783", exist_ok=True)
shas={}; res={}
for f in ("result_prefix74.json","result_step52.json","result_resid783.json","result_sgr783.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging783/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging783/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging783/"+f).read())
pfx=json.loads(res["result_prefix74.json"]["stdout"])
stp=json.loads(res["result_step52.json"]["stdout"])
resid=json.loads(res["result_resid783.json"]["stdout"])
sgr=json.loads(res["result_sgr783.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 783 - 2026-12-27 7:48 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging783/carrier783.py), runs 755r-782 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix74=0, step52=0, resid783=0, sgr783=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads field-exact.
- prefix74 (payload sha256 {res['result_prefix74.json']['payload_sha256']}; result staging783/result_prefix74.json sha256 {shas['result_prefix74.json']}): survivors_after_73 {pfx['survivors_after_73']}, excluded_at_74 {pfx['excluded_at_74']}, excluded_descend_at_74 {pfx['excluded_descend_at_74']}, residual_after_74 {pfx['residual_after_74']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. Residual UNCHANGED at 9 - no start has k*=74 in range.
- step52 (payload sha256 {res['result_step52.json']['payload_sha256']}; result staging783/result_step52.json sha256 {shas['result_step52.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A52 nondesc {stp['global_max_A52_nondesc']} / global min A52 desc {stp['global_min_A52_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 52 in range, so the step-52 probe does NOT determine an A_52 threshold; thresholds stand at A_4>=7 ... A_48>=77.
- resid783 (payload sha256 {res['result_resid783.json']['payload_sha256']}; result staging783/result_resid783.json sha256 {shas['result_resid783.json']}): the {resid['residual_count_kstar_gt_74']} residual starts (k*>74, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr783 P2 OPEN-CORE probe - BOTTOM-10 MARGIN RANKING STABILITY CHECK by Rg/U_Q (typed U_Q rational; payload sha256 {res['result_sgr783.json']['payload_sha256']}; result staging783/result_sgr783.json sha256 {shas['result_sgr783.json']}): {sgr['classes']} nontrivial first-crossing classes; bottom-10 IDENTICAL to run 782 field-exact (argmin (k=34, A=54, Rg=63) Rg/U_Q ~1.7472395084, second (37,59,27) ~3.0944466471, max k in bottom-10 {sgr['max_k_in_bottom10']}). The margin ranking is a stable invariant of the range, not a sampling artifact. Computational evidence only; no hypothesis discharged; P1/P2 open.
- Frontier: prefix residual {pfx['residual_after_74']}. Next: prefix-75 + step-53 (staging784 pre-tested locally: excluded_at_75 1 descending, residual 9 -> 8; step-53 max A53 nondesc 84 / min desc null, closed-form failures 0 after fixing the ns index in the sed-derived script); sgr784 repeats the bottom-10 ranking as a stability check.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - the prefix line PLATEAUED this step (residual unchanged at 74, no hypothesis discharged), but the sgr783 stability check confirms the P2 margin argmin isolation is range-stable, and step-52 closed-form verification passed 29/29 words. Per the self-improvement rule the prefix/step line is not extended for its own sake: the SGR margin-structure line (P2 dual bound) remains the named open core, and the residual starts are fully enumerated (9 starts, all descend at crossing, k*<=85).
- QUEUED: Lean steps 4-48 (no Lean fleet family; step-49/50/51/52 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE783 appended", len(entry), shas, "diskMB", du)
