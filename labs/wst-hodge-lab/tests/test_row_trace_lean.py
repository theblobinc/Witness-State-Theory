import json,sys,tempfile,unittest
from pathlib import Path
import numpy as np
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/"src"))
from export_row_trace_lean import schedule,row_replay,emit
from rank_certificate_interpreter import replay
class RowTrace(unittest.TestCase):
    def test_real_pivots(self):
        for p,m in [(2,[[1,1],[1,0]]),(3,[[1,2],[2,2]])]:
            a=np.array(m);r,t=schedule(a,p)
            for i,row in enumerate(r):
                self.assertEqual(row_replay(row,i,t,p,len(r)),(1<<i,0))
            with tempfile.TemporaryDirectory() as d:
                b=emit(a,p,d,1);old=replay(a,p)
                self.assertEqual(b["initial_sha256"],old["source_packed_sha256"])
                self.assertEqual(b["terminal_sha256"],old["terminal_sha256"])
                self.assertEqual(b["rows_replayed"],2)
                self.assertIn("theorem indices",(Path(d)/"RowTraceAssembly.lean").read_text())
    def test_tamper(self):
        a=np.array([[1,2],[2,2]]);r,t=schedule(a,3)
        altered=t.copy();altered[0]=(0,(0,1))
        with self.assertRaises(ValueError):row_replay(r[0],0,altered,3,2)
        with self.assertRaises(ValueError):row_replay((3,3),0,t,3,2)
        with self.assertRaises(ValueError):schedule(np.array([[1,1],[1,1]]),2)
if __name__=="__main__":unittest.main()
