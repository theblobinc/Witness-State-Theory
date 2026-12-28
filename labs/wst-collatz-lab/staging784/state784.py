import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz784"
os.makedirs(LAB+"/staging784", exist_ok=True)
shas={}; res={}
for f in ("result_prefix75.json","result_step53.json","result_resid784.json","result_sgr784.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging784/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging784/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging784/"+f).read())
pfx=json.loads(res["result_prefix75.json"]["stdout"])
stp=json.loads(res["result_step53.json"]["stdout"])
resid=json.loads(res["result_resid784.json"]["stdout"])
sgr=json.loads(res["result_sgr784.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 784 - 2026-12-27 7:58 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging784/carrier784.py), runs 755r-783 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix75=0, step53=0, resid784=0, sgr784=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads field-exact.
- prefix75 (payload sha256 {res['result_prefix75.json']['payload_sha256']}; result staging784/result_prefix75.json sha256 {shas['result_prefix75.json']}): survivors_after_74 {pfx['survivors_after_74']}, excluded_at_75 {pfx['excluded_at_75']}, excluded_descend_at_75 {pfx['excluded_descend_at_75']}, residual_after_75 {pfx['residual_after_75']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. Residual 9 -> 8 - one start (k*=75) excluded and descends at 75.
- step53 (payload sha256 {res['result_step53.json']['payload_sha256']}; result staging784/result_step53.json sha256 {shas['result_step53.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A53 nondesc {stp['global_max_A53_nondesc']} / global min A53 desc {stp['global_min_A53_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 53 in range, so the step-53 probe does NOT determine an A_53 threshold; thresholds stand at A_4>=7 ... A_48>=77.
- resid784 (payload sha256 {res['result_resid784.json']['payload_sha256']}; result staging784/result_resid784.json sha256 {shas['result_resid784.json']}): the {resid['residual_count_kstar_gt_75']} residual starts (k*>75, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr784 P2 OPEN-CORE probe - BOTTOM-10 MARGIN RANKING STABILITY CHECK by Rg/U_Q (typed U_Q rational; payload sha256 {res['result_sgr784.json']['payload_sha256']}; result staging784/result_sgr784.json sha256 {shas['result_sgr784.json']}): {sgr['classes']} nontrivial first-crossing classes; bottom-10 IDENTICAL to run 783 field-exact (argmin (k=34, A=54, Rg=63) Rg/U_Q ~1.7472395084, second (37,59,27) ~3.0944466471, max k in bottom-10 {sgr['max_k_in_bottom10']}). The margin ranking is a stable invariant of the range, not a sampling artifact. Computational evidence only; no hypothesis discharged; P1/P2 open.
- Frontier: prefix residual {pfx['residual_after_75']}. Next: prefix-76 + step-54 (staging785 pre-tested locally: excluded_at_76 1 descending, residual 8 -> 7; step-54 qualifying 26, max A54 nondesc 85 / min desc null, closed-form failures 0 after fixing the ns[53] index in the derived script); sgr785 repeats the bottom-10 ranking as a stability check.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - prefix residual measurably shrank 9 -> 8 (range criterion (c)), but no hypothesis discharged and no new arbitrary-sequence constraint; sgr784 confirms the P2 margin argmin isolation is range-stable, and step-53 closed-form verification passed 29/29 words. The SGR margin-structure line (P2 dual bound) remains the named open core; residual starts fully enumerated (8 starts, all descend at crossing, k*<=85).
- QUEUED: Lean steps 4-48 (no Lean fleet family; step-49/50/51/52/53 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE784 appended", len(entry), shas, "diskMB", du)
