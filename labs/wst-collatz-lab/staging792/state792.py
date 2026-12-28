import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz792"
os.makedirs(LAB+"/staging792", exist_ok=True)
shas={}; res={}
for f in ("result_prefix83.json","result_step61.json","result_resid792.json","result_tail792.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging792/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging792/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging792/"+f).read())
pfx=json.loads(res["result_prefix83.json"]["stdout"])
stp=json.loads(res["result_step61.json"]["stdout"])
resid=json.loads(res["result_resid792.json"]["stdout"])
tail=json.loads(res["result_tail792.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
b=tail["bottom10"]
entry=f"""
## Run 792 - 2026-12-27 9:03 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging792/carrier792.py), runs 755r-791 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 5 payloads sha_match True, launch on vm1. Collection DONE {{prefix83:0, step61:0, resid792:0, tail792:0}}, node vm1.theblobinc.com; vm1 payloads match local pre-tests field-exact.
- prefix83 (payload sha256 {res['result_prefix83.json']['payload_sha256']}; result staging792/result_prefix83.json sha256 {shas['result_prefix83.json']}): survivors_after_82 {pfx['survivors_after_82']}, excluded_at_83 {pfx['excluded_at_83']}, excluded_descend_at_83 {pfx['excluded_descend_at_83']}, residual_after_83 {pfx['residual_after_83']}, residual k* max empirical {pfx['residual_kstar_max_empirical']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. No start is excluded exactly at step 83; residual stays 1 (35655, k*=85) - steps 84, 85 remain for this start.
- step61 (payload sha256 {res['result_step61.json']['payload_sha256']}; result staging792/result_step61.json sha256 {shas['result_step61.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A61 nondesc {stp['global_max_A61_nondesc']} / global min A61 desc {stp['global_min_A61_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 61 in range, so no A_61 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- resid792 (payload sha256 {res['result_resid792.json']['payload_sha256']}; result staging792/result_resid792.json sha256 {shas['result_resid792.json']}): the {resid['residual_count_kstar_gt_83']} residual start (k*>83, n0<=100,001: 35655 k*=85, A=135) enumerated; all_descend_at_crossing {resid['all_descend_at_crossing']}, kstar_max {resid['kstar_max']}. Computational evidence only.
- tail792 P2 OPEN-CORE probe - JOINT-MARGIN TAIL (payload sha256 {res['result_tail792.json']['payload_sha256']}; result staging792/result_tail792.json sha256 {shas['result_tail792.json']}): over all {tail['classes']} nontrivial first-crossing classes, bottom-10 by exact relative joint margin M/S: argmin (k={b[0]['k']}, A={b[0]['A']}, Rg={b[0]['Rg']}) rel {b[0]['rel_margin']:.7f}; second (k={b[1]['k']}, A={b[1]['A']}, Rg={b[1]['Rg']}) rel {b[1]['rel_margin']:.7f} - the argmin is isolated by a factor ~2.8 below the rest of the tail, and the tail mixes tiny Rg/D (residue-extremal, k=34/37/32/35) with large Rg/D (k=4/5/3/2 small-word classes): no single tail signature; J1 (residue position) and J2 (overshoot) remain jointly necessary. Finite-class fact, not a proof.
- Frontier: prefix residual {pfx['residual_after_83']} (35655, k*=85). Next: prefix-84 + step-62 + resid793 + staging793 probe (pre-tested locally next run).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - tail792 sharpened the joint-margin tail structure (argmin isolation quantified) but discharged no hypothesis in general; open stack level. P1/P2 open.
- QUEUED: Lean steps 4-48 and the joint-bound lemma draft (J1/J2) (no Lean fleet family; step-49...61 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE792 appended", len(entry), shas, "diskMB", du)
