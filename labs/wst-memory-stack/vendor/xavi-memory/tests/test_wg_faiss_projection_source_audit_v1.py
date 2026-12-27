# SPDX-License-Identifier: MIT
import unittest,json
from test_wg_faiss_projection_generation_v1 import Generation,sample
from xavi_memory.wg_faiss_projection_source_audit_v1 import audit
class SourceAudit(unittest.TestCase):
    def setUp(self):
        self.f=Generation("test_append_replay");self.f.setUp();self.addCleanup(self.f.doCleanups)
        self.scratch=self.f.root/"scratch";self.scratch.mkdir(mode=0o700)
    def run_audit(self,**kw):
        f=self.f
        args=dict(generation_ref=f.a["generation_ref"],scratch_root=self.scratch);args.update(kw)
        return audit(f.src,f.dst,f.gen,**args)
    def test_exact_replay(self):
        a=self.run_audit();self.assertTrue(a["deterministic_source_replay_verified"])
        self.assertFalse(a["training_admission"]);self.assertEqual(a["counts"],{"development":1,"heldout":1})
        self.assertEqual(a,self.run_audit());self.assertEqual(list(self.scratch.iterdir()),[])
    def test_new_page_requires_new_pin(self):
        self.f.page([sample("new")])
        with self.assertRaisesRegex(ValueError,"source_batch_mismatch"):self.run_audit()
        self.assertEqual(list(self.scratch.iterdir()),[])
        g=self.f.make(self.f.a["generation_ref"])
        self.assertEqual(self.run_audit(generation_ref=g["generation_ref"])["counts"]["development"],2)
    def test_changed_bytes(self):
        p=self.f.first;a=json.loads(p.read_text());a["samples"][0]["vector"][0]=0.5;p.write_text(json.dumps(a))
        with self.assertRaisesRegex(ValueError,"source_page_integrity"):self.run_audit()
    def test_scratch_isolation(self):
        with self.assertRaisesRegex(ValueError,"scratch_isolation"):self.run_audit(scratch_root=self.f.dst)
if __name__=="__main__":unittest.main()
