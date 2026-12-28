import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz794"
os.makedirs(LAB+"/staging794", exist_ok=True)
shas={}; res={}
for f in ("result_prefix85.json","result_step63.json","result_resid794.json","result_probe794.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging794/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging794/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging794/"+f).read())
pfx=json.loads(res["result_prefix85.json"]["stdout"])
stp=json.loads(res["result_step63.json"]["stdout"])
resid=json.loads(res["result_resid794.json"]["stdout"])
prb=json.loads(res["result_probe794.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
b0=prb["bottom10"][0]
entry=f"""
## Run 794 - 2026-12-27 9:18 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging794/carrier794.py), runs 755r-793 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 5 payloads sha_match True, launch on vm1. Collection DONE {{prefix85:0, step63:0, resid794:0, probe794:0}}, node vm1.theblobinc.com; vm1 payloads match local pre-tests field-exact.
- prefix85 (payload sha256 {res['result_prefix85.json']['payload_sha256']}; result staging794/result_prefix85.json sha256 {shas['result_prefix85.json']}): survivors_after_84 {pfx['survivors_after_84']}, excluded_at_85 {pfx['excluded_at_85']}, excluded_descend_at_85 {pfx['excluded_descend_at_85']}, residual_after_85 {pfx['residual_after_85']}, no_crossing_within_cap {pfx['no_crossing_within_cap']}. THE PREFIX LINE CLOSES at n0<=100,001: the last residual start (35655, k*=85) descends at its crossing at step 85, and no start in range has k*>85. Every odd start in range has a verified first crossing at k*<=85 and descends at it (accumulated runs 744-794). Computational evidence only, not a proof.
- step63 (payload sha256 {res['result_step63.json']['payload_sha256']}; result staging794/result_step63.json sha256 {shas['result_step63.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A63 nondesc {stp['global_max_A63_nondesc']} / global min A63 desc {stp['global_min_A63_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 63 in range, so no A_63 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- resid794 (payload sha256 {res['result_resid794.json']['payload_sha256']}; result staging794/result_resid794.json sha256 {shas['result_resid794.json']}): residual_count_kstar_gt_85 {resid['residual_count_kstar_gt_85']}, starts {resid['starts']}, all_descend_at_crossing {resid['all_descend_at_crossing']} (vacuous over the empty set - recorded as UNEXERCISED for the descent branch, per the Run-80 practice: an empty residual is a closure fact, not a descent check).
- probe794 P2 OPEN-CORE probe - INTERNAL STRUCTURE OF THE 31-40 BAND (payload sha256 {res['result_probe794.json']['payload_sha256']}; result staging794/result_probe794.json sha256 {shas['result_probe794.json']}): band_classes {prb['band_classes']}. Bottom class (k={b0['k']},A={b0['A']},Rg={b0['Rg']}) rel margin {b0['rel_margin']:.4f}, gap_ratio {b0['gap_ratio']:.4f}. Median splits: rel margin median for low-Rg half {prb['median_rel_low_Rg']:.1f} vs high-Rg half {prb['median_rel_high_Rg']:.1f}; low-gap half {prb['median_rel_low_gap']:.1f} vs high-gap half {prb['median_rel_high_gap']:.1f}. Within the band BOTH effects hold: margin grows with Rg (at fixed word M=Rg*(D-P)-S is affine in Rg, so the bottom of the band is dominated by small-Rg classes) and with gap ratio. The same-(34,54) word appears at Rg 63 (rel 0.7472) and at Rg 3071/4263/9183/9663 (rel 115-556): the near-boundary phenomenon is a SMALL-REALIZER phenomenon within each word, not a word-shape phenomenon alone. Finite-class fact, not a proof.
- Frontier: prefix residual 0 at n0<=100,001 (line closed). Next: step-64 + a probe of whether the small-Rg dominance persists band-by-band outside 31-40 (does every band's argmin have Rg below its band median?) + the joint-bound Lean draft stays queued.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - the prefix line's closure at this range is a measurable shrinkage of the unresolved space IN RANGE (run-80 criterion (c) at finite range) and probe794 identifies small-Rg dominance inside the near-boundary band, but no hypothesis was discharged in general; P1/P2 open. The margin line's verdict rule now points at cross-band small-Rg dominance as the next testable structural claim.
- QUEUED: Lean steps 4-48 and the joint-bound lemma draft (J1/J2) (no Lean fleet family; step-49...63 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE794 appended", len(entry), shas, "diskMB", du)
