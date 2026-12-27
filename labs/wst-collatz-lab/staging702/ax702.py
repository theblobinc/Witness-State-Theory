
import os, subprocess
LAB='/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab'
CM=LAB+'/lean-modular/CollatzModular'
env=dict(os.environ); env['LEAN_PATH']=LAB+'/lean-modular/build'
r=subprocess.run(['bash','-c','set -o pipefail; cd '+LAB+'/lean-modular && lake env lean -o build/CollatzModular/PrefixResidue702.olean CollatzModular/PrefixResidue702.lean 2>&1 | head -10'],capture_output=True,text=True,timeout=560,env=env)
print('OLEAN_RC', r.returncode, r.stdout[:300], r.stderr[:200])
chk=CM+'/Check702Axioms.lean'
open(chk,'w').write("import CollatzModular.PrefixResidue702\n" + "".join("#print axioms CollatzLab."+t+"\n" for t in ['pin27_t_form', 'gap_ratio25', 'prefix5_excl_1111', 'prefix5_excl_1112', 'prefix5_excl_1113', 'prefix5_excl_1121', 'prefix5_excl_1122', 'prefix5_excl_1211', 'prefix5_excl_1212', 'prefix5_residual']))
r2=subprocess.run(['bash','-c','set -o pipefail; cd '+LAB+'/lean-modular && lake env lean CollatzModular/Check702Axioms.lean 2>&1 | head -30'],capture_output=True,text=True,timeout=560,env=env)
print('AXIOM_RC', r2.returncode); print('AXIOM_OUT', r2.stdout[:2000]); print('AXIOM_ERR', r2.stderr[:200])
os.remove(chk)
src=open(CM+'/PrefixResidue702.lean').read()
body='\n'.join(l for l in src.splitlines() if not l.strip().startswith('--'))
import re
print('SORRY_TOKENS', bool(re.search(r'\b(sorry|admit)\b', body)))
print('AX702_DONE')
