from pathlib import Path
import json,unittest
from itertools import product
import numpy as np
from rank_certificate_interpreter import encode,add,scale,entry,replay,selected,run
from pham_trace_interpreter import replay as integer_replay,run as pham_run,signature_check
from pham_integral_basis import diagonal_relations

W=Path(__file__).resolve().parents[1]/"witnesses"
class CertificateInterpreterTests(unittest.TestCase):
    def test_packed_scalar_equivalence_small(self):
        # Exhaust all 3^3 x 3^3 pairs; scaling by every residue.
        for p in (2,3):
            for a in product(range(p),repeat=3):
                A=encode(np.array([a,a,a]),p)[0]
                for c in range(p):
                    self.assertEqual(tuple(entry(scale(A,c,p),i) for i in range(3)),tuple(c*x%p for x in a))
                for b in product(range(p),repeat=3):
                    B=encode(np.array([b,b,b]),p)[0]
                    out=add(A,B,p,7)
                    self.assertEqual(tuple(entry(out,i) for i in range(3)),tuple((x+y)%p for x,y in zip(a,b)))
    def test_ordered_minors_small(self):
        for p in (2,3):
            r=replay(np.array([[1,1],[1,0]]),p)
            self.assertEqual(r["determinant"],(-1)%p)
            self.assertTrue(r["terminal_identity"])
            with self.assertRaisesRegex(ValueError,"zero ordered pivot"):
                replay(np.array([[1,1],[1,1]]),p)
            with self.assertRaisesRegex(ValueError,"certificate mismatch"):
                replay(np.eye(2,dtype=int),p,r)
        with self.assertRaises(ValueError):selected(np.eye(2),[0,0],[0,1])
    def test_integer_trace_and_signature(self):
        self.assertEqual(pham_run(W),json.loads((W/"pham-trace-interpreter.json").read_bytes()))
        self.assertEqual(signature_check()["positive"],1754)
        self.assertEqual(signature_check()["negative"],852)
    def test_integer_trace_tamper(self):
        a=diagonal_relations()
        c=json.loads((W/"pham-integral-basis.json").read_bytes())["pivot_steps"]
        c[0][2]*=-1
        with self.assertRaisesRegex(ValueError,"invalid unit pivot"):integer_replay(a,c)
    def test_full_modular_replay(self):
        self.assertEqual(run(W),json.loads((W/"rank-certificate-interpreter.json").read_bytes()))
if __name__=="__main__":unittest.main()
