"""Checks the exact integer Bezout-style annihilator identities."""
import json
import unittest
from pathlib import Path

class DeterminantAnnihilator(unittest.TestCase):
    def test_actual_residues(self):
        data=json.loads((Path(__file__).resolve().parents[1]/"witnesses/rank-certificate-interpreter.json").read_text())
        for p in (2,3):
            self.assertEqual(data["results"][f"explicit_mod{p}"]["determinant"],1)
            self.assertEqual(data["results"][f"explicit_mod{p}"]["size"],1752)

    def test_exact_coefficient_identities(self):
        a,b=10,9
        A=2**a*3**b
        self.assertEqual(A,20155392)
        for t2 in range(-10,11):
            q=2*t2
            self.assertEqual((1-q)*sum(q**k for k in range(a)),1-q**a)
            self.assertEqual(3**b*(1-q**a)+t2**a*A,3**b)
        for t3 in range(-10,11):
            q=3*t3
            self.assertEqual((1-q)*sum(q**k for k in range(b)),1-q**b)
            self.assertEqual(1-q**b+t3**b*3**b,1)
