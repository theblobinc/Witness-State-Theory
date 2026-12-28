import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz796"
os.makedirs(LAB+"/staging796", exist_ok=True)
shas={}; res={}
for f in ("result_step65.json","result_probe796.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging796/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging796/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging796/"+f).read())
stp=json.loads(res["result_step65.json"]["stdout"])
prb=json.loads(res["result_probe796.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
tgts="; ".join(f"band {t['band']} (k={t['k']},A={t['A']},Rg={t['Rg']},verified {t['affine_and_word_verified']}): " + ", ".join(f"q={l['q']} n={l['n']} same_word {l['same_word']} rel {l['rel_margin']:.4f}" for l in t['lifts']) for t in prb["targets"])
entry=f"""
## Run 796 - 2026-12-27 9:28 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging796/carrier796.py), runs 755r-795 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 3 payloads sha_match True, launch on vm1. Collection DONE {{step65:0, probe796:0}}, node vm1.theblobinc.com; vm1 payloads match local pre-tests field-exact.
- step65 (payload sha256 {res['result_step65.json']['payload_sha256']}; result staging796/result_step65.json sha256 {shas['result_step65.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A65 nondesc {stp['global_max_A65_nondesc']} / global min A65 desc {stp['global_min_A65_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 65 in range, so no A_65 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- probe796 P2 OPEN-CORE probe - WITHIN-WORD q-GROWTH (the verdict redirect from runs 794-795; payload sha256 {res['result_probe796.json']['payload_sha256']}; result staging796/result_probe796.json sha256 {shas['result_probe796.json']}): all_verified {prb['all_verified']}. {tgts}. For every band-argmin word, the genuine realizers n(q)=Rg+2^(A+1)*q (the Run-80 determining modulus 2^(A+1)) realize the SAME word for q=0..3 and the joint margin is exactly affine, M(q)=M(0)+q*2^(A+1)*(D-P), verified by trajectory re-run and exact integer identity. Hence per word only the minimal realizer q=0 can be near-boundary; every lift's relative margin grows without bound in q. (Pre-test note, local only in run 795: lifts by 2^A FAIL same-word for odd q - an empirical confirmation of the modulus correction.) This is a mechanism fact about the affine structure, computationally verified on the six band-argmin words; the general P2 statement (descent at first crossing for arbitrary n) remains OPEN - the q-growth reduces P2's near-boundary analysis per word to its minimal realizer, it does not discharge P2.
- Frontier: prefix residual 0 at n0<=100,001 (line closed run 794). Next (staging797 pre-tested locally, not lab receipts): step66 qualifying 13, failures 0, max A66 nondesc 104 / min desc null; probe797 all-class q=1 lift floor over 5,186 classes - min rel at q=0 is 0.7472 while min rel at q=1 is 22.2609 (argmin Rg 43, A 5): no non-minimal realizer of any class in range is near-boundary. Joint-bound Lean draft stays queued.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - the q-growth mechanism is verified exactly (affine identity + same-word lifts at the corrected modulus) and reduces the P2 near-boundary problem per word to q=0, a real structural reduction of the open core; but no hypothesis is discharged in general and the stack of open hypotheses (P1, P2) is unchanged in level. The next run tests the all-class q=1 floor (probe797) to check whether the reduction is uniform across classes in range.
- QUEUED: Lean steps 4-48 and the joint-bound lemma draft (J1/J2) (no Lean fleet family; step-49...65 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE796 appended", len(entry), shas, "diskMB", du)
