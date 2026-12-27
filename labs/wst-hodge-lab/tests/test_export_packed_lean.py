import json
from pathlib import Path
import sys,tempfile,unittest
import numpy as np
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from export_packed_lean import export
from rank_certificate_interpreter import replay
class Export(unittest.TestCase):
    def test_chained_blocks(self):
        for p,a in [(2,[[1,1],[1,0]]),(3,[[2,1],[2,2]])]:
            a=np.array(a)
            with tempfile.TemporaryDirectory() as t:
                r=export(a,p,t,1);reference=replay(a,p)
                self.assertEqual(r["initial_sha256"],reference["source_packed_sha256"])
                self.assertEqual(r["terminal_sha256"],reference["terminal_sha256"])
                self.assertEqual(len(r["files"]),2)
                self.assertEqual(r["files"][0]["output_sha256"],r["files"][1]["input_sha256"])
                self.assertIn("theorem full_replay",(Path(t)/"FullMinor.lean").read_text())
                self.assertIn(":= rfl",(Path(t)/"FullMinor.lean").read_text())
                self.assertNotIn("native_decide",(Path(t)/"Block0000.lean").read_text())
    def test_reject_singular(self):
        with tempfile.TemporaryDirectory() as t:
            with self.assertRaises(ValueError):export(np.array([[1,1],[1,1]]),2,t,1)
if __name__=="__main__":unittest.main()
