#!/usr/bin/env python3
"""Stage one explicitly authorized source-pinned job; manifest committed last."""
import argparse,hashlib,json,os,pathlib,re,tempfile
def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('job_id');p.add_argument('--scope',required=True)
    p.add_argument('--source',type=pathlib.Path,action='append',required=True,help='Repeat in topological dependency order')
    p.add_argument('--audit',action='append',required=True,help='Repeat fully-qualified target declaration')
    p.add_argument('--root',type=pathlib.Path,default=pathlib.Path.home()/'.local/share/xavi/hodge-research-15m')
    a=p.parse_args()
    if not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9_-]{0,99}',a.job_id):p.error('bad job ID')
    if len(a.source)>12 or len({x.name for x in a.source})!=len(a.source) or len(set(a.audit))!=len(a.audit):p.error('duplicate/too many sources or audit declarations')
    q=a.root/'queue';q.mkdir(mode=0o700,parents=True,exist_ok=True)
    final=q/a.job_id
    if final.exists() or (a.root/'receipts'/(a.job_id+'.json')).exists():p.error('job already exists; use new ID for revised source')
    with tempfile.TemporaryDirectory(prefix='.stage-',dir=q) as tmp:
        temp=pathlib.Path(tmp);stage=temp/'ready';stage.mkdir(mode=0o700)
        m={'schema':'wst-hodge-research-job/v1','id':a.job_id,'source_scope':a.scope,'sources':[],'audit_names':a.audit}
        for f in a.source:
            if not f.is_file() or not re.fullmatch(r'[A-Za-z][A-Za-z0-9_]*\.lean',f.name) or f.stat().st_size>2_000_000:p.error('invalid source '+str(f))
            b=f.read_bytes();(stage/f.name).write_bytes(b);m['sources'].append({'name':f.name,'sha256':hashlib.sha256(b).hexdigest()})
        (stage/'manifest.json').write_text(json.dumps(m,indent=2,sort_keys=True)+'\n')
        if final.exists():p.error('concurrent enqueue conflict')
        os.rename(stage,final)
    print(final)
if __name__=='__main__':main()
