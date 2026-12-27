# SPDX-License-Identifier: MIT
"""Durable bounded WCAS campaign runner. Collector alone may promote."""
import ast,csv,fcntl,hashlib,io,json,os,signal,sqlite3,time,uuid
from pathlib import Path
from concurrent.futures import ProcessPoolExecutor
import pilot,synthesis_v2 as v2,joint_hub_pilot as hub,recursive_engines as eng,structural_v1 as structural
ROOT=pilot.ROOT;PRIZE=pilot.PRIZE;STATE=ROOT/'recursive-state';STATE.mkdir(exist_ok=True)
LANES=('shared','egraph','pairbound','egraph-wide','quotient','motif-orbit');REV='20261224-v1'
def enc(x):return json.dumps(x,separators=(',',':'),sort_keys=True)
def sha(x):return hashlib.sha256(x).hexdigest()
def ph(p):return sha(enc(p).encode())
# Reuse the existing independent replay function, without executing its historical import job.
node=next(n for n in ast.parse((ROOT/'audit_v2.py').read_text()).body if isinstance(n,ast.FunctionDef) and n.name=='replay')
exec(compile(ast.Module(body=[node],type_ignores=[]),str(ROOT/'audit_v2.py'),'exec'),globals())
def snapshot():
 raw=(PRIZE/'submissions/submission_best.csv').read_bytes()
 puzzles=(PRIZE/'data/puzzles.csv').read_bytes()
 ps={r['id']:r for r in csv.DictReader(io.StringIO(puzzles.decode()))}
 progs={r['id']:json.loads(r['program']) for r in csv.DictReader(io.StringIO(raw.decode()))}
 assert len(ps)==len(progs)==1000 and ps.keys()==progs.keys()
 return ps,progs,sha(puzzles),sha(raw)
def evaluate(args):
 lane,row,p=args
 def alarm(*_):raise TimeoutError('lane deadline')
 signal.signal(signal.SIGALRM,alarm);signal.alarm(25)
 try:
  s=json.loads(row['starting_values']);t=json.loads(row['targets']);L=int(row['value_limit'])
  stats={}
  if lane=='quotient':return {'stats':structural.quotient(s,t,L,p),'cost':len(p)}
  if lane=='pairbound':return {'stats':eng.pairbound(s,t,L),'cost':len(p)}
  if lane=='shared':
   old=v2.search;v2.search=hub.joint
   try:q,w=v2.sweep(s,t,L,p,(6,5,4,3),False)
   finally:v2.search=old
  elif lane=='egraph-wide':q,w=eng.symbolic(s,t,L,p,max_windows=4096,widths=(9,8,7))
  elif lane=='motif-orbit':
   q,w,stats=structural.orbit(s,t,L,p)
   if not stats.get('index_ready'):return {'deferred':True,'stats':stats}
  else:q,w=eng.symbolic(s,t,L,p)
  if len(q)<len(p):
   replay(row,q);assert pilot.okay(s,t,L,q)
   return {'candidate':q,'saved':len(p)-len(q),'witnesses':w,'stats':stats}
  return {'saved':0,'stats':stats}
 finally:signal.alarm(0)
def atomic(path,data):
 tmp=path.with_name('.'+path.name+'.'+uuid.uuid4().hex+'.tmp')
 with tmp.open('wb') as f:f.write(data);f.flush();os.fsync(f.fileno())
 try:
  os.link(tmp,path)
 except FileExistsError:
  if path.read_bytes()!=data:raise
 finally:tmp.unlink(missing_ok=True)
def publish(db,ps,progs,puzzle_hash,source):
 for job,i,result,oldhash in db.execute("select job,id,result,program_hash from tasks where state='done' and published=0 and puzzle_hash=?",(puzzle_hash,)).fetchall():
  a=json.loads(result);q=a.get('candidate')
  if q is not None and len(q)<len(progs[i]):
   row=ps[i];replay(row,q)
   assert pilot.okay(json.loads(row['starting_values']),json.loads(row['targets']),int(row['value_limit']),q)
   f=io.StringIO();w=csv.writer(f);w.writerow(['id','program']);w.writerow([i,enc(q)])
   payload=f.getvalue().encode();name='import-wcas-recursive-'+sha(payload)[:24]+'.csv'
   atomic(PRIZE/'workers'/name,payload)
   # Candidate provenance for the existing shared corpus scanner; accepted programs are
   # automatically ingested by its prize-programs lane. No second motif index.
   if a.get('witnesses'):
    md=('# WCAS candidate motif '+job+'\n\nStatus: exact replay passed; collector acceptance not asserted.\n\nPuzzle '+i+' input program '+oldhash+'; current incumbent snapshot '+source+'; candidate '+ph(q)+'; collector file '+name+'.\n\n'+'\n'.join(' - '+enc(x) for x in a['witnesses'][:12])+'\n').encode()
    atomic(STATE/('motif-'+job+'.md'),md)
  db.execute("update tasks set published=1 where job=?",(job,));db.commit()
def evaluate_scheduled(args,token):
 lane,row,program=args
 import sys,importlib
 adapter_dir=ROOT.parent.parent/'campaign'/'stateful_fleet'
 sys.path.insert(0,str(adapter_dir))
 diagnostic=lane in ('pairbound','quotient')
 candidate=lane in ('shared','egraph','egraph-wide','motif-orbit')
 if not diagnostic and not candidate:return evaluate(args)
 qualification_path=adapter_dir/(lane+'-canary-v1.json')
 if candidate and not qualification_path.is_file():return evaluate(args)
 try:
  qualification=json.loads(qualification_path.read_text())
  if qualification.get('status')!='verified' or qualification.get('production_write') is not False:raise RuntimeError('invalid qualification')
  if diagnostic:
   adapter=importlib.import_module('wcas_elastic_'+lane)
   if qualification.get('engine_sha256')!=adapter.digest(adapter.engine()):raise RuntimeError('engine needs requalification')
   result,receipt=getattr(adapter,'remote_'+lane)(row,program,token)
  else:
   import wcas_elastic_candidates as adapter
   packed=adapter.package(lane,row,program)
   hashes={k:v for k,v in packed[1].items() if not k.startswith('motif/')}
   if hashes!=qualification.get('source_hashes'):raise RuntimeError('candidate source needs requalification')
   result,receipt=adapter.remote(lane,row,program,token,packed)
 except Exception as e:
  return {'deferred':True,'stats':{'reason':'elastic evaluation unavailable','error':repr(e)[:300]}}
 result['elastic_execution']={k:receipt.get(k) for k in ('job_id','node','invocation_id','log_sha256','spec_sha256')}
 return result

def tick():
 lock=(STATE/'worker.lock').open('a');fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
 ps,progs,puzzle_hash,source=snapshot()
 db=sqlite3.connect(STATE/'jobs.sqlite3',timeout=10);db.execute('pragma journal_mode=WAL');db.execute('pragma synchronous=FULL')
 db.execute("""create table if not exists tasks(job text primary key,id text,lane text,puzzle_hash text,program_hash text,revision text,cost integer,state text default 'ready',attempts integer default 0,lease text,expires real,result text,published integer default 0)""")
 db.execute("create index if not exists queue on tasks(lane,state,cost)")
 db.execute("update tasks set state=case when attempts>=3 then 'failed' else 'ready' end,lease=null where state='leased' and expires<?",(time.time(),))
 current={}
 for i,p in progs.items():
  h=ph(p);current[i]=h
  for lane in LANES:
   key=sha(enc([puzzle_hash,i,h,lane,REV]).encode())[:32]
   db.execute("insert or ignore into tasks(job,id,lane,puzzle_hash,program_hash,revision,cost) values(?,?,?,?,?,?,?)",(key,i,lane,puzzle_hash,h,REV,len(p)))
 db.commit()
 publish(db,ps,progs,puzzle_hash,source)
 selected=[]
 db.execute('begin immediate')
 for lane in LANES:
  if lane=='motif-orbit' and (not (STATE/'motif-index-receipt.json').exists() or (structural.INDEX/'.cycle.lock').exists()):continue
  for job,i,h in db.execute("select job,id,program_hash from tasks where lane=? and state='ready' and revision=? and puzzle_hash=? order by attempts,cost desc,id",(lane,REV,puzzle_hash)).fetchall():
   if current.get(i)!=h:
    db.execute("update tasks set state='superseded' where job=?",(job,));continue
   token=uuid.uuid4().hex
   db.execute("update tasks set state='leased',lease=?,expires=?,attempts=attempts+1 where job=?",(token,time.time()+180,job))
   selected.append((job,i,lane,token));break
 db.commit();report=[]
 if selected:
  with ProcessPoolExecutor(max_workers=3) as pool:
   pending=[pool.submit(evaluate_scheduled,(lane,ps[i],progs[i]),token) for job,i,lane,token in selected]
   for (job,i,lane,token),f in zip(selected,pending):
    try:
     a=f.result()
     if a.get('deferred'):
      report.append({'id':i,'lane':lane,'deferred':True,'stats':a.get('stats',{})});db.execute("update tasks set state='ready',attempts=attempts-1,lease=null where job=? and lease=?",(job,token));db.commit();continue
     db.execute("update tasks set state='done',result=?,lease=null where job=? and lease=?",(enc(a),job,token))
     report.append({'id':i,'lane':lane,'saved':a.get('saved',0),'bound':a.get('stats',{}).get('bound'),'cost':len(progs[i])})
    except Exception as e:
     db.execute("update tasks set state=case when attempts>=3 then 'failed' else 'ready' end,result=?,lease=null where job=? and lease=?",(enc({'error':repr(e)}),job,token))
     report.append({'id':i,'lane':lane,'error':repr(e)})
    db.commit()
 ps2,progs2,hash2,source2=snapshot()
 if hash2==puzzle_hash:publish(db,ps2,progs2,hash2,source2)
 status={'time':time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime()),'revision':REV,'puzzles':puzzle_hash,'incumbent':source2,'score_observed':sum(map(len,progs2.values())),'results':report,'queue':db.execute("select lane,state,count(*) from tasks group by lane,state").fetchall()}
 tmp=STATE/'status.tmp';tmp.write_text(json.dumps(status,indent=2));os.replace(tmp,STATE/'status.json')
 print(enc(status),flush=True)
if __name__=='__main__':tick()
