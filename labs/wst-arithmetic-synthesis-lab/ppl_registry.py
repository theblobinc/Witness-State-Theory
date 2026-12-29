# SPDX-License-Identifier: MIT
"""Bounded prize-catalogue triage on WCAS's existing ledger. Retrieval is not proof."""
import argparse, datetime, fcntl, hashlib, json, os, re, sqlite3, subprocess, sys, time, uuid
from pathlib import Path
ROOT=Path(__file__).resolve().parent
STATE=ROOT/'recursive-state'; DB=STATE/'jobs.sqlite3'
# Canonical index: <repo>/corpus/corpus-index (as in motif_refresh.py / structural_v1.py).
# The former labs/corpus-index path never existed; see tests/test_ppl_registry_index.py.
INDEX=ROOT.parent.parent/'corpus'/'corpus-index'; STORE=INDEX/'store'
def index_available():
    return (INDEX/'query_index.py').is_file() and (STORE/'chunks_meta.jsonl').is_file()
CAT=ROOT/'PRIZE_PROBLEMS.md'
def enc(x):return json.dumps(x,sort_keys=True,separators=(',',':'),ensure_ascii=False)
def sha(x):return hashlib.sha256(x).hexdigest()
def atomic(p,v):
    t=p.with_name('.'+p.name+'.'+uuid.uuid4().hex+'.tmp')
    with t.open('w') as f: f.write(enc(v)+'\n');f.flush();os.fsync(f.fileno())
    os.replace(t,p)
def parse():
    s=CAT.read_text(); rows=[]
    parts=re.split(r'(?m)^### PPL (\d{3}) — (.+)$',s)
    for i in range(1,len(parts),3):
        n,title,body=parts[i:i+3]
        def field(p):
            m=re.search(p,body,re.M)
            if not m:raise ValueError((n,p))
            return m.group(1).strip()
        problem=field(r'^\*\*Problem:\*\* (.+)$')
        route=field(r'^- \*\*Research route:\*\* (.+)$')
        status=field(r'^- \*\*Working status:\*\* (.+)$')
        triage=field(r'^- \*\*Triage:\*\* (.+)$')
        reward=field(r'^- \*\*Listed reward:\*\* (.+)$')
        method=field(r'^\*\*Recursive research and exact exit condition:\*\* (.+)$')
        source=field(r'^\*\*Provenance / source to consult:\*\* (.+)$')
        d=dict(id=n,title=title,problem=problem,route=route,status=status,triage=triage,reward=reward,method=method,source=source)
        d['statement_sha256']=sha(enc([title,problem]).encode())
        d['record_sha256']=sha(enc(d).encode())
        d['hold']=any(x in triage for x in ('HOLD','REVIEW / BENCHMARK'))
        rows.append(d)
    if [r['id'] for r in rows]!=[f'{n:03}' for n in range(1,178)]:raise ValueError('catalogue missing/duplicate/out of order')
    return rows
def schema(db):
    db.executescript("""
    create table if not exists ppl_registry(id text not null,record_sha text not null,statement_sha text not null,record text not null,current integer not null, primary key(id,record_sha));
    create table if not exists ppl_obligations(job text primary key,ppl_id text not null,record_sha text not null, scope text not null,query text not null,state text not null,attempts integer default 0,lease text,expires real,result text,updated real,priority integer not null);
    create table if not exists ppl_followups(id text primary key,job text not null,ppl_id text not null,record_sha text not null,statement_sha text not null,proof_obligation text not null,evidence text not null,state text not null,authority text not null);
    """)
def scopes(r):
    if r['hold']:return ('lab','books')
    x=r['route'].lower()
    if 'langlands' in x:return ('langlands-handbook','lab','books')
    if 'memory stack' in x:return ('xavi-memory','lab','books')
    if 'collatz' in x:return ('lab','books','wcas-crosslab')
    if 'prize' in x:return ('lab','prize-programs','books')
    return ('lab','books','langlands-handbook')
def seed(db,rows):
    db.execute('begin immediate')
    for r in rows:
        db.execute('update ppl_registry set current=0 where id=? and record_sha<>?',(r['id'],r['record_sha256']))
        db.execute('insert or ignore into ppl_registry values(?,?,?,?,1)',(r['id'],r['record_sha256'],r['statement_sha256'],enc(r)))
        db.execute('update ppl_registry set current=1 where id=? and record_sha=?',(r['id'],r['record_sha256']))
        db.execute("update ppl_obligations set state='superseded',lease=null where ppl_id=? and record_sha<>? and state in ('ready','leased')",(r['id'],r['record_sha256']))
        pr=0 if r['triage'].startswith('A') else 1 if not r['hold'] else 2
        for scope in scopes(r):
            query=(r['title']+' '+r['problem'])[:700]
            job=sha(enc([r['id'],r['record_sha256'],scope,query]).encode())
            db.execute("insert or ignore into ppl_obligations(job,ppl_id,record_sha,scope,query,state,updated,priority) values(?,?,?,?,?,'ready',?,?)",(job,r['id'],r['record_sha256'],scope,query,time.time(),pr))
    db.execute("update ppl_obligations set state=case when attempts>=3 then 'failed' else 'ready' end,lease=null where state='leased' and expires<?",(time.time(),))
    # Self-repair: obligations that 'failed' only because the corpus index was
    # unreachable (missing chunks_meta.jsonl) were never attempted against the
    # index, so return them to ready with a clean attempt count. Genuine query
    # failures stay failed. The original error stays in result as provenance.
    db.execute("update ppl_obligations set state='ready',attempts=0,lease=null,updated=? where state='failed' and result like '%chunks_meta.jsonl%' and result like '%No such file or directory%'",(time.time(),))
    db.commit()
def meta_stamp():
    p=STORE/'chunks_meta.jsonl'; s=p.stat()
    return (s.st_dev,s.st_ino,s.st_size,s.st_mtime_ns)
def retrieve(scope,query):
    # Existing index only. Do not contend with ingestion; no additional private embedding service.
    if (STORE/'.cycle.lock').exists():raise RuntimeError('index writer present; defer')
    start=meta_stamp()
    p=subprocess.run([sys.executable,'-B',str(INDEX/'query_index.py'),query,'--corpus',scope,'--space','sketch','--k','8','--json'],cwd=INDEX,capture_output=True,text=True,timeout=45)
    if p.returncode:raise RuntimeError('index query failed: '+p.stderr[-300:])
    hits=[json.loads(l) for l in p.stdout.splitlines() if l.startswith('{')]
    wanted={(x['chunk_id'],x['source_path']):x for x in hits if Path(x['source_path']).name!='PRIZE_PROBLEMS.md'}
    result=[]
    with (STORE/'chunks_meta.jsonl').open() as f:
        for l in f:
            m=json.loads(l);key=(m['chunk_id'][:16],m['source_path'])
            if key not in wanted:continue
            if sha(m['text'].strip().encode())!=m['chunk_id']:raise ValueError('chunk content hash mismatch')
            h=wanted[key]
            result.append(dict(chunk_id=m['chunk_id'],source_path=m['source_path'],corpus=m['corpus'],kind=m['kind'],rank_score=str(h['score']),space=h['space']))
    if len(result)!=len(wanted) or meta_stamp()!=start or (STORE/'.cycle.lock').exists():raise RuntimeError('index changed during read; defer')
    return dict(references=result,index_metadata_stamp=list(start),scope=scope,query=query,authority='none',production_eligible=False,mathematical_claim='none',exact_content_identity_checked=True)
def tick(db):
    if (STORE/'.cycle.lock').exists():return 'deferred-index-writer'
    # Infrastructure preflight: a missing index is a deferral, not an attempt;
    # leasing first would burn attempts and eventually fail the obligation.
    if not index_available():return 'deferred-index-missing'
    db.execute('begin immediate')
    row=db.execute("select job,ppl_id,record_sha,scope,query from ppl_obligations where state='ready' order by priority,attempts,ppl_id,scope limit 1").fetchone()
    if not row:db.commit();return 'all initial retrievals exhausted'
    job,ppl,record_sha,scope,query=row; token=uuid.uuid4().hex
    db.execute("update ppl_obligations set state='leased',lease=?,expires=?,attempts=attempts+1,updated=? where job=?",(token,time.time()+180,time.time(),job));db.commit()
    try:
        result=retrieve(scope,query)
        db.execute('begin immediate')
        r=db.execute('select record,statement_sha from ppl_registry where id=? and record_sha=? and current=1',(ppl,record_sha)).fetchone()
        if not r:raise ValueError('catalogue changed during retrieval')
        record=json.loads(r[0]);statement_sha=r[1]
        if sha(enc([record['title'],record['problem']]).encode())!=statement_sha:raise ValueError('statement hash mismatch')
        q=db.execute("update ppl_obligations set state='retrieved',result=?,lease=null,updated=? where job=? and lease=?",(enc(result),time.time(),job,token))
        if q.rowcount!=1:raise RuntimeError('lease lost')
        # The recursive child is a concrete proof obligation, assigned to Muse/reviewer,
        # not a claimed solution or a synthetic mathematical result.
        for ref in result['references']:
            fid=sha(enc([job,ref['chunk_id'],'compare-source-to-exact-statement-v1']).encode())
            body={'task':'read original source and test applicability; identify exact lemma/hypotheses, gaps and independent proof or counterexample route','statement':record['problem'],'suggested_kernel':record['route'],'method':record['method'],'sponsor_status':record['status'],'proof_obligation':'derive a formally stated bridge or reject with reason','no_external_submission':True}
            db.execute("insert or ignore into ppl_followups values(?,?,?,?,?,?,?,'awaiting-source-review','none')",(fid,job,ppl,record_sha,statement_sha,enc(body),enc(ref)))
        db.commit();return f'PPL {ppl} {scope}: {len(result["references"])} source-bound leads (not proofs)'
    except Exception as e:
        db.rollback()
        db.execute("update ppl_obligations set state=case when attempts>=3 then 'failed' else 'ready' end,result=?,lease=null,updated=? where job=? and lease=?",(enc({'error':str(e)[:350]}),time.time(),job,token))
        db.commit();return 'retry/defer: '+str(e)[:250]
def status(db,message):
    now=time.time()
    v={'schema':'wcas-ppl-registry/v1','catalogue_sha256':sha(CAT.read_bytes()),'registered':db.execute('select count(*) from ppl_registry where current=1').fetchone()[0],'obligations':dict(db.execute('select state,count(*) from ppl_obligations group by state').fetchall()),'followups':dict(db.execute('select state,count(*) from ppl_followups group by state').fetchall()),'last_tick':message,'authority':'none','external_submission':False,'index':str(INDEX),'index_available':index_available(),'observed':now,'observed_utc':datetime.datetime.fromtimestamp(now,datetime.timezone.utc).isoformat()}
    atomic(STATE/'ppl-registry-status.json',v);print(enc(v),flush=True);return v
def main(seed_only=False):
    with (STATE/'ppl-registry.lock').open('a') as lock:
        try:fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        except BlockingIOError:return
        with sqlite3.connect(DB,timeout=20) as db:
            db.execute('pragma journal_mode=WAL');db.execute('pragma synchronous=FULL')
            schema(db);seed(db,parse())
            message='seed-only' if seed_only else tick(db)
            import ppl_review
            ppl_review.exchange(db)
            return status(db,message)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--seed-only',action='store_true');main(ap.parse_args().seed_only)
