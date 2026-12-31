"""Independent stdlib-only replica of the F3 membership test (vm1).
Reads the exported F3 echelon basis + sparse target rows, reduces each
target, and reports in-span / not-in-span per target. No numpy, no shared
code with the prod3 driver beyond the exported data."""
import sys, json
from pathlib import Path
inp = Path(sys.argv[1]); outp = Path(sys.argv[2])
data = json.loads(inp.read_text())
basis = {}
for j, s in data['basis'].items():
    basis[int(j)] = dict(zip(s['idx'], s['val']))
def reduce_in_span(row):
    r = dict(zip(row['idx'], row['val']))
    while r:
        j = min(r)
        if j not in basis:
            return False
        f = r[j]
        b = basis[j]
        for k, v in b.items():
            nv = (r.get(k, 0) - f * v) % 3
            if nv: r[k] = nv
            elif k in r: del r[k]
        r.pop(j, None)
    return True
res = [{'word': t['word'], 'sha256': t['sha256'], 'in_span_F3': reduce_in_span(t['row'])} for t in data['targets']]
outp.write_text(json.dumps({'node': 'vm1', 'targets_checked': len(res), 'results': res}))
print('vm1 replica DONE', len(res))
