import json,unittest
from pathlib import Path
import numpy as np
from pham_integral_basis import primitive_basis,restrict,main
from pham_unimodular_pairing import run as pairing,bareiss

W=Path(__file__).resolve().parents[1]/"witnesses"
class PhamIntegralBasisTests(unittest.TestCase):
    def test_presentation(self):
        free,piv,m,r=primitive_basis()
        self.assertEqual((len(free),len(piv)),(2605,520))
        self.assertEqual(r["max_expression_entry"],2)
        saved=json.loads((W/"pham-integral-basis.json").read_bytes())
        self.assertEqual(r,{k:saved[k] for k in r})
    def test_reconstruction_tamper(self):
        free,piv,m,_=primitive_basis()
        x=np.zeros((1,3126),dtype=np.int64)
        x[0,free[0]]=1
        x[:,piv]=x[:,free]@m.T
        self.assertEqual(restrict(x,free,piv,m).shape,(1,2606))
        x[0,piv[0]]+=1
        with self.assertRaisesRegex(ValueError,"relation violation"):
            restrict(x,free,piv,m)
    def test_full_explicit_cycles(self):
        self.assertEqual(main(W),json.loads((W/"pham-integral-basis.json").read_bytes()))
    def test_bareiss(self):
        self.assertEqual(bareiss([[0,1,2],[1,2,3],[4,5,6]])[0],0)
        self.assertEqual(bareiss([[0,1],[1,0]])[0],-1)
        self.assertEqual(bareiss([[2,3],[3,5]])[0],1)
    def test_full_unimodularity(self):
        r=pairing(W)
        self.assertEqual(r,json.loads((W/"pham-unimodular-pairing.json").read_bytes()))
        self.assertEqual(r["determinant"],1)
if __name__=="__main__":unittest.main()
