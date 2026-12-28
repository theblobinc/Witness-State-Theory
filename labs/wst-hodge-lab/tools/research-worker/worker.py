#!/usr/bin/env python3
"""Source-pinned, one-job-per-tick Lean qualification spool. No dynamic shell."""
import datetime,fcntl,hashlib,json,os,pathlib,re,subprocess,sys,tempfile,time
ROOT=pathlib.Path(__file__).resolve().parent
STANDARD={'propext','Classical.choice','Quot.sound'}
LEAN=pathlib.Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean'
LEAN_SHA='bf8d54e4714cc4b03d3f6bb34c83b7202b87e49c8bfcbff6895c085bb90ceb38'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def now(): return datetime.datetime.now(datetime.timezone.utc).isoformat()
def atomic(path,data):
    p=path.with_suffix('.tmp')
    with p.open('w') as f:
        json.dump(data,f,indent=2,sort_keys=True);f.write('\n');f.flush();os.fsync(f.fileno())
    os.replace(p,path)
def audit(s):
    out={}
    for line in s.splitlines():
        m=re.fullmatch(r"'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)",line)
        if m:
            if m[1] in out: raise ValueError('duplicate audit '+m[1])
            out[m[1]]=m[2].split(', ') if m[2] else []
    return out
def qualify(job,manifest):
    if manifest.get('schema')!='wst-hodge-research-job/v1' or manifest.get('id')!=job.name: raise ValueError('manifest identity')
    if not LEAN.is_file() or sha(LEAN)!=LEAN_SHA: raise ValueError('pinned Lean unavailable or hash mismatch')
    files=manifest['sources']; expected=manifest['audit_names']
    if not isinstance(files,list) or not 1<=len(files)<=12 or len(set(x['name'] for x in files))!=len(files):raise ValueError('source list')
    if len(set(expected))!=len(expected) or not expected:raise ValueError('expected audit names')
    wd=ROOT/'work'/job.name; wd.mkdir(exist_ok=True)
    src_hashes={}; logs=[]; modules=[]; deadline=time.monotonic()+600
    for item in files:
        name=item['name']
        if not re.fullmatch(r'[A-Za-z][A-Za-z0-9_]*\.lean',name):raise ValueError('invalid source name')
        f=job/name
        if not f.is_file() or f.is_symlink() or f.stat().st_size>2_000_000 or sha(f)!=item['sha256']:raise ValueError('source binding '+name)
        src_hashes[name]=sha(f);(wd/name).write_bytes(f.read_bytes())
    for item in files:
        name=item['name']; f=wd/name; o=wd/(f.stem+'.olean')
        if o.exists():o.unlink()
        remaining=min(180,int(deadline-time.monotonic()))
        if remaining<1:raise TimeoutError('job deadline')
        t=time.monotonic()
        env={**os.environ,'LEAN_PATH':str(wd)}
        p=subprocess.run([str(LEAN),'-o',str(o),str(f)],cwd=wd,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,timeout=remaining)
        output=p.stdout; log=wd/(f.stem+'.log');log.write_text(output)
        modules.append({'source':name,'source_sha256':src_hashes[name],'returncode':p.returncode,'seconds':time.monotonic()-t,'olean_sha256':sha(o) if o.is_file() else None,'log_sha256':sha(log)})
        logs.append(output)
        if p.returncode!=0 or not o.is_file():break
    # Dependencies may print their own audits; only manifest names from the target count,
    # but unexpected nonstandard axioms anywhere fail closed.
    all_a=audit('\n'.join(logs)); missing=sorted(set(expected)-set(all_a)); unexpected=sorted({a for v in all_a.values() for a in v if a not in STANDARD})
    valid=len(modules)==len(files) and all(x['returncode']==0 and x['olean_sha256'] for x in modules) and not missing and not unexpected
    return {'status':'qualified' if valid else 'failed','qualified':valid,'source_sha256':src_hashes,'lean_sha256':LEAN_SHA,'modules':modules,'axiom_audit':{'passed':valid,'expected_count':len(expected),'missing':missing,'unexpected_axioms':unexpected,'axioms':{k:all_a[k] for k in expected if k in all_a}},'work_dir':str(wd)}
def main():
    for d in ['queue','receipts','work']: (ROOT/d).mkdir(exist_ok=True)
    with (ROOT/'worker.lock').open('w') as lk:
        try:fcntl.flock(lk,fcntl.LOCK_EX|fcntl.LOCK_NB)
        except BlockingIOError: print('busy: previous worker invocation');return 0
        for job in sorted((ROOT/'queue').iterdir()):
            if not job.is_dir() or job.is_symlink() or not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9_-]{0,99}',job.name):continue
            mf=job/'manifest.json'; receipt=ROOT/'receipts'/(job.name+'.json')
            if receipt.exists() or not mf.is_file() or mf.is_symlink():continue
            started=now()
            try:
                m=json.loads(mf.read_text()); out=qualify(job,m)
            except Exception as e:out={'status':'blocked' if isinstance(e,ValueError) else 'failed','qualified':False,'error':type(e).__name__+': '+str(e)}
            out.update(schema='wst-hodge-research-receipt/v1',job_id=job.name,started=started,finished=now(),manifest_sha256=sha(mf))
            atomic(receipt,out)
            atomic(ROOT/'last-run.json',{'time':now(),'job_id':job.name,'status':out['status'],'receipt':str(receipt),'receipt_sha256':sha(receipt)})
            print(job.name,out['status']);return 0
        atomic(ROOT/'last-run.json',{'time':now(),'status':'idle','reason':'No approved unreceipted job'})
        print('idle: no approved unreceipted job');return 0
if __name__=='__main__':sys.exit(main())
