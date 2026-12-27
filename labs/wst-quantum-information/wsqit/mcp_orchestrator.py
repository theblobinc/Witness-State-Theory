"""Durable exact-operation bridge for controller-issued worker leases.

This generates fixed MCP registration/start arguments, and imports observations
from the operator's authenticated MCP channel. It never calls MCP itself.
One registry, one orchestration entry point; unresolved launch intents block
further dispatch on their host until reconciled. No automatic resubmission.
"""
import hashlib,json,re,time
from pathlib import Path
from contextlib import contextmanager
import fcntl
from .cluster_controller import Controller
from .cluster_dispatch import HOSTS
from .worker_exchange import sha,read,publish,manifest
from .edge_witness import _raw
from .task_scheduler import Scheduler
SHARED="/srv/xavi-runtime-storage"
REMOTE="/mnt/store/xavi-storage/.nfs-exports/xavi-runtime"
PROJECT="wst-quantum-information"
CONVERSATION="chatgpt-wst-geometry-20261212"
def hexword(x,n):
    return isinstance(x,str) and re.fullmatch("[0-9a-f]{"+str(n)+"}",x) is not None
def exchange_id(x):return isinstance(x,str) and re.fullmatch("[0-9a-f]{16}-[0-9a-f]{16}",x) is not None
def _quote(x):return "'"+x.replace("'","'\"'\"'")+"'"
def _spec(meta,exchange,job):
    host=meta["host"];ident=meta["exchange_id"]
    if host not in HOSTS or not exchange_id(ident) or not hexword(job,64):raise ValueError("identity")
    if any(not hexword(meta[k],64) for k in ("manifest_digest","package_digest","request_digest")):raise ValueError("digest")
    rel=Path(exchange).relative_to(SHARED)
    if len(rel.parts)!=1 or not re.fullmatch("wst-quantum-information-[a-z0-9-]+",rel.name):raise ValueError("exchange root")
    root=str(Path(REMOTE if host==HOSTS[0] else SHARED)/rel)
    digest=meta["package_digest"];m=meta["manifest_digest"]
    # No caller-supplied shell or code: all variable literals are validated.
    code=("import io,zipfile,hashlib,pathlib,json; root="+json.dumps(root)+"; ident="+json.dumps(ident)
       +"; digest="+json.dumps(digest)+"; p=pathlib.Path(root)/ident/'worker.zip'; f=p.open('rb'); b=f.read(32000001); f.close(); "
       +"assert len(b)<=32000000 and hashlib.sha256(b).hexdigest()==digest; z=zipfile.ZipFile(io.BytesIO(b)); ns={'__name__':'pinned_launcher'}; "
       +"exec(compile(z.read('wsqit/bounded_worker.py'),'bounded_worker.py','exec'),ns); print(json.dumps(ns['launch'](root,ident,"
       +json.dumps(m)+",digest),sort_keys=True))")
    name="wsqit-task-"+ident
    bind={"job":job,"exchange":str(exchange),"task":meta["task"],"host":host,"exchange_id":ident,
          "manifest_digest":m,"package_digest":digest,"request_digest":meta["request_digest"]}
    identity=sha(_raw(bind))
    return {"profile":"WSQIT-mcp-launch-intent-v1","binding":bind,
      "registration":{"name":name,"title":"WSQIT fixed worker task","description":"Digest-pinned witness worker; bounded process; one receipt.",
      "argv":["/usr/bin/ssh","-o","BatchMode=yes","-o","ConnectTimeout=8","-o","StrictHostKeyChecking=yes",
        "xavi-prod3-mcp" if host==HOSTS[0] else "xavi-prod4-mcp","/usr/bin/python3 -I -c "+_quote(code)],
      "cwd":"/srv/xavi-auth","timeout":85,"mutating":True,"resources":["wsqit:exchange:"+ident],
      "project_key":PROJECT,"work_title":"Exact witness worker execution","invocation_id":sha((identity+":register").encode())[:32],
      "conversation_id":CONVERSATION,"conversation_source":"chatgpt"},
      "start":{"name":name,"timeout":85,"invocation_id":sha((identity+":start").encode())[:32],
        "conversation_id":CONVERSATION,"conversation_source":"chatgpt"}}
class Orchestrator:
    def __init__(self,controller):
        self.controller=controller;self.root=controller.root/"mcp-launches";self.root.mkdir(mode=0o700,exist_ok=True)
    @contextmanager
    def lock(self):
        with open(self.root/"orchestrator.lock","a+b") as f:
            fcntl.flock(f,fcntl.LOCK_EX)
            try:yield
            finally:fcntl.flock(f,fcntl.LOCK_UN)
    def _path(self,ident,event):
        if not exchange_id(ident):raise ValueError("exchange id")
        return self.root/(ident+"."+event+".json")
    def _put(self,ident,event,o):publish(self._path(ident,event),_raw(o))
    def _get(self,ident,event):
        p=self._path(ident,event)
        return json.loads(read(p)) if p.exists() else None
    def _stage(self,job,ident):
        reg=self.controller._registry()
        if job not in reg:raise ValueError("unknown job")
        local,exchange=reg[job]
        meta=json.loads(read(local/(ident+".json")))
        if meta["exchange_id"]!=ident:raise ValueError("metadata identity")
        o=_spec(meta,exchange,job)
        m=manifest(exchange/ident,meta["manifest_digest"])
        if m["request_digest"]!=meta["request_digest"] or m["package_digest"]!=meta["package_digest"]:raise ValueError("manifest identity")
        if sha(read(exchange/ident/"worker.zip"))!=meta["package_digest"] or sha(read(exchange/ident/"request.json"))!=meta["request_digest"]:raise ValueError("exchange digest")
        s=Scheduler(local/"job.sqlite")
        try:
            row=s.db.execute("SELECT token,worker,expires,receipt FROM task WHERE id=?",(meta["task"],)).fetchone()
            if row is None or row[0]!=meta["token"] or row[1]!=meta["host"] or row[2]<=int(time.time()) or row[3] is not None:raise ValueError("lease no longer active")
        finally:s.close()
        self._put(ident,"intent",o)
        return o
    def stage(self,job,ident):
        with self.lock():
            old=self._get(ident,"intent")
            if old is not None:
                if old["binding"]["job"]!=job:raise ValueError("intent job mismatch")
                return old
            return self._stage(job,ident)
    def unresolved_hosts(self):
        hosts=set()
        for p in self.root.glob("*.intent.json"):
            ident=p.name.split(".")[0]
            if self._get(ident,"terminal") is None:hosts.add(self._get(ident,"intent")["binding"]["host"])
        return hosts
    def dispatch(self,job,package,samples,seconds=900):
        with self.lock():
            blocked=self.unresolved_hosts()
            jobs=self.controller.dispatch(job,package,tuple(s for s in samples if s.capacity.host not in blocked),seconds)
            return [self._stage(job,j["exchange_id"]) for j in jobs]
    def registration_observed(self,ident,result):
        with self.lock():
            o=self._get(ident,"intent")
            if o is None or result.get("ok") is not True or result.get("name")!=o["registration"]["name"]:raise ValueError("registration identity")
            c=result.get("command",{})
            for key in ("argv","cwd","timeout","mutating","resources"):
                if c.get(key)!=o["registration"][key]:raise ValueError("registered command mismatch")
            self._put(ident,"registered",{"name":result["name"],"registration_digest":sha(_raw(o["registration"]))})
    def start_arguments(self,ident):
        with self.lock():
            o=self._get(ident,"intent")
            if o is None or self._get(ident,"registered") is None or self._get(ident,"terminal") is not None:raise ValueError("not startable")
            # Durable before returning the exact invocation. On uncertainty,
            # reconcile that invocation, never allocate a new identity.
            self._put(ident,"start-intent",o["start"])
            return o["start"]
    def _launch(self,ident,result):
        o=self._get(ident,"intent");s=self._get(ident,"start-intent")
        if o is None or s is None or result.get("name")!=s["name"]:raise ValueError("launch identity")
        jid=result.get("job_id")
        if not isinstance(jid,str) or not re.fullmatch("[0-9]{8}T[0-9]{6}Z-[0-9a-f]{10}",jid):raise ValueError("job id")
        b=result.get("launch_binding",{})
        if b.get("invocation_id")!=s["invocation_id"] or not hexword(b.get("operation_digest"),64) or not hexword(b.get("challenge"),64):raise ValueError("launch binding")
        if not isinstance(b.get("action_id"),str) or not b["action_id"]:raise ValueError("action identity")
        record={"name":s["name"],"job_id":jid,"launch_binding":b}
        self._put(ident,"launched",record)
        return record
    def launch_observed(self,ident,result):
        with self.lock():return self._launch(ident,result)
    def terminal_observed(self,ident,status,stdout=None):
        with self.lock():
            launch=self._launch(ident,status)
            if status.get("status")!="exited" or status.get("terminal_receipt_pending") is not False or type(status.get("returncode")) is not int:raise ValueError("not terminal")
            rc=status["returncode"];record={**launch,"returncode":rc}
            if rc==0:
                out=json.loads(stdout) if isinstance(stdout,str) else stdout
                o=self._get(ident,"intent")
                if not isinstance(out,dict) or out.get("host")!=o["binding"]["host"] or not hexword(out.get("receipt_digest"),64):raise ValueError("worker observation")
                record["receipt_digest"]=out["receipt_digest"]
            self._put(ident,"terminal",record)
            return record
    def collect(self,ident):
        with self.lock():
            o=self._get(ident,"intent");t=self._get(ident,"terminal")
            if o is None or t is None or t["returncode"]!=0:raise ValueError("no successful terminal observation")
            b=o["binding"];receipt=read(Path(b["exchange"])/ident/"receipt.json")
            if sha(receipt)!=t["receipt_digest"]:raise ValueError("receipt observation mismatch")
            result=self.controller.collect(b["job"],ident)
            self._put(ident,"admitted",{"task":result["task"],"receipt_digest":result["receipt_digest"]})
            return result
