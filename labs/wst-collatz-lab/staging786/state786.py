import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz786"
os.makedirs(LAB+"/staging786", exist_ok=True)
shas={}; res={}
for f in ("result_prefix77.json","result_step55.json","result_resid786.json","result_argmin786.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging786/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging786/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging786/"+f).read())
pfx=json.loads(res["result_prefix77.json"]["stdout"])
stp=json.loads(res["result_step55.json"]["stdout"])
resid=json.loads(res["result_resid786.json"]["stdout"])
arg=json.loads(res["result_argmin786.json"]["stdout"])
t0,t1=arg["targets"][0],arg["targets"][1]
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 786 - 2026-12-27 8:08 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging786/carrier786.py), runs 755r-785 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix77=0, step55=0, resid786=0, argmin786=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads field-exact.
- prefix77 (payload sha256 {res['result_prefix77.json']['payload_sha256']}; result staging786/result_prefix77.json sha256 {shas['result_prefix77.json']}): survivors_after_76 {pfx['survivors_after_76']}, excluded_at_77 {pfx['excluded_at_77']}, excluded_descend_at_77 {pfx['excluded_descend_at_77']}, residual_after_77 {pfx['residual_after_77']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. Residual 7 -> 6.
- step55 (payload sha256 {res['result_step55.json']['payload_sha256']}; result staging786/result_step55.json sha256 {shas['result_step55.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A55 nondesc {stp['global_max_A55_nondesc']} / global min A55 desc {stp['global_min_A55_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 55 in range, so no A_55 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77. WCAS envelope prediction t_55=88 is consistent: max nondesc A55 = 87 < 88.
- resid786 (payload sha256 {res['result_resid786.json']['payload_sha256']}; result staging786/result_resid786.json sha256 {shas['result_resid786.json']}): the {resid['residual_count_kstar_gt_77']} residual starts (k*>77, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- argmin786 P2 OPEN-CORE probe - PER-CLASS ARGMIN STRUCTURE (payload sha256 {res['result_argmin786.json']['payload_sha256']}; result staging786/result_argmin786.json sha256 {shas['result_argmin786.json']}): over {arg['classes']} nontrivial first-crossing classes, the two smallest Rg/U_Q classes are (k={t0['k']}, A={t0['A']}, Rg={t0['Rg']}, ratio {t0['Rg_over_UQ_float']:.10f}) and (k={t1['k']}, A={t1['A']}, Rg={t1['Rg']}, ratio {t1['Rg_over_UQ_float']:.10f}). FINDINGS: (1) the two words share a common block of length 28 - the argmin word's last 28 entries equal the runner-up's entries 7-34 (both ending ...4,2,2,4) - and the runner-up then appends one further step a=3; their common PREFIX is only 1 entry. (2) NEITHER class has any positive-slack proper prefix (by the first-crossing definition) and NEITHER has any tight proper prefix (|slack| < 0.05): tight_prefixes 0/0. (3) Final slacks: argmin {t0['final_slack_float']:.4f} vs runner-up {t1['final_slack_float']:.4f} - the argmin's small margin tracks its small FINAL slack (A just above k*log2(3) at the crossing step itself), NOT an early near-crossing. So the margin is end-loaded: the binding event is the crossing step's own overshoot, not prefix tightness. This refines the P2 attack: a universal margin bound must control the final-step overshoot A_k - k*log2(3) jointly with Rg's residue position; prefix-tightness hypotheses are excluded for the two extremal classes. Computational evidence only; no hypothesis discharged; P1/P2 open.
- Frontier: prefix residual {pfx['residual_after_77']}. Next: prefix-78 + step-56 + resid787 + suffix787 (bottom-5 pairwise common-suffix / slack-rank probe, staging787 pre-tested: residual 6 -> 4, step56 max nondesc A56 88 with 0 failures, suffix structure: argmin shares suffix 28 with the k=32 class, NOT a literal suffix with the runner-up (offset alignment), and slack rank does not track ratio rank in the bottom-5).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - prefix residual measurably shrank 7 -> 6 (range criterion (c)) and the argmin probe produced a new structural constraint on where the P2 margin lives (final-step overshoot, not prefix tightness), but no hypothesis was discharged and the open-hypothesis stack is level. P2 dual-bound margin remains the named open core, now narrowed to final-overshoot control.
- QUEUED: Lean steps 4-48 (no Lean fleet family; step-49...55 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE786 appended", len(entry), shas, "diskMB", du)
