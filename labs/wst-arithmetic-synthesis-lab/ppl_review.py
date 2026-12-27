# SPDX-License-Identifier: MIT
"""WCAS Muse/source-review exchange. Candidate reviews never grant proof authority."""
import hashlib,json,os,re,sqlite3,time,uuid
from pathlib import Path
ROOT=Path(__file__).resolve().parent;STATE=ROOT/'recursive-state'
INBOX=STATE/'ppl-reviews';INBOX.mkdir(exist_ok=True)
def enc(x):return json.dumps(x,sort_keys=True,separators=(',',':'),ensure_ascii=False)
def sha(b):return hashlib.sha256(b).hexdigest()
def atomic(path,raw):
    t=path.with_name('.'+path.name+'.'+uuid.uuid4().hex+'.tmp')
    with t.open('w') as f:f.write(raw);f.flush();os.fsync(f.fileno())
    os.replace(t,path)
def init(db):
    db.executescript("""
    create table if not exists ppl_review_receipts(review_sha text primary key, followup_id text not null, state text not null, result text not null, observed real not null);
    create table if not exists ppl_obligation_edges(parent_followup text not null,child_job text not null,review_sha text not null,primary key(parent_followup,child_job));
    """)
def ingest(db,path):
    raw=path.read_bytes()
    if len(raw)>131072:raise ValueError('review too large')
    digest=sha(raw)
    if db.execute('select 1 from ppl_review_receipts where review_sha=?',(digest,)).fetchone():return
    x=json.loads(raw)
    keys={'schema','followup_id','statement_sha256','reviewer','source_review_artifact','source_review_sha256','verdict','hypotheses_and_gaps','next_obligations'}
    if set(x)!=keys or x['schema']!='wcas-ppl-source-review/v1':raise ValueError('review schema')
    if x['verdict'] not in ('relevance-rejected','candidate-lemma','unresolved'):raise ValueError('review verdict; no solved state')
    if not isinstance(x['reviewer'],str) or not x['reviewer'].strip():raise ValueError('reviewer label absent')
    if not isinstance(x['hypotheses_and_gaps'],str) or not x['hypotheses_and_gaps'].strip():raise ValueError('explicit hypotheses/gaps required')
    f=db.execute("select ppl_id,record_sha,statement_sha,evidence,state from ppl_followups where id=?",(x['followup_id'],)).fetchone()
    if not f or f[2]!=x['statement_sha256'] or f[4]!='awaiting-source-review':raise ValueError('unknown/stale/already handled followup')
    if not db.execute('select 1 from ppl_registry where id=? and record_sha=? and current=1',(f[0],f[1])).fetchone():raise ValueError('superseded catalogue')
    target=(ROOT/x['source_review_artifact']).resolve()
    if not target.is_relative_to(ROOT.resolve()) or not target.is_file() or target.stat().st_size>2*1024*1024:raise ValueError('artifact must be bounded lab-local file')
    if sha(target.read_bytes())!=x['source_review_sha256']:raise ValueError('artifact hash mismatch')
    obs=x['next_obligations']
    if not isinstance(obs,list) or len(obs)>3 or any(not isinstance(o,str) or not 10<=len(o)<=700 for o in obs):raise ValueError('bounded obligations')
    if x['verdict']=='candidate-lemma' and not obs:raise ValueError('candidate requires exact next obligations')
    if x['verdict']=='relevance-rejected' and obs:raise ValueError('rejected lead cannot expand')
    db.execute('begin immediate')
    try:
        for o in obs:
            q=' '.join(o.split())
            for scope in ('lab','books'):
                job=sha(enc([f[0],f[1],scope,q]).encode())
                db.execute("insert or ignore into ppl_obligations(job,ppl_id,record_sha,scope,query,state,updated,priority) values(?,?,?,?,?,'ready',?,1)",(job,f[0],f[1],scope,q,time.time()))
                db.execute('insert or ignore into ppl_obligation_edges values(?,?,?)',(x['followup_id'],job,digest))
        db.execute("update ppl_followups set state=? where id=? and state='awaiting-source-review'",('reviewed-'+x['verdict'],x['followup_id']))
        db.execute('insert into ppl_review_receipts values(?,?,?,?,?)',(digest,x['followup_id'],'candidate-review-only',enc({'review':x,'authority':'none','mathematical_claim':'not certified','external_submission':False}),time.time()))
        db.commit()
    except Exception:db.rollback();raise
def exchange(db):
    init(db); errors=[]
    # Skip already processed hashes; rejected files remain for Muse to correct.
    pending=0
    for p in sorted(INBOX.glob('*.json')):
        if p.stat().st_size>131072:errors.append({'file':p.name,'error':'review too large'});continue
        if db.execute('select 1 from ppl_review_receipts where review_sha=?',(sha(p.read_bytes()),)).fetchone():continue
        if pending>=4:break
        pending+=1
        try:ingest(db,p)
        except Exception as e:errors.append({'file':p.name,'error':str(e)[:180]})
    rows=db.execute("select f.id,f.ppl_id,f.statement_sha,f.proof_obligation,f.evidence from ppl_followups f join ppl_registry r on r.id=f.ppl_id and r.record_sha=f.record_sha and r.current=1 where f.state='awaiting-source-review' order by f.ppl_id,f.id limit 40").fetchall()
    records=[{'schema':'wcas-ppl-muse-review-request/v1','followup_id':i,'ppl_id':n,'statement_sha256':h,'obligation':json.loads(o),'source':json.loads(e),'authority':'none','external_submission':False} for i,n,h,o,e in rows]
    atomic(STATE/'ppl-muse-handoff.jsonl',''.join(enc(r)+'\n' for r in records))
    atomic(STATE/'ppl-review-status.json',enc({'queued_exports':len(records),'reviews_checked_this_tick':pending,'errors':errors,'authority':'none','observed':time.time()})+'\n')
