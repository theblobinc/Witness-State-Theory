# SPDX-License-Identifier: MIT OR Apache-2.0
"""Receiver-side durable attempt guard; never infer retry authority from absence."""
import sqlite3, re
from pathlib import Path
class UncertainAdmission(RuntimeError): pass
class AdmissionAttemptGuard:
    def __init__(self,path):
        self.path=Path(path)
        if not self.path.is_absolute():raise ValueError("absolute state path required")
    def connect(self):
        db=sqlite3.connect(self.path,timeout=5,isolation_level=None)
        db.execute("PRAGMA journal_mode=WAL")
        db.execute("PRAGMA synchronous=FULL")
        db.execute("CREATE TABLE IF NOT EXISTS attempts(id TEXT PRIMARY KEY, state TEXT NOT NULL CHECK(state IN ('Started','Found')))")
        return db
    @staticmethod
    def validate(aid):
        if type(aid) is not str or re.fullmatch(r"coordination:shake256-512:[0-9a-f]{128}",aid) is None:raise ValueError("admission identity")
    def reserve(self,aid):
        self.validate(aid);db=self.connect()
        try:
            db.execute("BEGIN IMMEDIATE")
            cur=db.execute("INSERT OR IGNORE INTO attempts VALUES(?,'Started')",(aid,))
            won=cur.rowcount==1
            db.commit()
            return won
        except BaseException:db.rollback();raise
        finally:db.close()
    def found(self,aid):
        self.validate(aid);db=self.connect()
        try:
            db.execute("INSERT INTO attempts VALUES(?,'Found') ON CONFLICT(id) DO UPDATE SET state='Found'",(aid,))
        finally:db.close()
    def deliver(self,aid,read,step):
        # read must return independently validated authoritative readback.
        self.validate(aid)
        prior=read()
        if prior["status"]=="Found":
            self.found(aid);return prior
        if prior["status"]!="AbsentAtRead":raise UncertainAdmission("readback invalid")
        if not self.reserve(aid):
            # A concurrent caller may have committed since the first read.
            result=read()
            if result["status"]=="Found":self.found(aid);return result
            raise UncertainAdmission("prior attempt unresolved; no retry authority")
        # Once reserved, failure or death leaves Started durable. No reset API.
        step()
        result=read()
        if result["status"]!="Found":raise UncertainAdmission("no authoritative committed readback")
        self.found(aid);return result
