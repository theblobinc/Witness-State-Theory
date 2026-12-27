"""Local transactional deduplication of independently verified expression records.

Node identity binds the carrier and ordered definition; stored payload includes
the verified exact value. Occurrence records remain in their original envelope.
This is a persistence layer, not a trusted arithmetic oracle or shared NFS DB.
"""
import hashlib,json,re,sqlite3
from pathlib import Path
from contextlib import contextmanager
from .edge_witness import _raw
from . import functional_expression_graph as expr
from . import deferred_expression_graph as deferred
from . import port_expression_graph as port
from . import task_expression_evidence as task

PROFILE="WSQIT-expression-object-store-v1"
LIMIT=32_000_000
MAX_RECORDS=256
MAX_NODES=32768
MAX_STORAGE=128*1024*1024
def sha(raw):return hashlib.sha256(raw).hexdigest()
def key(h):
    if type(h) is not str or not re.fullmatch("[0-9a-f]{64}",h):raise ValueError("object address")
    return h
def load(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("record bytes")
    o=json.loads(raw)
    if _raw(o)!=raw:raise ValueError("noncanonical record")
    return o
def verifier(o):
    profile=o.get("profile")
    if profile==expr.PROFILE:return expr.verify
    if profile==deferred.PROFILE:return deferred.verify
    if profile==port.PROFILE:return port.verify
    if profile in (task.COMPLETE,task.DEFERRED_COMPLETE):return task.verify_completion_evidence
    raise ValueError("unsupported record profile")
def graphs(o):
    if o["profile"] in (expr.PROFILE,deferred.PROFILE):yield o
    elif o["profile"]==port.PROFILE:yield o["graph"]
    elif o["profile"] in (task.COMPLETE,task.DEFERRED_COMPLETE):
        for row in o["task_evidence"]:
            if row["graph"] is not None:yield row["graph"]
    else:raise ValueError("record profile")
def node_address(domain,node,profile=expr.PROFILE):
    if profile not in (expr.PROFILE,deferred.PROFILE):raise ValueError("node profile")
    return expr.digest({"profile":profile,"domain":domain,"definition":node["definition"]})

class Store:
    def __init__(self,path,*,max_bytes=MAX_STORAGE):
        if type(max_bytes) is not int or not 1<=max_bytes<=MAX_STORAGE:raise ValueError("storage budget")
        self.max_bytes=max_bytes
        self.db=sqlite3.connect(str(Path(path)),timeout=10,isolation_level=None)
        self.db.execute("PRAGMA journal_mode=DELETE")
        self.db.execute("PRAGMA synchronous=FULL")
        self.db.execute("PRAGMA foreign_keys=ON")
        try:
            with self.transaction():
                self.db.execute("CREATE TABLE IF NOT EXISTS metadata (id INTEGER PRIMARY KEY CHECK(id=1), profile TEXT NOT NULL)")
                self.db.execute("INSERT OR IGNORE INTO metadata VALUES(1,?)",(PROFILE,))
                if self.db.execute("SELECT profile FROM metadata WHERE id=1").fetchone()!=(PROFILE,):raise ValueError("store profile")
                self.db.execute("CREATE TABLE IF NOT EXISTS nodes (id TEXT PRIMARY KEY, payload BLOB NOT NULL)")
                self.db.execute("CREATE TABLE IF NOT EXISTS records (id TEXT PRIMARY KEY, envelope BLOB NOT NULL)")
                self.db.execute("CREATE TABLE IF NOT EXISTS checkpoints (id TEXT PRIMARY KEY REFERENCES nodes(id), payload BLOB NOT NULL)")
        except BaseException:self.db.close();raise
    @contextmanager
    def transaction(self,write=True):
        self.db.execute("BEGIN IMMEDIATE" if write else "BEGIN")
        try:yield
        except BaseException:self.db.rollback();raise
        else:self.db.commit()
    def close(self):self.db.close()
    def stats(self):
        n,nb=self.db.execute("SELECT count(*),coalesce(sum(length(payload)),0) FROM nodes").fetchone()
        r,rb=self.db.execute("SELECT count(*),coalesce(sum(length(envelope)),0) FROM records").fetchone()
        c,cb=self.db.execute("SELECT count(*),coalesce(sum(length(payload)),0) FROM checkpoints").fetchone()
        return {"nodes":n,"records":r,"checkpoints":c,"node_bytes":nb,"checkpoint_bytes":cb,"envelope_bytes":rb,"logical_payload_bytes":nb+rb+cb}
    def _insert(self,table,column,ident,raw):
        old=self.db.execute("SELECT "+column+" FROM "+table+" WHERE id=?",(ident,)).fetchone()
        if old is not None:
            if old[0]!=raw:raise ValueError("address collision or corrupt stored object")
            return
        self.db.execute("INSERT INTO "+table+"(id,"+column+") VALUES(?,?)",(ident,raw))
    def put(self,raw):
        o=load(raw);verifier(o)(raw);ident=sha(raw)
        # Verification is intentionally outside the write transaction. Only
        # verified canonical bytes are split into a local immutable envelope.
        objects={};checkpoints={}
        for g in graphs(o):
            domain=g["domain"];profile=g["profile"];refs=[]
            for n in g["nodes"]:
                h=key(n["id"])
                if node_address(domain,n,profile)!=h:raise ValueError("node address")
                if profile==deferred.PROFILE:
                    has_value="value" in n
                    if has_value:
                        value=_raw(n["value"])
                        if h in checkpoints and checkpoints[h]!=value:raise ValueError("checkpoint collision")
                        checkpoints[h]=value
                    n={k:v for k,v in n.items() if k!="value"}
                    refs.append({"id":h,"checkpoint":has_value})
                else:refs.append(h)
                payload=_raw({"domain":domain,"node":n})
                if h in objects and objects[h]!=payload:raise ValueError("address collision")
                objects[h]=payload
            g["nodes"]=refs
        envelope=_raw(o)
        with self.transaction():
            for h,payload in sorted(objects.items()):self._insert("nodes","payload",h,payload)
            for h,payload in sorted(checkpoints.items()):self._insert("checkpoints","payload",h,payload)
            self._insert("records","envelope",ident,envelope)
            s=self.stats()
            if s["nodes"]>MAX_NODES or s["records"]>MAX_RECORDS or s["logical_payload_bytes"]>self.max_bytes:
                raise ValueError("store capacity")
        return ident
    def _node(self,ident,domain,profile=expr.PROFILE):
        row=self.db.execute("SELECT payload FROM nodes WHERE id=?",(key(ident),)).fetchone()
        if row is None:raise ValueError("missing stored node")
        o=load(row[0]);n=o["node"]
        if o["domain"]!=domain or n["id"]!=ident or node_address(domain,n,profile)!=ident:raise ValueError("stored node identity")
        if profile==deferred.PROFILE and "value" in n:raise ValueError("deferred definition contains checkpoint")
        return n
    def _restore_node(self,ref,domain,profile):
        if profile!=deferred.PROFILE:return self._node(ref,domain,profile)
        if type(ref) is not dict or set(ref)!={"id","checkpoint"} or type(ref["checkpoint"]) is not bool:raise ValueError("checkpoint reference")
        ident=key(ref["id"]);n=self._node(ident,domain,profile)
        if ref["checkpoint"]:
            row=self.db.execute("SELECT payload FROM checkpoints WHERE id=?",(ident,)).fetchone()
            if row is None:raise ValueError("missing checkpoint")
            n["value"]=load(row[0])
        return n
    def get(self,ident):
        with self.transaction(False):
            row=self.db.execute("SELECT envelope FROM records WHERE id=?",(key(ident),)).fetchone()
            if row is None:raise ValueError("unknown record")
            o=load(row[0])
            for g in graphs(o):g["nodes"]=[self._restore_node(ref,g["domain"],g["profile"]) for ref in g["nodes"]]
            raw=_raw(o)
            if sha(raw)!=ident:raise ValueError("stored record digest mismatch")
        verifier(o)(raw)
        return raw
    def audit(self):
        # Read and fully replay each record. No mathematical cache is trusted.
        ids=[r[0] for r in self.db.execute("SELECT id FROM records ORDER BY id")]
        for ident in ids:self.get(ident)
        return self.stats()
