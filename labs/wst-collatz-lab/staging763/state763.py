import hashlib, os, shutil
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz763r"
os.makedirs(LAB+"/staging763", exist_ok=True)
shas={}
for f in ("result_prefix54.json","result_step32.json","result_sgr763.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging763/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging763/"+f,"rb").read()).hexdigest()
import subprocess
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 763 - 2026-12-27 5:03 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging763/carrier763r.py), following the runs 755r-762r recovery pattern - the fleet dispatcher's status/pod-query layer failed Dec 27 evening and its held ids (755/756) remain submitted-never-executed and were NOT resubmitted. No prod4 compute; prod4 coordination/receipts only. All four payloads sha-verified on vm1 before launch; runner pid 695863, DONE rc prefix54=0, step32=0, sgr763=0, node vm1.theblobinc.com. Local pre-test matched the vm1 payloads exactly.
- prefix54 (payload sha256 7b86f002c0668b25d0d6cea3d468a793e778b58604df3e7b02d168a1d0b1105e; result in staging763/result_prefix54.json sha256 {shas['result_prefix54.json']}): survivors_after_53 29, excluded_at_54 3, excluded_descend_at_54 3, residual_after_54 26, residual k* max empirical 85, no_crossing_within_cap 0.
- step32 (payload sha256 bd8bc3a0dd0f79e5a89954bbcba0c7f84c537426f2ee0a5e338b2dc91ef601b9; result in staging763/result_step32.json sha256 {shas['result_step32.json']}): qualifying 318, closed_form_failures 0, word_count 318, global max A32 nondesc 50 / global min A32 desc 51 -> A_32>=51. Thresholds now A_4>=7 ... A_32>=51.
- sgr763 SGR/LG margin probe (NEW script, not a resubmission of held sgr754 inv 12fae363b156bd749addb05fe45e8c20, which still has no verified terminal receipt; payload sha256 5a27cb78b200e42b728c0cd465976e4e4a42a99df6b34ae65a302fb6e6a24c65; result in staging763/result_sgr763.json sha256 {shas['result_sgr763.json']}): over all 5,186 distinct first-crossing classes from odd n0 <= 100,001, R_g computed by the direct modular formula r = ((D - S) * P^-1) mod 2D (modulus 2^(A+1), review-80 corrected; R_g = least genuine realizer > 1, so the k=1 word's trivial realizer 1 is replaced by 9) and verified by re-simulation: 5,186/5,186 verified, 0 failures. Split at median gap ratio (D-P)/P = 1.3384660588: SGR (small-gap, 2,649 classes) min R_g/U_Q = 1.7472395084299632 attained at R_g=63 (k*=34, A=54, gap ratio 0.0801824213); LG (large-gap, 2,537 classes) min R_g/U_Q = 13.8 at R_g=3. In BOTH regimes every class has R_g > U_Q (typed U_Q, rational) and descends at its first crossing. Computational evidence only: the P2 binding regime is quantitatively the small-gap regime, and its population minimum is the known n0=63 class; no universal bound is proved.
- Frontier: prefix residual 26 (odd n0 <= 100,001, first-crossing k* > 54). Next: prefix-55 + step-33; P2 attack concentrates on the SGR margin near the (63,34) class.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdict: CONDITIONAL - measurable shrinkage (29->26), staircase extension (A_32>=51), and a quantified two-regime P2 margin split (SGR min 1.74724 vs LG min 13.8 over 5,186 verified classes), but no hypothesis discharged and the open-hypothesis stack (P1/P2) is level; per the verdict rule the SGR margin remains the named open core for the next runs.
- QUEUED: Lean steps 4-32 (no Lean fleet family).
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE appended", len(entry), shas, "diskMB", du)
