import os,sys,time,io,csv,hashlib,json,base64,gzip,fcntl
from pathlib import Path as P
sys.path.insert(0,'src')
from verifier import verify_program
os.umask(0o077)
lock=open('workers/promote.lock','a')
fcntl.flock(lock,fcntl.LOCK_EX)
def write(p,x):
 p=P(p); t=p.with_suffix('.fleet-tmp')
 with t.open('wb') as f:f.write(x);f.flush();os.fsync(f.fileno())
 t.replace(p)
def dump(p,x):write(p,json.dumps(x,separators=(',',':')).encode())
def sha(x):return hashlib.sha256(x).hexdigest()
puz={r['id']:(json.loads(r['starting_values']),json.loads(r['targets']),int(r['value_limit'])) for r in csv.DictReader(open('data/puzzles.csv'))}
assert set(puz)=={'scored_%04d'%i for i in range(1,1001)}
def valid(i,p):
 assert i in puz and verify_program(*puz[i],p)['valid']
def parse(raw,partial=False):
 t=csv.reader(io.StringIO(raw.decode('utf8')))
 assert next(t)==['id','program']
 rows={}
 for i,c in t:
  assert i not in rows and len(c.encode())<=131072
  rows[i]=json.loads(c);valid(i,rows[i])
 if partial: assert rows and set(rows)<=set(puz)
 else: assert set(rows)==set(puz)
 return rows
def score(rows):return sum(map(len,rows.values()))
main=P('submissions/submission_best.csv')
mirror=P('results/submission_best.csv')
base=main.read_bytes(); old=mirror.read_bytes()
best=parse(base)
def merge(rows):
 for i,p in rows.items():
  if len(p)<len(best[i]):
   valid(i,p);best[i]=p
print('source',score(best),sha(base)[:16],flush=True)
if old!=base:merge(parse(old))
shadow=P('workers/last-good.csv')
if shadow.exists() and shadow.read_bytes()!=base:merge(parse(shadow.read_bytes()))
def unpack(f,m):
 import re
 stem=f.name.split('_')[0]
 assert re.fullmatch('sync[0-9]+',stem) and 0<m['parts']<=2048
 def part(i):
  k=f.with_name('%s_part%03d.txt'%(stem,i))
  a=k.with_name(k.stem+'a.txt')
  if a.exists():return a.read_text()+a.with_name(k.stem+'b.txt').read_text()
  return k.read_text()
 encoded=''.join(map(part,range(m['parts'])))
 with gzip.GzipFile(fileobj=io.BytesIO(base64.b64decode(encoded))) as stream:
  data=stream.read(135000001)
 assert len(data)==m['raw_bytes']<=135000000 and sha(data)==m['raw_sha256']
 return data
ledger=P('workers/imports.json')
history=json.loads(ledger.read_bytes()) if ledger.exists() else {}
pending={}
def add(f,b,expected=None,partial=False):
 key=sha(b)
 if key in history and shadow.exists():return
 q=parse(b,partial)
 if expected is not None:assert score(q)==expected
 prior=score(best);merge(q)
 history[key]=dict(file=str(f),score=score(q),saved=prior-score(best),at=int(time.time()))
for folder in ['src','workers']:
 for f in sorted(P(folder).glob('sync[0-9]*_manifest.json')):
  try:
   m=json.loads(f.read_bytes())
   if m['raw_sha256'] not in history or not shadow.exists():add(f,unpack(f,m),m['total_instructions'])
  except Exception as e:pending[str(f)]=type(e).__name__

if 'init' in sys.argv:
 for f in sorted(P('src').glob('sync*_manifest.json')):
  key=f.name.split('_')[0]
  try:
   m=json.loads(f.read_text())
   def part(i):
    k='src/%s_part%03d'%(key,i)
    return P(k+'a.txt').read_text()+P(k+'b.txt').read_text() if P(k+'a.txt').exists() else P(k+'.txt').read_text()
   b=gzip.decompress(base64.b64decode(''.join(map(part,range(m['parts'])))))
   assert sha(b)==m['raw_sha256'] and len(b)==m['raw_bytes']
   q=parse(b);assert score(q)==m['total_instructions']
   merge(q);print(key,score(q),score(best),flush=True)
  except Exception as e:print(key,'skipped',repr(e)[:110],flush=True)
stats={}
for node in [1,3,4]:
 f=P('workers/node%d.json'%node)
 if not f.exists():continue
 d=json.loads(f.read_bytes());assert d['node']==node
 before=score(best)
 for i,p in d['best'].items():valid(i,p)
 merge(d['best'])
 stats[node]=[d['ts'],d['attempts'],d['valid'],d['errors'],len(d['best']),before-score(best)]
for f in P('workers').glob('import-*.csv'):
 try:add(f,f.read_bytes(),partial=True)
 except Exception as e:pending[str(f)]=type(e).__name__
out=io.StringIO();w=csv.writer(out);w.writerow(['id','program'])
for i in sorted(best):w.writerow([i,json.dumps(best[i],separators=(',',':'))])
raw=out.getvalue().encode()
assert parse(raw)==best
assert base==main.read_bytes() and old==mirror.read_bytes()
if 'init' in sys.argv:
 for name in ['incumbent.json','sync_receipt.json','submission_best.csv']:
  b=P('workers/pre-'+name)
  if not b.exists():write(b,P('results',name).read_bytes())
if raw!=base:
 b=P('workers/pre-fleet.csv')
 if not b.exists():write(b,base)
 write(main,raw)
if old!=raw:write(mirror,raw)
if not shadow.exists() or shadow.read_bytes()!=raw:write(shadow,raw)
dump(ledger,history)
dump('workers/pending.json',pending)
if base!=raw:
 with open('workers/gains.jsonl','a') as log:print(json.dumps([int(time.time()),score(best),sha(raw),stats]),file=log)
lens={i:len(p) for i,p in best.items()}
if 'init' in sys.argv:dump('workers/lengths.json',lens)
meta=dict(total_instructions=score(best),valid_puzzles=1000,raw_sha256=sha(raw),source='xavi-wg-fleet',verified_on='prod4',stamp=int(time.time()),nodes=stats)
dump('results/incumbent.json',dict(meta,per_puzzle=lens))
dump('results/sync_receipt.json',meta)
print(meta,flush=True)
