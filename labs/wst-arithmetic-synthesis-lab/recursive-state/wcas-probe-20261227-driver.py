import subprocess, json, hashlib, sys
DISP="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
CODE = '\nimport json\nfrom fractions import Fraction\nimport random\nT={4:7,5:8,6:10,7:12,8:13,13:21,14:23,15:24,16:26,17:27,18:29}\nrows=[]\nfor k in sorted(T):\n    A=T[k]; c=0\n    while (1<<c) <= 3**k: c+=1\n    rows.append({"k":k,"A_empirical_min":A,"counting_bound_min_A_2pow_gt_3pow":c,"excess":A-c,"ratio_num":3**k,"two_pow_A":1<<A})\nrandom.seed(742)\nok=0; tot=0\nfor _ in range(500):\n    P=random.randint(1,10**6); D=P+random.randint(1,10**6); S=random.randint(1,10**9)\n    gap=Fraction(D-P,P); Uq=Fraction(S,D-P)\n    lhs=Fraction(S,D)/gap; rhs=Fraction(P,D)*Uq\n    tot+=1; ok+= (lhs==rhs)\nprint(json.dumps({"thresholds":rows,"identity_check":{"trials":tot,"equal":ok}}))\n'
ID = hashlib.sha256(b"wcas-run-threshold-probe-2026-12-27").hexdigest()[:32]
attempts=[]
for extra in (["--target","vm1","--ident",ID],["--target","vm1","--invocation-id",ID],["--target","vm1","--id",ID]):
    p=subprocess.run(["/usr/bin/python3",DISP,"python","-c",CODE]+extra,capture_output=True,text=True,timeout=600)
    attempts.append({"extra":extra,"rc":p.returncode,"out":p.stdout[-1200:],"err":p.stderr[-800:]})
    if p.returncode==0: break
open("/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-arithmetic-synthesis-lab/recursive-state/wcas-probe-20261227-result.json","w").write(json.dumps({"invocation_id":ID,"attempts":attempts},indent=1))
print("done", ID)
