
import os, subprocess, time, json, glob
LAB='/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab'
CM=LAB+'/lean-modular/CollatzModular'
env=dict(os.environ); env['LEAN_PATH']=LAB+'/lean-modular/build'
results={}
for dst in sorted(glob.glob(CM+'/Band9*_665*.lean')):
    name=os.path.basename(dst)
    t0=time.time()
    try:
        r=subprocess.run(['lean',dst],capture_output=True,text=True,env=env,timeout=3000,cwd=LAB+'/lean-modular')
        err=(r.stdout or '')+(r.stderr or ''); rc=r.returncode
    except subprocess.TimeoutExpired:
        err='TIMEOUT3000'; rc=-9
    open(LAB+'/data/band9_batch665_'+name+'.err.txt','w').write(err)
    results[name]={'rc':rc,'elapsed':round(time.time()-t0,1),'errlen':len(err)}
    open(LAB+'/data/band9_batch665.json','w').write(json.dumps(results,indent=1))
open(LAB+'/data/band9_batch665.done','w').write('done')
