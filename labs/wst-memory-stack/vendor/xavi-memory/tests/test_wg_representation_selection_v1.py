# SPDX-License-Identifier: MIT
import unittest
from copy import deepcopy
from xavi_memory.wg_representation_space_v1 import space,_commit
from xavi_memory.wg_representation_selection_v1 import select
def ref(x):return _commit("TEST",x)
class Selection(unittest.TestCase):
    def setUp(self):
        self.kw=dict(scope_ref=ref("scope"),evaluation_ref=ref("eval"),reference_ref=ref("reference"),producer_ref=ref("producer"),modality="siem",role="witness_feature",metric="cosine",dtype="float32",top_k=10,rows=152,queries=152,now_ms=100000000,available_bytes=1000000,available_index_bytes=1000000,max_batch_us=10000)
        self.a=[self.row(d,h,w,t,b) for d,h,w,t,b in [(256,1469,9,1312,155693),(384,1507,9,1062,233517),(768,1507,9,1814,466989),(1024,1520,10,2471,622637),(2048,1519,9,4358,1245229)]]
    def row(self,d,h,w,t,b):
        k=self.kw
        return dict(space=space(producer_ref=k["producer_ref"],projection_ref=ref(str(d)),dimension=d,modality=k["modality"],role=k["role"],metric=k["metric"],dtype=k["dtype"]),scope_ref=k["scope_ref"],evaluation_ref=k["evaluation_ref"],reference_ref=k["reference_ref"],k=10,rows=152,queries=152,identity_hits=h,worst_hits=w,batch_us=t,index_bytes=b,observed_ms=k["now_ms"],heldout=True,synthetic=False)
    def pick(self,a=None,**kw):
        return select(self.a if a is None else a,**dict(self.kw,**kw))
    def widths(self,r):return [x["space"]["dimension"] for x in r["selected"]]
    def test_efficiency(self):self.assertEqual(self.widths(self.pick()),[384])
    def test_exact(self):self.assertEqual(self.widths(self.pick(min_mean_ppm=1000000,min_worst_ppm=1000000)),[1024])
    def test_budget(self):
        self.assertEqual(self.widths(self.pick(available_bytes=200000)),[])
        self.assertEqual(self.widths(self.pick(available_index_bytes=230000)),[])
        self.assertEqual(self.widths(self.pick(max_batch_us=1000)),[])
    def test_multiple(self):self.assertEqual(self.widths(self.pick(max_spaces=2)),[384,768])
    def test_scope(self):
        for field in ("scope_ref","evaluation_ref","reference_ref","k","rows"):
            with self.subTest(field=field):
                r=deepcopy(self.a[1]);r[field]=ref("bad") if field.endswith("ref") else 11
                self.assertEqual(self.widths(self.pick([r])),[])
    def test_bad_measurements(self):
        for field,val in [("queries",True),("identity_hits",1521),("worst_hits",10),("observed_ms",1),("synthetic",True),("heldout",False)]:
            with self.subTest(field=field):
                r=deepcopy(self.a[1]);r[field]=val
                self.assertEqual(self.widths(self.pick([r])),[])
    def test_query_count_binding(self):
        r=deepcopy(self.a[1]);r.update(queries=128,identity_hits=1280,worst_hits=10,batch_us=1)
        p=self.pick([r,self.a[3]])
        self.assertEqual(self.widths(p),[1024])
        self.assertEqual(p['queries'],152)
        self.assertEqual(self.widths(self.pick([r],queries=128)),[384])
        for q in (True,127,8193):
            with self.assertRaises(ValueError):self.pick(queries=q)
    def test_conflict(self):
        r=deepcopy(self.a[1]);r["batch_us"]+=1
        p=self.pick([self.a[1],r])
        self.assertEqual(self.widths(p),[])
        self.assertEqual(p["conflicting_space_refs"],[r["space"]["space_ref"]])
    def test_order_and_alias(self):
        p=self.pick();self.assertEqual(p,self.pick(list(reversed(self.a))))
        self.assertEqual(p,self.pick(self.a+[deepcopy(self.a[1])]))
        p["selected"][0]["space"]["dimension"]=99
        self.assertEqual(self.a[1]["space"]["dimension"],384)
    def test_integrity(self):
        p=self.pick();self.assertEqual(p["selection_ref"],_commit("SELECTION",{k:v for k,v in p.items() if k!="selection_ref"}))
        for k in ("measurement_signature_verified","semantic_truth_verified","runtime_capacity_verified","execution_authorized","checkpoint_resize_authorized","production_authority"):self.assertIs(p[k],False)
    def test_recurrent_role_and_tamper(self):
        with self.assertRaises(ValueError):self.pick(role="recurrent_state")
        r=deepcopy(self.a[1]);r["space"]["dimension"]=128
        self.assertEqual(self.widths(self.pick([r])),[])
    def test_typed_composition(self):
        from xavi_memory.wg_representation_contract_v1 import space as typed_space,checked_space
        from xavi_memory.wg_representation_selection_v1 import select_typed
        from semantic.wg_arp_publication_v1 import checked_space as router_checked
        from semantic.wg_arp_surface_v1 import candidate_capabilities
        kw={k:v for k,v in self.kw.items() if k not in ("producer_ref","metric","dtype")}
        kw.update(model_ref=self.kw["producer_ref"],type_domain_ref=ref("typed-domain"))
        def typed(row):
            r=deepcopy(row);s=r["space"]
            r["space"]=typed_space(model_ref=kw["model_ref"],projection_ref=s["projection_ref"],dimension=s["dimension"],modality=s["modality"],type_domain_ref=kw["type_domain_ref"])
            r["role"]=kw["role"];return r
        a=[typed(r) for r in self.a]
        p=select_typed(a,**kw)
        self.assertEqual(p["selected"][0]["space"],a[1]["space"])
        item=p["selected"][0]
        self.assertEqual(checked_space(item["space"]),router_checked(item["space"]))
        self.assertNotEqual(item["space"]["space_ref"],item["planning_space_ref"])
        self.assertEqual(item["typed_measurement_ref"],_commit("TYPED-SELECTION-MEASUREMENT",a[1]))
        self.assertEqual(p["selection_ref"],_commit("TYPED-SELECTION",{k:v for k,v in p.items() if k!="selection_ref"}))
        surface=candidate_capabilities([item["space"]],principal="fixture",validate_space=router_checked,can_discover=lambda p,s:True,rows=152,byte_budget=1000000)
        self.assertEqual(surface["profiles"][0]["space_ref"],a[1]["space"]["space_ref"])
        self.assertFalse(surface["execution_authorized"])
        denied=candidate_capabilities([item["space"]],principal="fixture",validate_space=router_checked,can_discover=lambda p,s:False,rows=152,byte_budget=1000000)
        self.assertEqual(denied["profiles"],[])
        self.assertEqual(p,select_typed(list(reversed(a)),**kw))
        self.assertEqual(select_typed(a,min_mean_ppm=1000000,min_worst_ppm=1000000,**kw)["selected"][0]["space"]["dimension"],1024)
        for field in ("type_domain_ref","model_ref","projection_ref","space_ref"):
            r=deepcopy(a[1]);r["space"][field]=ref("other")
            self.assertEqual(select_typed([r],**kw)["selected"],[])
        for field in ("type_domain_ref","model_ref"):
            r=deepcopy(a[1]);s=r["space"];args={k:v for k,v in s.items() if k not in ("schema","space_ref")};args[field]=ref("other")
            r["space"]=typed_space(**args)
            self.assertEqual(select_typed([r],**kw)["selected"],[])
        r=deepcopy(a[1]);r["role"]="embedding"
        self.assertEqual(select_typed([r],**kw)["selected"],[])
        r=deepcopy(a[1]);r["batch_us"]+=1
        self.assertEqual(select_typed([a[1],r],**kw)["selected"],[])
        for field in ("execution_authorized","production_authority","measurement_signature_verified","checkpoint_resize_authorized"):
            self.assertIs(p[field],False)
        item["space"]["dimension"]=99
        self.assertEqual(a[1]["space"]["dimension"],384)
if __name__=="__main__":unittest.main()

