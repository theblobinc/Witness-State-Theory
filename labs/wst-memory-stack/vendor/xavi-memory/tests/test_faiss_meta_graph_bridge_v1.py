# SPDX-License-Identifier: MIT OR Apache-2.0
"""Synthetic recursive meta-graph qualification; no production data."""
import copy
import unittest
from xavi_memory.meta_graph import build_information_graph
from xavi_memory.faiss_meta_graph_bridge_v1 import MetaGraphIndex,graph_candidates

def graph(ref,state):
    return build_information_graph(information_kind="fixture",information_ref=ref,
        meta_objects=[{"label":"measurement","measurement_kind":"quality","value":{"state":state},
                       "children":[{"label":"witness","value":{"state":"Unobserved"}}]}])

class MetaGraphBridge(unittest.TestCase):
    def test_retrieval(self):
        a,b,q=graph("fixture:a","Unknown"),graph("fixture:b","Empty"),graph("fixture:q","Unknown")
        self.assertEqual(len(graph_candidates(a)),1)
        i=MetaGraphIndex("fixture")
        for g in (a,b,q):i.add_graph(g)
        r=i.search(q,k=2);hits=r["candidates"]
        self.assertEqual(len(hits),2)
        self.assertEqual(hits[0]["source_id"],graph_candidates(q)[0]["source_id"])
        self.assertTrue(hits[0]["exact_type_match"])
        self.assertEqual(hits[0]["hamming_distance"],0)
        self.assertEqual(len(hits[0]["source_occurrences"]),2)
        self.assertFalse(hits[1]["exact_type_match"])
        self.assertFalse(r["signature_verified"])
        self.assertFalse(r["extrapolation_authorized"])
        self.assertFalse(r["execution_authority"])
    def test_tamper(self):
        t=copy.deepcopy(graph("fixture:a","Unknown"))
        t["contents"][0]["body"]["tampered"]=True
        with self.assertRaises(ValueError):graph_candidates(t)
    def test_detached_root(self):
        t=copy.deepcopy(graph("fixture:a","Unknown"))
        t["top_level_meta_object_ids"]=[]
        with self.assertRaises(ValueError):graph_candidates(t)

if __name__=="__main__":unittest.main(verbosity=2)
