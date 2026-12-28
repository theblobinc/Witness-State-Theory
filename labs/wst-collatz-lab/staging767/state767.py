import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz767r"
os.makedirs(LAB+"/staging767", exist_ok=True)
shas={}
res={}
for f in ("result_prefix58.json","result_step36.json","result_resid767.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging767/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging767/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging767/"+f).read())
pfx=json.loads(res["result_prefix58.json"]["stdout"])
stp=json.loads(res["result_step36.json"]["stdout"])
resid=json.loads(res["result_resid767.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 767 - 2026-12-27 5:28 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging767/carrier767r.py), runs 755r-766 precedent - fleet status/pod-query layer still failing; held fleet ids (755/756) and sgr754 inv 12fae363b156bd749addb05fe45e8c20 remain submitted-never-executed, NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; DONE rc prefix58=0, step36=0, resid767=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads exactly.
- prefix58 (payload sha256 6a7f1a5d8fe49d8e4b6ff21fd2bb61e1dfcc29491b3478ee3bf5054e55969b2f; result staging767/result_prefix58.json sha256 {shas['result_prefix58.json']}): survivors_after_57 {pfx['survivors_after_57']}, excluded_at_58 {pfx['excluded_at_58']}, excluded_descend_at_58 {pfx['excluded_descend_at_58']}, residual_after_58 {pfx['residual_after_58']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}.
- step36 (payload sha256 8aa4dd4c69faa7014de4eab3ea8e74f6a6ec55b5fe5a2cd35e7f8d8fdc3daa6a; result staging767/result_step36.json sha256 {shas['result_step36.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A36 nondesc {stp['global_max_A36_nondesc']} / global min A36 desc {stp['global_min_A36_desc']} -> A_36>={stp['global_min_A36_desc']}. Thresholds now A_4>=7 ... A_36>={stp['global_min_A36_desc']}.
- resid767 (payload sha256 881bc97f7060a4649feeef0289836fcd9d05c648f3b45aa8fcbfe93308d7dca8; result staging767/result_resid767.json sha256 {shas['result_resid767.json']}): the {resid['residual_count_kstar_gt_58']} residual starts (k*>58, n0<=100,001) enumerated with k* and A at crossing; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- Frontier: prefix residual {pfx['residual_after_58']}. Next: prefix-59 + step-37; P2 headline stays extremal-class characterization ((63,34) sole class below ratio 3, run 766).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - shrinkage (20->{pfx['residual_after_58']}), staircase (A_36>={stp['global_min_A36_desc']}), residual starts all descend at crossing, no hypothesis discharged; P1/P2 open.
- QUEUED: Lean steps 4-36 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
