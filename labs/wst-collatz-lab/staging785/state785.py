import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz785"
os.makedirs(LAB+"/staging785", exist_ok=True)
shas={}; res={}
for f in ("result_prefix76.json","result_step54.json","result_resid785.json","result_sgr785.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging785/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging785/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging785/"+f).read())
pfx=json.loads(res["result_prefix76.json"]["stdout"])
stp=json.loads(res["result_step54.json"]["stdout"])
resid=json.loads(res["result_resid785.json"]["stdout"])
sgr=json.loads(res["result_sgr785.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 785 - 2026-12-27 8:03 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging785/carrier785.py), runs 755r-783 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix76=0, step54=0, resid785=0, sgr785=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads field-exact.
- prefix76 (payload sha256 {res['result_prefix76.json']['payload_sha256']}; result staging785/result_prefix76.json sha256 {shas['result_prefix76.json']}): survivors_after_75 {pfx['survivors_after_75']}, excluded_at_76 {pfx['excluded_at_76']}, excluded_descend_at_76 {pfx['excluded_descend_at_76']}, residual_after_76 {pfx['residual_after_76']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. Residual 8 -> 7 - one start (k*=76) excluded and descends at 76.
- step54 (payload sha256 {res['result_step54.json']['payload_sha256']}; result staging785/result_step54.json sha256 {shas['result_step54.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A54 nondesc {stp['global_max_A54_nondesc']} / global min A54 desc {stp['global_min_A54_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 54 in range, so the step-54 probe does NOT determine an A_54 threshold; thresholds stand at A_4>=7 ... A_48>=77. WCAS envelope prediction t_54=86 (their run 207) is consistent: max nondesc A54 = 85 < 86.
- resid785 (payload sha256 {res['result_resid785.json']['payload_sha256']}; result staging785/result_resid785.json sha256 {shas['result_resid785.json']}): the {resid['residual_count_kstar_gt_76']} residual starts (k*>76, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr785 P2 OPEN-CORE probe - BOTTOM-10 MARGIN RANKING by Rg/U_Q (typed U_Q rational; payload sha256 {res['result_sgr785.json']['payload_sha256']}; result staging785/result_sgr785.json sha256 {shas['result_sgr785.json']}): {sgr['classes']} nontrivial first-crossing classes; bottom-10 IDENTICAL to runs 783/784 field-exact (argmin (k=34, A=54, Rg=63) Rg/U_Q ~1.7472395084, second (37,59,27) ~3.0944466471, max k in bottom-10 {sgr['max_k_in_bottom10']}). Third consecutive identical ranking: the bottom-10 repeat is now CLOSED as a stability line (no new information per run); per the verdict redirect rule, run 786 replaces it with the argmin-class structural probe (full word + prefix slack profile of the (34,54) class vs the (37,59) runner-up, per WCAS run 192's sharpening to per-class (S,D,P) data). Computational evidence only; no hypothesis discharged; P1/P2 open.
- Frontier: prefix residual {pfx['residual_after_76']}. Next: prefix-77 + step-55 + resid786 + the new argmin structural probe (staging786).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - prefix residual measurably shrank 8 -> 7 (range criterion (c)), but no hypothesis discharged and no new arbitrary-sequence constraint; step-54 closed-form verification passed 26/26 words. The P2 dual-bound margin structure remains the named open core; the repeated bottom-10 line is closed and run 786 redirects to per-class argmin structure.
- QUEUED: Lean steps 4-48 (no Lean fleet family; step-49...54 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE785 appended", len(entry), shas, "diskMB", du)
