# SPDX-License-Identifier: MIT
import unittest
from copy import deepcopy
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.hazmat.primitives.serialization import Encoding,PublicFormat
from cryptography.exceptions import InvalidSignature
from xavi_memory.wg_faiss_v1 import *

def ref(s):return commitment("FIXTURE",s.encode())
class Governance(unittest.TestCase):
    def setUp(self):
        self.scope=dict(namespace="test",split="development",projection_ref=ref("projection"),domain=type_domain(value_type="decimal",state="observed",zero_type="typed_a"),dimension=8,policy_ref=ref("policy"))
        self.rows=[dict(object_ref=ref("object"+str(i)),source_ref=ref("source"+str(i)),raw_value=str(i),vector=[1,i+1,0,0,0,0,0,0],perceived_witness_state="candidate",witness_refs=[ref("witness"+str(i))]) for i in range(3)]
        keys={r:Ed25519PrivateKey.generate() for r in ROLES}
        self.trust={r:dict(key_id=r,public_key=k.public_key().public_bytes(Encoding.Raw,PublicFormat.Raw)) for r,k in keys.items()}
        self.scope["policy_ref"]=trust_policy_ref(self.trust)
        self.proposal=propose_snapshot(self.scope,self.rows)
        self.head=self.proposal["snapshot_ref"]
        self.receipts=[dict(role=r,key_id=r,snapshot_ref=self.head,signature=k.sign(signing_message(self.head,r,r))) for r,k in keys.items()]
    def make(self,**kw):
        a=dict(sequence=1,predecessor_ref=None,expected_snapshot_ref=self.head,receipts=self.receipts,trust=self.trust,backend="numpy");a.update(kw)
        return GovernedIndex(self.scope,self.rows,**a)
    def search(self,i,scope=None):
        return i.search(self.rows[0]["vector"],scope=self.scope if scope is None else scope,expected_snapshot_ref=self.head)
    def test_signed_retrieval(self):
        q=self.search(self.make())
        self.assertEqual(q["candidates"][0]["object_ref"],self.rows[0]["object_ref"])
        self.assertTrue(q["snapshot_signatures_verified"])
        self.assertFalse(q["semantic_truth_verified"])
        self.assertFalse(q["memory_admitted"])
        self.assertTrue(ref_ok(q["retrieval_ref"]))
        self.assertTrue(ref_ok(q["candidates"][0]["typed_claim_ref"]))
    def test_order(self):
        self.assertEqual(propose_snapshot(self.scope,list(reversed(self.rows))),self.proposal)
    def test_missing_witness(self):
        with self.assertRaises(ValueError):self.make(receipts=self.receipts[:1])
    def test_wrong_head(self):
        with self.assertRaises(ValueError):self.make(expected_snapshot_ref=ref("wrong"))
    def test_forgery(self):
        with self.assertRaises(InvalidSignature):self.make(receipts=[dict(self.receipts[0],signature=bytes(64)),self.receipts[1]])
    def test_shared_key(self):
        t=deepcopy(self.trust);t[ROLES[1]]["public_key"]=t[ROLES[0]]["public_key"]
        with self.assertRaises(ValueError):self.make(trust=t)
    def test_partition(self):
        with self.assertRaises(ValueError):self.search(self.make(),dict(self.scope,split="heldout"))
    def test_return_isolation(self):
        i=self.make();q=self.search(i);q["scope"]["namespace"]="tampered"
        self.assertEqual(self.search(i)["scope"]["namespace"],"test")
    def test_vector_tampering(self):
        self.rows[0]["vector"][0]=9
        with self.assertRaises(ValueError):self.make()
    def test_typed_zero(self):
        s=deepcopy(self.scope);s["domain"]["zero_type"]="typed_b"
        self.assertNotEqual(propose_snapshot(s,self.rows)["snapshot_ref"],self.head)
        s["domain"]["zero_type"]=None
        with self.assertRaises(ValueError):propose_snapshot(s,self.rows)
    def test_duplicate_entry(self):
        with self.assertRaises(ValueError):propose_snapshot(self.scope,self.rows+[self.rows[0]])
    def test_faiss_parity(self):
        try:import faiss
        except ImportError:self.skipTest("FAISS engine not installed")
        a=self.search(self.make());b=self.search(self.make(backend="faiss"))
        self.assertEqual(a["candidates"],b["candidates"])
if __name__=="__main__":unittest.main()
