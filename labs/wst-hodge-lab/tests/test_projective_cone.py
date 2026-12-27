import json,unittest
from pathlib import Path
from projective_cone_audit import run
from divisor_nondiagonal_screen import run as screen
W=Path(__file__).resolve().parents[1]/"witnesses"
class ProjectiveConeTests(unittest.TestCase):
    def test_geometric_pairing(self):
        r=run();self.assertEqual(r,json.loads((W/"projective-cone-audit.json").read_bytes()))
        self.assertEqual(len(r["pairing_controls"]),15)
    def test_extended_screen(self):
        r=screen(json.loads((W/"divisor-equation-target.json").read_bytes()))
        self.assertEqual(json.loads(json.dumps(r)),json.loads((W/"divisor-nondiagonal-screen.json").read_bytes()))
        for s in r["results"].values():
            self.assertEqual((s["tested"],s["survivor_count"],s["quadric_rank_histogram"]["4"]),(48494,2552,6))
            for v in s["rank_at_least_3_survivors"]:
                q=v["quadric"];self.assertEqual(q[4],1);self.assertEqual(pow(q[6],6,13),12)
if __name__=="__main__":unittest.main()
