import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz787"
os.makedirs(LAB+"/staging787", exist_ok=True)
shas={}; res={}
for f in ("result_prefix78.json","result_step56.json","result_resid787.json","result_suffix787.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging787/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging787/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging787/"+f).read())
pfx=json.loads(res["result_prefix78.json"]["stdout"])
stp=json.loads(res["result_step56.json"]["stdout"])
resid=json.loads(res["result_resid787.json"]["stdout"])
sfx=json.loads(res["result_suffix787.json"]["stdout"])
b=sfx["bottom5"]
pairs={(p["i"],p["j"]):p["common_suffix"] for p in sfx["pairwise_common_suffix"]}
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 787 - 2026-12-27 8:18 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging787/carrier787.py), runs 755r-786 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 5 payloads sha_match True, launch pid 1490995 on vm1. Collection DONE {{prefix78:0, step56:0, resid787:0, suffix787:0}}, node vm1.theblobinc.com; vm1 payloads match local pre-tests field-exact.
- prefix78 (payload sha256 {res['result_prefix78.json']['payload_sha256']}; result staging787/result_prefix78.json sha256 {shas['result_prefix78.json']}): survivors_after_77 {pfx['survivors_after_77']}, excluded_at_78 {pfx['excluded_at_78']}, excluded_descend_at_78 {pfx['excluded_descend_at_78']}, residual_after_78 {pfx['residual_after_78']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. Residual 6 -> 4.
- step56 (payload sha256 {res['result_step56.json']['payload_sha256']}; result staging787/result_step56.json sha256 {shas['result_step56.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A56 nondesc {stp['global_max_A56_nondesc']} / global min A56 desc {stp['global_min_A56_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 56 in range, so no A_56 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- resid787 (payload sha256 {res['result_resid787.json']['payload_sha256']}; result staging787/result_resid787.json sha256 {shas['result_resid787.json']}): the {resid['residual_count_kstar_gt_78']} residual starts (k*>78, n0<=100,001) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- suffix787 P2 OPEN-CORE probe - BOTTOM-5 SUFFIX/SLACK STRUCTURE (payload sha256 {res['result_suffix787.json']['payload_sha256']}; result staging787/result_suffix787.json sha256 {shas['result_suffix787.json']}): over {sfx['classes']} nontrivial first-crossing classes, bottom-5 by Rg/U_Q: (k={b[0]['k']},A={b[0]['A']},Rg={b[0]['Rg']},ratio {b[0]['ratio_float']:.4f}), (k={b[1]['k']},A={b[1]['A']},Rg={b[1]['Rg']},ratio {b[1]['ratio_float']:.4f}), (k={b[2]['k']},A={b[2]['A']},Rg={b[2]['Rg']},ratio {b[2]['ratio_float']:.4f}), (k={b[3]['k']},A={b[3]['A']},Rg={b[3]['Rg']},ratio {b[3]['ratio_float']:.4f}), (k={b[4]['k']},A={b[4]['A']},Rg={b[4]['Rg']},ratio {b[4]['ratio_float']:.4f}). FINDINGS: (1) Literal common suffixes in the bottom-5 are almost all 0 or 1; the ONLY long literal suffix is argmin (index 0) vs the k=32 class (index 3): length {pairs[(0,3)]}. In particular argmin vs runner-up literal common suffix = {pairs[(0,1)]} - run 786's shared length-28 block is an OFFSET alignment (runner-up entries 7-34), NOT a literal suffix; suffix-sharing does NOT generalize as a bottom-5 mechanism. (2) Slack rank does NOT track ratio rank: slack_rank_order {sfx['slack_rank_order']} vs ratio rank [0,1,2,3,4] - the smallest-final-slack bottom-5 class is index 4 (k={b[4]['k']}, slack {b[4]['final_slack_float']:.4f}) yet it ranks 5th by ratio, while the argmin's slack {b[0]['final_slack_float']:.4f} is only 2nd smallest. So final slack alone does not order the margin either; run 786's end-loaded reading is refined: the margin is jointly determined by final slack AND Rg's residue position, neither alone. Next probe (staging788, overshoot788): bottom-20 joint slack x Rg/D scatter. Computational evidence only; no hypothesis discharged; P1/P2 open.
- Frontier: prefix residual {pfx['residual_after_78']}. Next: prefix-79 + step-57 + resid788 + overshoot788 (staging788 pre-tested locally, NOT lab receipts: residual 4 -> 3; step57 qualifying 20, max A57 nondesc 90 / min desc null, failures 0; resid788 3 starts all descend; overshoot788 bottom-20 max final slack 1.83 and smallest-slack class (k=41, slack 0.0165) ranks only 20th by ratio - joint-control hypothesis to be verified on vm1).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - prefix residual measurably shrank 6 -> 4 (range criterion (c)) and the suffix/slack probe REFUTED two single-variable margin mechanisms (literal suffix-sharing; final slack alone), narrowing P2 to joint slack x residue control; no hypothesis discharged and the open-hypothesis stack is level. P2 dual-bound margin remains the named open core.
- QUEUED: Lean steps 4-48 (no Lean fleet family; step-49...56 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE787 appended", len(entry), shas, "diskMB", du)
