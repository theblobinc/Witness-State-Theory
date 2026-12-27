# SPDX-License-Identifier: MIT
import sqlite3,unittest,concurrent.futures
from test_wg_arp_release_consumption_v1 import Consumption,ref
from xavi_memory.wg_arp_release_epoch_v1 import key_pin
from xavi_memory.wg_arp_release_checkpoint_v1 import snapshot,consume_with_checkpoint
from xavi_memory.wg_arp_release_consumption_v1 import TABLE,read_consumed

class GuardedConsumption(unittest.TestCase):
    def setUp(self):
        self.f=Consumption("test_commit_and_independent_readback");self.f.setUp();self.addCleanup(self.f.doCleanups)
        self.ledger=ref("guarded-ledger")
        self.pin=self.snap()["checkpoint_ref"]
    def snap(self,conn=None):
        return snapshot(self.f.conn if conn is None else conn,ledger_ref=self.ledger)
    def consume(self,conn=None,pin=None,challenge=None,**kw):
        fixture=self.f.f
        expected=dict(fixture.expected)
        if challenge is not None:expected["challenge_ref"]=challenge
        args=dict(ledger_ref=self.ledger,external_checkpoint_ref=self.pin if pin is None else pin,expected=expected,public_key=fixture.pub,external_key_ref=key_pin(fixture.pub),revoked_refs=set(),clock=lambda:100);args.update(kw)
        return consume_with_checkpoint(self.f.conn if conn is None else conn,fixture.result,fixture.signed(challenge_ref=expected["challenge_ref"]),**args)
    def test_commit_and_successor_readback(self):
        r=self.consume()
        other=self.f.connect()
        try:
            self.assertEqual(self.snap(other),r["successor"])
            self.assertEqual(read_consumed(other,r["receipt"]["challenge_ref"],external_consumption_ref=r["consumption_ref"]),r["receipt"])
        finally:other.close()
        self.assertEqual(r["predecessor_checkpoint_ref"],self.pin)
        self.assertTrue(r["local_checkpoint_and_consumption_atomic"])
        self.assertFalse(r["external_successor_committed"]);self.assertFalse(r["release_authorized_here"])
        with self.assertRaisesRegex(ValueError,"checkpoint_mismatch"):self.consume(challenge=ref("different"))
        with self.assertRaisesRegex(ValueError,"challenge_already_consumed"):self.consume(pin=r["successor_checkpoint_ref"])
    def test_concurrent_distinct_challenges_same_predecessor(self):
        def worker(i):
            c=self.f.connect()
            try:
                try:return self.consume(c,challenge=ref("challenge-"+str(i)))["transition_ref"]
                except ValueError as e:return str(e)
            finally:c.close()
        with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:out=list(pool.map(worker,range(4)))
        self.assertEqual(out.count("checkpoint_mismatch"),3)
        self.assertEqual(self.snap()["record_count"],1)
    def test_restored_older_ledger_rejected_without_insert(self):
        old=sqlite3.connect(self.f.path.parent/"old-guarded.sqlite",isolation_level=None)
        self.addCleanup(old.close);old.execute("PRAGMA synchronous=FULL")
        self.f.conn.backup(old);r=self.consume()
        with self.assertRaisesRegex(ValueError,"checkpoint_mismatch"):self.consume(old,pin=r["successor_checkpoint_ref"],challenge=ref("fresh"))
        self.assertEqual(self.snap(old)["record_count"],0)
    def test_successor_budget_failure_rolls_back(self):
        r=self.consume()
        with self.assertRaisesRegex(ValueError,"checkpoint_budget"):self.consume(pin=r["successor_checkpoint_ref"],challenge=ref("fresh"),max_records=1)
        self.assertEqual(self.snap(),r["successor"])
        self.assertFalse(self.f.conn.in_transaction)
    def test_expiry_before_commit_rolls_back(self):
        times=iter([100,100,100,110])
        with self.assertRaisesRegex(ValueError,"release_expired_before_commit"):self.consume(clock=lambda:next(times))
        self.assertEqual(self.snap()["checkpoint_ref"],self.pin)
    def test_nested_transaction_and_invalid_signature_context(self):
        self.f.conn.execute("BEGIN")
        try:
            with self.assertRaisesRegex(ValueError,"top_level_transaction_required"):self.consume()
        finally:self.f.conn.rollback()
        with self.assertRaisesRegex(ValueError,"revoked_release_context"):self.consume(revoked_refs={self.f.f.expected["acl_epoch_ref"]})
        self.assertEqual(self.snap()["checkpoint_ref"],self.pin)
    def test_trigger_replaces_prior_receipt_without_count_change(self):
        from xavi_memory import wg_representation_contract_v1 as t
        first=self.consume()
        body={k:v for k,v in first["receipt"].items() if k!="consumption_ref"}
        body["consumed_at"]=101
        replacement=t.commit("RELEASE-CONSUMPTION",t.canon(body))
        # A validly committed but different prior receipt; total row count
        # remains correct, so the old count-only invariant would accept it.
        q=lambda s:"'"+s.replace("'","''")+"'"
        self.f.conn.execute("CREATE TRIGGER fixture_replace AFTER INSERT ON "+TABLE+" BEGIN UPDATE "+TABLE+" SET consumption_ref="+q(replacement)+", payload="+q(t.canon(body).decode())+" WHERE challenge_ref="+q(body["challenge_ref"])+"; END")
        with self.assertRaisesRegex(ValueError,"checkpoint_not_append_only"):self.consume(pin=first["successor_checkpoint_ref"],challenge=ref("fresh"))
        self.assertEqual(self.snap(),first["successor"])
        self.assertEqual(read_consumed(self.f.conn,body["challenge_ref"],external_consumption_ref=first["consumption_ref"]),first["receipt"])
    def test_trigger_substitutes_new_receipt_without_count_change(self):
        from xavi_memory import wg_representation_contract_v1 as t
        # Build a valid receipt for a different challenge in a separate fixture.
        other=Consumption("test_commit_and_independent_readback");other.setUp();self.addCleanup(other.doCleanups)
        replacement=other.run_consume()
        body={k:v for k,v in replacement.items() if k!="consumption_ref"}
        body["challenge_ref"]=ref("substitute")
        digest=t.commit("RELEASE-CONSUMPTION",t.canon(body))
        q=lambda s:"'"+s.replace("'","''")+"'"
        self.f.conn.execute("CREATE TRIGGER fixture_substitute AFTER INSERT ON "+TABLE+" BEGIN UPDATE "+TABLE+" SET challenge_ref="+q(body["challenge_ref"])+", consumption_ref="+q(digest)+", payload="+q(t.canon(body).decode())+" WHERE challenge_ref=NEW.challenge_ref; END")
        with self.assertRaisesRegex(ValueError,"checkpoint_not_append_only"):self.consume()
        self.assertEqual(self.snap()["checkpoint_ref"],self.pin)
if __name__=="__main__":unittest.main()
