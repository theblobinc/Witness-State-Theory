
import os, subprocess, hashlib, re
LAB='/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab'
CM=LAB+'/lean-modular/CollatzModular'
log=open(LAB+'/staging703/leanjob.log','w')
def out(s): log.write(s+'\n'); log.flush()
env=dict(os.environ); env['LEAN_PATH']=LAB+'/lean-modular/build'
sha=hashlib.sha256(open(CM+'/PrefixResidue703.lean','rb').read()).hexdigest()
out('SHA256 '+sha)
r=subprocess.run(['bash','-c','set -o pipefail; cd '+LAB+'/lean-modular && lake env lean CollatzModular/PrefixResidue703.lean 2>&1 | head -80'],capture_output=True,text=True,timeout=560,env=env)
out('LEAN_RC '+str(r.returncode)); out('OUT '+r.stdout[:1500]); out('ERR '+r.stderr[:300])
r=subprocess.run(['bash','-c','set -o pipefail; cd '+LAB+'/lean-modular && lake env lean -o build/CollatzModular/PrefixResidue703.olean CollatzModular/PrefixResidue703.lean 2>&1 | head -10'],capture_output=True,text=True,timeout=560,env=env)
out('OLEAN_RC '+str(r.returncode))
chk=CM+'/Check703Axioms.lean'
thms=['pin28_t_form','gap_ratio26']+[ 'prefix6_excl_'+n for n in ['11111', '11112', '11113', '11121', '11122', '11131', '11211', '11212', '11221', '12111', '12112', '12121'] ]+['prefix6_residual']
open(chk,'w').write("import CollatzModular.PrefixResidue703\n"+"".join("#print axioms CollatzLab."+t+"\n" for t in thms))
r2=subprocess.run(['bash','-c','set -o pipefail; cd '+LAB+'/lean-modular && lake env lean CollatzModular/Check703Axioms.lean 2>&1 | head -40'],capture_output=True,text=True,timeout=560,env=env)
out('AXIOM_RC '+str(r2.returncode)); out('AXIOM_OUT '+r2.stdout[:2500]); out('AXIOM_ERR '+r2.stderr[:200])
os.remove(chk)
src=open(CM+'/PrefixResidue703.lean').read()
body='\n'.join(l for l in src.splitlines() if not l.strip().startswith('--'))
out('SORRY_TOKENS '+str(bool(re.search(r'\b(sorry|admit)\b', body))))
out('LEANJOB703_DONE')
log.close()
