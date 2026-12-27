# SPDX-License-Identifier: MIT
import sqlite3,tempfile,unittest,concurrent.futures
from pathlib import Path
from test_wg_arp_release_epoch_v1 import ReleaseEpoch,ref
from xavi_memory.wg_arp_release_epoch_v1 import key_pin
from xavi_memory.wg_arp_release_consumption_v1 import initialize,consume,read_consumed,TABLE
class Consumption(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory();self.addCleanup(self.tmp.cleanup)
        self.path=Path(self.tmp.name)/"fixture.sqlite"
        self.f=ReleaseEpoch("test_valid_candidate_only");self.f.setUp()
        self.conn=self.connect();self.addCleanup(self.conn.close);initialize(self.conn)
    def connect(self):
        c=sqlite3.connect(self.path,timeout=5,isolation_level=None)
        c.execute("PRAGMA synchronous=FULL")
        return c
    def run_consume(self,conn=None,**kw):
        f=self.f
        a=dict(expected=f.expected,public_key=f.pub,external_key_ref=key_pin(f.pub),revoked_refs=set(),clock=lambda:100);a.update(kw)
        return consume(self.conn if conn is None else conn,f.result,f.signed(),**a)
    def test_commit_and_independent_readback(self):
        r=self.run_consume()
        with self.connect() as other:
            self.assertEqual(read_consumed(other,r["challenge_ref"],external_consumption_ref=r["consumption_ref"]),r)
            with self.assertRaisesRegex(ValueError,"challenge_already_consumed"):self.run_consume(other)
            with self.assertRaisesRegex(ValueError,"consumption_integrity"):read_consumed(other,r["challenge_ref"],external_consumption_ref=ref("bad"))
        self.assertFalse(r["release_authorized_here"])
    def test_competing_consumers(self):
        def attempt(_):
            c=self.connect()
            try:
                try:return self.run_consume(c)["consumption_ref"]
                except ValueError as e:return str(e)
            finally:c.close()
        with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:out=list(pool.map(attempt,range(4)))
        self.assertEqual(out.count("challenge_already_consumed"),3)
        self.assertEqual(self.conn.execute("SELECT count(*) FROM "+TABLE).fetchone()[0],1)
    def test_invalid_and_expired_no_insert(self):
        with self.assertRaisesRegex(ValueError,"revoked_release_context"):self.run_consume(revoked_refs={self.f.expected["acl_epoch_ref"]})
        times=iter([100,100,100,110])
        with self.assertRaisesRegex(ValueError,"release_expired_before_commit"):self.run_consume(clock=lambda:next(times))
        self.assertEqual(self.conn.execute("SELECT count(*) FROM "+TABLE).fetchone()[0],0)
        self.run_consume()
    def test_nested_transaction_rejection(self):
        self.conn.execute("BEGIN")
        try:
            with self.assertRaisesRegex(ValueError,"top_level_transaction_required"):self.run_consume()
        finally:self.conn.rollback()
        self.run_consume()
    def test_insert_failure_rolls_back(self):
        self.conn.execute("CREATE TRIGGER fixture_abort BEFORE INSERT ON "+TABLE+" BEGIN SELECT RAISE(ABORT,'fixture'); END")
        with self.assertRaises(sqlite3.IntegrityError):self.run_consume()
        self.assertFalse(self.conn.in_transaction)
        self.assertEqual(self.conn.execute("SELECT count(*) FROM "+TABLE).fetchone()[0],0)
        self.conn.execute("DROP TRIGGER fixture_abort");self.run_consume()
    def test_tampered_persisted_record(self):
        r=self.run_consume()
        self.conn.execute("UPDATE "+TABLE+" SET payload='{}'")
        with self.assertRaisesRegex(ValueError,"consumption_integrity"):read_consumed(self.conn,r["challenge_ref"],external_consumption_ref=r["consumption_ref"])
if __name__=="__main__":unittest.main()
