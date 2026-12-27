"""Bounded resource-aware batch dispatcher for the offline worker exchange.

Capacity snapshots are operational estimates, not attestations. Assignment is
deterministic given a snapshot. This module never opens a network connection,
launches remote commands, or modifies the host configuration.
"""
import json,hashlib
from pathlib import Path
from dataclasses import dataclass
from .task_scheduler import Scheduler
from .worker_exchange import PROFILE,sha,publish,read,manifest
from .edge_witness import _raw
from .wst_scalar import word
import math
HOSTS=("tbi-production-3","tbi-production-4")
@dataclass(frozen=True)
class Capacity:
    host:str
    cpus:int
    load1:float
    memory_kib:int
    io_full:float
    def __post_init__(self):
        if self.host not in HOSTS or type(self.cpus) is not int or not 1<=self.cpus<=1024 or type(self.memory_kib) is not int or self.memory_kib<0:raise ValueError("capacity")
        if not math.isfinite(self.load1) or self.load1<0 or not math.isfinite(self.io_full) or not 0<=self.io_full<=100:raise ValueError("capacity metrics")
def choose(capacities,min_memory_kib=2*1024*1024,max_load_ratio=1.25,max_io_full=25.0):
    cs=tuple(capacities)
    if len({c.host for c in cs})!=len(cs):raise ValueError("duplicate host")
    if type(min_memory_kib) is not int or min_memory_kib<0 or not math.isfinite(max_load_ratio) or max_load_ratio<=0 or not math.isfinite(max_io_full) or not 0<=max_io_full<=100:raise ValueError("policy")
    eligible=[c for c in cs if c.memory_kib>=min_memory_kib and c.load1/c.cpus<=max_load_ratio and c.io_full<=max_io_full]
    # Prefer prod3 when eligible, then prod4; admission thresholds prevent
    # automatic dispatch to an overloaded or memory-starved candidate.
    return tuple(c.host for c in sorted(eligible,key=lambda c:HOSTS.index(c.host)))
def _atomic_private(path,b):
    publish(path,b)
def dispatch(local,exchange,package,capacities,seconds=900):
    """Issue at most one task per eligible host; caller runs returned jobs."""
    local=Path(local);exchange=Path(exchange)
    package=bytes(package);ph=sha(package)
    hosts=choose(capacities)
    s=Scheduler(local/"job.sqlite")
    jobs=[]
    try:
        for host in hosts:
            lease=s.lease(host,seconds)
            if lease is None:break
            # No token or scheduler path crosses the shared exchange.
            ident=sha(lease["request"])[:16]+"-"+sha(lease["token"].encode())[:16]
            directory=exchange/ident;directory.mkdir(mode=0o700,exist_ok=False)
            publish(directory/"worker.zip",package);publish(directory/"request.json",lease["request"])
            o=json.loads(lease["request"])
            m=_raw({"profile":PROFILE,"package_digest":ph,"request_digest":sha(lease["request"]),"graph_digest":o["graph_digest"]})
            publish(directory/"manifest.json",m)
            meta={"exchange_id":ident,"host":host,"task":lease["task"],"token":lease["token"],"manifest_digest":sha(m),"package_digest":ph,"request_digest":sha(lease["request"])}
            _atomic_private(local/(ident+".json"),_raw(meta))
            jobs.append({k:v for k,v in meta.items() if k!="token"})
    finally:s.close()
    return jobs
def collect(local,exchange,ident):
    """Collect one completed exchange. Scheduler replays before admission."""
    if type(ident) is not str or len(ident)!=33 or ident[16]!="-" or any(c not in "0123456789abcdef" for c in ident[:16]+ident[17:]):raise ValueError("exchange ID")
    local=Path(local);directory=Path(exchange)/ident
    meta=json.loads(read(local/(ident+".json")))
    if meta["exchange_id"]!=ident:raise ValueError("metadata identity")
    m=manifest(directory,meta["manifest_digest"])
    if sha(read(directory/"worker.zip"))!=meta["package_digest"] or sha(read(directory/"request.json"))!=meta["request_digest"]:raise ValueError("exchange changed")
    if m["package_digest"]!=meta["package_digest"] or m["request_digest"]!=meta["request_digest"]:raise ValueError("manifest mismatch")
    receipt=read(directory/"receipt.json")
    s=Scheduler(local/"job.sqlite")
    try:status=s.submit(meta["task"],meta["token"],receipt)
    finally:s.close()
    return {"task":meta["task"],"host":meta["host"],"status":status,"receipt_digest":sha(receipt)}
