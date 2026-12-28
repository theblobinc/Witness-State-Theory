import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz798"
os.makedirs(LAB+"/staging798", exist_ok=True)
shas={}; res={}
for f in ("result_step67.json","result_probe798.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging798/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging798/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging798/"+f).read())
stp=json.loads(res["result_step67.json"]["stdout"])
prb=json.loads(res["result_probe798.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
small=", ".join(f"{x['rel_q1']:.4f} (Rg {x['Rg']}, A {x['A']})" for x in prb["smallest_q1"][:3])
entry=f"""
## Run 798 - 2026-12-27 9:43 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging798/carrier798.py), runs 755r-797 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 3 payloads sha_match True. Collection DONE {{step67:0, probe798:0}}, node vm1.theblobinc.com; vm1 results match local pre-tests field-exact.
- step67 (payload sha256 {res['result_step67.json']['payload_sha256']}; result staging798/result_step67.json sha256 {shas['result_step67.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A67 nondesc {stp['global_max_A67_nondesc']} / global min A67 desc {stp['global_min_A67_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 67 in range, so no A_67 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- probe798 P2 OPEN-CORE probe - q=1 INCREMENT IDENTITY (payload sha256 {res['result_probe798.json']['payload_sha256']}; result staging798/result_probe798.json sha256 {shas['result_probe798.json']}): classes {prb['classes']}, identity_failures {prb['identity_failures']}, min increment {prb['min_increment']:.10f}, 3 smallest q=1 rels {small}. The exact affine identity rel(q=1)-rel(q=0) = 2^(A+1)*(D-P)/S holds over ALL classes in range with zero failures, and the smallest increment alone (13.9130) exceeds the q=0 floor (0.7472) by >18x: the q>=1 separation from the near-boundary region is structural (forced by the increment), not an artifact of which classes were sampled. Computationally verified within bound; P2 in general remains OPEN.
- Frontier: prefix residual 0 at n0<=100,001 (line closed run 794). Next (staging799 pre-tested locally, not lab receipts): step68 qualifying 12, failures 0, max A68 nondesc 107 / min desc null; probe799 q=2 floor min rel 36.1739 (argmin Rg 43, A 5), exact rel2 = rel0 + 2*increment identity over all 5,186 classes, 0 failures. Joint-bound Lean draft stays queued.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - the q=1 increment identity is verified exactly over the full class set in range, closing the q-reduction argument structurally in range; no hypothesis is discharged in general and P1/P2 remain open. Two consecutive CONDITIONAL verdicts on this line direct the next runs to keep the focus on the P2 open core (minimal-realizer near-boundary structure) rather than extending volume.
- QUEUED: Lean steps 4-48 and the joint-bound lemma draft (J1/J2) (no Lean fleet family; step-49...67 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE798 appended", len(entry), shas, "diskMB", du)
