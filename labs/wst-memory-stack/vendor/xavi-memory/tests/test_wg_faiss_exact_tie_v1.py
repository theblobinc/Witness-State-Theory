# SPDX-License-Identifier: MIT
"""Exact top-k boundary parity on synthetic signed test snapshots."""
import unittest
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.hazmat.primitives.serialization import Encoding,PublicFormat
from xavi_memory.wg_faiss_v1 import (commitment,type_domain,ROLES,trust_policy_ref,propose_snapshot,signing_message,GovernedIndex)
def ref(s):return commitment("FIXTURE",s.encode())
class ExactTie(unittest.TestCase):
    def test_backend_tie_membership(self):
        keys={role:Ed25519PrivateKey.generate() for role in ROLES}
        trust={role:dict(key_id=role,public_key=key.public_key().public_bytes(Encoding.Raw,PublicFormat.Raw)) for role,key in keys.items()}
        scope=dict(namespace="fixture",split="development",projection_ref=ref("projection"),domain=type_domain(value_type="decimal",state="observed",zero_type="typed_a"),dimension=8,policy_ref=trust_policy_ref(trust))
        rows=[dict(object_ref=ref("object"+str(i)),source_ref=ref("source"+str(i)),raw_value=str(i),vector=[1,0,0,0,0,0,0,0],perceived_witness_state="candidate",witness_refs=[ref("witness"+str(i))]) for i in range(16)]
        p=propose_snapshot(scope,rows);head=p["snapshot_ref"]
        receipts=[dict(role=role,key_id=role,snapshot_ref=head,signature=key.sign(signing_message(head,role,role))) for role,key in keys.items()]
        a={mode:GovernedIndex(scope,rows,sequence=1,predecessor_ref=None,expected_snapshot_ref=head,receipts=receipts,trust=trust,backend=mode) for mode in ("numpy","faiss")}
        expected=[entry["entry_ref"] for entry in p["manifest"]["entries"]]
        for k in (1,2,5,10,16):
            with self.subTest(k=k):
                for mode,index in a.items():
                    result=index.search(rows[0]["vector"],scope=scope,expected_snapshot_ref=head,k=k)
                    self.assertEqual([x["entry_ref"] for x in result["candidates"]],expected[:k],mode)
if __name__=="__main__":unittest.main()
