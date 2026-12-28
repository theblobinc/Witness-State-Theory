import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz779"
os.makedirs(LAB+"/staging779", exist_ok=True)
shas={}; res={}
for f in ("result_prefix70.json","result_step48.json","result_resid779.json","result_sgr779.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging779/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging779/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging779/"+f).read())
pfx=json.loads(res["result_prefix70.json"]["stdout"])
stp=json.loads(res["result_step48.json"]["stdout"])
resid=json.loads(res["result_resid779.json"]["stdout"])
sgr=json.loads(res["result_sgr779.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
fc=sgr["feature_comparison"]
entry=f"""
## Run 779 - 2026-12-27 7:18 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging779/carrier779.py), runs 755r-778 precedent - fleet status/pod-query layer still failing (fleet-wide exit-128 receipts verified by WCAS run 1853); held fleet ids NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix70=0, step48=0, resid779=0, sgr779=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads on checked fields.
- prefix70 (payload sha256 {res['result_prefix70.json']['payload_sha256']}; result staging779/result_prefix70.json sha256 {shas['result_prefix70.json']}): survivors_after_69 {pfx['survivors_after_69']}, excluded_at_70 {pfx['excluded_at_70']}, excluded_descend_at_70 {pfx['excluded_descend_at_70']}, residual_after_70 {pfx['residual_after_70']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}.
- step48 (payload sha256 {res['result_step48.json']['payload_sha256']}; result staging779/result_step48.json sha256 {shas['result_step48.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A48 nondesc {stp['global_max_A48_nondesc']} / global min A48 desc {stp['global_min_A48_desc']} -> A_48>={stp['global_min_A48_desc']} (nonuniform words {stp['nonuniform_count']}). Thresholds now A_4>=7 ... A_48>={stp['global_min_A48_desc']}.
- resid779 (payload sha256 {res['result_resid779.json']['payload_sha256']}; result staging779/result_resid779.json sha256 {shas['result_resid779.json']}): the {resid['residual_count_kstar_gt_70']} residual starts (k*>70, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr779 P2 OPEN-CORE probe (payload sha256 {res['result_sgr779.json']['payload_sha256']}; result staging779/result_sgr779.json sha256 {shas['result_sgr779.json']}): word-feature comparison of min-Rg vs min-S classes in the {sgr['failing_families']} large-gap S/Rg-failing families (stricter filter: minRg != minS class). Feature tallies (minRg greater/equal/less vs minS): max_a {fc['max_a']}; argmax_a {fc['argmax_a']}; n_ge3 {fc['n_ge3']}; last_a {fc['last_a']}; first_a {fc['first_a']} (first_a identical in all 5 - every word starts a_1=1). RESULT: NO single word feature dominates - argmax_a, n_ge3 and last_a lean "less" 3/5 each but none separates; max_a splits 2/1/2. Combined with sgr778 (per-family scalars exhausted), the min-Rg class in the large-gap regime is not characterized by any tested single scalar or single word feature. Next probe (sgr780): two-feature combinations / joint (argmax_a, n_ge3) profile, or pivot to the analytic route - Rg as the direct modular realizer (D-S)*P^-1 mod 2D (Lean 068 form) and study its size distribution per family. Computational evidence only; no hypothesis discharged.
- Frontier: prefix residual {pfx['residual_after_70']}. Next: prefix-71 + step-49; sgr780 two-feature / modular-realizer probe.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - staircase extended (A_48>={stp['global_min_A48_desc']}), residual 11->{pfx['residual_after_70']}, sgr779 closed the single-word-feature separator hunt (no dominant feature); computational only, P1/P2 open. Second consecutive CONDITIONAL on the sgr separator line - per the redirect rule the next run pivots sgr effort toward the analytic modular-realizer route (sgr780) instead of extending the feature hunt by one more step.
- QUEUED: Lean steps 4-48 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
