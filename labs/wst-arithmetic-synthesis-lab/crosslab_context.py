# SPDX-License-Identifier: MIT
"""Read-only cross-lab context lookup; existing WG-FAISS index, no new index."""
import json,sqlite3,hashlib,subprocess,sys,time,fcntl
from pathlib import Path
ROOT=Path(__file__).resolve().parent;STATE=ROOT/'recursive-state'
# Canonical index: <repo>/corpus/corpus-index (as in motif_refresh.py / structural_v1.py).
INDEX=ROOT.parent.parent/'corpus'/'corpus-index';STORE=INDEX/'store'
TOPICS={
 'collatz-compose':('guarded affine recurrence composition integer valuations',('lab','books')),
 'duo-refinement':('witness blindness exact matrix rank center derived algebra invariant',('lab','langlands-handbook')),
 'quantum-compose':('functional rational germ operator distributivity exact expression graph',('lab','books')),
 'memory-retrieval':('witness gated memory candidate retrieval content identity',('xavi-memory','lab')),
 'local-quotient':('local fields valuations congruence division nonunit residue relation',('langlands-handbook','books')),
 'wst-witness':('typed zero collapse germ witness refinement evidence distinction',('lab','wcas-crosslab'))
}
def enc(x):return json.dumps(x,sort_keys=True,separators=(',',':'))
def main():
    guard=(STATE/'crosslab-context.lock').open('a')
    try:fcntl.flock(guard,fcntl.LOCK_EX|fcntl.LOCK_NB)
    except BlockingIOError:return
    if (STORE/'.cycle.lock').exists():print('context deferred: index writer');return
    if not (INDEX/'query_index.py').is_file() or not (STORE/'chunks_meta.jsonl').is_file():print('context deferred: index missing');return
    db=sqlite3.connect(STATE/'jobs.sqlite3',timeout=15)
    db.execute("""create table if not exists cross_context(job text,scope text,query text,result text,observed real,primary key(job,scope))""");db.commit()
    sources=db.execute("select job,domain from cross_tasks where state='done' and published=1 order by case_id,domain").fetchall()
    # One modest retrieval per tick, no repeat for completed source+scope.
    chosen=None
    for job,domain in sources:
        if domain not in TOPICS:continue
        query,scopes=TOPICS[domain]
        for scope in scopes:
            if not db.execute('select 1 from cross_context where job=? and scope=?',(job,scope)).fetchone():
                chosen=(job,domain,scope,query);break
        if chosen:break
    if not chosen:return
    job,domain,scope,query=chosen
    # Locate source chunk and verify returned chunk IDs in existing metadata.
    path=str(STATE/'crosslab-evidence'/(domain+'-'+job+'.md'))
    meta=STORE/'chunks_meta.jsonl';before=meta.stat()
    source_ids=[]
    with meta.open() as f:
        for l in f:
            m=json.loads(l)
            if m.get('corpus')=='wcas-crosslab' and m.get('source_path')==path:source_ids.append(m['chunk_id'])
    if not source_ids:print('context deferred: source receipt not indexed');return
    proc=subprocess.run([sys.executable,'-B',str(INDEX/'query_index.py'),query,'--corpus',scope,'--k','5','--json'],cwd=INDEX,capture_output=True,text=True,timeout=70)
    if proc.returncode:raise RuntimeError(proc.stderr[-500:])
    hits=[json.loads(l) for l in proc.stdout.splitlines() if l.startswith('{')]
    if not hits:raise ValueError('no scoped hits')
    keys={(x['chunk_id'],x['source_path']):x for x in hits};refs=[]
    with meta.open() as f:
        for l in f:
            m=json.loads(l);key=(m['chunk_id'][:16],m['source_path'])
            if key in keys:
                assert hashlib.sha256(m['text'].strip().encode()).hexdigest()==m['chunk_id']
                refs.append({'chunk_id':m['chunk_id'],'corpus':m['corpus'],'kind':m['kind'],'source_path':m['source_path'],'rank_score':str(keys[key]['score'])})
    after=meta.stat()
    if (STORE/'.cycle.lock').exists() or (before.st_mtime_ns,before.st_size)!=(after.st_mtime_ns,after.st_size):
        print('context deferred: index changed during readback');return
    if len(refs)!=len(keys):raise ValueError('readback mismatch')
    receipt={'source_chunk_ids':source_ids,'references':refs,'authority':'none','purpose':'ranking and research context only, not claim verification','domain':domain}
    db.execute('insert or ignore into cross_context values(?,?,?,?,?)',(job,scope,query,enc(receipt),time.time()));db.commit()
    print('cross-context',job,scope,len(refs),flush=True)
if __name__=='__main__':main()
