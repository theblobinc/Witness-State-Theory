# SPDX-License-Identifier: MIT
"""Integration tests against a disposable, explicitly enabled PostgreSQL DB.
Do not run against a live Xavi database. No schema teardown of existing tables.
"""
import os,unittest,tempfile,uuid,threading
from pathlib import Path
import numpy as np
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.hazmat.primitives.serialization import Encoding,PublicFormat
from xavi_memory import wg_representation_contract_v1 as t
from xavi_memory.wg_faiss_v1 import ROLES,trust_policy_ref
from xavi_memory.wg_arp_portfolio_v1 import publish
from xavi_memory.wg_arp_portfolio_head_v1 import propose,signing_bytes
from xavi_memory.wg_arp_postgres_head_v1 import initialize,advance,read_current,HeadConflict
def ref(x):return t.commit("FIXTURE",x.encode())
@unittest.skipUnless(os.environ.get("ARP_DISPOSABLE_POSTGRES_DSN"),"requires isolated disposable PostgreSQL")
class PostgresHead(unittest.TestCase):
    def setUp(self):
        import psycopg
        self.dsn=os.environ["ARP_DISPOSABLE_POSTGRES_DSN"]
        self.conn=psycopg.connect(self.dsn,autocommit=True);self.addCleanup(self.conn.close)
        initialize(self.conn)
        self.tmp=tempfile.TemporaryDirectory(dir=os.environ.get("ARP_TEST_ROOT"));self.addCleanup(self.tmp.cleanup)
        self.root=Path(self.tmp.name)
        self.scope=dict(namespace="arp-test-"+uuid.uuid4().hex,split="development")
        self.keys={r:Ed25519PrivateKey.generate() for r in ROLES}
        self.trust={r:dict(key_id=r,public_key=k.public_key().public_bytes(Encoding.Raw,PublicFormat.Raw)) for r,k in self.keys.items()}
        self.policy=trust_policy_ref(self.trust)
        self.m1,self.h1=self.candidate(1,None,None,"first")
        self.m2,self.h2=self.candidate(2,self.m1["portfolio_ref"],self.h1,"second")
        self.mf,self.hf=self.candidate(2,self.m1["portfolio_ref"],self.h1,"fork")
    def candidate(self,n,p,prev,name):
        entries=[dict(space=t.space(model_ref=ref("model"),projection_ref=ref("projection"),modality="text",dimension=d,type_domain_ref=ref("domain")),values=np.ones(d),attrs=dict(encoder_id="test",object_ref=ref(name),object_type="meta",source_ref=ref("source"),witness_ref=ref("witness"))) for d in (256,512)]
        m=publish(self.root,entries,**self.scope,sequence=n,predecessor_ref=p,byte_budget=100000)
        return m,propose(m,policy_ref=self.policy,previous=prev)
    def receipts(self,h):
        return [dict(role=r,head_ref=h["head_ref"],key_id=r,signature=k.sign(signing_bytes(h["head_ref"],r,r))) for r,k in self.keys.items()]
    def apply(self,h,prev,conn=None):
        return advance(conn or self.conn,self.root,h,self.receipts(h),**self.scope,expected_previous_ref=prev,authorized_candidate_ref=h["head_ref"],policy_ref=self.policy,trust=self.trust,revoked_refs=set(),byte_budget=100000)
    def test_genesis_replay_and_stale(self):
        self.assertFalse(self.apply(self.h1,None)["replayed"])
        self.assertTrue(self.apply(self.h1,None)["replayed"])
        self.apply(self.h2,self.h1["head_ref"])
        with self.assertRaises(HeadConflict):self.apply(self.hf,self.h1["head_ref"])
        with self.assertRaises(HeadConflict):self.apply(self.h1,None)
        h,m=read_current(self.conn,self.root,**self.scope,external_head_ref=self.h2["head_ref"],policy_ref=self.policy,trust=self.trust,revoked_refs=set())
        self.assertEqual(h,self.h2);self.assertEqual(m,self.m2)
        with self.assertRaises(HeadConflict):read_current(self.conn,self.root,**self.scope,external_head_ref=self.h1["head_ref"],policy_ref=self.policy,trust=self.trust,revoked_refs=set())
    def test_nested_transaction_rejected_and_committed_visibility(self):
        import psycopg
        with self.conn.transaction():
            with self.assertRaisesRegex(HeadConflict,"top_level_transaction_required"):initialize(self.conn)
            with self.assertRaisesRegex(HeadConflict,"top_level_transaction_required"):self.apply(self.h1,None)
        with self.conn.cursor() as cur:
            cur.execute("SELECT count(*) FROM xavi_arp_current_head_v1 WHERE namespace=%s AND split=%s",(self.scope["namespace"],self.scope["split"]))
            self.assertEqual(cur.fetchone()[0],0)
        self.apply(self.h1,None)
        with psycopg.connect(self.dsn,autocommit=True) as independent:
            args=dict(**self.scope,external_head_ref=self.h1["head_ref"],policy_ref=self.policy,trust=self.trust,revoked_refs=set())
            self.assertEqual(read_current(independent,self.root,**args),(self.h1,self.m1))
            with independent.transaction():
                with self.assertRaisesRegex(HeadConflict,"top_level_transaction_required"):read_current(independent,self.root,**args)
        self.apply(self.h2,self.h1["head_ref"])
    def test_history_insert_failure_rolls_back_pointer(self):
        import psycopg
        self.apply(self.h1,None)
        n,s=self.scope["namespace"],self.scope["split"]
        with self.conn.cursor() as cur:
            # Deliberately occupy the successor sequence in this disposable namespace.
            cur.execute("""INSERT INTO xavi_arp_head_history_v1(namespace,split,sequence,head_ref,portfolio_ref,policy_ref,payload,receipts)
                SELECT namespace,split,2,%s,portfolio_ref,policy_ref,payload,receipts FROM xavi_arp_head_history_v1 WHERE namespace=%s AND split=%s AND sequence=1""",(ref("occupied"),n,s))
        with self.assertRaises(psycopg.errors.UniqueViolation):self.apply(self.h2,self.h1["head_ref"])
        with psycopg.connect(self.dsn,autocommit=True) as independent:
            args=dict(**self.scope,external_head_ref=self.h1["head_ref"],policy_ref=self.policy,trust=self.trust,revoked_refs=set())
            self.assertEqual(read_current(independent,self.root,**args),(self.h1,self.m1))
    def test_concurrent_fork(self):
        import psycopg
        self.apply(self.h1,None)
        barrier=threading.Barrier(2);results=[];lock=threading.Lock()
        def worker(h):
            try:
                with psycopg.connect(self.dsn,autocommit=True) as conn:
                    barrier.wait(timeout=10);self.apply(h,self.h1["head_ref"],conn)
                value="accepted"
            except HeadConflict:value="rejected"
            except Exception as exc:value=type(exc).__name__
            with lock:results.append(value)
        threads=[threading.Thread(target=worker,args=(h,)) for h in (self.h2,self.hf)]
        for th in threads:th.start()
        for th in threads:th.join(20)
        self.assertEqual(sorted(results),["accepted","rejected"])
        with self.conn.cursor() as cur:
            cur.execute("SELECT count(*) FROM xavi_arp_head_history_v1 WHERE namespace=%s AND split=%s",(self.scope["namespace"],self.scope["split"]))
            self.assertEqual(cur.fetchone()[0],2)
if __name__=="__main__":unittest.main()
