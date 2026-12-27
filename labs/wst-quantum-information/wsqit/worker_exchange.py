"""Small offline file exchange for a versioned witness worker pilot.
The caller supplies an independently obtained manifest digest. No service,
arbitrary command execution or worker authentication is provided.
"""
import hashlib,json,os,tempfile
from pathlib import Path
from .sparse_task_graph import LIMIT,worker
from .edge_witness import _raw
PROFILE="WSQIT-offline-worker-exchange-v1"
def sha(b):return hashlib.sha256(b).hexdigest()
def read(path,limit=LIMIT):
    with open(path,"rb") as f:b=f.read(limit+1)
    if len(b)>limit:raise ValueError("file size limit")
    return b
def publish(path,data):
    """Atomic exclusive publication; never replace a different existing object."""
    path=Path(path)
    fd,tmp=tempfile.mkstemp(prefix=".publish-",dir=path.parent)
    try:
        with os.fdopen(fd,"wb") as f:
            f.write(data);f.flush();os.fsync(f.fileno())
        try:os.link(tmp,path)
        except FileExistsError:
            if read(path)!=data:raise ValueError("conflicting published bytes")
        dfd=os.open(path.parent,os.O_RDONLY)
        try:os.fsync(dfd)
        finally:os.close(dfd)
    finally:os.unlink(tmp)
def manifest(path,expected):
    b=read(Path(path)/"manifest.json")
    if sha(b)!=expected:raise ValueError("manifest digest")
    o=json.loads(b)
    if _raw(o)!=b or o["profile"]!=PROFILE:raise ValueError("manifest format")
    return o
def run(path,expected):
    path=Path(path);o=manifest(path,expected)
    if sha(read(path/"worker.zip"))!=o["package_digest"]:raise ValueError("package digest")
    req=read(path/"request.json")
    if sha(req)!=o["request_digest"]:raise ValueError("request digest")
    result=worker(req);publish(path/"receipt.json",result)
    return sha(result)
