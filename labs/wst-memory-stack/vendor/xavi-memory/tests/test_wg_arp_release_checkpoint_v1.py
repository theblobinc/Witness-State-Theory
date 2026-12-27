# SPDX-License-Identifier: MIT
import sqlite3,unittest
from test_wg_arp_release_consumption_v1 import Consumption,ref
from xavi_memory.wg_arp_release_checkpoint_v1 import snapshot,verify_checkpoint
from xavi_memory.wg_arp_release_consumption_v1 import TABLE
class Checkpoint(unittest.TestCase):
    def setUp(self):
        self.f=Consumption("test_commit_and_independent_readback");self.f.setUp();self.addCleanup(self.f.doCleanups)
        self.ledger=ref("ledger")
    def snap(self,conn=None,**kw):
        return snapshot(self.f.conn if conn is None else conn,ledger_ref=self.ledger,**kw)
    def verify(self,pin,conn=None):
        return verify_checkpoint(self.f.conn if conn is None else conn,ledger_ref=self.ledger,external_checkpoint_ref=pin)
    def test_independent_pin_and_readback(self):
        self.f.run_consume();s=self.snap()
        c=self.f.connect()
        try:r=self.verify(s["checkpoint_ref"],c)
        finally:c.close()
        self.assertTrue(r["checkpoint_matches_external_pin"]);self.assertFalse(r["release_authorized_here"])
    def test_actual_older_backup_rejected(self):
        backup=sqlite3.connect(self.f.path.parent/"old.sqlite",isolation_level=None)
        self.addCleanup(backup.close);backup.execute("PRAGMA synchronous=FULL")
        self.f.conn.backup(backup)
        old=self.snap(backup)
        self.f.run_consume();new=self.snap()
        self.assertNotEqual(old["checkpoint_ref"],new["checkpoint_ref"])
        with self.assertRaisesRegex(ValueError,"checkpoint_mismatch"):self.verify(new["checkpoint_ref"],backup)
        self.assertEqual(self.snap(backup),old)
    def test_tampered_payload_rejected(self):
        self.f.run_consume();p=self.snap()["checkpoint_ref"]
        self.f.conn.execute("UPDATE "+TABLE+" SET payload='{}'")
        with self.assertRaisesRegex(ValueError,"consumption_integrity"):self.verify(p)
    def test_wrong_ledger_and_pin(self):
        p=self.snap()["checkpoint_ref"]
        with self.assertRaisesRegex(ValueError,"checkpoint_mismatch"):verify_checkpoint(self.f.conn,ledger_ref=ref("other"),external_checkpoint_ref=p)
        with self.assertRaisesRegex(ValueError,"external_checkpoint_required"):self.verify("")
    def test_nested_transaction_and_budget(self):
        self.f.conn.execute("BEGIN")
        try:
            with self.assertRaisesRegex(ValueError,"top_level_transaction_required"):self.snap()
        finally:self.f.conn.rollback()
        with self.assertRaisesRegex(ValueError,"checkpoint_scope"):self.snap(max_records=0)
if __name__=="__main__":unittest.main()
