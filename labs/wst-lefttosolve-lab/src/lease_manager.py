"""Local reservations only. They never acquire or renew upstream desk leases."""
import fcntl
import json
import os
import tempfile
import time
from pathlib import Path
from contextlib import contextmanager
from problem_discovery import problem_id

def write_json(path, value):
    path=Path(path)
    path.parent.mkdir(parents=True,exist_ok=True)
    fd,tmp=tempfile.mkstemp(prefix=".tmp-",dir=path.parent)
    try:
        with os.fdopen(fd,"w") as f:
            json.dump(value,f,indent=2,sort_keys=True)
            f.write("\n")
            f.flush()
            os.fsync(f.fileno())
        os.replace(tmp,path)
    finally:
        if os.path.exists(tmp): os.unlink(tmp)

@contextmanager
def locked(path, blocking=True):
    path=Path(path)
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("a") as f:
        fcntl.flock(f,fcntl.LOCK_EX | (0 if blocking else fcntl.LOCK_NB))
        yield

class LocalReservations:
    def __init__(self, root):
        self.root=Path(root)
    def modify(self, ident, worker, ttl=900, release=False, now=None):
        problem_id(ident)
        if not worker or len(worker)>100 or not 60<=ttl<=3600:
            raise ValueError("invalid owner or TTL")
        now=time.time() if now is None else now
        with locked(self.root/"reservations.lock"):
            p=self.root/"reservations.json"
            data=json.loads(p.read_text()) if p.exists() else {}
            row=data.get(ident)
            if row and row["expires"]>now and row["worker"]!=worker:
                raise ValueError("reserved by another worker")
            if release:
                if not row or row["worker"]!=worker:
                    raise ValueError("no owned reservation")
                del data[ident]
            else:
                data[ident]={"worker":worker,"expires":now+ttl,"scope":"local only"}
            write_json(p,data)
            return data.get(ident)
