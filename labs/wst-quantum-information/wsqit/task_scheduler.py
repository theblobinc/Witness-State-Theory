"""Durable, single-coordinator task scheduler for canonical sparse graphs.

SQLite stores admitted receipts, not trusted mathematical answers. Every
reopen reconstructs and replays admitted dependencies. Leases are operational
metadata only; canonical completion is independent of worker assignment.
Use on a local filesystem, not NFS. No service or network listener.
"""
import hashlib,sqlite3,time,secrets
from contextlib import contextmanager
from .sparse_task_graph import Coordinator,_load,worker
MAX_ATTEMPTS=8
MAX_LEASE=3600
class Scheduler:
    def __init__(self,path,graph=None):
        self.db=sqlite3.connect(str(path),timeout=10,isolation_level=None)
        self.db.execute("PRAGMA journal_mode=DELETE")
        self.db.execute("PRAGMA synchronous=FULL")
        try:
            with self.tx():
                self.db.execute("CREATE TABLE IF NOT EXISTS job (id INTEGER PRIMARY KEY CHECK(id=1), graph BLOB NOT NULL)")
                self.db.execute("CREATE TABLE IF NOT EXISTS task (id TEXT PRIMARY KEY, attempts INTEGER NOT NULL DEFAULT 0, token TEXT, worker TEXT, expires INTEGER, receipt BLOB)")
                row=self.db.execute("SELECT graph FROM job WHERE id=1").fetchone()
                if row is None:
                    if graph is None:raise ValueError("graph required for new job")
                    c=Coordinator(graph)
                    self.db.execute("INSERT INTO job VALUES(1,?)",(graph,))
                    self.db.executemany("INSERT INTO task(id) VALUES(?)",[(t["id"],) for t in c.obj["tasks"]])
                elif graph is not None and row[0]!=graph:raise ValueError("graph mismatch")
                self._restore()
        except BaseException:
            self.db.close();raise
    @contextmanager
    def tx(self):
        self.db.execute("BEGIN IMMEDIATE")
        try:
            yield
            self.db.execute("COMMIT")
        except BaseException:
            self.db.execute("ROLLBACK");raise
    def close(self):self.db.close()
    def _restore(self):
        raw=self.db.execute("SELECT graph FROM job WHERE id=1").fetchone()[0]
        c=Coordinator(raw)
        rows={r[0]:r[1:] for r in self.db.execute("SELECT id, attempts, token, worker, expires, receipt FROM task")}
        ids=[t["id"] for t in c.obj["tasks"]]
        if set(ids)!=set(rows):raise ValueError("journal task coverage")
        for ident in ids:
            attempts,token,host,expires,receipt=rows[ident]
            if type(attempts) is not int or not 0<=attempts<=MAX_ATTEMPTS:raise ValueError("attempt metadata")
            if token is None:
                if host is not None or expires is not None:raise ValueError("lease metadata")
            elif not isinstance(token,str) or not token or not isinstance(host,str) or not host or type(expires) is not int:raise ValueError("lease metadata")
            if receipt is not None:
                if token is not None or attempts<1:raise ValueError("admission metadata")
                c.admit(ident,receipt)
        return c,rows
    @staticmethod
    def _now(now):
        if now is None:return int(time.time())
        if type(now) is not int or now<0:raise ValueError("clock")
        return now
    def status(self,now=None):
        now=self._now(now)
        with self.tx():
            c,rows=self._restore();ready=set(c.ready())
            result={}
            for ident,(attempts,token,host,expires,receipt) in rows.items():
                state=("admitted" if receipt is not None else "leased" if token is not None and expires>now
                       else "attempt-limit" if attempts>=MAX_ATTEMPTS else "ready" if ident in ready else "waiting-dependencies")
                result[ident]={"state":state,"attempts":attempts,"worker":host if state=="leased" else None}
            return result
    def lease(self,worker_id,seconds=120,now=None):
        now=self._now(now)
        if type(worker_id) is not str or not worker_id or len(worker_id)>128 or type(seconds) is not int or not 1<=seconds<=MAX_LEASE:raise ValueError("lease arguments")
        with self.tx():
            c,rows=self._restore()
            for ident in c.ready():
                attempts,token,host,expires,receipt=rows[ident]
                if attempts>=MAX_ATTEMPTS or (token is not None and expires>now):continue
                token=secrets.token_hex(24)
                request=c.request(ident)
                self.db.execute("UPDATE task SET attempts=attempts+1,token=?,worker=?,expires=? WHERE id=?",(token,worker_id,now+seconds,ident))
                return {"task":ident,"token":token,"expires":now+seconds,"request":request}
            return None
    def submit(self,ident,token,receipt,now=None):
        now=self._now(now)
        with self.tx():
            c,rows=self._restore()
            if ident not in rows:raise ValueError("unknown task")
            attempts,stored,host,expires,old=rows[ident]
            # Idempotence is deliberately limited to byte-identical admitted receipts.
            if old is not None:
                if old==receipt:return "already-admitted"
                raise ValueError("conflicting admitted receipt")
            if not isinstance(token,str) or stored is None or not secrets.compare_digest(token,stored) or expires<=now:raise ValueError("invalid or expired lease")
            c.admit(ident,receipt)
            self.db.execute("UPDATE task SET receipt=?,token=NULL,worker=NULL,expires=NULL WHERE id=?",(receipt,ident))
            return "admitted"
    def completion(self):
        with self.tx():
            c,_=self._restore()
            return c.completion()
