import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz782"
os.makedirs(LAB+"/staging782", exist_ok=True)
shas={}; res={}
for f in ("result_prefix73.json","result_step51.json","result_resid782.json","result_sgr782.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging782/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging782/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging782/"+f).read())
pfx=json.loads(res["result_prefix73.json"]["stdout"])
stp=json.loads(res["result_step51.json"]["stdout"])
resid=json.loads(res["result_resid782.json"]["stdout"])
sgr=json.loads(res["result_sgr782.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
b10=sgr["bottom10"]
entry=f"""
## Run 782 - 2026-12-27 7:43 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging782/carrier782.py), runs 755r-781 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix73=0, step51=0, resid782=0, sgr782=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads field-exact.
- prefix73 (payload sha256 {res['result_prefix73.json']['payload_sha256']}; result staging782/result_prefix73.json sha256 {shas['result_prefix73.json']}): survivors_after_72 {pfx['survivors_after_72']}, excluded_at_73 {pfx['excluded_at_73']}, excluded_descend_at_73 {pfx['excluded_descend_at_73']}, residual_after_73 {pfx['residual_after_73']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. Residual drops 10 -> 9.
- step51 (payload sha256 {res['result_step51.json']['payload_sha256']}; result staging782/result_step51.json sha256 {shas['result_step51.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A51 nondesc {stp['global_max_A51_nondesc']} / global min A51 desc {stp['global_min_A51_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 51 in range, so the step-51 probe does NOT determine an A_51 threshold; thresholds stand at A_4>=7 ... A_48>=77.
- resid782 (payload sha256 {res['result_resid782.json']['payload_sha256']}; result staging782/result_resid782.json sha256 {shas['result_resid782.json']}): the {resid['residual_count_kstar_gt_73']} residual starts (k*>73, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr782 P2 OPEN-CORE probe - BOTTOM-10 MARGIN RANKING by Rg/U_Q (typed U_Q rational; payload sha256 {res['result_sgr782.json']['payload_sha256']}; result staging782/result_sgr782.json sha256 {shas['result_sgr782.json']}): {sgr['classes']} nontrivial first-crossing classes; bottom-10 max k {sgr['max_k_in_bottom10']}. The global argmin (k=34, A=54, Rg=63, Rg/U_Q ~1.7472395084) is ISOLATED: second-smallest is (k=37, A=59, Rg=27) at ~3.0944466471, third (k=4, A=7, Rg=7) at ~4.5068493151. All bottom-10 classes have k<=37 - the smallest margins are all small-k classes, none at large k; gap (D-P)/P does not separate the argmin (its gap fraction is unremarkable vs the rest of the bottom-10). A universal P2 proof must therefore explain the (34,54,63) class structurally, not via a large-k or gap mechanism. Computational evidence only; no hypothesis discharged; P1/P2 open.
- Frontier: prefix residual {pfx['residual_after_73']}. Next: prefix-74 + step-52 (staging783 pre-tested locally: residual stays 9 at 74, step-52 max A52 nondesc 82 / min desc null); sgr783 repeats the bottom-10 ranking as a stability check.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - residual 10 -> 9 (measurable shrinkage of the prefix-residual set, criterion (c) in part, but no hypothesis discharged); step-51 threshold undetermined; sgr782 shows the P2 margin argmin is isolated and all bottom-10 margins are small-k. Computational only, P1/P2 open. Two consecutive CONDITIONAL verdicts on the prefix/step line - the SGR margin-structure line remains the named open core (P2 dual bound), per the self-improvement rule.
- QUEUED: Lean steps 4-48 (no Lean fleet family; step-49/50/51 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE782 appended", len(entry), shas, "diskMB", du)
