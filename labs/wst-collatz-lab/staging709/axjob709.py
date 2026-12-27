import os, subprocess, re
LAB='/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab'
CM=LAB+'/lean-modular/CollatzModular'
log=open(LAB+'/staging709/ax709.log','w')
def out(s): log.write(s+'\n'); log.flush()
env=dict(os.environ); env['LEAN_PATH']=LAB+'/lean-modular/build'
chk=CM+'/Check709Axioms.lean'
src=open(CM+'/PrefixResidue709.lean').read()
thms=re.findall(r'^theorem (\w+)', src, re.M)
out('THM_COUNT '+str(len(thms)))
open(chk,'w').write("import CollatzModular.PrefixResidue709\n"+"".join("#print axioms CollatzLab."+t+"\n" for t in thms))
r=subprocess.run(['bash','-c','cd '+LAB+'/lean-modular && lake env lean CollatzModular/Check709Axioms.lean'],capture_output=True,text=True,timeout=560,env=env)
out('AXIOM_RC '+str(r.returncode))
out('SORRYAX_COUNT '+str(r.stdout.count('sorryAx')))
out('STDERR_LEN '+str(len(r.stderr)))
out('AX709_DONE')
os.remove(chk)
log.close()
