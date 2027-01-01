import subprocess, os

LAB = '/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-lefttosolve-lab'
MIRROR = LAB + '/open-math-agents'
REC = LAB + '/mirror/gitbuild.receipt'
LOG = open(LAB + '/mirror/gitbuild.log', 'w')
UPSTREAM = '4ca53ada7e27598f1e6e8f37b59fa2769a379a42'


def note(s):
    f = open(REC, 'a')
    f.write(s + chr(10))
    f.close()


def run(args):
    r = subprocess.run(args, cwd=MIRROR, stdout=LOG, stderr=subprocess.STDOUT)
    LOG.flush()
    return r.returncode


rc = run(['/usr/bin/git', 'init', '-b', 'main'])
if rc != 0:
    rc = run(['/usr/bin/git', 'init'])
    rc2 = run(['/usr/bin/git', 'symbolic-ref', 'HEAD', 'refs/heads/main'])
    note('init_fallback_rc=%d' % rc2)
note('init_rc=%d' % rc)
note('config_hooks_rc=%d' % run(['/usr/bin/git', 'config', 'core.hooksPath', '/dev/null']))
run(['/usr/bin/git', 'config', 'user.name', 'l2s mirror (tbi)'])
run(['/usr/bin/git', 'config', 'user.email', 'mirror@localhost'])
note('remote_rc=%d' % run(['/usr/bin/git', 'remote', 'add', 'origin',
                            'https://github.com/lefttosolve2/open-math-agents']))
note('add_rc=%d' % run(['/usr/bin/git', 'add', '--force', '-A']))
msg = ('Mirror baseline: upstream lefttosolve2/open-math-agents main @ ' + UPSTREAM +
       ' (codeload tarball baseline, Dec 31 2026; synthetic initial commit - tree '
       'identical to that upstream commit, no upstream history)')
note('commit_rc=%d' % run(['/usr/bin/git', 'commit', '-m', msg]))

out = subprocess.run(['/usr/bin/git', 'rev-parse', 'HEAD'], cwd=MIRROR,
                     capture_output=True, text=True)
note('head=' + out.stdout.strip())
out = subprocess.run(['/usr/bin/git', 'status', '--porcelain'], cwd=MIRROR,
                     capture_output=True, text=True)
note('porcelain_lines=%d' % len([l for l in out.stdout.splitlines() if l.strip()]))
out = subprocess.run(['/usr/bin/git', 'config', 'core.hooksPath'], cwd=MIRROR,
                     capture_output=True, text=True)
note('hooksPath=' + out.stdout.strip())
LOG.close()
note('gitbuild_done=1')
