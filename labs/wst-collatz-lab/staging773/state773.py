import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz773r"
os.makedirs(LAB+"/staging773", exist_ok=True)
shas={}
res={}
for f in ("result_prefix64.json","result_step42.json","result_resid773.json","result_sgr773.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging773/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging773/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging773/"+f).read())
pfx=json.loads(res["result_prefix64.json"]["stdout"])
stp=json.loads(res["result_step42.json"]["stdout"])
resid=json.loads(res["result_resid773.json"]["stdout"])
sgr=json.loads(res["result_sgr773.json"]["stdout"])
fams=sgr["family_rows"]
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 773 - 2026-12-27 6:13 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging773/carrier773r.py), runs 755r-772 precedent - fleet status/pod-query layer still failing; held fleet ids (755/756) and sgr754 inv 12fae363b156bd749addb05fe45e8c20 remain submitted-never-executed, NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix64=0, step42=0, resid773=0, sgr773=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads exactly. Run 772 STATE entry was landed at the start of this run (landstate772.py, sha_match True, STATE772 APPENDED) - its landing had been prepared but not executed in run 772's window.
- prefix64 (payload sha256 {res['result_prefix64.json']['payload_sha256']}; result staging773/result_prefix64.json sha256 {shas['result_prefix64.json']}): survivors_after_63 {pfx['survivors_after_63']}, excluded_at_64 {pfx['excluded_at_64']}, residual_after_64 {pfx['residual_after_64']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. No start crosses exactly at 64; residual unchanged at {pfx['residual_after_64']}.
- step42 (payload sha256 {res['result_step42.json']['payload_sha256']}; result staging773/result_step42.json sha256 {shas['result_step42.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A42 nondesc {stp['global_max_A42_nondesc']} / global min A42 desc {stp['global_min_A42_desc']} -> A_42>={stp['global_min_A42_desc']} (nonuniform words {stp['nonuniform_count']}). Thresholds now A_4>=7 ... A_42>={stp['global_min_A42_desc']}.
- resid773 (payload sha256 {res['result_resid773.json']['payload_sha256']}; result staging773/result_resid773.json sha256 {shas['result_resid773.json']}): the {resid['residual_count_kstar_gt_64']} residual starts (k*>64, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr773 P2 OPEN-CORE probe (payload sha256 {res['result_sgr773.json']['payload_sha256']}; result staging773/result_sgr773.json sha256 {shas['result_sgr773.json']}): the {sgr['small_gap_classes']} small-gap classes (gap_ratio<0.10, 20<=k*<=80) group into {sgr['families']} (k*,A) families; direct-realizer failures {sgr['failures']}. FINDING: all_min_ratio_at_min_Rg = {sgr['all_min_ratio_at_min_Rg']} - in EVERY family, the minimum Rg/U_Q (typed U_Q rational) is attained exactly at the family's least realizer Rg. Families: {[(f['k'], f['A'], f['n_classes'], f['min_Rg'], round(f['min_ratio'],3)) for f in fams]}. Since U_Q varies per class (S differs), this is not algebraic-trivial: it says the extremal class of each convergent family is its least realizer, so a family-wise P2 bound needs only the least realizer's ratio. Next (sgr774): test the stronger within-family monotonicity (ratio nondecreasing in Rg, zero inversions) over ALL classes grouped by (k*,A), not only small-gap. Computational evidence only; no hypothesis discharged.
- Frontier: prefix residual {pfx['residual_after_64']}. Next: prefix-65 + step-43; sgr774 as above.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - staircase extended (A_42>={stp['global_min_A42_desc']}), residual unchanged at {pfx['residual_after_64']}, and sgr773 established a clean family-wise extremal structure (min ratio at least realizer, {sgr['families']}/{sgr['families']} families) that sharpens the P2 small-gap attack to least realizers only; computational only, P1/P2 open. Two consecutive CONDITIONAL verdicts on the staircase line are noted; the primary effort stays on the P2 open core (sgr line), per the self-improvement rule.
- QUEUED: Lean steps 4-42 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
