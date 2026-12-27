# SPDX-License-Identifier: MIT
import random
import unittest
from dataclasses import replace
from xavi_wsc.transport import Transport, CAPABILITY, REFERENCE_CAPABILITY
from xavi_wsc import inspect
from xavi_memory.wg_representation_space_v1 import space
from xavi_memory.wg_faiss_multi_space_v2 import MultiSpaceIndex
from xavi_memory.wg_faiss_xwsc_reference_v1 import Reference, select_reference

def ref(n): return "shake256-512:" + ("%0128x" % n)

class ReferenceTests(unittest.TestCase):
    def setUp(self):
        self.space = space(producer_ref=ref(1),projection_ref=ref(2),dimension=4,
                           modality="witness",role="witness_feature")
        self.index = MultiSpaceIndex(namespace="fixture",split="development",max_vector_bytes=4096)
        self.base = random.Random(8).randbytes(65536)
        self.raw = self.base[:512]+b"Z"*64+self.base[576:]
        self.desc = b"schema/witness/u8/65536"
        self.scope = ref(3)
        self.good = Reference(self.scope,self.space["space_ref"],ref(4),ref(5),self.desc,self.base)
        self.index.add(self.space,[1,0,0,0],object_ref=ref(4),witness_ref=ref(5))
        caps = frozenset({CAPABILITY,REFERENCE_CAPABILITY})
        self.transport = Transport(local=caps,peer=caps,enabled=True)
        self.refs = {ref(4):self.good}
        self.calls = 0
    def resolve(self,obj,wit,n):
        self.calls += 1
        return self.refs.get(obj)
    def choose(self,**kw):
        args = dict(index=self.index,transport=self.transport,space=self.space,vector=[1,0,0,0],
                    raw=self.raw,descriptor=self.desc,scope_ref=self.scope,
                    peer_reference_ids=frozenset({self.good.identity()}),resolve=self.resolve,row_bytes=64)
        args.update(kw)
        return select_reference(**args)
    def test_real_faiss_delta(self):
        chosen = self.choose()
        self.assertEqual(chosen.reference_id,self.good.identity())
        self.assertTrue(inspect(chosen.payload.data)["has_reference"])
        self.assertEqual(self.transport.unpack(chosen.payload,descriptor=self.desc,reference=self.base),self.raw)
    def test_no_peer_or_no_negotiation(self):
        for kw in (dict(peer_reference_ids=frozenset()),dict(transport=Transport())):
            self.assertIsNone(self.choose(**kw).reference_id)
        self.assertEqual(self.calls,0)
    def test_scope_descriptor_space_and_identity_mismatch(self):
        for altered in (replace(self.good,scope_ref=ref(9)),replace(self.good,space_ref=ref(9)),
                        replace(self.good,descriptor=b"wrong"),replace(self.good,witness_ref=ref(9)),
                        replace(self.good,raw=bytes(len(self.base)))):
            self.refs[ref(4)]=altered
            self.assertIsNone(self.choose().reference_id)
    def test_byte_budget(self):
        self.assertIsNone(self.choose(max_reference_bytes=len(self.raw)-1).reference_id)
        self.assertEqual(self.calls,0)
    def test_missing_reference_falls_back(self):
        self.refs.clear()
        chosen=self.choose()
        self.assertIsNone(chosen.reference_id)
        self.assertEqual(self.transport.unpack(chosen.payload,descriptor=self.desc),self.raw)
    def test_prefer_actual_wire_cost_over_similarity(self):
        other=Reference(self.scope,self.space["space_ref"],ref(6),ref(7),self.desc,random.Random(9).randbytes(len(self.raw)))
        self.refs[ref(6)]=other
        self.index.add(self.space,[0.99,0.1,0,0],object_ref=ref(6),witness_ref=ref(7))
        chosen=self.choose(vector=[0.99,0.1,0,0],peer_reference_ids=frozenset({other.identity(),self.good.identity()}))
        self.assertEqual(chosen.reference_id,self.good.identity())
    def test_identity_binds_metadata(self):
        self.assertNotEqual(self.good.identity(),replace(self.good,descriptor=b"other").identity())
        self.assertNotEqual(self.good.identity(),replace(self.good,scope_ref=ref(99)).identity())
    def test_independent_checkpoint_wins_when_compressible(self):
        self.assertIsNone(self.choose(raw=b"A"*len(self.raw)).reference_id)

    def test_receiver_revalidates_exact_reference(self):
        from xavi_memory.wg_faiss_xwsc_reference_v1 import unpack_selection
        chosen=self.choose()
        opts=dict(transport=self.transport,space=self.space,descriptor=self.desc,
                  scope_ref=self.scope,resolve=self.resolve)
        self.assertEqual(unpack_selection(chosen,**opts),self.raw)
        self.refs[ref(4)]=replace(self.good,raw=bytes(len(self.base)))
        with self.assertRaises(ValueError): unpack_selection(chosen,**opts)
        self.refs.clear()
        with self.assertRaises(ValueError): unpack_selection(chosen,**opts)
    def test_receiver_independent_and_forged_locator(self):
        from xavi_memory.wg_faiss_xwsc_reference_v1 import unpack_selection
        independent=self.choose(peer_reference_ids=frozenset())
        opts=dict(transport=self.transport,space=self.space,descriptor=self.desc,
                  scope_ref=self.scope,resolve=self.resolve)
        self.assertEqual(unpack_selection(independent,**opts),self.raw)
        with self.assertRaises(ValueError):
            unpack_selection(replace(independent,object_ref=ref(4)),**opts)
        chosen=self.choose()
        with self.assertRaises(ValueError):
            unpack_selection(replace(chosen,reference_id=ref(99)),**opts)
