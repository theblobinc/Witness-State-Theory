# SPDX-License-Identifier: MIT
import unittest
import numpy as np
from xavi_memory import wg_representation_contract_v1 as typed
from xavi_memory.wg_arp_faiss_bridge_v1 import ArpCandidateIndex,bind

def ref(x):return typed.commit("FIXTURE",x.encode())
def space(d,p="projection",domain="domain"):
    return typed.space(model_ref=ref("model"),projection_ref=ref(p),modality="text",dimension=d,type_domain_ref=ref(domain))
def attrs():return dict(encoder_id="fixture",object_ref=ref("object"),object_type="meta-object",source_ref=ref("source"),witness_ref=ref("witness"))

class ArpBridge(unittest.TestCase):
    def test_dimensions(self):
        i=ArpCandidateIndex(namespace="fixture",split="development",byte_budget=1024*1024)
        refs=set()
        for d in (256,384,512,1024,4096,8192):
            s=space(d);v=np.arange(1,d+1,dtype=np.float32)
            b=i.add(s,v,**attrs());refs.add(b["binding_ref"])
            q=i.search(s,v,encoder_id="fixture")
            self.assertEqual(q["candidates"][0]["binding"],b)
            self.assertGreater(q["candidates"][0]["score"],.99999)
            self.assertEqual(b["arp"]["object_id"],ref("object"))
            self.assertEqual(b["arp"]["witness_ref"],ref("witness"))
            self.assertFalse(q["production_authority"])
        self.assertEqual(len(refs),6)
    def test_space_isolation(self):
        i=ArpCandidateIndex(namespace="fixture",split="development",byte_budget=4096)
        i.add(space(256),np.ones(256),**attrs())
        for s in (space(512),space(256,"different"),space(256,domain="different")):
            with self.assertRaises(ValueError):i.search(s,np.ones(s["dimension"]),encoder_id="fixture")
        with self.assertRaises(ValueError):i.search(space(256),np.ones(512),encoder_id="fixture")
        with self.assertRaises(ValueError):i.search(space(256),np.ones(256),encoder_id="other")
    def test_binding_changes(self):
        s=space(256);a=np.ones(256);b=a.copy();b[0]=2
        x,_=bind(s,a,byte_budget=1024,**attrs());y,_=bind(s,b,byte_budget=1024,**attrs())
        self.assertNotEqual(x["binding_ref"],y["binding_ref"])
        self.assertNotEqual(x["arp"]["vector_digest"],y["arp"]["vector_digest"])
        self.assertNotEqual(x["typed_binding"]["vector_ref"],y["typed_binding"]["vector_ref"])
        self.assertEqual(x["arp"]["object_id"],y["arp"]["object_id"])
    def test_budget_duplicate_and_copy(self):
        i=ArpCandidateIndex(namespace="fixture",split="development",byte_budget=1024)
        s=space(256);v=np.ones(256);b=i.add(s,v,**attrs())
        b["arp"]["object_id"]="tampered"
        self.assertEqual(i.search(s,v,encoder_id="fixture")["candidates"][0]["binding"]["arp"]["object_id"],ref("object"))
        with self.assertRaises(ValueError):i.add(s,v,**attrs())
        with self.assertRaises(ValueError):i.add(space(512),np.ones(512),**attrs())
    def test_invalid_vectors(self):
        s=space(256)
        for v in (np.zeros(256),np.full(256,np.nan),np.ones(255)):
            with self.assertRaises(ValueError):bind(s,v,byte_budget=1024,**attrs())
if __name__=="__main__":unittest.main()
