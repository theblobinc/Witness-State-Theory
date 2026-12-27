
import os, subprocess, time, json
LAB='/datastore2/xavi-wg/math/wst-collatz-lab'
CM=LAB+'/lean-modular/CollatzModular'
dst=CM+'/Band9ResidualB2D1E1F1G1H1I1_662.lean'
env=dict(os.environ); env['LEAN_PATH']=LAB+'/lean-modular/build'
t0=time.time()
try:
    r=subprocess.run(['lean',dst],capture_output=True,text=True,env=env,timeout=3000,cwd=LAB+'/lean-modular')
    err=(r.stdout or '')+(r.stderr or ''); rc=r.returncode
except subprocess.TimeoutExpired as e:
    err='TIMEOUT3000'; rc=-9
open(LAB+'/data/band9_i1_fullerr662.txt','w').write(err)
open(LAB+'/data/band9_i1_detached662.json','w').write(json.dumps({'rc':rc,'elapsed':round(time.time()-t0,1),'errlen':len(err),'target':dst}))
