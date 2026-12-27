# SPDX-License-Identifier: MIT
"""Cross-lab bounded work on the existing WCAS SQLite/WAL ledger.
Existing Prize tasks and sibling lab release paths are untouched.
"""
import hashlib,json,os,sqlite3,time,uuid,signal,fcntl,sys
from pathlib import Path
from concurrent.futures import ProcessPoolExecutor
import crosslab_adapters as a
ROOT=a.ROOT;STATE=ROOT/'recursive-state';EVIDENCE=STATE/'crosslab-evidence';EVIDENCE.mkdir(exist_ok=True)
DB=STATE/'jobs.sqlite3';CONF=ROOT/'crosslab_enabled.json'
def enc(x):return json.dumps(x,sort_keys=True,separators=(',',':'),ensure_ascii=False)
def sha(x):return hashlib.sha256(x).hexdigest()
def fingerprint(name):
    paths=a.SOURCES[name]+[ROOT/'crosslab_adapters.py']
    return {str(p):sha(p.read_bytes()) for p in paths}
def atomic(path,data):
    tmp=path.with_name('.'+path.name+'.'+uuid.uuid4().hex+'.tmp')
    with tmp.open('wb') as f:f.write(data);f.flush();os.fsync(f.fileno())
    try:os.link(tmp,path)
    except FileExistsError:
        if path.read_bytes()!=data:raise
    finally:tmp.unlink(missing_ok=True)
def replace(path,data):
    tmp=path.with_name('.'+path.name+'.'+uuid.uuid4().hex+'.tmp');tmp.write_bytes(data);os.replace(tmp,path)
def run(task):
    name,case,source=task
    def alarm(*_):raise TimeoutError('crosslab lane deadline')
    signal.signal(signal.SIGALRM,alarm);signal.alarm(110)
    try:
        if fingerprint(name)!=source:raise ValueError('source drift before measurement')
        measured=a.ADAPTERS[name](case);raw=enc(measured).encode()
        if fingerprint(name)!=source:raise ValueError('source drift before revalidation')
        replay=a.ADAPTERS[name](case);r=enc(replay).encode()
        if raw!=r or fingerprint(name)!=source:raise ValueError('revalidation mismatch or source drift')
        return {'measurement':measured,'measurement_sha256':sha(raw),'fresh_revalidation_sha256':sha(r),'fresh_revalidation_passed':True,'declared_scope':'bounded deterministic laboratory experiment only','production_eligible':False,'authority':'none','source_hashes':source,'runtime':sys.version.split()[0]}
    finally:signal.alarm(0)
def run_scheduled(task,token):
    name,case,source=task
    import pathlib,sys,json
    d=pathlib.Path(__file__).resolve().parents[2]/"campaign"/"stateful_fleet"
    q=d/(name+"-crosslab-canary-v1.json")
    if not q.is_file():return run(task)
    try:
        qualification=json.loads(q.read_text())
        if qualification.get("status")!="verified" or qualification.get("source_hashes")!=source:return run(task)
        sys.path.insert(0,str(d))
        import crosslab_elastic as adapter
        env=adapter.package(name,case,source)
        if env["WST_CODE_SHA"]!=qualification.get("code_sha256"):return run(task)
        result,receipt=adapter.remote(name,case,source,token,env)
        result["elastic_execution"]={k:receipt.get(k) for k in ("job_id","node","spec_sha256","log_sha256")}
        return result
    except Exception as e:
        return {"__elastic_deferred":True,"error":repr(e)[:300]}

def publish(db):
    for jid,name,case,res in db.execute("select job,domain,case_id,result from cross_tasks where state='done' and published=0").fetchall():
        result=json.loads(res)
        assert result['fresh_revalidation_passed'] and result['authority']=='none'
        if fingerprint(name)!=result['source_hashes']:
            db.execute("update cross_tasks set state='superseded' where job=?",(jid,));db.commit();continue
        doc={'schema':'wcas-local-crosslab-evidence-v1','job':jid,'domain':name,'case':case,**result}
        atomic(EVIDENCE/(name+'-'+jid+'.json'),enc(doc).encode())
        compact={k:v for k,v in result['measurement'].items() if k not in ('before_graph','after_graph','examples')}
        text=f"# WCAS cross-lab bounded evidence: {name}\n\nJob {jid}; case {case}; source-bound local measurement and fresh deterministic revalidation. Authority none, production eligible false. Not a sibling-lab promotion, physical claim, or theorem outside declared scope.\n\nMeasurement SHA256 {result['measurement_sha256']}; revalidation SHA256 {result['fresh_revalidation_sha256']}.\n\n"+enc(compact)+'\n\nSource hashes: '+enc(result['source_hashes'])+'\n'
        atomic(EVIDENCE/(name+'-'+jid+'.md'),text.encode())
        db.execute('update cross_tasks set published=1 where job=?',(jid,));db.commit()
def tick():
    lock=(STATE/'crosslab.lock').open('a');fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    cfg=json.loads(CONF.read_text());enabled=tuple(cfg['enabled']);assert set(enabled)<=a.ADAPTERS.keys()
    db=sqlite3.connect(DB,timeout=20);db.execute('pragma journal_mode=WAL');db.execute('pragma synchronous=FULL')
    db.execute("""create table if not exists cross_tasks(job text primary key,domain text,case_id integer,source text,state text default 'ready',attempts int default 0,lease text,expires real,result text,published int default 0)""")
    db.execute("update cross_tasks set state=case when attempts>=3 then 'failed' else 'ready' end,lease=null where state='leased' and expires<?",(time.time(),))
    current={}
    for name in enabled:
        source=fingerprint(name);raw=enc(source);current[name]=raw
        db.execute("update cross_tasks set state='superseded' where domain=? and state='ready' and source<>?",(name,raw))
        for case in range(int(cfg['cases_per_source'])):
            jid=sha(enc([name,case,source]).encode())[:32]
            db.execute("insert or ignore into cross_tasks(job,domain,case_id,source) values(?,?,?,?)",(jid,name,case,raw))
    db.commit();publish(db)
    # Consume existing Router capacity as advisory, never as an execution or GPU lease.
    router=Path('/datastore4/xavi-wg/xavi-router/state/cluster-compute-capacity.json')
    capacity={'status':'unavailable','workers':1}
    try:
        j=json.loads(router.read_text());age=time.time()-router.stat().st_mtime
        n=j['nodes']['tbi-production-4']
        if 0<=age<=120 and j.get('authority')=='resource-advisory-only':
            capacity={'status':'fresh-advisory','snapshot_sha256':j.get('snapshot_sha256'),'age_seconds':int(age),'cpu_advisory':n.get('advisory_cpu_threads'),'memory_mib':n.get('advisory_memory_mib'),'workers':min(2,max(1,int(n.get('advisory_cpu_threads') or 0)))}
            if int(n.get('advisory_memory_mib') or 0)<2048:capacity['workers']=0
    except (OSError,ValueError,KeyError,TypeError):pass
    chosen=[]
    db.execute("begin immediate")
    for name in (enabled if capacity["workers"] else ()):
        row=db.execute("select job,case_id,source from cross_tasks where domain=? and state='ready' and source=? order by attempts,case_id limit 1",(name,current[name])).fetchone()
        if not row:continue
        jid,case,raw=row;token=uuid.uuid4().hex
        db.execute("update cross_tasks set state='leased',attempts=attempts+1,lease=?,expires=? where job=?",(token,time.time()+900,jid))
        chosen.append((jid,name,case,raw,token))
    db.commit();report=[]
    if chosen:
        with ProcessPoolExecutor(max_workers=capacity["workers"]) as pool:
            futures=[pool.submit(run_scheduled,(name,case,json.loads(raw)),token) for jid,name,case,raw,token in chosen]
            for (jid,name,case,raw,token),f in zip(chosen,futures):
                try:
                    result=f.result()
                    if result.get("__elastic_deferred"):
                        db.execute("update cross_tasks set state='ready',attempts=max(0,attempts-1),lease=null,result=? where job=? and lease=?",(enc(result),jid,token))
                        db.commit();report.append({"domain":name,"case":case,"state":"elastic-deferred","error":result["error"]})
                        continue
                    db.execute("update cross_tasks set state='done',result=?,lease=null where job=? and lease=?",(enc(result),jid,token))
                    report.append({'domain':name,'case':case,'state':'verified-bounded'})
                except Exception as e:
                    db.execute("update cross_tasks set state=case when attempts>=3 then 'failed' else 'ready' end,result=?,lease=null where job=? and lease=?",(enc({'error':repr(e)}),jid,token))
                    report.append({'domain':name,'case':case,'state':'retry-or-fail','error':repr(e)})
                db.commit();publish(db)
    publish(db)
    status={'time':time.time(),'enabled':enabled,'router_advisory':capacity,'results':report,'queue':db.execute("select domain,state,count(*) from cross_tasks group by domain,state").fetchall()}
    replace(STATE/'crosslab-status.json',json.dumps(status,indent=2).encode());print(enc(status),flush=True)
if __name__=='__main__':
    from wcas_lease import worker_guard
    with worker_guard() as lease:
        print('coordination:',lease,flush=True)
        tick()
    # Context lookup does not mutate mathematics, and failure is retriable.
    try:
        import crosslab_context
        crosslab_context.main()
    except Exception as exc:print('context lookup deferred:',repr(exc),flush=True)
    # Reuse this timer: bounded catalogue retrieval and native non-authoritative witness overlay.
    try:
        import ppl_registry
        ppl_registry.main()
    except Exception as exc:print('prize registry deferred:',repr(exc),flush=True)
    try:
        import duotronic_bridge
        duotronic_bridge.main()
    except Exception as exc:print('witness overlay deferred:',repr(exc),flush=True)


