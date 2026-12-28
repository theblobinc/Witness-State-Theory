import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz774r"
os.makedirs(LAB+"/staging774", exist_ok=True)
shas={}; res={}
for f in ("result_prefix65.json","result_step43.json","result_resid774.json","result_sgr774.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging774/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging774/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging774/"+f).read())
pfx=json.loads(res["result_prefix65.json"]["stdout"])
stp=json.loads(res["result_step43.json"]["stdout"])
resid=json.loads(res["result_resid774.json"]["stdout"])
sgr=json.loads(res["result_sgr774.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 774 - 2026-12-27 6:18 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging774/carrier774r.py), runs 755r-773 precedent - fleet status/pod-query layer still failing; held fleet ids NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix65=0, step43=0, resid774=0, sgr774=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads exactly.
- prefix65 (payload sha256 {res['result_prefix65.json']['payload_sha256']}; result staging774/result_prefix65.json sha256 {shas['result_prefix65.json']}): survivors_after_64 {pfx['survivors_after_64']}, excluded_at_65 {pfx['excluded_at_65']}, residual_after_65 {pfx['residual_after_65']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}.
- step43 (payload sha256 {res['result_step43.json']['payload_sha256']}; result staging774/result_step43.json sha256 {shas['result_step43.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A43 nondesc {stp['global_max_A43_nondesc']} / global min A43 desc {stp['global_min_A43_desc']} -> A_43>={stp['global_min_A43_desc']} (nonuniform words {stp['nonuniform_count']}). Thresholds now A_4>=7 ... A_43>={stp['global_min_A43_desc']}.
- resid774 (payload sha256 {res['result_resid774.json']['payload_sha256']}; result staging774/result_resid774.json sha256 {shas['result_resid774.json']}): the {resid['residual_count_kstar_gt_65']} residual starts (k*>65, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr774 P2 OPEN-CORE probe (payload sha256 {res['result_sgr774.json']['payload_sha256']}; result staging774/result_sgr774.json sha256 {shas['result_sgr774.json']}): over ALL {sgr['classes_total']} first-crossing classes (20<=k*<=80) grouped into {sgr['families_multi']} multi-class (k*,A) families, direct-realizer failures {sgr['failures']}: min ratio at min Rg in {sgr['families_min_at_min']}/{sgr['families_multi']} families; full monotonicity in only {sgr['families_monotone']}/{sgr['families_multi']} families, total inversions {sgr['total_inversions']}. DELIMITATION: the sgr773 family-extremal property (min ratio at least realizer, 5/5) is small-gap-specific and does NOT extend to all families, and ratio is NOT monotone in Rg in general. A family-wise P2 proof cannot rely on general monotonicity; the small-gap regime remains the tractable special case. Computational evidence only; no hypothesis discharged.
- Frontier: prefix residual {pfx['residual_after_65']}. Next: prefix-66 + step-44; P2 focus stays on the small-gap families specifically.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - staircase extended (A_43>={stp['global_min_A43_desc']}), residual unchanged at {pfx['residual_after_65']}, and sgr774 delimited the sgr773 extremal finding to the small-gap regime (general monotonicity refuted computationally: {sgr['total_inversions']} inversions); computational only, P1/P2 open.
- QUEUED: Lean steps 4-43 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
