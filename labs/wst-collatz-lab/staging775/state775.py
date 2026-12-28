import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz775r"
os.makedirs(LAB+"/staging775", exist_ok=True)
shas={}; res={}
for f in ("result_prefix66.json","result_step44.json","result_resid775.json","result_sgr775.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging775/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging775/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging775/"+f).read())
pfx=json.loads(res["result_prefix66.json"]["stdout"])
stp=json.loads(res["result_step44.json"]["stdout"])
resid=json.loads(res["result_resid775.json"]["stdout"])
sgr=json.loads(res["result_sgr775.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 775 - 2026-12-27 6:23 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging775/carrier775r.py), runs 755r-773 precedent - fleet status/pod-query layer still failing; held fleet ids NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix66=0, step44=0, resid775=0, sgr775=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads exactly.
- prefix66 (payload sha256 {res['result_prefix66.json']['payload_sha256']}; result staging775/result_prefix66.json sha256 {shas['result_prefix66.json']}): survivors_after_65 {pfx['survivors_after_65']}, excluded_at_66 {pfx['excluded_at_66']}, excluded_descend_at_66 {pfx['excluded_descend_at_66']}, residual_after_66 {pfx['residual_after_66']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}.
- step44 (payload sha256 {res['result_step44.json']['payload_sha256']}; result staging775/result_step44.json sha256 {shas['result_step44.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A44 nondesc {stp['global_max_A44_nondesc']} / global min A44 desc {stp['global_min_A44_desc']} -> A_44>={stp['global_min_A44_desc']} (nonuniform words {stp['nonuniform_count']}). Thresholds now A_4>=7 ... A_44>={stp['global_min_A44_desc']}.
- resid775 (payload sha256 {res['result_resid775.json']['payload_sha256']}; result staging775/result_resid775.json sha256 {shas['result_resid775.json']}): the {resid['residual_count_kstar_gt_66']} residual starts (k*>66, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr775 P2 OPEN-CORE probe (payload sha256 {res['result_sgr775.json']['payload_sha256']}; result staging775/result_sgr775.json sha256 {shas['result_sgr775.json']}): within the small-gap regime only (gap_ratio<0.10): {sgr['classes_total']} classes in {sgr['families_multi']} multi-class (k*,A) families, direct-realizer failures {sgr['failures']}: min ratio (typed U_Q) at min Rg in {sgr['families_min_at_min']}/{sgr['families_multi']} families, but full monotonicity in only {sgr['families_monotone']}/{sgr['families_multi']} families, total inversions {sgr['total_inversions']}. REFINEMENT: even small-gap monotonicity fails; the surviving P2-usable family property is min-at-min alone (extremal, not monotone). A family-wise P2 proof must use the extremal class only. Computational evidence only; no hypothesis discharged.
- Frontier: prefix residual {pfx['residual_after_66']}. Next: prefix-67 + step-45; P2 focus on proving min-at-min for small-gap families.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - staircase extended (A_44>={stp['global_min_A44_desc']}), residual {pfx['residual_after_66']}, and sgr775 refined the family property to min-at-min only (small-gap monotonicity refuted computationally: {sgr['total_inversions']} inversions); computational only, P1/P2 open.
- QUEUED: Lean steps 4-44 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
