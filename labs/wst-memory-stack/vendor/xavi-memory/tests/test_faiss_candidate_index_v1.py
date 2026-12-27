# SPDX-License-Identifier: MIT OR Apache-2.0
"""Candidate-only tests; never import or mutate production memory state."""
import importlib.util
import sys
import unittest
from pathlib import Path
SOURCE=Path(__file__).resolve().parents[1]/"src/xavi_memory/faiss_candidate_index_v1.py"
spec=importlib.util.spec_from_file_location("wg_faiss_candidate_fixture",SOURCE)
m=importlib.util.module_from_spec(spec)
sys.modules[spec.name]=m
spec.loader.exec_module(m)

class TypedProjection(unittest.TestCase):
    def test_distinct_states(self):
        states=[{"state":v} for v in sorted(m.TYPED_STATES)]+[{"state":None},{},{"state":0},{"state":False}]
        self.assertEqual(len({m.candidate("q",s).type_digest for s in states}),len(states))
    def test_one_origin(self):
        self.assertEqual([m.ordinal(n) for n in (1,20,21,40,41)],["1","k","11","1k","21"])
        with self.assertRaises(ValueError):m.ordinal(0)
    def test_order_and_content(self):
        self.assertEqual(m.candidate("a",{"a":1,"b":2}).content_digest,m.candidate("b",{"b":2,"a":1}).content_digest)
        self.assertNotEqual(m.candidate("a",{"a":1}).content_digest,m.candidate("a",{"a":2}).content_digest)
        self.assertEqual(m.candidate("a",{"a":1}).type_digest,m.candidate("a",{"a":2}).type_digest)
    def test_type_and_candidate_separation(self):
        a=m.candidate("a",{"state":"Unknown"})
        b=m.candidate("b",{"state":"Empty"})
        self.assertNotEqual(a.type_digest,b.type_digest)
        self.assertNotEqual(a.fingerprint,b.fingerprint)
        self.assertEqual(len(a.fingerprint),128)
    def test_invalid_values(self):
        for value in (float("nan"),float("inf"),{"bad":object()}):
            with self.assertRaises((TypeError,ValueError)):m.candidate("x",value)
    def test_shape_budget(self):
        x={}
        for _ in range(40):x={"nested":x}
        with self.assertRaises(ValueError):m.candidate("x",x)

@unittest.skipUnless(importlib.util.find_spec("faiss") and importlib.util.find_spec("numpy"),"qualified FAISS Python runtime unavailable")
class FaissRuntime(unittest.TestCase):
    def test_binary_exact_candidate(self):
        i=m.CandidateIndex("fixture")
        i.add("a",{"state":"Empty","text":"alpha"})
        i.add("b",{"state":"Unknown","text":"beta"})
        r=i.search({"state":"Unknown","text":"beta"},k=2)
        self.assertEqual(r["candidates"][0]["source_id"],"b")
        self.assertEqual(r["candidates"][0]["hamming_distance"],0)
        self.assertTrue(r["candidates"][0]["exact_type_match"])
        self.assertFalse(r["execution_authority"])
        self.assertFalse(r["signature_verified"])
        self.assertEqual(r["training_admission"],"NotAdmitted")
    def test_dense_space_and_score(self):
        i=m.CandidateIndex("fixture",embedding_dim=2,embedding_space="fixture:model-v1")
        i.add("a",{"text":"alpha"},embedding=[1,0],embedding_space="fixture:model-v1")
        i.add("b",{"text":"beta"},embedding=[0,1],embedding_space="fixture:model-v1")
        r=i.search({"text":"query"},k=2,embedding=[9,0],embedding_space="fixture:model-v1")
        self.assertAlmostEqual(next(h["cosine_similarity"] for h in r["candidates"] if h["source_id"]=="a"),1.0,places=5)
        with self.assertRaises(ValueError):i.search({},embedding=[1,0],embedding_space="other")
        with self.assertRaises(ValueError):i.add("c",{},embedding=[0,0],embedding_space="fixture:model-v1")
    def test_duplicate_and_capacity(self):
        i=m.CandidateIndex("fixture",capacity=1)
        i.add("a",{})
        with self.assertRaises(ValueError):i.add("a",{})
        with self.assertRaises(RuntimeError):i.add("b",{})

if __name__=="__main__":unittest.main(verbosity=2)
