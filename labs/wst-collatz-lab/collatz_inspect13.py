import subprocess
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
p=subprocess.run("grep -n 'theorem\\|^def\\|^end\\|namespace' %s/lean/CollatzWitness.lean | tail -45; echo ---TAIL---; tail -30 %s/lean/CollatzWitness.lean; echo ---DU---; du -sm /datastore2/xavi-wg/math; echo ---STATE-TAIL---; tail -25 %s/STATE.md"%(LAB,LAB,LAB),shell=True,capture_output=True,text=True)
print(p.stdout[-3500:])
print(p.stderr[-300:])
