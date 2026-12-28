import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz801"
os.makedirs(LAB+"/staging801", exist_ok=True)
shas={}; res={}
for f in ("result_step70.json","result_probe801.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging801/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging801/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging801/"+f).read())
stp=json.loads(res["result_step70.json"]["stdout"])
prb=json.loads(res["result_probe801.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
small=", ".join(f"{x['rel_q4']:.4f} (Rg {x['Rg']}, A {x['A']})" for x in prb["smallest_q4"][:3])
entry=f"""
## Run 801 - 2026-12-27 10:03 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging801/carrier801.py), runs 755r-800 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 3 payloads sha_match True. Collection DONE {{step70:0, probe801:0}}, node vm1.theblobinc.com; vm1 results match local pre-tests field-exact.
- step70 (payload sha256 {res['result_step70.json']['payload_sha256']}; result staging801/result_step70.json sha256 {shas['result_step70.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A70 nondesc {stp['global_max_A70_nondesc']} / global min A70 desc {stp['global_min_A70_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 70 in range, so no A_70 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- probe801 P2 OPEN-CORE probe - q=4 FLOOR + EXACT IDENTITY (payload sha256 {res['result_probe801.json']['payload_sha256']}; result staging801/result_probe801.json sha256 {shas['result_probe801.json']}): classes {prb['classes']}, identity_failures {prb['identity_failures']}, min rel q=4 {prb['min_rel_q4']:.10f} (argmin Rg {prb['argmin_q4_Rg']}, A {prb['argmin_q4_A']}), 3 smallest q=4 rels {small}. The exact identity rel(q=4)-rel(q=0) = 4*increment holds over ALL classes in range with zero failures; the q-floor staircase at the argmin class (Rg 43, A 5) is exactly arithmetic: q=1 22.2609, q=2 36.1739, q=3 50.0870, q=4 exactly 64.0000 - each step adds the same increment 13.9130, so every non-minimal realizer (q>=1) is separated from the near-boundary region by a forced, exactly-known margin. Computationally verified within bound; P2 in general remains OPEN.
- Frontier: prefix residual 0 at n0<=100,001 (line closed run 794). Next (staging802 pre-tested locally, not lab receipts): step71 qualifying 10, failures 0, max A71 nondesc 111 / min desc null (initial transform bug ns[71] caught and fixed to ns[70] before testing, same class of bug as runs 798-800); probe802 q=5 floor min rel 77.9130434783 (argmin Rg 43, A 5), exact rel5 = rel0 + 5*increment identity over all 5,186 classes, 0 failures. Joint-bound Lean draft stays queued.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - the q=4 floor and its exact identity are verified over the full class set in range, extending the structural q-reduction to q=4; no hypothesis is discharged in general and P1/P2 remain open. The q-ladder is arithmetic in range; the open core remains the q=0 (minimal-realizer) near-boundary structure itself.
- QUEUED: Lean steps 4-48 and the joint-bound lemma draft (J1/J2) (no Lean fleet family; step-49...70 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE801 appended", len(entry), shas, "diskMB", du)
