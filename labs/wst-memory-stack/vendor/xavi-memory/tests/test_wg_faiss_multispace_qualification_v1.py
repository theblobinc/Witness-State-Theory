# SPDX-License-Identifier: MIT OR Apache-2.0
"""Independent qualification of peer WG representation-space candidate.
Fixture references are not signatures; never establishes production admission.
"""
import unittest
import numpy as np
from xavi_memory.wg_representation_space_v1 import space,validate,comparable,plan
from xavi_memory.wg_faiss_multi_space_v1 import MultiSpaceIndex
from xavi_memory.crypto_primitives import framed_shake256_digest
def ref(x):return "shake256-512:"+framed_shake256_digest("XAVI/WG-REPRESENTATION/TEST/v1",[x.encode()]).hex()
def s(d,producer="encoder",projection="projection",role="embedding",metric="cosine",dtype="float32"):
    return space(producer_ref=ref(producer),projection_ref=ref(projection),dimension=d,modality="text",role=role,metric=metric,dtype=dtype)
class Qualification(unittest.TestCase):
    def test_multidimensional_identity(self):
        ds=[128,256,384,512,768,1024,1536,4096,8192]
        ix=MultiSpaceIndex(namespace="fixture",split="development",max_vector_bytes=4*sum(ds),max_spaces=len(ds))
        for d in ds:
            ix.add(s(d),np.ones(d,dtype=np.float32),object_ref=ref("object"),witness_ref=ref("witness"))
        for d in ds:
            r=ix.search(s(d),np.ones(d),k=1)
            self.assertEqual(r["dimension"],d)
            self.assertEqual(r["candidates"][0]["object_ref"],ref("object"))
            self.assertEqual(r["candidates"][0]["witness_ref"],ref("witness"))
            self.assertAlmostEqual(r["candidates"][0]["score"],1,places=5)
            self.assertFalse(r["source_custody_verified"])
            self.assertFalse(r["production_authority"])
        self.assertEqual(ix.vector_bytes,4*sum(ds))
        self.assertEqual(len(ix.spaces),len(ds))
    def test_space_identity(self):
        for b in (s(512),s(256,producer="other"),s(256,projection="other"),s(256,role="structural"),s(256,metric="l2"),s(256,dtype="float64")):
            self.assertFalse(comparable(s(256),b))
        self.assertTrue(comparable(s(256),s(256)))
    def test_tamper(self):
        b=s(256);b["dimension"]=512
        with self.assertRaises(ValueError):validate(b)
    def test_aggregate_budget(self):
        p=plan([s(256),s(512),s(1024)],rows=1000,available_bytes=3072000)
        self.assertEqual([i["space"]["dimension"] for i in p["selected"]],[256,512])
        self.assertEqual(p["remaining_raw_vector_bytes"],0)
        self.assertFalse(p["execution_authorized"])
        self.assertFalse(p["checkpoint_resize_authorized"])
    def test_unknown_space(self):
        ix=MultiSpaceIndex(namespace="fixture",split="development",max_vector_bytes=4096)
        ix.add(s(256),np.ones(256),object_ref=ref("object"),witness_ref=ref("witness"))
        with self.assertRaises(ValueError):ix.search(s(256,producer="other"),np.ones(256))
        with self.assertRaises(ValueError):ix.search(s(256),np.ones(512))
    def test_invalid_vector(self):
        ix=MultiSpaceIndex(namespace="fixture",split="development",max_vector_bytes=4096)
        for v in (np.zeros(256),np.full(256,np.nan),np.ones(512)):
            with self.assertRaises(ValueError):ix.add(s(256),v,object_ref=ref("object"),witness_ref=ref("witness"))
        self.assertEqual(ix.vector_bytes,0)
    def test_resource_ceiling(self):
        ix=MultiSpaceIndex(namespace="fixture",split="heldout",max_vector_bytes=1024)
        ix.add(s(256),np.ones(256),object_ref=ref("object"),witness_ref=ref("witness"))
        with self.assertRaises(ValueError):ix.add(s(512),np.ones(512),object_ref=ref("object"),witness_ref=ref("witness"))
        self.assertEqual(ix.vector_bytes,1024)
    def test_duplicate(self):
        ix=MultiSpaceIndex(namespace="fixture",split="development",max_vector_bytes=4096)
        ix.add(s(256),np.ones(256),object_ref=ref("object"),witness_ref=ref("witness"))
        with self.assertRaises(ValueError):ix.add(s(256),np.ones(256),object_ref=ref("object"),witness_ref=ref("witness"))
    def test_no_fixed_state_index(self):
        ix=MultiSpaceIndex(namespace="fixture",split="development",max_vector_bytes=4096)
        with self.assertRaises(ValueError):ix.add(s(256,role="recurrent_state"),np.ones(256),object_ref=ref("object"),witness_ref=ref("witness"))
if __name__=="__main__":unittest.main()
