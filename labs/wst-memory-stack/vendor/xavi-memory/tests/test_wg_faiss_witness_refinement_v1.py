import unittest,hashlib,numpy as np
from xavi_memory.wg_representation_space_v1 import space
from xavi_memory.wg_faiss_witness_refinement_v1 import search_refined_candidate
class FixtureIndex:
 def search(self,s,a,*,k):
  return dict(space_ref=s["space_ref"],dimension=s["dimension"],candidates=[dict(object_ref="fixture",witness_ref="fixture",score=1.)],source_custody_verified=False,semantic_truth_verified=False,production_authority=False)
class BridgeTest(unittest.TestCase):
 def test_bridge(self):
  s=space(producer_ref="shake256-512:"+"1"*128,projection_ref="shake256-512:"+"2"*128,dimension=3,modality="image",role="witness_feature")
  a=np.array([1,2,3],dtype=np.float32);h=hashlib.sha256(a.astype("<f4").tobytes()).hexdigest()
  r=dict(schema="xavi.witness.refinement/v1",space=dict(model=s["producer_ref"],revision=s["projection_ref"],coordinate=s["space_ref"],dimension=3),trajectory=[dict(output_sha256=h)],candidate_only=True,truth_authority=False,memory_authority=False,learning_authority=False,execution_authority=False)
  v=search_refined_candidate(FixtureIndex(),s,a,r);self.assertFalse(v["execution_authority"])
  for bad in (dict(r,memory_authority=True),dict(r,space=dict(r["space"],coordinate="other")),dict(r,trajectory=[dict(output_sha256="wrong")])):
   with self.assertRaises(ValueError):search_refined_candidate(FixtureIndex(),s,a,bad)
if __name__=="__main__":unittest.main()
