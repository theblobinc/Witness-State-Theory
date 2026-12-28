import subprocess,sys
r=subprocess.run([sys.executable,'-c',"import json;r=json.load(open('/datastore2/xavi-wg/math/wst-duo-projection-lab/results/step155_receipt.json'));print(json.dumps({k:r.get(k) for k in ('step','snf_certificates','snf_ok','lean_status','state_rev152','math_du_mb')}));print(json.dumps({k:r.get(k) for k in ('test_reference','dimension_repair','cardinality','bridge','supplementary','task_relative','refinement','time_varying')}))"],capture_output=True,text=True)
print(r.stdout[-1800:]);print(r.stderr[-300:])
