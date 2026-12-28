import hashlib, os, shutil, json
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz765r"
os.makedirs(LAB+"/staging765", exist_ok=True)
shas={}
res={}
for f in ("result_prefix56.json","result_step34.json","result_argmin765.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging765/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging765/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging765/"+f).read())
arg=json.loads(res["result_argmin765.json"]["stdout"])
b10=arg["bottom10_by_ratio"]
import subprocess
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 765 - 2026-12-27 5:21 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging765/carrier765r.py), following the runs 755r-764r recovery pattern - the fleet dispatcher's status/pod-query layer failed Dec 27 evening and its held ids (755/756, sgr754 inv 12fae363b156bd749addb05fe45e8c20) remain submitted-never-executed and were NOT resubmitted. No prod4 compute; prod4 coordination/receipts only. All four payloads sha-verified on vm1 before launch; runner pid 764946, DONE rc prefix56=0, step34=0, argmin765=0, node vm1.theblobinc.com. Local pre-tests matched the vm1 payloads exactly.
- prefix56 (payload sha256 c0ae871491672768d251c60c91557eab25715b3c444c48c34f667e77782a8045; result in staging765/result_prefix56.json sha256 {shas['result_prefix56.json']}): survivors_after_55 25, excluded_at_56 4, excluded_descend_at_56 4, residual_after_56 21, residual k* max empirical 85, no_crossing_within_cap 0.
- step34 (payload sha256 c3b3082d9d6637225d2eb9fbe5cde9e3966537b9f8d7c7b2dc81a0ddf7e5a9af; result in staging765/result_step34.json sha256 {shas['result_step34.json']}): qualifying 265, closed_form_failures 0, word_count 265, global max A34 nondesc 53 / global min A34 desc 54 -> A_34>=54. Thresholds now A_4>=7 ... A_34>=54.
- argmin765 P2 open-core probe (NEW script; payload sha256 743d1595a8382b1769b7e73525ab6e447a38f8a7b958c4cf15bb0f1050691dcf; result in staging765/result_argmin765.json sha256 {shas['result_argmin765.json']}): over the 5,186 distinct first-crossing classes at n0<=100,001 (R_g by the direct modular formula mod 2^(A+1), review-80 corrected, verified by re-simulation 5,186/5,186, 0 failures), the margin argmin (63, k*=34, A=54, U_Q=36.0569, ratio R_g/U_Q=1.7472395084299632) is ISOLATED: the second-smallest ratio in the population is {b10[1]['ratio']} at R_g={b10[1]['Rg']} (k*={b10[1]['k']}, A={b10[1]['A']}), and ratios_below_2_count={arg['ratios_below_2_count']}, ratios_below_3_count={arg['ratios_below_3_count']}. The argmin word is [1,1,1,1,1,4,1,2,1,1,2,1,1,1,2,3,1,1,2,1,2,1,1,1,1,1,3,1,1,1,4,2,2,4] (A/k=1.5882, just above log2(3)=1.5850). Structural read (computational, not proof): the P2 margin is not approached by a continuum of near-miss classes in this population - there is a single extremal class separated from the next class, so a P2 proof strategy can target extremal-class characterization rather than a uniform near-boundary estimate.
- Frontier: prefix residual 21 (odd n0 <= 100,001, first-crossing k* > 56). Next: prefix-57 + step-35; P2 attack: characterize the extremal class (why its word minimizes R_g/U_Q) - candidate mechanism: A/k barely above threshold with R_g anomalously small (63 << 2^(A+1) scale).
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - shrinkage (25->21), staircase extension (A_34>=54), and a new structural fact about the P2 open core (margin argmin isolated, second ratio {b10[1]['ratio']}), but no hypothesis discharged; P1/P2 open. The two-CONDITIONAL redirect is in force: argmin characterization is the headline line, prefix/step are supporting lines.
- QUEUED: Lean steps 4-34 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
