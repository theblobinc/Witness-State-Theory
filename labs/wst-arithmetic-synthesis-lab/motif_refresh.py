# SPDX-License-Identifier: MIT
"""Refresh WCAS candidate motifs through the existing shared index owner/lock."""
import hashlib,json,subprocess,sys,time,os
from pathlib import Path
ROOT=Path(__file__).resolve().parent; INDEX=ROOT.parent.parent/'corpus'/'corpus-index'
STATE=ROOT/'recursive-state'; MANIFEST=ROOT/'witnesses/prize_programs_motif_handoff/meta.jsonl'
RECEIPT=STATE/'motif-index-receipt.json'
def read_sources():
    docs=sorted(STATE.glob('motif-*.md'))
    cross=sorted((STATE/'crosslab-evidence').glob('*.md'))
    src=[MANIFEST]+docs+cross
    stamp=hashlib.sha256(json.dumps([(str(p),hashlib.sha256(p.read_bytes()).hexdigest()) for p in src]).encode()).hexdigest()
    ids={json.loads(l)['chunk_id'] for l in MANIFEST.read_text().splitlines()}
    return stamp,ids,{str(p) for p in docs},{str(p) for p in cross}
def verify(ids,docs,cross):
    found=set();seen_docs=set();seen_cross=set();total=0;cross_count=0
    with (INDEX/'store/chunks_meta.jsonl').open() as f:
        for line in f:
            m=json.loads(line)
            if m.get('corpus')=='wcas-crosslab':
                assert m.get('kind')=='first-party-crosslab-bounded-evidence'
                cross_count+=1;seen_cross.add(m['source_path']);continue
            if m.get('corpus')!='wcas-motifs':continue
            assert m.get('kind')=='first-party-replay-candidate-motif'
            total+=1;found.add(m['chunk_id']);seen_docs.add(m['source_path'])
    return {'candidate_chunks':total,'manifest_total':len(ids),'manifest_visible':len(ids&found),'documents_total':len(docs),'documents_visible':len(docs&seen_docs),'missing_manifest_ids':sorted(ids-found),'missing_documents':sorted(docs-seen_docs),'crosslab_chunks':cross_count,'crosslab_documents_total':len(cross),'crosslab_documents_visible':len(cross&seen_cross),'missing_crosslab_documents':sorted(cross-seen_cross)}
def main():
    stamp,ids,docs,cross=read_sources()
    lock=INDEX/'store/.cycle.lock'
    if lock.exists():print('DEFERRED: shared index owner holds lock');return
    if RECEIPT.exists():
        r=json.loads(RECEIPT.read_text())
        if r.get('source_digest')==stamp and r.get('complete'):return
    result=subprocess.run([sys.executable,'-B',str(INDEX/'ingest_cycle.py'),'--wcas-motifs-only'],cwd=INDEX,capture_output=True,text=True,timeout=600)
    print(result.stdout[-1600:]);print(result.stderr[-1000:],file=sys.stderr)
    if result.returncode or 'INGEST_DONE' not in result.stdout:raise SystemExit(result.returncode or 0)
    verification=verify(ids,docs,cross)
    r={'time':time.time(),'source_digest':stamp,**verification}
    r['complete']=not r['missing_manifest_ids'] and not r['missing_documents'] and not r['missing_crosslab_documents']
    tmp=RECEIPT.with_suffix('.tmp');tmp.write_text(json.dumps(r,indent=2));os.replace(tmp,RECEIPT)
    print(json.dumps(r))
    if not r['complete']:raise SystemExit(1)
if __name__=='__main__':main()
