
import os, json, re, hashlib, subprocess, time
LAB2='/datastore2/xavi-wg/math/wst-collatz-lab'; ST2=LAB2+'/staging644'
cand=LAB2+'/lean-modular/CollatzModular/BridgeCorner637.lean'
lines=open(cand).read().split('\n')
first_thm=None
for i,l in enumerate(lines):
    if re.match(r'\s*(theorem|lemma)\s+\S+', l): first_thm=i; break
preamble=lines[:first_thm]
opts=[l for l in lines[:10032] if l.strip().startswith('set_option')]
if not any('maxRecDepth' in l for l in opts): opts.append('set_option maxRecDepth 8192')
preamble=preamble+['-- harvested set_option lines (run644 repair)']+opts
start,end=10033,12061
body=lines[start-1:end]
ext='\n'.join(preamble+['']+body+['','#print axioms band9_classify633',''])
os.makedirs(ST2+'/build',exist_ok=True)
extpath=LAB2+'/lean-modular/CollatzModular/Band9Extract644.lean'
open(extpath,'w').write(ext)
sha=hashlib.sha256(open(extpath,'rb').read()).hexdigest()
env=dict(os.environ); env['LEAN_PATH']=LAB2+'/lean-modular/build'
t0=time.time()
try:
    r=subprocess.run(['lean','-o',ST2+'/build/Band9Extract644.olean',extpath],capture_output=True,text=True,env=env,timeout=3300,cwd=LAB2+'/lean-modular')
    rc=r.returncode; out=(r.stdout or '')[-1500:]; err=(r.stderr or '')[-1500:]
except subprocess.TimeoutExpired:
    rc=-9; out=''; err='TIMEOUT 3300s'
res={'candidate':cand,'extraction':extpath,'ext_sha256':sha,'preamble_lines':first_thm,'harvested_options':opts,'body_lines':[start,end],
     'rc':rc,'elapsed_s':round(time.time()-t0,1),'stdout_tail':out,'stderr_tail':err}
open(LAB2+'/data/band9_compile644.json','w').write(json.dumps(res))
print('BAND9X644 rc=%s elapsed=%.0fs sha=%s'%(rc,time.time()-t0,sha[:16]))
print('OUT', out[-700:]); print('ERR', err[-700:])
