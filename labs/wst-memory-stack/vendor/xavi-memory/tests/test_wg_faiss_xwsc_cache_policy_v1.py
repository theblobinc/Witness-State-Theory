# SPDX-License-Identifier: MIT
import os
import tempfile
import time
import unittest
from dataclasses import replace
import test_wg_faiss_xwsc_archive_v1 as fixtures
from xavi_memory.wg_faiss_xwsc_cache_policy_v1 import ManagedReferenceArchive,CacheFull

class ManagedCacheTests(unittest.TestCase):
    def setUp(self):
        f=fixtures.ArchiveTests("test_restart_and_idempotent_publish")
        f.setUp()
        self.addCleanup(f.doCleanups)
        self.f=f
        self.a=ManagedReferenceArchive(f.store,space=f.space,descriptor=f.desc,max_bytes=2*1024*1024,max_references=2,ttl=60)
        self.r=f.r
        self.loc=f.loc
    def test_quota_and_deduplication(self):
        self.a.publish(self.r)
        before=self.a.usage()
        r2=replace(self.r,object_ref=fixtures.ref(22))
        self.a.publish(r2)
        after=self.a.usage()
        self.assertEqual(before["chunks"],after["chunks"])
        self.assertLess(after["bytes"]-before["bytes"],8192)
        with self.assertRaises(CacheFull):self.a.publish(replace(self.r,object_ref=fixtures.ref(23)))
        self.assertEqual(self.a.resolve(*self.loc),self.r)
    def test_byte_quota_before_write(self):
        a=ManagedReferenceArchive(self.f.store,space=self.f.space,descriptor=self.f.desc,max_bytes=8192)
        with self.assertRaises(CacheFull):a.publish(self.r)
        self.assertEqual(a.usage()["bytes"],0)
    def test_expiry_prune_keeps_shared_chunks_and_original_archive(self):
        self.f.a.publish(self.r)
        self.a.publish(self.r)
        r2=replace(self.r,object_ref=fixtures.ref(24))
        self.a.publish(r2)
        path=self.a._locator(*self.loc[:2])
        past=time.time()-120
        os.utime(path,(past,past))
        self.assertIsNone(self.a.resolve(*self.loc))
        result=self.a.prune_expired()
        self.assertEqual(result,dict(expired_references=1,removed_chunks=0))
        self.assertEqual(self.a.resolve(r2.object_ref,r2.witness_ref,len(r2.raw)),r2)
        self.assertEqual(self.f.a.resolve(*self.loc),self.r)
        os.utime(self.a._locator(r2.object_ref,r2.witness_ref),(past,past))
        self.assertEqual(self.a.prune_expired()["removed_chunks"],2)
        self.assertEqual(self.a.usage()["bytes"],0)
    def test_corrupt_manifest_stops_maintenance(self):
        self.a.publish(self.r)
        p=self.a._locator(*self.loc[:2])
        p.write_bytes(b"{}")
        before=self.a.usage()
        with self.assertRaises(ValueError):self.a.prune_expired()
        self.assertEqual(self.a.usage(),before)
