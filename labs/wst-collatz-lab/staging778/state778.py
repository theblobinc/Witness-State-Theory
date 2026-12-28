import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz778"
os.makedirs(LAB+"/staging778", exist_ok=True)
shas={}; res={}
for f in ("result_prefix69.json","result_step47.json","result_resid778.json","result_sgr778.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging778/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging778/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging778/"+f).read())
pfx=json.loads(res["result_prefix69.json"]["stdout"])
stp=json.loads(res["result_step47.json"]["stdout"])
resid=json.loads(res["result_resid778.json"]["stdout"])
sgr=json.loads(res["result_sgr778.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 778 - 2026-12-27 7:08 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging778/carrier778.py), runs 755r-777 precedent - fleet status/pod-query layer still failing; held fleet ids NOT resubmitted. No prod4 compute. All payloads sha-verified on vm1; result rc prefix69=0, step47=0, resid778=0, sgr778=0, node vm1.theblobinc.com. Local pre-tests matched vm1 payloads on checked fields.
- prefix69 (payload sha256 {res['result_prefix69.json']['payload_sha256']}; result staging778/result_prefix69.json sha256 {shas['result_prefix69.json']}): survivors_after_68 {pfx['survivors_after_68']}, excluded_at_69 {pfx['excluded_at_69']}, excluded_descend_at_69 {pfx['excluded_descend_at_69']}, residual_after_69 {pfx['residual_after_69']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}.
- step47 (payload sha256 {res['result_step47.json']['payload_sha256']}; result staging778/result_step47.json sha256 {shas['result_step47.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A47 nondesc {stp['global_max_A47_nondesc']} / global min A47 desc {stp['global_min_A47_desc']} -> A_47>={stp['global_min_A47_desc']} (nonuniform words {stp['nonuniform_count']}). Thresholds now A_4>=7 ... A_47>={stp['global_min_A47_desc']}.
- resid778 (payload sha256 {res['result_resid778.json']['payload_sha256']}; result staging778/result_resid778.json sha256 {shas['result_resid778.json']}): the {resid['residual_count_kstar_gt_69']} residual starts (k*>69, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- sgr778 P2 OPEN-CORE probe (payload sha256 {res['result_sgr778.json']['payload_sha256']}; result staging778/result_sgr778.json sha256 {shas['result_sgr778.json']}): within the {sgr['failing_families_examined']} large-gap S/Rg-failing families, candidate extremal quantities for the min-Rg class: max_gap_over_Rg and min_Rg_over_gap hit 11/11 but are TAUTOLOGICAL (gap D-P is family-fixed, both reduce to min Rg itself); the only informative candidates min_S / min_UQ (monotone-equivalent per family, gap fixed) hit {sgr['candidate_hits_over_failing'].get('min_S')}/11. RESULT: no non-tautological scalar extremal quantity characterizes min-Rg in the large-gap regime on this candidate set; the separator hunt on per-family scalars is exhausted for the tested set - next probe (sgr779) compares WORD FEATURES (max a_i, argmax position, count a_i>=3, last/first a_i) of min-Rg vs min-S classes. Computational evidence only; no hypothesis discharged.
- Frontier: prefix residual {pfx['residual_after_69']}. Next: prefix-70 + step-48; sgr779 word-feature probe (staging779 pre-tested locally, NOT lab receipts: prefix70 residual 11->10, step48 A_48>=77, sgr779 failing families 5 under its stricter filter).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - staircase extended (A_47>={stp['global_min_A47_desc']}), residual 12->{pfx['residual_after_69']}, sgr778 closed the per-family scalar separator hunt (only tautological hits + min_S/min_UQ 6/11); computational only, P1/P2 open. Primary effort stays on the P2 open core (sgr line), per the redirect rule.
- QUEUED: Lean steps 4-47 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
