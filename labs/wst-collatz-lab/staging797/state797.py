import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz797"
os.makedirs(LAB+"/staging797", exist_ok=True)
shas={}; res={}
for f in ("result_step66.json","result_probe797.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging797/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging797/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging797/"+f).read())
stp=json.loads(res["result_step66.json"]["stdout"])
prb=json.loads(res["result_probe797.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 797 - 2026-12-27 9:38 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging797/carrier797.py), runs 755r-796 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 3 payloads sha_match True, launch pid 1865448 on vm1. Collection DONE {{step66:0, probe797:0}}, node vm1.theblobinc.com; vm1 results match local pre-tests field-exact.
- step66 (payload sha256 {res['result_step66.json']['payload_sha256']}; result staging797/result_step66.json sha256 {shas['result_step66.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A66 nondesc {stp['global_max_A66_nondesc']} / global min A66 desc {stp['global_min_A66_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 66 in range, so no A_66 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- probe797 P2 OPEN-CORE probe - ALL-CLASS q=1 LIFT FLOOR (payload sha256 {res['result_probe797.json']['payload_sha256']}; result staging797/result_probe797.json sha256 {shas['result_probe797.json']}): classes {prb['classes']}, min rel margin at q=0 (minimal realizers) {prb['min_rel_q0']:.10f}, min rel margin at q=1 {prb['min_rel_q1']:.10f} (argmin Rg {prb['argmin_q1_Rg']}, A {prb['argmin_q1_A']}). Over ALL 5,186 first-crossing classes at n0<=100,001, the smallest relative margin among q=1 lifts is 22.2609 - about 30x the q=0 floor 0.7472 (the (63) class). No non-minimal realizer of any class in range is near-boundary: combined with run 796's exact affine q-growth, P2's near-boundary analysis in range reduces entirely to minimal realizers (q=0). Computationally verified within the stated bound; P2 in general remains OPEN.
- Frontier: prefix residual 0 at n0<=100,001 (line closed run 794). Next (staging798 pre-tested locally, not lab receipts): step67 qualifying 13, failures 0, max A67 nondesc 106 / min desc null; probe798 q=1 increment identity verified exactly over all 5,186 classes (0 failures), min increment 13.9130, 10 smallest q=1 rels all >= 22.2609 (next 30.3158 at Rg 55, A 5) - the floor is structural (affine increment), not a sampling artifact. Joint-bound Lean draft stays queued.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - the all-class q=1 floor (22.2609 vs q=0 floor 0.7472) is now verified over the full class set in range, completing the q-reduction begun in run 796: near-boundary behaviour is a minimal-realizer-only phenomenon in range. This measurably shrinks where a P2 counterexample could hide in range, but it is the affine identity applied class-by-class; no hypothesis is discharged in general and P1/P2 remain open. Next run verifies the increment identity itself over all classes (probe798).
- QUEUED: Lean steps 4-48 and the joint-bound lemma draft (J1/J2) (no Lean fleet family; step-49...66 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE797 appended", len(entry), shas, "diskMB", du)
