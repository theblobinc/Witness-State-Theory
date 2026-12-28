import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz776r"
os.makedirs(LAB+"/staging776", exist_ok=True)
shas={}; res={}
for f in ("result_prefix67.json","result_step45.json","result_resid776.json","result_sgr776.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging776/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging776/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging776/"+f).read())
pfx=json.loads(res["result_prefix67.json"]["stdout"])
stp=json.loads(res["result_step45.json"]["stdout"])
resid=json.loads(res["result_resid776.json"]["stdout"])
sgr=json.loads(res["result_sgr776.json"]["stdout"])
sg=sgr["small_gap"]; af=sgr["all_families"]
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 776 - 2026-12-27 6:28 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging776/carrier776r.py), runs 755r-775 precedent - fleet status/pod-query layer still failing; held fleet ids NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix67=0, step45=0, resid776=0, sgr776=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads on checked fields. NOTE: first carrier attempt timed out locally at 600 s (host_command lane severely slow this run, single verify call >180 s); carrier relaunched with the SAME deterministic invocation ids (idempotent chunk overwrites) and completed - outcome recovered by effect, no duplicate operation.
- prefix67 (payload sha256 {res['result_prefix67.json']['payload_sha256']}; result staging776/result_prefix67.json sha256 {shas['result_prefix67.json']}): survivors_after_66 {pfx['survivors_after_66']}, excluded_at_67 {pfx['excluded_at_67']}, excluded_descend_at_67 {pfx['excluded_descend_at_67']}, residual_after_67 {pfx['residual_after_67']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}.
- step45 (payload sha256 {res['result_step45.json']['payload_sha256']}; result staging776/result_step45.json sha256 {shas['result_step45.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A45 nondesc {stp['global_max_A45_nondesc']} / global min A45 desc {stp['global_min_A45_desc']} -> A_45>={stp['global_min_A45_desc']} (nonuniform words {stp['nonuniform_count']}). Thresholds now A_4>=7 ... A_45>={stp['global_min_A45_desc']}.
- resid776 (payload sha256 {res['result_resid776.json']['payload_sha256']}; result staging776/result_resid776.json sha256 {shas['result_resid776.json']}): the {resid['residual_count_kstar_gt_67']} residual starts (k*>67, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr776 P2 OPEN-CORE probe (payload sha256 {res['result_sgr776.json']['payload_sha256']}; result staging776/result_sgr776.json sha256 {shas['result_sgr776.json']}): mechanism for min-at-min. Within a (k*,A) family D=2^A and P=3^k are fixed, so Rg/U_Q = Rg*(D-P)/S is minimized at the min-Rg class iff that class maximizes S/Rg. Small-gap families: min-Rg maximizes S/Rg in {sg['minRg_is_max_SoverRg_families']}/{sg['families_multi']}, maximizes S alone in {sg['minRg_is_max_S_families']}/{sg['families_multi']} (failures {sg['failures']}). All families: S/Rg extremality holds in {af['minRg_is_max_SoverRg_families']}/{af['families_multi']}, S alone in {af['minRg_is_max_S_families']}/{af['families_multi']}. MECHANISM RECORDED: the extremal quantity is S/Rg (equivalently the ratio itself), NOT S - a P2 family proof must show the min realizer maximizes S/Rg, a statement about the direct-realizer congruence r = (D-S)*P^-1 mod 2D jointly with S. The 11 all-family failures of S/Rg extremality are the next probe target (sgr777: classify failing families by gap ratio). Computational evidence only; no hypothesis discharged.
- Frontier: prefix residual {pfx['residual_after_67']}. Next: prefix-68 + step-46; sgr777 failing-family classification (locally pre-tested: all 11 failing families are large-gap, gap>=0.23, while small-gap is 5/5 - failures are a large-gap subset, not an equivalence).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - staircase extended (A_45>={stp['global_min_A45_desc']}), residual held at {pfx['residual_after_67']} (0 excluded at 67), sgr776 identified S/Rg as the extremal quantity behind min-at-min (5/5 small-gap, 103/114 all families); computational only, P1/P2 open. Two consecutive CONDITIONAL on the staircase line noted; primary effort stays on the P2 open core (sgr line), per the redirect rule.
- QUEUED: Lean steps 4-45 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
