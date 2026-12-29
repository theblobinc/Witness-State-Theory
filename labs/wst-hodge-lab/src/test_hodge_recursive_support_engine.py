import copy
import unittest
from hodge_recursive_support_engine import (run, verify, example, check_receipt,
    SCHEMA, make_case, joined_case)


def boundary_example():
    return {"schema":SCHEMA,
            "ambient":{"dims":[1,3,1],"down":[[1,0,0]],"up":[[0],[0],[1]]},
            "functional":[2,0,0],"target":[0,1,2],
            "leaves":[{"name":n,"Y":{"dims":[1,2,0],"down":[[1,0]],"up":[[],[]]},
                       "map":{"lower":[[1]],"middle":[[1,0],[0,1],[0,1]],"upper":[[]]},
                       "provenance_ref":"synthetic nontrivial boundary control"} for n in ("L","R")],
            "groups":[{"name":"LR","children":["L","R"]}]}


def chosen_rule(report, node):
    edge=report["paths"][node]["edge"]
    return next(e["rule"] for e in report["hyperedges"] if e["id"]==edge)

class RecursiveEngineTest(unittest.TestCase):
    def test_segre_recursive_positive_and_overlap(self):
        data=example(); r=run(data); self.assertTrue(verify(data,r))
        self.assertEqual(r["counts"]["target_reconstructed"],1)
        a=r["supports"]["ABC"]
        self.assertEqual(a["receipt"]["image_homology_rank"],3)
        self.assertEqual(a["receipt"]["target"]["status"],"reconstructed_mod_boundary")
        self.assertEqual(a["receipt"]["target"]["cycle"],["1","1","-1"])
        self.assertEqual(a["leaf_middle_slices"],{"A":[0,1],"B":[1,2],"C":[2,3]})
        self.assertEqual(chosen_rule(r,a["result_node"]),"detector_inherits_to_sum")
        self.assertTrue(all(s["geometry"]=="EXTERNAL_UNCHECKED" for s in r["supports"].values()))
        self.assertEqual(r["counts"]["proved_geometric_bridges"],0)

    def test_segre_recursive_negative_local_only(self):
        data=example((0,1,0));r=run(data);self.assertTrue(verify(data,r))
        self.assertEqual(r["counts"]["scoped_zero"],3)
        self.assertEqual(chosen_rule(r,r["supports"]["AB"]["result_node"]),"all_children_zero_on_sum")
        self.assertEqual(r["supports"]["ABC"]["receipt"]["status"],"detected")
        self.assertNotEqual(r["scope_id"],run(example())["scope_id"])
        # A failed branch says nothing about another branch or a larger family.
        self.assertEqual(r["supports"]["A"]["receipt"]["status"],"zero_on_supplied_support_homology")
        self.assertEqual(r["supports"]["C"]["receipt"]["status"],"detected")

    def test_boundaries_and_nonzero_row_factor(self):
        data=boundary_example();r=run(data);s=r["supports"]["LR"]["receipt"]
        self.assertEqual(s["row_factor"],["2","2"])
        self.assertEqual(s["image_homology_rank"],1)
        self.assertEqual(s["target"]["boundary_chain"],["1"])
        self.assertEqual(s["target"]["status"],"reconstructed_mod_boundary")
        self.assertTrue(verify(data,r))
        self.assertEqual(chosen_rule(r,r["supports"]["LR"]["target_node"]),"target_reconstruction_inherits_to_sum")
        b={"X":data["ambient"],"functional":data["functional"],"target":data["target"]}
        cases={l["name"]:make_case(b,l) for l in data["leaves"]}
        case=joined_case(b,["L","R"],cases)
        self.assertTrue(check_receipt(case,s))
        for field,new in (("row_factor",["2","0"]),("image_homology_rank",2)):
            bad=copy.deepcopy(s);bad[field]=new
            with self.assertRaises(ValueError):check_receipt(case,bad)
        bad=copy.deepcopy(s);bad["target"]["boundary_chain"]=["0"]
        with self.assertRaises(ValueError):check_receipt(case,bad)

    def test_report_tampering_rejected(self):
        data=example();r=run(data)
        mutations=[lambda x:x["supports"]["A"]["receipt"].__setitem__("pairing","2"),
                   lambda x:x["supports"]["A"]["receipt"]["target"].__setitem__("value","0"),
                   lambda x:x["supports"]["A"].__setitem__("geometry","VERIFIED"),
                   lambda x:x["hyperedges"][0].__setitem__("rule","universal_Hodge"),
                   lambda x:x.__setitem__("scope_id","0"*64),
                   lambda x:x["counts"].__setitem__("proved_geometric_bridges",False)]
        for mutate in mutations:
            bad=copy.deepcopy(r);mutate(bad)
            with self.assertRaises(ValueError):verify(data,bad)

    def test_input_tampering_rejected(self):
        data=boundary_example()
        mutations=[lambda x:x["leaves"][0]["map"].__setitem__("lower",[[2]]),
                   lambda x:x["ambient"].__setitem__("up",[[1],[0],[1]]),
                   lambda x:x.__setitem__("functional",[0,0,1]),
                   lambda x:x.__setitem__("target",[1,1,2]),
                   lambda x:x["groups"][0].__setitem__("children",["LR"]),
                   lambda x:x["groups"][0].__setitem__("children",["missing"]),
                   lambda x:x["groups"][0].__setitem__("children",["L","L"]),
                   lambda x:x["leaves"][0]["map"]["middle"][0].__setitem__(0,1.0),
                   lambda x:x["leaves"][0]["map"]["middle"][0].__setitem__(0,True)]
        for mutate in mutations:
            bad=copy.deepcopy(data);mutate(bad)
            with self.assertRaises(ValueError):run(bad)

if __name__=="__main__":unittest.main()
