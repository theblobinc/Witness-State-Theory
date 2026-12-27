import os, subprocess, hashlib, re
LAB='/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab'
CM=LAB+'/lean-modular/CollatzModular'
log=open(LAB+'/staging714/leanjob714b.log','w')
def out(s): log.write(s+'\n'); log.flush()
env=dict(os.environ); env['LEAN_PATH']=LAB+'/lean-modular/build'
sha=hashlib.sha256(open(CM+'/PrefixResidue714.lean','rb').read()).hexdigest()
out('SHA256 '+sha)
r=subprocess.run(['bash','-c','set -o pipefail; cd '+LAB+'/lean-modular && lake env lean CollatzModular/PrefixResidue714.lean 2>&1 | head -80'],capture_output=True,text=True,timeout=1700,env=env)
out('LEAN_RC '+str(r.returncode)); out('OUT '+r.stdout[:1500]); out('ERR '+r.stderr[:300])
r=subprocess.run(['bash','-c','set -o pipefail; cd '+LAB+'/lean-modular && lake env lean -o build/CollatzModular/PrefixResidue714.olean CollatzModular/PrefixResidue714.lean 2>&1 | head -10'],capture_output=True,text=True,timeout=1700,env=env)
out('OLEAN_RC '+str(r.returncode))
src=open(CM+'/PrefixResidue714.lean').read()
body='\n'.join(l for l in src.splitlines() if not l.strip().startswith('--'))
out('SORRY_TOKENS '+str(bool(re.search(r'\b(sorry|admit)\b', body))))
out('LEANJOB714B_DONE')
log.close()
