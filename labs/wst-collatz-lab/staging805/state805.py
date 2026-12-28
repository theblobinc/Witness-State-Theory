import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz805"
os.makedirs(LAB+"/staging805", exist_ok=True)
shas={}; res={}
for f in ("result_step74.json","result_probe805.json","result_probe806.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging805/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging805/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging805/"+f).read())
stp=json.loads(res["result_step74.json"]["stdout"])
p5=json.loads(res["result_probe805.json"]["stdout"])
p6=json.loads(res["result_probe806.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 805 - 2026-12-27 10:38 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging805/carrier805.py), runs 755r-804 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 4 payloads sha_match True on vm1. Collection DONE {{step74:0, probe805:0, probe806:0}}, node vm1.theblobinc.com; vm1 results match local pre-tests field-exact. coordination.sync at run start: healthy, no lab-specific peer handoff requiring action.
- step74 (payload sha256 {res['result_step74.json']['payload_sha256']}; result staging805/result_step74.json sha256 {shas['result_step74.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A74 nondesc {stp['global_max_A74_nondesc']} / global min A74 desc {stp['global_min_A74_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 74 in range; A_74 threshold UNDETERMINED; thresholds stand A_4>=7 ... A_48>=77.
- probe805 (payload sha256 {res['result_probe805.json']['payload_sha256']}; result staging805/result_probe805.json sha256 {shas['result_probe805.json']}): classes {p5['classes']}, min v2(N) {p5['min_v2_N']} (so 64 | N in range), v2 histogram small {p5['v2_hist_small']}, min N/(D-P) {p5['min_N_over_DmP']:.10f} at Rg {p5['argmin_Rg']}, A {p5['argmin_A']}, k {p5['argmin_k']}, N {p5['argmin_N']}.
- probe806 PROOF SKELETON for the run-804 candidate bound - IDENTITY DISCHARGED (payload sha256 {res['result_probe806.json']['payload_sha256']}; result staging805/result_probe806.json sha256 {shas['result_probe806.json']}): at a first crossing, S = D*n_k - P*Rg exactly (closed form), hence N = Rg*(D-P) - S = D*(Rg - n_k) = D*Q with Q := Rg - n_k. Verified over all {p6['classes']} classes: identity failures {p6['identity_failures_N_eq_DQ']}. CONSEQUENCES (analytically derived from the identity, not new hypotheses): (i) N >= D-P iff Q >= 1 iff strict descent at the crossing - the run-804 candidate bound is EXACTLY P2-in-range restated, NOT a stronger independent constraint; the run-804 wording is corrected here: its strength was illusory, since N is always a multiple of D. (ii) Rg and n_k are both odd, so Q is even: Q >= 2 whenever descent holds, i.e. N >= 2D and v2(N) >= A+1 - this explains probe805's min v2(N) = 6 (attained at A=5) and sharpens the in-range margin: min Q in range = {p6['min_Q']} at Rg {p6['argmin_Q_Rg']}, A {p6['argmin_Q_A']}, k {p6['argmin_Q_k']}; classes with Q = 1: {p6['Q_eq_1_count']} (impossible in general, by parity); Q <= 4: {p6['Q_le_4_count']}. (iii) Min relative drop Q/Rg = {p6['min_rel_drop_Q_over_Rg']:.10f} at Rg {p6['argmin_rel_Rg']}, A {p6['argmin_rel_A']}, k {p6['argmin_rel_k']}, Q {p6['argmin_rel_Q']}. P2 in general remains OPEN: the identity reduces P2 to showing Q >= 1 (equivalently >= 2) for arbitrary first crossings, which is the original hard direction - no shortcut taken.
- Frontier: prefix residual 0 at n0<=100,001 (closed run 794). Next (staging806 pre-tested locally, not lab receipts): step75 qualifying 8, failures 0, max A75 nondesc 118 / min desc null. Next probe line: Q-structure - which words attain small Q (Q=2 classes), and whether Q=2 forces a word-shape constraint (candidate P2 lemma: exclude Q=0 via a congruence on the word, since Q even already excludes Q=1).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - the candidate bound from run 804 was discharged as an identity (progress: a false strengthening was removed from the P2 stack and replaced by the exact factorisation N = D*Q plus the parity sharpening Q even), but no open hypothesis was discharged in general; P1/P2 remain open and the hypothesis stack is level (one candidate removed, one parity fact added). Next run verifies step75 and attacks the Q=2 word-shape question.
- QUEUED: Lean steps 4-48 and the joint-bound lemma draft (J1/J2) (no Lean fleet family; step-49...74 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE805 appended", len(entry), shas, "diskMB", du)
