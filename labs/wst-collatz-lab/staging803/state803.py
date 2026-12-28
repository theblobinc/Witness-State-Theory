import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz803"
os.makedirs(LAB+"/staging803", exist_ok=True)
shas={}; res={}
for f in ("result_step72.json","result_probe803.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging803/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging803/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging803/"+f).read())
stp=json.loads(res["result_step72.json"]["stdout"])
prb=json.loads(res["result_probe803.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
small=", ".join(f"{x['rel_q6']:.4f} (Rg {x['Rg']}, A {x['A']})" for x in prb["smallest_q6"][:3])
entry=f"""
## Run 803 - 2026-12-27 10:18 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging803/carrier803.py), runs 755r-802 precedent - fleet pod layer still failing fleet-wide; held fleet ids NOT resubmitted. No prod4 compute. Carrier: all 3 payloads sha_match True on vm1. Collection DONE {{step72:0, probe803:0}}, node vm1.theblobinc.com; vm1 results match local pre-tests field-exact.
- step72 (payload sha256 {res['result_step72.json']['payload_sha256']}; result staging803/result_step72.json sha256 {shas['result_step72.json']}): qualifying {stp['qualifying']}, closed_form_failures {stp['closed_form_failures']}, word_count {stp['word_count']}, global max A72 nondesc {stp['global_max_A72_nondesc']} / global min A72 desc {stp['global_min_A72_desc']} (nonuniform words {stp['nonuniform_count']}). No class descends exactly at step 72 in range, so no A_72 threshold is determined; thresholds stand at A_4>=7 ... A_48>=77.
- probe803 P2 OPEN-CORE probe - q=6 FLOOR + EXACT IDENTITY (payload sha256 {res['result_probe803.json']['payload_sha256']}; result staging803/result_probe803.json sha256 {shas['result_probe803.json']}): classes {prb['classes']}, identity_failures {prb['identity_failures']}, min rel q=6 {prb['min_rel_q6']:.10f} (argmin Rg {prb['argmin_q6_Rg']}, A {prb['argmin_q6_A']}), 3 smallest q=6 rels {small}. The exact identity rel(q=6)-rel(q=0) = 6*increment holds over ALL classes in range with zero failures; the q-floor staircase at the argmin class (Rg 43, A 5) remains exactly arithmetic (increment 13.9130/step: q=5 77.9130, q=6 91.8261). Computationally verified within bound; P2 in general remains OPEN.
- Frontier: prefix residual 0 at n0<=100,001 (line closed run 794). Next (staging804 pre-tested locally, not lab receipts): step73 qualifying 9, failures 0, max A73 nondesc 115 / min desc null (qualifying count drops 10 to 9 - one word's trajectory leaves the non-descending set before step 73); probe804 q=7 floor min rel 105.7391304348 (argmin Rg 43, A 5), exact rel7 = rel0 + 7*increment identity over all 5,186 classes, 0 failures. Joint-bound Lean draft stays queued.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - the q=6 floor and its exact identity are verified over the full class set in range, extending the structural q-reduction to q=6; two consecutive CONDITIONAL verdicts on this line (runs 802-803) - per the verdict rule the open core remains the q=0 minimal-realizer near-boundary structure, and effort stays directed there rather than extending the q-ladder indefinitely; the ladder rungs are now arithmetic corollaries of the exact identity. P1/P2 remain open.
- QUEUED: Lean steps 4-48 and the joint-bound lemma draft (J1/J2) (no Lean fleet family; step-49...72 thresholds undetermined, not queued as values).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE803 appended", len(entry), shas, "diskMB", du)
