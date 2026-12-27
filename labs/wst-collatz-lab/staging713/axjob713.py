import os, subprocess, re
LAB='/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab'
CM=LAB+'/lean-modular/CollatzModular'
log=open(LAB+'/staging713/ax713.log','w')
def out(s): log.write(s+'\n'); log.flush()
env=dict(os.environ); env['LEAN_PATH']=LAB+'/lean-modular/build'
chk=CM+'/Check713Axioms.lean'
src=open(CM+'/PrefixResidue713.lean').read()
thms=re.findall(r'^theorem (\w+)', src, re.M)
out('THM_COUNT '+str(len(thms)))
open(chk,'w').write("import CollatzModular.PrefixResidue713\n"+"".join("#print axioms CollatzLab."+t+"\n" for t in thms))
r=subprocess.run(['bash','-c','cd '+LAB+'/lean-modular && lake env lean CollatzModular/Check713Axioms.lean'],capture_output=True,text=True,timeout=560,env=env)
out('AXIOM_RC '+str(r.returncode))
out('SORRYAX_COUNT '+str(r.stdout.count('sorryAx')))
out('STDERR_LEN '+str(len(r.stderr)))
out('AX713_DONE')
os.remove(chk)
log.close()
