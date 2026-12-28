import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz777r"
os.makedirs(LAB+"/staging777", exist_ok=True)
shas={}; res={}
for f in ("result_prefix68.json","result_step46.json","result_resid777.json","result_sgr777.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging777/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging777/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging777/"+f).read())
pfx=json.loads(res["result_prefix68.json"]["stdout"])
stp=json.loads(res["result_step46.json"]["stdout"])
resid=json.loads(res["result_resid777.json"]["stdout"])
sgr=json.loads(res["result_sgr777.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 777 - 2026-12-27 6:58 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging777/carrier777r.py), runs 755r-776 precedent - fleet status/pod-query layer still failing; held fleet ids NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix68=0, step46=0, resid777=0, sgr777=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads on checked fields.
- prefix68 (payload sha256 {res['result_prefix68.json']['payload_sha256']}; result staging777/result_prefix68.json sha256 {shas['result_prefix68.json']}): survivors_after_67 {pfx['survivors_after_67']}, excluded_at_68 {pfx['excluded_at_68']}, excluded_descend_at_68 {pfx['excluded_descend_at_68']}, residual_after_68 {pfx['residual_after_68']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}.
- step46 (payload sha256 {res['result_step46.json']['payload_sha256']}; result staging777/result_step46.json sha256 {shas['result_step46.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A46 nondesc {stp['global_max_A46_nondesc']} / global min A46 desc {stp['global_min_A46_desc']} -> A_46>={stp['global_min_A46_desc']} (nonuniform words {stp['nonuniform_count']}). Thresholds now A_4>=7 ... A_46>={stp['global_min_A46_desc']}.
- resid777 (payload sha256 {res['result_resid777.json']['payload_sha256']}; result staging777/result_resid777.json sha256 {shas['result_resid777.json']}): the {resid['residual_count_kstar_gt_68']} residual starts (k*>68, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr777 P2 OPEN-CORE probe (payload sha256 {res['result_sgr777.json']['payload_sha256']}; result staging777/result_sgr777.json sha256 {shas['result_sgr777.json']}): classification of the 11 sgr776 S/Rg-extremality failures. families_multi {sgr['families_multi']}, failing_count {sgr['failing_count']}, failing_all_large_gap {sgr['failing_all_large_gap']} (gap_lt_0.10 false for every failing family; smallest failing gap_ratio 0.2318 at (k=20,A=32)), passing_small_gap {sgr['passing_small_gap']}/{sgr['total_small_gap']} small-gap families pass. RESULT: S/Rg extremality holds on ALL small-gap families tested and fails ONLY inside the large-gap regime - it is a small-gap-regime property, NOT an equivalence; the large-gap regime needs its own extremal quantity (next probe sgr778: within large-gap failing families, test candidate extremal quantities - S alone, Rg alone trivial, (D-P)/S, S/(D-P) - for what the min-Rg class extremizes). Computational evidence only; no hypothesis discharged.
- Frontier: prefix residual {pfx['residual_after_68']}. Next: prefix-69 + step-47; sgr778 large-gap extremal-quantity probe.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - staircase extended (A_46>={stp['global_min_A46_desc']}), residual 13->{pfx['residual_after_68']}, sgr777 localized S/Rg extremality to the small-gap regime (failures are a large-gap subset, not an equivalence); computational only, P1/P2 open. Primary effort stays on the P2 open core (sgr line), per the redirect rule.
- QUEUED: Lean steps 4-46 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
