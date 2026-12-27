# SPDX-License-Identifier: MIT
import unittest,os
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.hazmat.primitives.serialization import Encoding,PublicFormat
from xavi_memory.wg_arp_current_search_v1 import CurrentSearch,issuer_pin,signing_bytes
from xavi_memory.wg_arp_faiss_bridge_v1 import bind
from xavi_memory.wg_arp_witness_readback_v1 import signing_bytes as witness_bytes
from test_wg_arp_postgres_head_v1 import PostgresHead,ref

@unittest.skipUnless(os.environ.get("ARP_DISPOSABLE_POSTGRES_DSN"),"requires isolated disposable PostgreSQL")
class Current(unittest.TestCase):
    def setUp(self):
        self.fixture=PostgresHead("test_genesis_replay_and_stale");self.fixture.setUp()
        self.addCleanup(self.fixture.doCleanups);f=self.fixture
        f.apply(f.h1,None)
        self.key=Ed25519PrivateKey.generate();self.pub=self.key.public_key().public_bytes(Encoding.Raw,PublicFormat.Raw)
        self.wkey=Ed25519PrivateKey.generate();self.wpub=self.wkey.public_key().public_bytes(Encoding.Raw,PublicFormat.Raw)
        self.head=f.h1["head_ref"];self.revoked=[];self.calls=0;self.change=False;self.bad_nonce=False;self.expired=False
        self.principal=ref("principal")
        self.entry=f.entries[0] if hasattr(f,"entries") else None
        # Query the first space with same fixture parameters.
        import numpy as np
        from xavi_memory import wg_representation_contract_v1 as t
        self.space=t.space(model_ref=ref("model"),projection_ref=ref("projection"),modality="text",dimension=256,type_domain_ref=ref("domain"))
        self.vector=np.ones(256)
    def attest(self,scope,principal,nonce):
        self.calls+=1
        p=dict(schema="xavi-wg/arp-current-attestation/v1",scope=scope,principal_ref=principal,issuer_ref=ref("issuer"),head_ref=ref("changed") if self.change and self.calls>1 else self.head,policy_ref=self.fixture.policy,revoked_refs=self.revoked,nonce="0"*64 if self.bad_nonce else nonce,issued_at=80 if self.expired else 90,expires_at=99 if self.expired else 110)
        return dict(payload=p,signature=self.key.sign(signing_bytes(p)))
    def resolve(self,scope,principal,policy,w,b):
        p=dict(schema="xavi-wg/arp-witness-receipt/v1",binding_ref=b,witness_ref=w,namespace=scope["namespace"],split=scope["split"],principal_ref=principal,purpose="representation-retrieval",policy_head_ref=policy,issuer_ref=ref("witness-issuer"),issued_at=90,expires_at=110)
        return dict(receipt=dict(payload=p,signature=self.wkey.sign(witness_bytes(p))),trusted_public_key=self.wpub,issuer_ref=ref("witness-issuer"),revoked_refs=set())
    def service(self,**kw):
        import psycopg
        f=self.fixture
        a=dict(connect=lambda:psycopg.connect(f.dsn,autocommit=True),root=f.root,**f.scope,issuer_ref=ref("issuer"),public_key=self.pub,pinned_key_ref=issuer_pin(self.pub),trust=f.trust,attest=self.attest,authorize=lambda *a:True,resolve=self.resolve,clock=lambda:100,byte_budget=100000)
        a.update(kw);return CurrentSearch(**a)
    def query(self,**kw):return self.service(**kw).search(self.space,self.vector,encoder_id="test",principal_ref=self.principal)
    def test_actual_current_search(self):
        r=self.query();self.assertEqual(len(r["result"]["candidates"]),1);self.assertTrue(r["head_pin_signature_verified"]);self.assertEqual(self.calls,2);self.assertFalse(r["production_authority"])
    def test_changed_and_replayed_attestation(self):
        self.change=True
        with self.assertRaisesRegex(ValueError,"authority_changed"):self.query()
        self.change=False;self.bad_nonce=True
        with self.assertRaisesRegex(ValueError,"attestation_context"):self.query()
    def test_revoked_expired_wrong_pin_denied(self):
        self.revoked=[ref("witness")]
        self.assertEqual(self.query()["result"]["candidates"],[])
        self.revoked=[];self.expired=True
        with self.assertRaisesRegex(ValueError,"attestation_expired"):self.query()
        self.expired=False
        with self.assertRaisesRegex(ValueError,"issuer_pin"):self.query(pinned_key_ref=ref("bad"))
        self.assertEqual(self.query(authorize=lambda *a:False)["result"]["candidates"],[])
    def test_acl_changed_before_release(self):
        calls=[]
        def authorize(*args):
            calls.append(1)
            return len(calls)==1
        with self.assertRaisesRegex(ValueError,"acl_changed_during_search"):self.query(authorize=authorize)
        self.assertEqual(len(calls),2)
    def test_witness_context_changed_before_release(self):
        calls=[]
        def resolve(*args):
            ctx=self.resolve(*args);calls.append(1)
            if len(calls)>1:ctx["revoked_refs"]={ref("witness")}
            return ctx
        with self.assertRaisesRegex(ValueError,"witness_changed_during_search"):self.query(resolve=resolve)
        self.assertEqual(len(calls),2)
    def test_expiry_after_second_attestation(self):
        times=iter([100,100,100,110])
        with self.assertRaisesRegex(ValueError,"authority_expired_during_search"):self.query(clock=lambda:next(times))
if __name__=="__main__":unittest.main()
