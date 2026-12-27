from pathlib import Path
import json,sys,unittest
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/"src"))
from lean_axiom_inventory import run
class AxiomInventory(unittest.TestCase):
    def test_receipts_and_sources(self):
        r=run(ROOT)
        self.assertEqual(r,json.loads((ROOT/"witnesses/lean-axiom-inventory.json").read_text()))
        self.assertEqual((r["module_count"],r["declaration_count"]),(26,186))
        self.assertEqual(r["categories"],{"axiom_free":30,"standard_only":156,"native_decide":0,"sorryAx":0,"other_nonstandard":0})
if __name__=="__main__":unittest.main()
