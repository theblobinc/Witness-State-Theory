import os, subprocess, hashlib, re
LAB='/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab'
CM=LAB+'/lean-modular/CollatzModular'
log=open(LAB+'/staging704/leanjob.log','w')
def out(s): log.write(s+'\n'); log.flush()
env=dict(os.environ); env['LEAN_PATH']=LAB+'/lean-modular/build'
sha=hashlib.sha256(open(CM+'/PrefixResidue704.lean','rb').read()).hexdigest()
out('SHA256 '+sha)
r=subprocess.run(['bash','-c','set -o pipefail; cd '+LAB+'/lean-modular && lake env lean CollatzModular/PrefixResidue704.lean 2>&1 | head -80'],capture_output=True,text=True,timeout=560,env=env)
out('LEAN_RC '+str(r.returncode)); out('OUT '+r.stdout[:1500]); out('ERR '+r.stderr[:300])
r=subprocess.run(['bash','-c','set -o pipefail; cd '+LAB+'/lean-modular && lake env lean -o build/CollatzModular/PrefixResidue704.olean CollatzModular/PrefixResidue704.lean 2>&1 | head -10'],capture_output=True,text=True,timeout=560,env=env)
out('OLEAN_RC '+str(r.returncode))
chk=CM+'/Check704Axioms.lean'
thms=['pin29_t_form', 'gap_ratio27', 'prefix7_excl_111111', 'prefix7_excl_111112', 'prefix7_excl_111113', 'prefix7_excl_111114', 'prefix7_excl_111121', 'prefix7_excl_111122', 'prefix7_excl_111123', 'prefix7_excl_111131', 'prefix7_excl_111132', 'prefix7_excl_111211', 'prefix7_excl_111212', 'prefix7_excl_111213', 'prefix7_excl_111221', 'prefix7_excl_111222', 'prefix7_excl_111311', 'prefix7_excl_111312', 'prefix7_excl_112111', 'prefix7_excl_112112', 'prefix7_excl_112113', 'prefix7_excl_112121', 'prefix7_excl_112122', 'prefix7_excl_112211', 'prefix7_excl_112212', 'prefix7_excl_121111', 'prefix7_excl_121112', 'prefix7_excl_121113', 'prefix7_excl_121121', 'prefix7_excl_121122', 'prefix7_excl_121211', 'prefix7_excl_121212', 'prefix7_residual']
open(chk,'w').write("import CollatzModular.PrefixResidue704\n"+"".join("#print axioms CollatzLab."+t+"\n" for t in thms))
r2=subprocess.run(['bash','-c','set -o pipefail; cd '+LAB+'/lean-modular && lake env lean CollatzModular/Check704Axioms.lean 2>&1 | head -60'],capture_output=True,text=True,timeout=560,env=env)
out('AXIOM_RC '+str(r2.returncode)); out('AXIOM_OUT '+r2.stdout[:3000]); out('AXIOM_ERR '+r2.stderr[:200])
os.remove(chk)
src=open(CM+'/PrefixResidue704.lean').read()
body='\n'.join(l for l in src.splitlines() if not l.strip().startswith('--'))
out('SORRY_TOKENS '+str(bool(re.search(r'\b(sorry|admit)\b', body))))
out('LEANJOB704_DONE')
log.close()
