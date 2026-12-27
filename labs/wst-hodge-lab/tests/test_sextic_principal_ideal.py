import json
from pathlib import Path
import sys
import unittest
from math import lcm
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from sextic_principal_ideal import minimum_integer,quotient,ideal_integer
W=Path(__file__).resolve().parents[1]/"witnesses"
class PrincipalIdeal(unittest.TestCase):
    def test_small(self):
        self.assertEqual(minimum_integer(6,6),18)
        self.assertEqual(quotient(6,6,18),(2,-1))
        with self.assertRaises(ValueError):quotient(6,6,9)
        self.assertEqual(ideal_integer([6,0],[0,4]),2)
    def test_records(self):
        source=json.loads((W/"sextic-good-prime-fourier.json").read_text())
        cert=json.loads((W/"sextic-principal-ideal.json").read_text())
        rows=cert["ordered_records_minimum_quotient_all_ideal_best_single"]
        self.assertEqual(len(rows),1751)
        for r,(mi,a,b,all_m,best) in zip(source["character_witnesses"],rows):
            u,v=r["coefficient"]
            self.assertEqual(mi,minimum_integer(u,v))
            self.assertEqual((a,b),quotient(u,v,2592))
            self.assertEqual(mi%all_m,0)
            self.assertEqual(best%all_m,0)
        self.assertEqual(lcm(*(r[0] for r in rows)),2592)
        self.assertEqual(lcm(*(r[3] for r in rows)),2592)
        self.assertEqual(lcm(*(r[4] for r in rows)),2592)
        self.assertEqual(cert["annihilator"],20155392)
if __name__=="__main__":unittest.main()
