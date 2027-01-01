import subprocess, hashlib, os

LAB = '/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-lefttosolve-lab'
SHARE = '/srv/xavi-recurrence-vm1-prepare/l2s-oma-mirror-20261231-r2'
REC = LAB + '/mirror/build.receipt'
EXPECTED_SHA = 'a0b3a071b6fc77a833abe26cb9c7160e017fd13970f8dd1741f3b19e429918b7'
EXPECTED_FILES = 285986


def note(s):
    f = open(REC, 'a')
    f.write(s + chr(10))
    f.close()


h = hashlib.sha256()
fh = open(SHARE + '/scanned-tree.tar', 'rb')
for chunk in iter(lambda: fh.read(4194304), b''):
    h.update(chunk)
fh.close()
note('tar_sha256=' + h.hexdigest())
note('tar_sha_match=%d' % (1 if h.hexdigest() == EXPECTED_SHA else 0))

staging = LAB + '/mirror/.staging-tree'
os.makedirs(staging, exist_ok=True)
log = open(LAB + '/mirror/build.log', 'w')
r = subprocess.run(['/usr/bin/tar', '-xf', SHARE + '/scanned-tree.tar', '-C', staging],
                   stdout=log, stderr=subprocess.STDOUT)
log.close()
note('extract_rc=%d' % r.returncode)

tree = staging + '/open-math-agents-main'
mf = open(LAB + '/mirror/manifest-check.log', 'w')
r = subprocess.run(['/usr/bin/sha256sum', '-c', SHARE + '/scanned-tree.manifest'],
                   cwd=tree, stdout=mf, stderr=subprocess.STDOUT)
mf.close()
note('manifest_rc=%d' % r.returncode)

n = 0
for root, dirs, files in os.walk(tree):
    n += len(files)
note('files=%d' % n)

if r.returncode == 0 and n == EXPECTED_FILES:
    os.rename(tree, LAB + '/open-math-agents')
    note('placed=1')
else:
    note('placed=0')
note('stage1_done=1')
