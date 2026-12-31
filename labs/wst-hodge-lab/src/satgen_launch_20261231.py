import subprocess, sys
base = sys.argv[1]
log = open(base + 'out/prod3.log', 'w')
p = subprocess.Popen(['/usr/bin/python3', base + 'driver.py', base + 'stage', base + 'out'],
                     stdout=log, stderr=subprocess.STDOUT, start_new_session=True)
print('PID', p.pid)
