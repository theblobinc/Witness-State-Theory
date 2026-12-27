"""Standalone bounded launcher for an operator-pinned worker ZIP and request.
Standard library only until a private verified copy is passed to a child.
No arbitrary subprocess command, shell, dynamic host or untrusted code digest.
"""
import hashlib,json,os,re,resource,subprocess,sys,tempfile,time,socket
from pathlib import Path
MAX_BYTES=32_000_000
def sha(b):return hashlib.sha256(b).hexdigest()
def read(p):
    with open(p,"rb") as f:b=f.read(MAX_BYTES+1)
    if len(b)>MAX_BYTES:raise ValueError("size cap")
    return b
def pinned(b,digest):
    if not re.fullmatch("[0-9a-f]{64}",digest) or sha(b)!=digest:raise ValueError("digest mismatch")
    return b
def publish(p,b):
    fd,tmp=tempfile.mkstemp(prefix=".receipt-",dir=p.parent)
    try:
        with os.fdopen(fd,"wb") as f:f.write(b);f.flush();os.fsync(f.fileno())
        try:os.link(tmp,p)
        except FileExistsError:
            if read(p)!=b:raise ValueError("conflicting receipt")
        fd=os.open(p.parent,os.O_RDONLY)
        try:os.fsync(fd)
        finally:os.close(fd)
    finally:os.unlink(tmp)
def launch(root,ident,manifest_digest,package_digest,wall=60,cpu=45,memory_mib=2048):
    if not re.fullmatch("[0-9a-f]{16}-[0-9a-f]{16}",ident):raise ValueError("exchange id")
    if type(wall) is not int or not 1<=wall<=120 or type(cpu) is not int or not 1<=cpu<=120 or type(memory_mib) is not int or not 256<=memory_mib<=4096:raise ValueError("limits")
    root=Path(root).resolve();d=root/ident
    if not d.is_dir() or d.resolve()!=d:raise ValueError("exchange directory")
    m=json.loads(pinned(read(d/"manifest.json"),manifest_digest))
    if m["profile"]!="WSQIT-offline-worker-exchange-v1" or m["package_digest"]!=package_digest:raise ValueError("manifest")
    code=pinned(read(d/"worker.zip"),package_digest)
    req=pinned(read(d/"request.json"),m["request_digest"])
    # Work only from the verified private copy, not a mutable shared ZIP.
    with tempfile.TemporaryDirectory(prefix="wsqit-worker-") as temp:
        tmp=Path(temp);z=tmp/"worker.zip";z.write_bytes(code)
        def limits():
            resource.setrlimit(resource.RLIMIT_CPU,(cpu,cpu))
            resource.setrlimit(resource.RLIMIT_AS,(memory_mib*1024*1024,)*2)
            resource.setrlimit(resource.RLIMIT_FSIZE,(MAX_BYTES,MAX_BYTES))
            resource.setrlimit(resource.RLIMIT_CORE,(0,0))
        env={"PATH":"/usr/bin:/bin","LANG":"C.UTF-8","OPENBLAS_NUM_THREADS":"1","OMP_NUM_THREADS":"1","MKL_NUM_THREADS":"1"}
        entry="import sys;sys.path.insert(0,sys.argv[1]);from wsqit.task_worker_cli import main;main()"
        with open(tmp/"stdout","w+b") as out,open(tmp/"stderr","w+b") as err:
            start=time.time_ns()
            proc=subprocess.run(["/usr/bin/python3","-I","-c",entry,str(z)],input=req,stdout=out,stderr=err,
                cwd=tmp,env=env,preexec_fn=limits,timeout=wall,check=False)
            end=time.time_ns()
            if proc.returncode:raise ValueError("worker failed rc="+str(proc.returncode))
        result=read(tmp/"stdout")
        o=json.loads(result)
        if o["profile"]!="WSQIT-sparse-task-receipt-v1" or o["request_digest"]!=sha(req) or o["graph_digest"]!=m["graph_digest"]:raise ValueError("receipt identity")
        publish(d/"receipt.json",result)
        return {"host":socket.gethostname(),"receipt_digest":sha(result),"start_ns":start,"end_ns":end,"wall_limit":wall,"cpu_limit":cpu,"memory_mib":memory_mib}
if __name__=="__main__":
    if len(sys.argv)!=5:raise SystemExit("root id manifest package")
    print(json.dumps(launch(*sys.argv[1:]),sort_keys=True))
