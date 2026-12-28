import hashlib, os, shutil
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz764r"
os.makedirs(LAB+"/staging764", exist_ok=True)
shas={}
for f in ("result_prefix55.json","result_step33.json","result_sgr764.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging764/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging764/"+f,"rb").read()).hexdigest()
import subprocess
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 764 - 2026-12-27 5:08 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging764/carrier764r.py), following the runs 755r-763r recovery pattern - the fleet dispatcher's status/pod-query layer failed Dec 27 evening and its held ids (755/756, sgr754 inv 12fae363b156bd749addb05fe45e8c20) remain submitted-never-executed and were NOT resubmitted. No prod4 compute; prod4 coordination/receipts only. All four payloads sha-verified on vm1 before launch; runner pid 734943, DONE rc prefix55=0, step33=0, sgr764=0, node vm1.theblobinc.com. Local pre-tests matched the vm1 payloads exactly (sgr764 at limit 100001 reproduced run 763's 5,186 classes and min ratio bit-for-bit).
- prefix55 (payload sha256 0fbef746a875bee88974630d1d78828140484a532a7fac2a972ecf09e1f253d1; result in staging764/result_prefix55.json sha256 {shas['result_prefix55.json']}): survivors_after_54 26, excluded_at_55 1, excluded_descend_at_55 1, residual_after_55 25, residual k* max empirical 85, no_crossing_within_cap 0.
- step33 (payload sha256 bfd3ec22fdfc0f5ae8295cdad2ed229a4feb4d00db75809abf4bab8aaeb4f022; result in staging764/result_step33.json sha256 {shas['result_step33.json']}): qualifying 289, closed_form_failures 0, word_count 289, global max A33 nondesc 52 / global min A33 desc 53 -> A_33>=53. Thresholds now A_4>=7 ... A_33>=53.
- sgr764 SGR margin falsification sweep (NEW script extending run 763's sgr763 from n0<=100,001 to n0<=1,000,001; payload sha256 8f2d0bb0e5b7d5780ae1fff89dc60ca5499a5b376699142471eb80a9fcb032fe; result in staging764/result_sgr764.json sha256 {shas['result_sgr764.json']}): 36,021 distinct first-crossing classes, R_g by the direct modular formula mod 2^(A+1) (review-80 corrected; least genuine realizer > 1), verified by re-simulation 36,021/36,021, 0 failures, no_crossing_within_cap 0. Median gap ratio (D-P)/P = 1.3384660588 (identical to the 100k population median). SGR (small-gap, 18,585 classes) min R_g/U_Q = 1.7472395084299632 at R_g=63 (k*=34, A=54); LG (large-gap, 17,436 classes) min = 13.8 at R_g=3. below_run763_min_count = 0: NO class in the 10x-extended population has R_g/U_Q below the (63,34) minimum, and every class has R_g > U_Q (typed U_Q, rational) and descends at its first crossing. Computational evidence only; P2's small-gap margin minimum is stable at the (63,34) class over the full 1e6 population - a falsification pass, not a proof.
- Frontier: prefix residual 25 (odd n0 <= 100,001, first-crossing k* > 55). Next: prefix-56 + step-34; P2 attack concentrates on WHY the (63,34) class is the margin argmin (structural property of its word), per the two-CONDITIONAL redirect rule.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - shrinkage (26->25), staircase extension (A_33>=53), and the P2 SGR margin minimum surviving a 10x population falsification sweep unchanged (36,021 verified classes, 0 below 1.7472395084299632), but no hypothesis discharged; P1/P2 open.
- QUEUED: Lean steps 4-33 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
