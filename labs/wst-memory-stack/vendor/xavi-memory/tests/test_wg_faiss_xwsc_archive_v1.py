# SPDX-License-Identifier: MIT
import tempfile
import unittest
from pathlib import Path
from dataclasses import replace
from xavi_memory.wg_faiss_content_store_v1 import ContentStore
from xavi_memory.wg_faiss_xwsc_archive_v1 import ReferenceArchive, CHUNK
from xavi_memory.wg_faiss_xwsc_reference_v1 import Reference
from xavi_memory.wg_representation_space_v1 import space

def ref(n):return "shake256-512:"+("%0128x"%n)

class ArchiveTests(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.store=ContentStore(self.tmp.name,namespace="xwsc-fixture",split="development")
        self.space=space(producer_ref=ref(1),projection_ref=ref(2),dimension=4,modality="witness",role="witness_feature")
        self.desc=b"state/u8/v1"
        self.a=ReferenceArchive(self.store,space=self.space,descriptor=self.desc)
        self.r=Reference(self.store.scope_ref,self.space["space_ref"],ref(3),ref(4),self.desc,b"A"*CHUNK+b"tail")
        self.loc=(self.r.object_ref,self.r.witness_ref,len(self.r.raw))
    def test_restart_and_idempotent_publish(self):
        rid=self.a.publish(self.r)
        self.assertEqual(self.a.publish(self.r),rid)
        a=ReferenceArchive(self.store,space=self.space,descriptor=self.desc)
        self.assertEqual(a.resolve(*self.loc),self.r)
        self.assertEqual(a.inventory([self.loc]),frozenset({rid}))
    def test_missing_and_wrong_size(self):
        self.assertIsNone(self.a.resolve(*self.loc))
        self.a.publish(self.r)
        with self.assertRaises(ValueError):self.a.resolve(*self.loc[:2],10)
    def test_scope_and_descriptor_isolation(self):
        self.a.publish(self.r)
        other=ReferenceArchive(self.store,space=self.space,descriptor=b"other")
        self.assertIsNone(other.resolve(*self.loc))
        with self.assertRaises(ValueError):other.publish(self.r)
    def test_chunk_corruption_and_inventory_omission(self):
        self.a.publish(self.r)
        chunk=next(self.a.chunks.glob("*.bin"))
        data=chunk.read_bytes()
        chunk.write_bytes(bytes([data[0]^1])+data[1:])
        with self.assertRaises(ValueError):self.a.resolve(*self.loc)
        self.assertEqual(self.a.inventory([self.loc]),frozenset())
    def test_no_replace_locator_and_budget(self):
        self.a.publish(self.r)
        with self.assertRaises(ValueError):self.a.publish(replace(self.r,raw=b"B"*len(self.r.raw)))
        self.assertEqual(self.a.resolve(*self.loc),self.r)
        self.assertEqual(self.a.inventory([self.loc],max_bytes=len(self.r.raw)-1),frozenset())
