
import os, subprocess, time, json
LAB='/datastore2/xavi-wg/math/wst-collatz-lab'
CM=LAB+'/lean-modular/CollatzModular'
dst=CM+'/Band9ResidualB2D1E1F1G1H1I1_658.lean'
env=dict(os.environ); env['LEAN_PATH']=LAB+'/lean-modular/build'
t0=time.time()
try:
    r=subprocess.run(['lean',dst],capture_output=True,text=True,env=env,timeout=3000,cwd=LAB+'/lean-modular')
    err=(r.stdout or '')+(r.stderr or ''); rc=r.returncode
except subprocess.TimeoutExpired as e:
    err='TIMEOUT3000 '+str((e.stdout or b'').decode() if isinstance(e.stdout,bytes) else (e.stdout or ''))+str((e.stderr or b'').decode() if isinstance(e.stderr,bytes) else (e.stderr or '')); rc=-9
open(LAB+'/data/band9_i1_fullerr661.txt','w').write(err)
rec={'rc':rc,'elapsed':round(time.time()-t0,1),'errlen':len(err),'nlines':err.count(chr(10)),'target':dst}
open(LAB+'/data/band9_i1_detached661.json','w').write(json.dumps(rec))
