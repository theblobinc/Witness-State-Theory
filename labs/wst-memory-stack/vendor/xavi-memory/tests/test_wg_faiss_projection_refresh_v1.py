# SPDX-License-Identifier: MIT
import unittest
from test_wg_faiss_projection_generation_v1 import Generation,sample
from xavi_memory.wg_faiss_projection_refresh_v1 import refresh

class Refresh(unittest.TestCase):
    def setUp(self):
        self.fixture=Generation("test_append_replay")
        self.fixture.setUp();self.addCleanup(self.fixture.doCleanups)
    def run_refresh(self,ref=None):
        f=self.fixture
        return refresh(f.src,f.dst,f.gen,previous_ref=ref or f.a["generation_ref"])
    def test_noop(self):
        f=self.fixture;r=self.run_refresh()
        self.assertEqual(r["generation_ref"],f.a["generation_ref"])
        self.assertEqual(r["new_record_count"],0)
        self.assertEqual(r["status"],"unchanged_verified_source_pages")
        self.assertFalse(r["source_custody_verified"]);self.assertFalse(r["training_admission"])
    def test_modified_source_same_name(self):
        import json
        p=self.fixture.first
        a=json.loads(p.read_text())
        a["samples"][0]["vector"][0]=0.5
        p.write_text(json.dumps(a))
        with self.assertRaisesRegex(ValueError,"source_page_integrity"):self.run_refresh()
    def test_append_and_replay(self):
        f=self.fixture;f.page([sample("new")])
        r=self.run_refresh();self.assertEqual(r["sequence"],2)
        self.assertEqual(r["counts"],{"development":2,"heldout":1})
        self.assertEqual(r["new_record_count"],1)
        self.assertEqual(self.run_refresh()["generation_ref"],r["generation_ref"])
        self.assertEqual(self.run_refresh(r["generation_ref"])["new_record_count"],0)
    def test_missing_page(self):
        self.fixture.first.unlink()
        with self.assertRaisesRegex(ValueError,"source_page_regression"):self.run_refresh()
if __name__=="__main__":unittest.main()
