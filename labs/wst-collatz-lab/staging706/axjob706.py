import os, subprocess
LAB='/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab'
CM=LAB+'/lean-modular/CollatzModular'
log=open(LAB+'/staging706/ax706.log','w')
def out(s): log.write(s+'\n'); log.flush()
env=dict(os.environ); env['LEAN_PATH']=LAB+'/lean-modular/build'
chk=CM+'/Check706Axioms.lean'
src=open(CM+'/PrefixResidue706.lean').read()
import re
thms=re.findall(r'^theorem (\w+)', src, re.M)
out('THM_COUNT '+str(len(thms)))
open(chk,'w').write("import CollatzModular.PrefixResidue706\n"+"".join("#print axioms CollatzLab."+t+"\n" for t in thms))
r=subprocess.run(['bash','-c','cd '+LAB+'/lean-modular && lake env lean CollatzModular/Check706Axioms.lean'],capture_output=True,text=True,timeout=560,env=env)
out('AXIOM_RC '+str(r.returncode))
out('SORRYAX_COUNT '+str(r.stdout.count('sorryAx')))
out('STDERR_LEN '+str(len(r.stderr)))
out('AX706_DONE')
os.remove(chk)
log.close()
