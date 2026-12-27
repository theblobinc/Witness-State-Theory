# SPDX-License-Identifier: MIT
"""Independent exact replay and collector-compatible diff handoff for WCAS v2."""
import csv,json,hashlib,io,os,tempfile
from pathlib import Path
r=Path(__file__).resolve().parent;b=r.parent/'wst-prize-lab';d=r/'v2-benchmark'
m=json.loads((d/'snapshot.json').read_text())
def sha(b):return hashlib.sha256(b).hexdigest()
raw=(b/'data/puzzles.csv').read_bytes();assert sha(raw)==m['puzzles_sha256']
ps={x['id']:x for x in csv.DictReader(io.StringIO(raw.decode()))}
latest=(b/'submissions/submission_best.csv').read_bytes()
base={x['id']:json.loads(x['program']) for x in csv.DictReader(io.StringIO(latest.decode()))}
assert len(base)==1000 and set(base)==set(ps)
def replay(row,prog):
 s=json.loads(row['starting_values']);t=set(json.loads(row['targets']));l=int(row['value_limit'])
 assert len(s)<=48 and all(type(v) is int and 1<=v<=l for v in s)
 assert len(prog)<=4096 and len(json.dumps(prog,separators=(',',':')).encode())<=131072
 regs=dict(enumerate(s));covered=t.intersection(s)
 for ins in prog:
  assert type(ins) is list and len(ins)==4
  o,a,b,d=ins
  assert all(type(x) is int and 0<=x<48 for x in (a,b,d))
  x,y=regs[a],regs[b]
  if o=='+':z=x+y
  elif o=='-':z=x-y
  elif o=='*':z=x*y
  else:
   assert o=='/' and y and x%y==0
   z=x//y
  assert 1<=z<=l
  regs[d]=z
  if z in t:covered.add(z)
 assert covered==t
prior={x['id']:x['new_steps'] for x in json.loads((r/'full-benchmark/prize-candidates/best_of_full.json').read_text()) if x['source_sha256']==m['source_sha256']}
best={};checked=0;lanes=[]
for lane in ('observed','inverse'):
 f=d/f'{lane}.json'; receipt=d/f'{lane}_receipt.json'
 if not f.exists() or not receipt.exists():continue
 lanes.append(lane)
 for x in json.loads(f.read_text()):
  pid=x['id'];assert x['source_sha256']==m['source_sha256'] and pid in ps
  assert len(x['program'])==x['new_steps']<=x['seed_steps']<=x['old_steps']
  replay(ps[pid],x['program']);checked+=1
  if pid not in best or len(x['program'])<len(best[pid]['program']):best[pid]=x
assert lanes
# Do not duplicate v1 handoff: publish only new winners beating v1 and current incumbent.
diff={}
for pid,x in best.items():
 if x['new_steps']<min(prior.get(pid,x['old_steps']),len(base[pid])):
  replay(ps[pid],base[pid]);diff[pid]=x['program']
buf=io.StringIO();w=csv.writer(buf);w.writerow(['id','program'])
for pid,prog in sorted(diff.items()):w.writerow([pid,json.dumps(prog,separators=(',',':'))])
payload=buf.getvalue().encode(); h=sha(payload)
name=f'import-wcas-v2-{h[:16]}.csv';file=d/name
file.write_bytes(payload)
out={'lanes':lanes,'independent_replays':checked,'new_diff_rows':len(diff),'saved_vs_current':sum(len(base[i])-len(q) for i,q in diff.items()),'saved_vs_v1':sum(prior.get(i,best[i]['old_steps'])-len(q) for i,q in diff.items()),'collector_file':name,'csv_sha256':h,'incumbent_sha_at_audit':sha(latest),'collector_acceptance':'pending'}
if diff:
 # Atomic no-overwrite handoff, only in collector's declared import namespace.
 p=b/'workers'/name
 fd,tmp=tempfile.mkstemp(prefix='.wcas-',dir=p.parent)
 try:
  with os.fdopen(fd,'wb') as f:f.write(payload);f.flush();os.fsync(f.fileno())
  try:os.link(tmp,p)
  except FileExistsError:assert p.read_bytes()==payload
 finally:os.unlink(tmp)
 assert p.read_bytes()==payload
 out['staged']=str(p)
(d/'collector_handoff.json').write_text(json.dumps(out,indent=2))
print(json.dumps(out))
