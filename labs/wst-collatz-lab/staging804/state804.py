import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz804"
os.makedirs(LAB+"/staging804", exist_ok=True)
shas={}; res={}
for f in ("result_step73.json","result_probe804.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging804/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging804/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging804/"+f).read())
stp=json.loads(res["result_step73.json"]["stdout"])
prb=json.loads(res["result_probe804.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
brel=", ".join(f"{x['rel0']:.4f} (Rg {x['Rg']}, A {x['A']}, k {x['k']}, N {x['N']})" for x in prb["bottom10_rel0"][:3])
entry=f"""
## Run 804 - 2026-12-27 10:23 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging804/carrier804.py), runs 755r-803 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 3 payloads sha_match True on vm1. Collection DONE {{step73:0, probe804:0}}, node vm1.theblobinc.com; vm1 results match local pre-tests field-exact.
- REDIRECT (verdict rule): runs 802-803 were two consecutive CONDITIONAL verdicts on the q-ladder line, whose rungs are arithmetic corollaries of the exact q-identity. This run does NOT extend the ladder to q=7; it attacks the named open core directly - the q=0 minimal-realizer near-boundary structure.
- step73 (payload sha256 {res['result_step73.json']['payload_sha256']}; result staging804/result_step73.json sha256 {shas['result_step73.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A73 nondesc {stp['global_max_A73_nondesc']} / global min A73 desc {stp['global_min_A73_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 73 in range, so no A_73 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- probe804 P2 OPEN-CORE probe - q=0 NEAR-BOUNDARY STRUCTURE (payload sha256 {res['result_probe804.json']['payload_sha256']}; result staging804/result_probe804.json sha256 {shas['result_probe804.json']}): classes {prb['classes']} (Rg>1; 5,186 incl. Rg=1), P2 failures (N<=0) {prb['p2_failures_N_le_0']}, where N = Rg*(D-P)-S is the exact integer margin numerator at q=0 and rel0 = N/S (U_Q typed rational). Min rel0 {prb['min_rel0']:.10f} at Rg {prb['argmin_rel0_Rg']}, A {prb['argmin_rel0_A']}, k {prb['argmin_rel0_k']}, N {prb['argmin_rel0_N']} (= 2^55; consistent with the run-80 record U_Q ratio 1.7472395084 at n0=63, since 1+rel0 = 1.7472395084). 3 smallest rel0: {brel}. Min absolute N {prb['min_N']} at Rg {prb['argmin_N_Rg']}, A {prb['argmin_N_A']}, k {prb['argmin_N_k']} (rel0 {prb['argmin_N_rel0']}). NEW CANDIDATE CONSTRAINT (computationally verified within bound, NOT proved): N >= D-P for ALL classes in range - violations {prb['candidate_bound_N_ge_DmP_violations']}. Equivalently (Rg-1)*(D-P) >= S at every first crossing in range. This is strictly stronger than N>=1 (bare P2-in-range) and is a falsifiable candidate lemma for the P2 core. P2 in general remains OPEN.
- Frontier: prefix residual 0 at n0<=100,001 (line closed run 794). Next (staging805 pre-tested locally, not lab receipts): step74 qualifying 9, failures 0, max A74 nondesc 117 / min desc null; probe805 measures the tightness and 2-adic structure of the candidate bound - min v2(N) = 6 over all classes (64 | N in range), min N/(D-P) = 2.7826086957 at Rg 3, A 5, k 2, N 64. Joint-bound Lean draft stays queued.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - the redirect produced a new candidate constraint on arbitrary first-crossing classes in range (N >= D-P, 0 violations over 5,185 classes), a measurable narrowing of the P2 counterexample shape in range, but no hypothesis discharged in general; the stack of open hypotheses (P1, P2) is level. Next run verifies step74 + probe805 (tightness/v2 structure of the candidate bound) and attempts the candidate bound's proof skeleton.
- QUEUED: Lean steps 4-48 and the joint-bound lemma draft (J1/J2) (no Lean fleet family; step-49...73 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE804 appended", len(entry), shas, "diskMB", du)
