import os, subprocess, hashlib, re
LAB='/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab'
CM=LAB+'/lean-modular/CollatzModular'
log=open(LAB+'/staging705/leanjob.log','w')
def out(s): log.write(s+'\n'); log.flush()
env=dict(os.environ); env['LEAN_PATH']=LAB+'/lean-modular/build'
sha=hashlib.sha256(open(CM+'/PrefixResidue705.lean','rb').read()).hexdigest()
out('SHA256 '+sha)
r=subprocess.run(['bash','-c','set -o pipefail; cd '+LAB+'/lean-modular && lake env lean CollatzModular/PrefixResidue705.lean 2>&1 | head -80'],capture_output=True,text=True,timeout=560,env=env)
out('LEAN_RC '+str(r.returncode)); out('OUT '+r.stdout[:1500]); out('ERR '+r.stderr[:300])
r=subprocess.run(['bash','-c','set -o pipefail; cd '+LAB+'/lean-modular && lake env lean -o build/CollatzModular/PrefixResidue705.olean CollatzModular/PrefixResidue705.lean 2>&1 | head -10'],capture_output=True,text=True,timeout=560,env=env)
out('OLEAN_RC '+str(r.returncode))
chk=CM+'/Check705Axioms.lean'
thms=['pin30_t_form', 'gap_ratio28', 'prefix8_excl_1111111', 'prefix8_excl_1111112', 'prefix8_excl_1111113', 'prefix8_excl_1111114', 'prefix8_excl_1111115', 'prefix8_excl_1111121', 'prefix8_excl_1111122', 'prefix8_excl_1111123', 'prefix8_excl_1111124', 'prefix8_excl_1111131', 'prefix8_excl_1111132', 'prefix8_excl_1111133', 'prefix8_excl_1111141', 'prefix8_excl_1111142', 'prefix8_excl_1111211', 'prefix8_excl_1111212', 'prefix8_excl_1111213', 'prefix8_excl_1111214', 'prefix8_excl_1111221', 'prefix8_excl_1111222', 'prefix8_excl_1111223', 'prefix8_excl_1111231', 'prefix8_excl_1111232', 'prefix8_excl_1111311', 'prefix8_excl_1111312', 'prefix8_excl_1111313', 'prefix8_excl_1111321', 'prefix8_excl_1111322', 'prefix8_excl_1112111', 'prefix8_excl_1112112', 'prefix8_excl_1112113', 'prefix8_excl_1112114', 'prefix8_excl_1112121', 'prefix8_excl_1112122', 'prefix8_excl_1112123', 'prefix8_excl_1112131', 'prefix8_excl_1112132', 'prefix8_excl_1112211', 'prefix8_excl_1112212', 'prefix8_excl_1112213', 'prefix8_excl_1112221', 'prefix8_excl_1112222', 'prefix8_excl_1113111', 'prefix8_excl_1113112', 'prefix8_excl_1113113', 'prefix8_excl_1113121', 'prefix8_excl_1113122', 'prefix8_excl_1121111', 'prefix8_excl_1121112', 'prefix8_excl_1121113', 'prefix8_excl_1121114', 'prefix8_excl_1121121', 'prefix8_excl_1121122', 'prefix8_excl_1121123', 'prefix8_excl_1121131', 'prefix8_excl_1121132', 'prefix8_excl_1121211', 'prefix8_excl_1121212', 'prefix8_excl_1121213', 'prefix8_excl_1121221', 'prefix8_excl_1121222', 'prefix8_excl_1122111', 'prefix8_excl_1122112', 'prefix8_excl_1122113', 'prefix8_excl_1122121', 'prefix8_excl_1122122', 'prefix8_excl_1211111', 'prefix8_excl_1211112', 'prefix8_excl_1211113', 'prefix8_excl_1211114', 'prefix8_excl_1211121', 'prefix8_excl_1211122', 'prefix8_excl_1211123', 'prefix8_excl_1211131', 'prefix8_excl_1211132', 'prefix8_excl_1211211', 'prefix8_excl_1211212', 'prefix8_excl_1211213', 'prefix8_excl_1211221', 'prefix8_excl_1211222', 'prefix8_excl_1212111', 'prefix8_excl_1212112', 'prefix8_excl_1212113', 'prefix8_excl_1212121', 'prefix8_excl_1212122', 'prefix8_residual']
open(chk,'w').write("import CollatzModular.PrefixResidue705\n"+"".join("#print axioms CollatzLab."+t+"\n" for t in thms))
r2=subprocess.run(['bash','-c','set -o pipefail; cd '+LAB+'/lean-modular && lake env lean CollatzModular/Check705Axioms.lean 2>&1 | head -60'],capture_output=True,text=True,timeout=560,env=env)
out('AXIOM_RC '+str(r2.returncode)); out('AXIOM_OUT '+r2.stdout[:3000]); out('AXIOM_ERR '+r2.stderr[:200])
os.remove(chk)
src=open(CM+'/PrefixResidue705.lean').read()
body='\n'.join(l for l in src.splitlines() if not l.strip().startswith('--'))
out('SORRY_TOKENS '+str(bool(re.search(r'\b(sorry|admit)\b', body))))
out('LEANJOB705_DONE')
log.close()
