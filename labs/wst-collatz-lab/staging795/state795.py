import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz795"
os.makedirs(LAB+"/staging795", exist_ok=True)
shas={}; res={}
for f in ("result_step64.json","result_probe795.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging795/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging795/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging795/"+f).read())
stp=json.loads(res["result_step64.json"]["stdout"])
prb=json.loads(res["result_probe795.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
bands="; ".join(f"[{b['band'][0]},{b['band'][1]}] classes {b['classes']}, argmin (k={b['argmin']['k']},A={b['argmin']['A']},Rg={b['argmin']['Rg']},rel {b['argmin']['rel']:.4f}), median_Rg {b['median_Rg']}, argmin_below_median {b['argmin_Rg_below_median']}, frac_rel<10 {b['frac_rel_below_10']:.4f}" for b in prb["bands"])
entry=f"""
## Run 795 - 2026-12-27 9:23 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging795/carrier795.py), runs 755r-794 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 3 payloads sha_match True, launch on vm1. Collection DONE {{step64:0, probe795:0}}, node vm1.theblobinc.com; vm1 payloads match local pre-tests field-exact.
- step64 (payload sha256 {res['result_step64.json']['payload_sha256']}; result staging795/result_step64.json sha256 {shas['result_step64.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A64 nondesc {stp['global_max_A64_nondesc']} / global min A64 desc {stp['global_min_A64_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 64 in range, so no A_64 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- probe795 P2 OPEN-CORE probe - CROSS-BAND SMALL-Rg DOMINANCE (payload sha256 {res['result_probe795.json']['payload_sha256']}; result staging795/result_probe795.json sha256 {shas['result_probe795.json']}): {bands}. The band argmin's Rg is below its band median Rg in ALL SIX bands - cross-band small-Rg dominance CONFIRMED as a finite-class fact at n0<=100,001: the near-boundary (smallest relative joint margin M/S) class in every k* band is a small-realizer class. This is the affine structure M=Rg*(D-P)-S at work band-by-band, not a word-shape effect (run 794). frac rel<10 is nonzero only in bands [1,10] and [31,40] - near-boundary density is concentrated, not uniform. Finite-class fact, not a proof; P2 (descent at first crossing in general) remains OPEN.
- Frontier: prefix residual 0 at n0<=100,001 (line closed run 794). Next: step-65 + a probe of the WITHIN-word small-Rg structure - for the argmin words, how does rel margin grow with the lift parameter q (Rg = r0 + 2^A*q family)? That growth rate is the candidate mechanism for a general P2 argument: if rel margin is bounded below by a function of q alone, the q=0 class is the only near-boundary case per word. Joint-bound Lean draft stays queued.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - cross-band small-Rg dominance is a new structural constraint verified across all bands in range (run-80 criterion (d)-adjacent: it constrains where near-boundary classes can live for arbitrary words in range), but it is still the affine identity's consequence, no hypothesis discharged in general; P1/P2 open. Two CONDITIONAL verdicts now accumulate on the margin line (794, 795) - per the verdict rule the next run redirects to the open core mechanism itself: the q-growth of the joint margin within a word (the P2 core), not another band statistic.
- QUEUED: Lean steps 4-48 and the joint-bound lemma draft (J1/J2) (no Lean fleet family; step-49...64 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE795 appended", len(entry), shas, "diskMB", du)
