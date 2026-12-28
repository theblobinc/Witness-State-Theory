import hashlib, os, shutil
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz759r"
os.makedirs(LAB+"/staging759", exist_ok=True)
shas={}
for f in ("result_prefix50.json","result_step28.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging759/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging759/"+f,"rb").read()).hexdigest()
import subprocess
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 759 - 2026-12-27 4:28 PM America/Whitehorse
- Execution lane: vm1 direct via host_command carrier (staging759/carrier759r.py), following the runs 755r-758r recovery pattern - the fleet dispatcher's status/pod-query layer failed Dec 27 evening and its four held ids (755: 740e6c2a60a0d8925517e542cd77aa78 / 0f94a41c6a87cc894b77beb52eb86f7b; 756: 8287cec126ba3f09cc3317288c4f5c9d / 88a62c40bbb801656d3b0dc1bf4d8b4f) remain submitted-never-executed and were NOT resubmitted. No