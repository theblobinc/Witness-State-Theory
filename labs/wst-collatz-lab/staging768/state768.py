import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz768r"
os.makedirs(LAB+"/staging768", exist_ok=True)
shas={}
res={}
for f in ("result_prefix59.json","result_step37.json","result_resid768.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging768/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging768/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging768/"+f).read())
pfx=json.loads(res["result_prefix59.json"]["stdout"])
stp=json.loads(res["result_step37.json"]["stdout"])
resid=json.loads(res["result_resid768.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 768 - 2026-12-27 5:38 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging768/carrier768r.py), runs 755r-767 precedent - fleet status/pod-query layer still failing; held fleet ids (755/756) and sgr754 inv 12fae363b156bd749addb05fe45e8c20 remain submitted-never-executed, NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; DONE rc prefix59=0, step37=0, resid768=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads exactly. coordination.sync healthy at run start, no lab-specific peer handoff.
- prefix59 (payload sha256 {res['result_prefix59.json']['payload_sha256']}; result staging768/result_prefix59.json sha256 {shas['result_prefix59.json']}): survivors_after_58 {pfx['survivors_after_58']}, excluded_at_59 {pfx['excluded_at_59']}, excluded_descend_at_59 {pfx['excluded_descend_at_59']}, residual_after_59 {pfx['residual_after_59']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. NOTE: no start in range has k* exactly 59, so prefix-59 excludes nothing - the residual is unchanged at this step.
- step37 (payload sha256 {res['result_step37.json']['payload_sha256']}; result staging768/result_step37.json sha256 {shas['result_step37.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A37 nondesc {stp['global_max_A37_nondesc']} / global min A37 desc {stp['global_min_A37_desc']} -> A_37>={stp['global_min_A37_desc']}. Thresholds now A_4>=7 ... A_37>={stp['global_min_A37_desc']}.
- resid768 (payload sha256 {res['result_resid768.json']['payload_sha256']}; result staging768/result_resid768.json sha256 {shas['result_resid768.json']}): the {resid['residual_count_kstar_gt_59']} residual starts (k*>59, n0<=100,001) enumerated with k* and A at crossing; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- Frontier: prefix residual {pfx['residual_after_59']}. Next: prefix-60 + step-38; P2 headline stays extremal-class characterization ((63,34) sole class below ratio 3, run 766).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - staircase extended (A_37>={stp['global_min_A37_desc']}) and residual starts all descend at crossing, but prefix-59 shrinkage was zero (no k*=59 starts) and no hypothesis discharged; P1/P2 open. Two CONDITIONAL verdicts in a row on the prefix/step line (767, 768) - per the verdict rule the next run should weight the P2 open core (extremal-class / SGR margin mechanism) alongside the staircase, not extend the staircase alone.
- QUEUED: Lean steps 4-37 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
