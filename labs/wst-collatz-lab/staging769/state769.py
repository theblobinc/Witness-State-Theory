import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz769r"
os.makedirs(LAB+"/staging769", exist_ok=True)
shas={}
res={}
for f in ("result_prefix60.json","result_step38.json","result_resid769.json","result_sgr769.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging769/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging769/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging769/"+f).read())
pfx=json.loads(res["result_prefix60.json"]["stdout"])
stp=json.loads(res["result_step38.json"]["stdout"])
resid=json.loads(res["result_resid769.json"]["stdout"])
sgr=json.loads(res["result_sgr769.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 769 - 2026-12-27 5:46 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging769/carrier769r.py), runs 755r-768 precedent - fleet status/pod-query layer still failing; held fleet ids (755/756) and sgr754 inv 12fae363b156bd749addb05fe45e8c20 remain submitted-never-executed, NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; runner pid 866760; result rc prefix60=0, step38=0, resid769=0, sgr769=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads exactly. coordination.sync healthy at run start, no lab-specific peer handoff.
- prefix60 (payload sha256 {res['result_prefix60.json']['payload_sha256']}; result staging769/result_prefix60.json sha256 {shas['result_prefix60.json']}): survivors_after_59 {pfx['survivors_after_59']}, excluded_at_60 {pfx['excluded_at_60']}, excluded_descend_at_60 {pfx['excluded_descend_at_60']}, residual_after_60 {pfx['residual_after_60']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}.
- step38 (payload sha256 {res['result_step38.json']['payload_sha256']}; result staging769/result_step38.json sha256 {shas['result_step38.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A38 nondesc {stp['global_max_A38_nondesc']} / global min A38 desc {stp['global_min_A38_desc']} -> A_38>={stp['global_min_A38_desc']}. Thresholds now A_4>=7 ... A_38>={stp['global_min_A38_desc']}.
- resid769 (payload sha256 {res['result_resid769.json']['payload_sha256']}; result staging769/result_resid769.json sha256 {shas['result_resid769.json']}): the {resid['residual_count_kstar_gt_60']} residual starts (k*>60, n0<=100,001) enumerated with k* and A at crossing; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr769 P2 OPEN-CORE probe (payload sha256 {res['result_sgr769.json']['payload_sha256']}; result staging769/result_sgr769.json sha256 {shas['result_sgr769.json']}): per the verdict rule after CONDITIONAL 767+768, this run weighted the P2 open core. All {sgr['distinct_residual_classes']} distinct residual first-crossing classes (k*>60) verified by the direct modular realizer (failures {sgr['failures']}): every residual class has Rg/U_Q >= {sgr['min_ratio']:.1f} (min at the k*=85 class, Rg=35655, U_Q~16.80) and min margin Rg-U_Q = {sgr['min_margin']:.1f}; all_descend {sgr['all_descend']}. FINDING: the residual tail is nowhere near the P2 extremal regime - the binding classes for Rg>U_Q are the early-crossing ones (extremal (63,34) ratio ~1.747, run 766), NOT the long-k* residual classes, whose margins grow with k*. The P2 difficulty concentrates at small-to-moderate k*; the prefix-residual staircase and the margin problem decouple. Computational evidence only; no hypothesis discharged.
- Frontier: prefix residual {pfx['residual_after_60']}. Next: prefix-61 + step-39; P2 headline stays extremal-class characterization at moderate k*.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - staircase extended (A_38>={stp['global_min_A38_desc']}), residual 18->17, and the sgr769 probe established a structural decoupling (residual classes all ratio >= 2122 vs extremal ~1.747) that redirects P2 effort to moderate k*, but no hypothesis was discharged; P1/P2 open.
- QUEUED: Lean steps 4-38 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
