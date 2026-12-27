
import os, subprocess, time, json, glob, re, hashlib
LAB='/datastore2/xavi-wg/math/wst-collatz-lab'
CM=LAB+'/lean-modular/CollatzModular'
env=dict(os.environ); env['LEAN_PATH']=LAB+'/lean-modular/build'
results={}
for dst in sorted(glob.glob(CM+'/Band9*_663.lean')):
    name=os.path.basename(dst)
    t0=time.time()
    try:
        r=subprocess.run(['lean',dst],capture_output=True,text=True,env=env,timeout=3000,cwd=LAB+'/lean-modular')
        err=(r.stdout or '')+(r.stderr or ''); rc=r.returncode
    except subprocess.TimeoutExpired:
        err='TIMEOUT3000'; rc=-9
    open(LAB+'/data/band9_batch663_'+name+'.err.txt','w').write(err)
    results[name]={'rc':rc,'elapsed':round(time.time()-t0,1),'errlen':len(err)}
    open(LAB+'/data/band9_batch663.json','w').write(json.dumps(results,indent=1))
# axiom check on I1 candidate (662 file, already rc0): find first theorem name
i1=CM+'/Band9ResidualB2D1E1F1G1H1I1_662.lean'
txt=open(i1).read()
m=re.search(r'^(?:theorem|lemma)\s+([A-Za-z0-9_\.]+)', txt, re.M)
thm=m.group(1) if m else None
ax={'theorem':thm}
if thm:
    chk=LAB+'/staging663/CheckAxioms663.lean'
    open(chk,'w').write(txt+'\n#print axioms '+thm+'\n')
    # strip comment lines containing sorry/admit words is unnecessary; tactic-token scan:
    body=re.sub(r'--.*','',txt); body=re.sub(r'/-.*?-/','',body,flags=re.S)
    ax['nosorry_token']=('sorry' not in body) and ('admit' not in body)
    t0=time.time()
    try:
        q=subprocess.run(['lean',chk],capture_output=True,text=True,env=env,timeout=3000,cwd=LAB+'/lean-modular')
        out=(q.stdout or '')+(q.stderr or '')
        ax['rc']=q.returncode; ax['elapsed']=round(time.time()-t0,1); ax['sorryAx_present']='sorryAx' in out; ax['tail']=out[-800:]
    except subprocess.TimeoutExpired:
        ax['rc']=-9; ax['tail']='TIMEOUT'
    ax['candidate_sha256']=hashlib.sha256(open(i1,'rb').read()).hexdigest()
open(LAB+'/data/band9_i1_axioms663.json','w').write(json.dumps(ax,indent=1))
open(LAB+'/data/band9_batch663.done','w').write('done')
