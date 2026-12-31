import subprocess, sys
base = sys.argv[1]
log = open(base + 'out/vm1.log', 'w')
p = subprocess.Popen(['/usr/bin/python3', base + 'vm1_replica.py', base + 'out/vm1-replica-input.json', base + 'out/vm1-results.json'],
                     stdout=log, stderr=subprocess.STDOUT, start_new_session=True)
print('PID', p.pid)
