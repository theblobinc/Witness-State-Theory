import json
import subprocess
import tempfile
import unittest
from pathlib import Path
import numpy as np
from fourfold_cold_replay import elimination,run,word_action,G

W=Path(__file__).resolve().parents[1]/'witnesses'
S=W.parent/'src'
class ColdReplayTests(unittest.TestCase):
    def test_explicit_rank_and_minor_on_rectangular_matrix(self):
        with tempfile.TemporaryDirectory() as tmp:
            exe=Path(tmp)/'rank'
            subprocess.run(['g++','-O3','-std=c++17',str(S/'fourfold_rank_replay.cpp'),'-o',str(exe)],check=True)
            m=np.array([[0,0,0,0],[0,2,1,0],[0,1,1,0],[0,0,0,1]],dtype=np.int64)
            r=elimination(exe,m,3)
            self.assertEqual((r['rank'],r['ordered_minor_det']),(3,1))
            self.assertEqual(r['rows'],[1,2,3])
            self.assertEqual(r['columns'],[1,2,3])
    def test_full_cold_replay_without_any_saved_matrix(self):
        result=run(W)
        self.assertEqual(result,json.loads((W/'fourfold-cold-replay.json').read_bytes()))
        self.assertEqual(result['entrywise_comparisons'],419904)
        self.assertEqual(result['full_rank_with_hyperplane'],1752)
        self.assertEqual(result['results']['full_mod3']['ordered_minor_det'],2)
