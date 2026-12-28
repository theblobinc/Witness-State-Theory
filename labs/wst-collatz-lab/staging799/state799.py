import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz799"
os.makedirs(LAB+"/staging799", exist_ok=True)
shas={}; res={}
for f in ("result_step68.json","result_probe799.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging799/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging799/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging799/"+f).read())
stp=json.loads(res["result_step68.json"]["stdout"])
prb=json.loads(res["result_probe799.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
small=", ".join(f"{x['rel_q2']:.4f} (Rg {x['Rg']}, A {x['A']})" for x in prb["smallest_q2"][:3])
entry=f"""
## Run 799 - 2026-12-27 9:48 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging799/carrier799.py), runs 755r-798 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 3 payloads sha_match True. Collection DONE {{step68:0, probe799:0}}, node vm1.theblobinc.com; vm1 results match local pre-tests field-exact.
- step68 (payload sha256 {res['result_step68.json']['payload_sha256']}; result staging799/result_step68.json sha256 {shas['result_step68.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A68 nondesc {stp['global_max_A68_nondesc']} / global min A68 desc {stp['global_min_A68_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 68 in range, so no A_68 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- probe799 P2 OPEN-CORE probe - q=2 FLOOR + EXACT IDENTITY (payload sha256 {res['result_probe799.json']['payload_sha256']}; result staging799/result_probe799.json sha256 {shas['result_probe799.json']}): classes {prb['classes']}, identity_failures {prb['identity_failures']}, min rel q=2 {prb['min_rel_q2']:.10f} (argmin Rg {prb['argmin_q2_Rg']}, A {prb['argmin_q2_A']}), 3 smallest q=2 rels {small}. The exact identity rel(q=2)-rel(q=0) = 2*increment holds over ALL classes in range with zero failures; the q-floor staircase at the argmin class (Rg 43, A 5) is exactly arithmetic: q=0 0.7472 (run 797 floor is over all classes; argmin-class values), q=1 22.2609, q=2 36.1739 - each step adds the same increment 13.9130, so every non-minimal realizer (q>=1) is separated from the near-boundary region by a forced, exactly-known margin. Computationally verified within bound; P2 in general remains OPEN.
- Frontier: prefix residual 0 at n0<=100,001 (line closed run 794). Next (staging800 pre-tested locally, not lab receipts): step69 qualifying 11, failures 0, max A69 nondesc 109 / min desc null; probe800 q=3 floor min rel 50.0870 (argmin Rg 43, A 5), exact rel3 = rel0 + 3*increment identity over all 5,186 classes, 0 failures. Joint-bound Lean draft stays queued.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - the q=2 floor and its exact identity are verified over the full class set in range, extending the structural q-reduction to q=2; no hypothesis is discharged in general and P1/P2 remain open. The q-ladder is now arithmetic in range; the open core remains the q=0 (minimal-realizer) near-boundary structure itself.
- QUEUED: Lean steps 4-48 and the joint-bound lemma draft (J1/J2) (no Lean fleet family; step-49...68 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE799 appended", len(entry), shas, "diskMB", du)
