import subprocess,sys
r=subprocess.run([sys.executable,'-c',"import json;r=json.load(open('/datastore2/xavi-wg/math/wst-duo-projection-lab/results/step154_receipt.json'));print(json.dumps({k:r.get(k) for k in ('step','time_varying','tv_ok','lean_status','state_rev151','math_du_mb','engine_after_sha256')}));print(json.dumps({k:r.get(k) for k in ('test_reference','dimension_repair','cardinality','bridge','supplementary','task_relative','refinement')}))"],capture_output=True,text=True)
print(r.stdout[-1800:]);print(r.stderr[-300:])
