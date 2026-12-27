"""Xavi WG prize lab, offline seeded search. One checkpoint writer per node."""
import os,time,json,csv,random,sys,concurrent.futures as cf
from pathlib import Path
from solver5 import solve_puzzle5
from verifier import verify_program
os.umask(0o077)
node=int(sys.argv[1])
slots=int(sys.argv[2])
stop=1801180740 # UTC competition cutoff
data={r['id']:(json.loads(r['starting_values']),json.loads(r['targets']),int(r['value_limit'])) for r in csv.DictReader(open('puzzles.csv'))}
assert len(data)==1000 and node in (1,3,4)
path=Path('/state/fleet.json')
state=json.loads(path.read_text()) if path.exists() else dict(node=node,cursor=0,attempts=0,valid=0,errors=0,best={},seeds={})
assert state['node']==node
def save():
 state.update(ts=int(time.time()),slots=slots)
 tmp=path.with_suffix('.tmp')
 with tmp.open('w') as f:
  json.dump(state,f,separators=(',',':'));f.flush();os.fsync(f.fileno())
 tmp.replace(path)
def solve(job):
 key,seed=job
 s,t,m=data[key]
 p=solve_puzzle5(s,t,m,time_budget=12,seed=seed)
 if p is not None and verify_program(s,t,m,p)['valid']:return p
def run():
 lengths=json.load(open('lengths.json'))
 ids=sorted(data,key=lambda i:(-lengths[i],i))
 save()
 with cf.ProcessPoolExecutor(slots) as pool:
  while time.time()<stop and not Path('/state/PAUSE').exists():
   a=state['cursor']
   jobs=[]
   for j in range(a,a+slots):
    idx=(3*j+{1:0,3:1,4:2}[node])%1000
    jobs.append((ids[idx],node*10**12+j))
   futures=[pool.submit(solve,j) for j in jobs]
   for (key,seed),future in zip(jobs,futures):
    try:p=future.result(timeout=90)
    except cf.TimeoutError:raise
    except Exception as e:
     print(key,type(e).__name__,flush=True);state['errors']+=1;continue
    if p is None:continue
    state['valid']+=1
    if len(p)<lengths[key] and (key not in state['best'] or len(p)<len(state['best'][key])):
     state['best'][key]=p;state['seeds'][key]=seed
   state['cursor']+=slots;state['attempts']+=slots;save()
   if a%120==0:print(node,state['cursor'],state['valid'],len(state['best']),flush=True)
if __name__=='__main__':run()
