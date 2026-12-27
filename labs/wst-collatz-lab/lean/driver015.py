import pathlib, subprocess, json, hashlib, sys
b = pathlib.Path('/datastore2/xavi-wg/math/wst-collatz-lab')
src = (b / 'lean/CollatzWitness.lean').read_text()
block = (b / 'lean/block015.txt').read_text()
lines = src.splitlines()
idx = max(i for i, l in enumerate(lines) if l.strip() == 'end CollatzLab')
new = '\n'.join(lines[:idx]) + '\n' + block + '\nend CollatzLab\n'
work = b / 'lean/Work015.lean'
work.write_text(new)
r = subprocess.run(['/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean', str(work)], capture_output=True, text=True, timeout=560)
out = (r.stdout + r.stderr).strip()
print('compile_rc', r.returncode)
print('work_bytes', len(new.encode()))
print('work_sha256_16', hashlib.sha256(new.encode()).hexdigest()[:16])
print('OUT_BEGIN')
print(out[:3500] if out else '(no output)')
print('OUT_END')
(b / 'data/lean_015_compile.log').write_text('compile_rc %d\n' % r.returncode + out + '\n')
if r.returncode == 0:
    (b / 'lean/CollatzWitness.lean').write_text(new)
    summ = dict(stage='lean_015', compile_rc=0, file_bytes=len(new.encode()),
                file_sha256_16=hashlib.sha256(new.encode()).hexdigest()[:16],
                theorems=['strip_of_odd015','count2_of_odd015','pow_three_pos015',
                          'aOf_eq_one015','T_eq015','ones_step015','ones_traj015',
                          'ones_aOf015','ones_endpoint015'])
    (b / 'data/lean_015_summary.json').write_text(json.dumps(summ, indent=1))
    print('PROMOTED', json.dumps(summ))
else:
    print('NOT_PROMOTED')
import subprocess as sp
print(sp.run(['du','-sm','/datastore2/xavi-wg/math'], capture_output=True, text=True).stdout.strip())
