import subprocess

LAB = '/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-lefttosolve-lab'
REC = LAB + '/mirror/sync-manual.receipt'

log = open(LAB + '/mirror/sync-manual.log', 'w')
r = subprocess.run(['/usr/bin/timeout', '1200', '/bin/bash',
                    LAB + '/mirror/sync-open-math-agents.sh'],
                   stdout=log, stderr=subprocess.STDOUT)
log.close()

f = open(REC, 'w')
f.write('sync_rc=%d' % r.returncode + chr(10))
f.close()

tail = subprocess.run(['/usr/bin/tail', '-5', LAB + '/mirror/sync.log'],
                      capture_output=True, text=True)
f = open(REC, 'a')
f.write('sync_log_tail:' + chr(10) + tail.stdout)
f.close()

head = subprocess.run(['/usr/bin/git', '-C', LAB + '/open-math-agents',
                       'rev-parse', 'HEAD'], capture_output=True, text=True)
f = open(REC, 'a')
f.write('mirror_head=' + head.stdout.strip() + chr(10))
f.close()
