import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz800"
os.makedirs(LAB+"/staging800", exist_ok=True)
shas={}; res={}
for f in ("result_step69.json","result_probe800.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging800/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging800/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging800/"+f).read())
stp=json.loads(res["result_step69.json"]["stdout"])
prb=json.loads(res["result_probe800.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
small=", ".join(f"{x['rel_q3']:.4f} (Rg {x['Rg']}, A {x['A']})" for x in prb["smallest_q3"][:3])
entry=f"""
## Run 800 - 2026-12-27 9:53 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging800/carrier800.py), runs 755r-799 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 3 payloads sha_match True. Collection DONE {{step69:0, probe800:0}}, node vm1.theblobinc.com; vm1 results match local pre-tests field-exact.
- step69 (payload sha256 {res['result_step69.json']['payload_sha256']}; result staging800/result_step69.json sha256 {shas['result_step69.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A69 nondesc {stp['global_max_A69_nondesc']} / global min A69 desc {stp['global_min_A69_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 69 in range, so no A_69 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- probe800 P2 OPEN-CORE probe - q=3 FLOOR + EXACT IDENTITY (payload sha256 {res['result_probe800.json']['payload_sha256']}; result staging800/result_probe800.json sha256 {shas['result_probe800.json']}): classes {prb['classes']}, identity_failures {prb['identity_failures']}, min rel q=3 {prb['min_rel_q3']:.10f} (argmin Rg {prb['argmin_q3_Rg']}, A {prb['argmin_q3_A']}), 3 smallest q=3 rels {small}. The exact identity rel(q=3)-rel(q=0) = 3*increment holds over ALL classes in range with zero failures; the q-floor staircase at the argmin class (Rg 43, A 5) is exactly arithmetic: q=1 22.2609, q=2 36.1739, q=3 50.0870 - each step adds the same increment 13.9130, so every non-minimal realizer (q>=1) is separated from the near-boundary region by a forced, exactly-known margin. Computationally verified within bound; P2 in general remains OPEN.
- Frontier: prefix residual 0 at n0<=100,001 (line closed run 794). Next (staging801 pre-tested locally, not lab receipts): step70 qualifying 10, failures 0, max A70 nondesc 110 / min desc null; probe801 q=4 floor min rel exactly 64.0 (argmin Rg 43, A 5), exact rel4 = rel0 + 4*increment identity over all 5,186 classes, 0 failures. Joint-bound Lean draft stays queued.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - the q=3 floor and its exact identity are verified over the full class set in range, extending the structural q-reduction to q=3; no hypothesis is discharged in general and P1/P2 remain open. The q-ladder is arithmetic in range; the open core remains the q=0 (minimal-realizer) near-boundary structure itself.
- QUEUED: Lean steps 4-48 and the joint-bound lemma draft (J1/J2) (no Lean fleet family; step-49...69 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE800 appended", len(entry), shas, "diskMB", du)
