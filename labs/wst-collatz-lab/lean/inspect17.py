import pathlib, re
b = pathlib.Path('/datastore2/xavi-wg/math/wst-collatz-lab')
p = b/'lean/CollatzWitness.lean'
lines = p.read_text().splitlines()
print('total_lines', len(lines), 'bytes', p.stat().st_size)
for i,l in enumerate(lines,1):
    if re.match(r'\s*(def|theorem|lemma) ', l) or 'cumAOf' in l and ('def' in l or ':=' in l[:40]):
        print(i, l.strip()[:160])
print('---DEFS---')
for i,l in enumerate(lines,1):
    if any(k in l for k in ['def cumAOf','def SsumOf','def oddIt','def aOf','def T ','def strip','def count2']):
        for j in range(i-1, min(i+6, len(lines))):
            print(j+1, lines[j][:200])
        print('...')
import subprocess as sp
print(sp.run(['du','-sm','/datastore2/xavi-wg/math'],capture_output=True,text=True).stdout.strip())
print('STATE_BYTES', (b/'STATE.md').stat().st_size)
print('STATE_TAIL')
print('\n'.join((b/'STATE.md').read_text().splitlines()[-40:])[:3500])
