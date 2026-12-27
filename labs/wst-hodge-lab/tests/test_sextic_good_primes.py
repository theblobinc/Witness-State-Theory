from pathlib import Path
import json,tempfile,unittest
import numpy as np
from fermat_sextic_good_primes import (ROOT,G,dft,direct_coefficient,projection,
    annihilator_projection_check,norm_factor,orthogonality_check,classify)
from sextic_discriminant_free_spanning import run
from export_fourier_norm_lean import generate

W=Path(__file__).resolve().parents[1]/"witnesses"
class GoodPrimeTests(unittest.TestCase):
    def test_ring_and_orthogonality(self):
        orthogonality_check()
        self.assertEqual(len(classify()),1751)
        self.assertEqual(norm_factor(2**10*3**8),(10,8,1))
        self.assertEqual(norm_factor(2**10*3**8*5),(10,8,5))
        with self.assertRaises(ValueError):norm_factor(0)
    def test_pure_character(self):
        a=(3,3,3,3,3,3)
        f=ROOT[(G@np.array(a[:5]))%6,0]
        x,y=dft(f[None,:])
        self.assertEqual(np.count_nonzero(x),1)
        self.assertEqual(np.count_nonzero(y),0)
        self.assertEqual(direct_coefficient(f,a),(7776,0))
        # Norm of F is 2^10 3^10, so use the appropriate toy multiplier.
        annihilator_projection_check(f,a,(7776,0),10,10,7776**2)
        with self.assertRaisesRegex(ValueError,"constructive orbit projection"):
            annihilator_projection_check(f,a,(7775,0),10,10,7776**2)
    def test_norm_export(self):
        p=W/"sextic-good-prime-fourier.json"
        self.assertEqual(generate(p),(W.parent/"lean/drafts/HodgeFourierNormData.lean").read_text())
        r=json.loads(p.read_bytes());r["character_witnesses"][0]["coefficient"][0]+=1
        with tempfile.TemporaryDirectory() as d:
            q=Path(d)/"tamper.json";q.write_text(json.dumps(r))
            with self.assertRaises(ValueError):generate(q)
    def test_discriminant_free_replay(self):
        # Prove independence by running with both discriminant/pairing files
        # physically absent, not merely reporting an ignored flag.
        with tempfile.TemporaryDirectory() as d:
            q=Path(d)
            for p in W.glob("*.json"):
                if p.name not in ("exact-discriminant.json","pham-unimodular-pairing.json"):
                    (q/p.name).symlink_to(p)
            self.assertFalse((q/"exact-discriminant.json").exists())
            self.assertFalse((q/"pham-unimodular-pairing.json").exists())
            self.assertEqual(run(q),json.loads((W/"sextic-discriminant-free-spanning.json").read_bytes()))
if __name__=="__main__":unittest.main()
