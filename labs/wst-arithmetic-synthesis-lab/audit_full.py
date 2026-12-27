# SPDX-License-Identifier: MIT
from pathlib import Path
import hashlib,csv,json
r=Path.cwd()/'full-benchmark'; b=r.parent.parent/'wst-prize-lab'
m=json.loads((r/'benchmarks/snapshot.json').read_text())
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
ps={x['id']:x for x in csv.DictReader((b/'data/puzzles.csv').open())}
assert sha(b/'data/puzzles.csv')==m['puzzles_sha256']
assert sha(b/'submissions/submission_best.csv')==m['source_sha256']
base={x['id']:len(json.loads(x['program'])) for x in csv.DictReader((b/'submissions/submission_best.csv').open())}
def independent(row,prog):
 s=json.loads(row['starting_values']); t=set(json.loads(row['targets'])); l=int(row['value_limit'])
 assert len(s)<=48 and all(type(v) is int and 1<=v<=l for v in s)
 assert len(prog)<=4096 and len(json.dumps(prog,separators=(',',':')).encode())<=131072
 regs=dict(enumerate(s)); covered=t.intersection(s)
 for ins in prog:
  assert type(ins) is list and len(ins)==4
  o,a,b,d=ins
  assert all(type(x) is int and 0<=x<48 for x in (a,b,d))
  x,y=regs[a],regs[b]
  if o=='+': z=x+y
  elif o=='-': z=x-y
  elif o=='*': z=x*y
  else:
   assert o=='/' and y and x%y==0
   z=x//y
  assert 1<=z<=l
  regs[d]=z
  if z in t: covered.add(z)
 assert covered==t
best={}; n=0
for w in (2,3):
 for x in json.loads((r/f'prize-candidates/window{w}.json').read_text()):
  assert x['source_sha256']==m['source_sha256'] and x['id'] in m['cohort']
  assert x['new_steps']==len(x['program'])<x['old_steps']==base[x['id']]
  independent(ps[x['id']],x['program']);n+=1
  pid=x['id']
  if pid not in best or x['new_steps']<best[pid]['new_steps']:best[pid]=x
out={'independent_replays':n,'unique_improved':len(best),'non_overlapping_saved':sum(x['old_steps']-x['new_steps'] for x in best.values()),'incumbent_sha_at_audit':sha(b/'submissions/submission_best.csv'),'source_sha256':m['source_sha256'],'promoted':False}
(r/'results/audit.json').write_text(json.dumps(out,indent=2))
(r/'prize-candidates/best_of_full.json').write_text(json.dumps(list(best.values()),separators=(',',':')))
with (r.parent/'STATE.md').open('a') as f:f.write('\nFull benchmark complete: '+json.dumps(out)+'\n')
print(json.dumps(out))
