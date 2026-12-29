import unittest
from kalmar_exclusion_pathfinder import reconstruct, merge_v11

def E(i,ts,c,w):return {"id":i,"premises":ts,"conclusion":c,"cost":w}

class TestHypergraph(unittest.TestCase):
    def test_and_and_alternative(self):
        r=reconstruct([E("a",[],"a",2),E("b",[],"b",3),E("pair",["a","b"],"out",1),E("direct",[],"out",10)])
        self.assertEqual(r["out"],{"cost":6,"edge":"pair","premises":["a","b"]})
    def test_missing_premise(self):
        self.assertNotIn("out",reconstruct([E("a",[],"a",1),E("pair",["a","b"],"out",0)]))
    def test_cycle_not_self_certifying(self):
        self.assertEqual(reconstruct([E("a",["b"],"a",0),E("b",["a"],"b",0)]),{})
    def test_cycle_seeded(self):
        r=reconstruct([E("a",["b"],"a",0),E("b",["a"],"b",0),E("seed",[],"a",3)])
        self.assertEqual(r["b"]["cost"],3)
        self.assertEqual(r["a"]["edge"],"seed")
    def test_merge_preserves_base(self):
        base={"nodes":[{"id":"original","kind":"PROVED_BRIDGE"}],"counts":{"proved_bridges":1}}
        r={"nodes":[{"id":"new"}],"edges":[],"certified_dead_ends":[{"id":"new"}],"next_frontier_ranked":[],
           "counts":{"certified_dead_ends":1,"open_reduction_steps":0},"schema":"test","paths":{},"hyperedges":[],
           "input_sha256":"test","scope":"test"}
        merged=merge_v11(base,r)
        self.assertEqual(len(base["nodes"]),1)
        self.assertEqual(merged["counts"]["proved_bridges"],1)
        self.assertEqual(merged["counts"]["certified_dead_ends"],1)
        with self.assertRaises(ValueError):merge_v11(merged,r)
    def test_invalid(self):
        with self.assertRaises(ValueError): reconstruct([E("a",[],"a",-1)])
        with self.assertRaises(ValueError): reconstruct([E("a",["b","b"],"a",1)])
if __name__=="__main__": unittest.main()
