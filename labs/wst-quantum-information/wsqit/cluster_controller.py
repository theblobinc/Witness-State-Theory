"""Controller-wide lease accounting for registered local job journals.

All dispatches through this controller share an exclusive local flock.
Legacy dispatchers and external workloads are not governed by this registry.
No SSH or network service is started here.
"""
from dataclasses import dataclass
from pathlib import Path
from contextlib import contextmanager
import time,os,fcntl,json,hashlib,math
from .cluster_dispatch import Capacity,choose,dispatch,collect,HOSTS
from .task_scheduler import Scheduler
from .worker_exchange import publish,read
MAX_AGE=90
MAX_JOBS=32

@dataclass(frozen=True)
class Sample:
    capacity:Capacity
    measured_at:int
    def __post_init__(self):
        if not isinstance(self.capacity,Capacity) or type(self.measured_at) is not int or self.measured_at<0:raise ValueError("sample")
def fresh(samples,now,max_age=MAX_AGE):
    samples=tuple(samples)
    if type(now) is not int or now<0 or type(max_age) is not int or not 1<=max_age<=300:raise ValueError("clock or age")
    if any(not isinstance(s,Sample) for s in samples):raise ValueError("sample type")
    if len({s.capacity.host for s in samples})!=len(samples):raise ValueError("duplicate host")
    return tuple(s.capacity for s in samples if 0<=now-s.measured_at<=max_age)

class Controller:
    def __init__(self,root):
        self.root=Path(root).resolve()
        self.root.mkdir(mode=0o700,parents=True,exist_ok=True)
    @contextmanager
    def lock(self):
        with open(self.root/"controller.lock","a+b") as f:
            fcntl.flock(f,fcntl.LOCK_EX)
            try:yield
            finally:fcntl.flock(f,fcntl.LOCK_UN)
    def _registry(self):
        result={}
        for p in sorted(self.root.glob("job-*.json")):
            data=json.loads(read(p,4096))
            local=Path(data["local"]);exchange=Path(data["exchange"])
            ident=hashlib.sha256(str(local).encode()).hexdigest()
            if p.name!="job-"+ident+".json" or not local.is_absolute() or not exchange.is_absolute() or local.resolve()!=local or exchange.resolve()!=exchange:
                raise ValueError("registry identity")
            if not (local/"job.sqlite").is_file():raise ValueError("missing registered journal")
            result[ident]=(local,exchange)
        if len(result)>MAX_JOBS:raise ValueError("registry limit")
        return result
    def register(self,local,exchange):
        local=Path(local).resolve();exchange=Path(exchange).resolve()
        if not exchange.is_dir() or not (local/"job.sqlite").is_file():raise ValueError("job paths")
        ident=hashlib.sha256(str(local).encode()).hexdigest()
        with self.lock():
            reg=self._registry()
            if ident in reg:
                if reg[ident]!=(local,exchange):raise ValueError("registry conflict")
                return ident
            if len(reg)>=MAX_JOBS or any(e==exchange for _,e in reg.values()):raise ValueError("registry limit or shared exchange")
            s=Scheduler(local/"job.sqlite");s.close()
            publish(self.root/("job-"+ident+".json"),json.dumps({"local":str(local),"exchange":str(exchange)},sort_keys=True,separators=(",",":")).encode())
        return ident
    def _active(self,reg,now):
        active={h:[] for h in HOSTS}
        for ident,(local,_) in reg.items():
            s=Scheduler(local/"job.sqlite")
            try:
                for t,row in s.status(now).items():
                    if row["state"]=="leased":
                        if row["worker"] not in active:raise ValueError("unregistered worker")
                        active[row["worker"]].append((ident,t))
            finally:s.close()
        return active
    def active(self):
        with self.lock():return self._active(self._registry(),int(time.time()))
    def dispatch(self,ident,package,samples,seconds=900,max_age=MAX_AGE):
        with self.lock():
            reg=self._registry()
            if ident not in reg:raise ValueError("unknown job")
            now=int(time.time())
            active=self._active(reg,now)
            # Recheck freshness after replaying all journals. In-flight leases
            # reserve capacity until expiry, even if no request was published.
            caps=fresh(samples,int(time.time()),max_age)
            caps=tuple(c for c in caps if not active[c.host])
            local,exchange=reg[ident]
            return dispatch(local,exchange,package,caps,seconds)
    def collect(self,ident,exchange_id):
        with self.lock():
            reg=self._registry()
            if ident not in reg:raise ValueError("unknown job")
            return collect(*reg[ident],exchange_id)
