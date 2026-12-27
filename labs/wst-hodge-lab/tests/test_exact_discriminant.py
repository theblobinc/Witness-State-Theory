import itertools
import json
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
import exact_discriminant as ed

class ExactDiscriminantTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.basis = ROOT / "witnesses" / "translate-basis-certificate.json"
        cls.computed = ed.audit(cls.basis)
        cls.saved = json.loads((ROOT / "witnesses" / "exact-discriminant.json").read_text())

    def test_fraction_free_against_permutation_sum(self):
        matrices = [
            [[(0,0),(1,1)],[(2,1),(3,2)]],
            [[(2,1),(0,1),(1,0)],[(1,2),(3,0),(2,-1)],[(1,1),(0,2),(3,2)]],
            [[(1,0),(1,0)],[(1,0),(1,0)]],
            [[(0,0)]], [],
        ]
        for a in matrices:
            value = (0,0)
            for perm in itertools.permutations(range(len(a))):
                inversions = sum(perm[i]>perm[j] for i in range(len(perm)) for j in range(i+1,len(perm)))
                term = ed.ONE
                for i,j in enumerate(perm):
                    term = ed.mul(term,a[i][j])
                s = (-1)**inversions
                value = tuple(x+s*y for x,y in zip(value,term))
            self.assertEqual(ed.bareiss([row[:] for row in a]),value)

    def test_exact_division(self):
        self.assertEqual(ed.divexact(ed.mul((17,-4),(5,7)),(5,7)),(17,-4))
        with self.assertRaises(ArithmeticError):
            ed.divexact((1,0),(2,0))

    def test_certificate_reproduction(self):
        self.assertEqual(self.computed,self.saved)
        self.assertEqual(len(self.computed["fourier_minors"]),125)

    def test_complete_factorizations(self):
        c = self.computed
        self.assertTrue(c["complete_factorization"])
        self.assertEqual(c["unresolved_cofactors"],[])
        for factors, value in [
            (c["known_prime_factors"], c["discriminant_decimal"]),
            (c["raw_cycle_lattice_known_prime_factors"], c["raw_cycle_lattice_discriminant_decimal"]),
            (c["primitive_integral_basis"]["known_prime_factors"],c["primitive_integral_basis"]["discriminant_decimal"]),
        ]:
            self.assertEqual(set(factors),{"2","3"})
            self.assertEqual(ed.decimal(2**factors["2"]*3**factors["3"]),value)
        self.assertEqual(c["known_prime_factors"],{"2":5242,"3":5995})
        self.assertEqual(c["raw_cycle_lattice_known_prime_factors"],{"2":1740,"3":2493})
        self.assertEqual(c["primitive_integral_basis"]["known_prime_factors"],{"2":1741,"3":2494})

    def test_all_previous_modular_receipts(self):
        audit = json.loads((ROOT/"witnesses"/"lattice-prime-audit.json").read_text())
        self.assertEqual(audit["basis_certificate_sha256"],self.computed["basis_sha256"])
        for row in audit["results"]:
            p = row["prime"]
            residue = pow(2,5242,p)*pow(3,5995,p)%p
            self.assertEqual(residue,row["discriminant_mod_p"])
            for embedding in row["embeddings"]:
                self.assertEqual(residue,embedding["integral_discriminant_mod_p"])

    def test_tamper_rejected(self):
        cert = json.loads(self.basis.read_text())
        cert["coordinate_det_mod_p"]=0
        with tempfile.TemporaryDirectory() as d:
            p = Path(d)/"bad.json";p.write_text(json.dumps(cert))
            with self.assertRaises((ValueError,AssertionError)):
                ed.audit(p)

if __name__=="__main__":
    unittest.main()
