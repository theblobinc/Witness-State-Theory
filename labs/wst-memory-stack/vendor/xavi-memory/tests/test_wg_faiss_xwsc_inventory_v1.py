# SPDX-License-Identifier: MIT
import hashlib
import hmac
import json
import unittest
import test_wg_faiss_xwsc_archive_v1 as fixtures
from test_wg_faiss_xwsc_archive_v1 import ref
from xavi_memory.wg_faiss_xwsc_inventory_v1 import build_inventory,verify_inventory
from xavi_memory.wg_faiss_v1 import _canon

class InventoryTests(unittest.TestCase):
    def setUp(self):
        fixture=fixtures.ArchiveTests("test_restart_and_idempotent_publish")
        fixture.setUp()
        self.addCleanup(fixture.doCleanups)
        self.archive=fixture.a
        self.loc=fixture.loc
        self.rid=self.archive.publish(fixture.r)
        self.key=b"synthetic-test-only"
        self.ctx=dict(archive=self.archive,peer=ref(10),session=ref(11),challenge=ref(12),now=100)
    def sign(self,raw):return hmac.digest(self.key,raw,"sha256")
    def verify(self,peer,raw,proof):
        return peer==ref(10) and hmac.compare_digest(self.sign(raw),proof)
    def build(self):return build_inventory(locators=[self.loc],**self.ctx)
    def read(self,raw,proof=None,**kw):
        ctx=dict(self.ctx,verify_peer=self.verify);ctx.update(kw)
        return verify_inventory(raw,self.sign(raw) if proof is None else proof,**ctx)
    def test_valid_and_expiry(self):
        raw=self.build()
        self.assertEqual(self.read(raw),frozenset({self.rid}))
        with self.assertRaises(ValueError):self.read(raw,now=160)
    def test_invalid_proof_and_context(self):
        raw=self.build()
        for kw in (dict(peer=ref(99)),dict(session=ref(99)),dict(challenge=ref(99)),dict(now=99)):
            with self.assertRaises(ValueError):self.read(raw,**kw)
        with self.assertRaises(ValueError):self.read(raw,proof=b"bad")
        with self.assertRaises(ValueError):self.read(raw,verify_peer=None)
    def test_noncanonical_duplicate_and_excess_ttl(self):
        raw=self.build()
        for changes in (dict(reference_ids=[self.rid,self.rid]),dict(expires_at=401)):
            d=json.loads(raw);d.update(changes)
            with self.assertRaises(ValueError):self.read(_canon(d))
        with self.assertRaises(ValueError):self.read(raw+b" ")
    def test_no_global_inventory(self):
        raw=build_inventory(locators=[],**self.ctx)
        self.assertEqual(self.read(raw),frozenset())

    def test_two_persistent_peers_with_real_faiss(self):
        import tempfile,random
        from xavi_memory.wg_faiss_content_store_v1 import ContentStore
        from xavi_memory.wg_faiss_xwsc_archive_v1 import ReferenceArchive
        from xavi_memory.wg_faiss_xwsc_reference_v1 import Reference,select_reference,unpack_selection
        from xavi_memory.wg_faiss_multi_space_v2 import MultiSpaceIndex
        from xavi_memory.wg_representation_space_v1 import space
        from xavi_wsc.transport import Transport,CAPABILITY,REFERENCE_CAPABILITY
        from xavi_wsc import inspect
        s=space(producer_ref=ref(1),projection_ref=ref(2),dimension=4,modality="witness",role="witness_feature")
        desc=b"state/u8/65536"
        with tempfile.TemporaryDirectory() as sd,tempfile.TemporaryDirectory() as rd:
            sender=ReferenceArchive(ContentStore(sd,namespace="peer-fixture",split="development"),space=s,descriptor=desc)
            receiver=ReferenceArchive(ContentStore(rd,namespace="peer-fixture",split="development"),space=s,descriptor=desc)
            base=random.Random(99).randbytes(65536)
            r=Reference(sender.scope_ref,s["space_ref"],ref(21),ref(22),desc,base)
            sender.publish(r);receiver.publish(r)
            index=MultiSpaceIndex(namespace="peer-fixture",split="development",max_vector_bytes=4096)
            index.add(s,[1,0,0,0],object_ref=r.object_ref,witness_ref=r.witness_ref)
            caps=frozenset({CAPABILITY,REFERENCE_CAPABILITY})
            t=Transport(local=caps,peer=caps,enabled=True)
            ctx=dict(peer=ref(10),session=ref(11),challenge=ref(12),now=100)
            wire=build_inventory(archive=receiver,locators=[(r.object_ref,r.witness_ref,len(base))],**ctx)
            ids=verify_inventory(wire,self.sign(wire),archive=sender,verify_peer=self.verify,**ctx)
            raw=base[:512]+b"Z"*64+base[576:]
            sel=select_reference(index=index,transport=t,space=s,vector=[1,0,0,0],raw=raw,
                descriptor=desc,scope_ref=sender.scope_ref,peer_reference_ids=ids,resolve=sender.resolve,row_bytes=64)
            self.assertEqual(sel.reference_id,r.identity())
            self.assertTrue(inspect(sel.payload.data)["has_reference"])
            args=dict(transport=t,space=s,descriptor=desc,scope_ref=receiver.scope_ref,resolve=receiver.resolve)
            self.assertEqual(unpack_selection(sel,**args),raw)
            receiver._locator(r.object_ref,r.witness_ref).unlink()
            with self.assertRaises(ValueError):unpack_selection(sel,**args)
            fallback=select_reference(index=index,transport=t,space=s,vector=[1,0,0,0],raw=raw,
                descriptor=desc,scope_ref=sender.scope_ref,peer_reference_ids=frozenset(),resolve=sender.resolve)
            self.assertIsNone(fallback.reference_id)
            self.assertEqual(unpack_selection(fallback,**args),raw)
