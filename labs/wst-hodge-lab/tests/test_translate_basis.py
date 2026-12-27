import copy
import json
import unittest
from pathlib import Path
from itertools import product
import cycle_certificates as cc
import translate_basis as tb

CERT=Path(__file__).resolve().with_name("translate-basis-certificate.json")
if not CERT.exists():
    CERT=Path(__file__).resolve().parents[1]/"witnesses/translate-basis-certificate.json"

def independent_sparse_det(cert):
    """Whole 1751-column sparse elimination, not fresh-column block elimination."""
    columns=[tuple(a) for group in cert["groups"] for a in group["new_columns"]]
    idx={a:i for i,a in enumerate(columns)}
    basis={}; pivots=[]; det=1
    polys={k:cc.residue(k) for k in tb.KINDS}
    # Independently specialize coefficient powers and decode translation digits.
    for group in cert["groups"]:
        perm=group["permutation"]
        sg=(-1)**sum(perm[i]>perm[j] for i in range(6) for j in range(i+1,6))
        terms=[(tuple(e[j]+1 for j in perm),
                sg*sum(x*pow(8,i%4,109)*pow(57,i//4,109) for i,x in enumerate(v))%109)
               for e,v in polys[group["family"]].items()]
        for t in group["translate_indices"]:
            number=(137*t+19)%7776
            g=tuple(number//6**k%6 for k in range(5))
            row={idx[a]:(v*pow(64,sum(a[k]*g[k] for k in range(5)),109))%109 for a,v in terms}
            while row:
                j=min(row); d=row[j]
                if j not in basis:
                    inv=pow(d,-1,109)
                    basis[j]={k:v*inv%109 for k,v in row.items()}
                    pivots.append(j);det=det*d%109
                    break
                for k,v in basis[j].items():
                    n=(row.get(k,0)-d*v)%109
                    if n: row[k]=n
                    else: row.pop(k,None)
            else:
                raise ValueError("dependent full matrix row")
    if len(basis)!=len(columns):
        raise ValueError("not square full rank")
    sign=(-1)**sum(a>b for i,a in enumerate(pivots) for b in pivots[i+1:])
    return sign*det%109

class TranslateBasisTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.cert=json.loads(CERT.read_text())
    def test_replay(self):
        self.assertEqual(tb.verify(self.cert),
            {"rank":1751,"coordinate_det_mod_p":74,"gram_det_mod_p":62,"scaled_primitive_gram_det_mod_p":101,"scaled_full_gram_det_mod_p":61,"groups":125})
        self.assertEqual(self.cert["family_ranks"],{"linear":1001,"aoki-shioda":720,"type3":30})
    def test_independent_whole_matrix(self):
        self.assertEqual(independent_sparse_det(self.cert),74)
    def test_changed_pivot_rejected(self):
        c=copy.deepcopy(self.cert)
        c["groups"][0]["pivot_values"][0]=0
        with self.assertRaisesRegex(ValueError,"elimination receipt"):
            tb.verify(c)
    def test_repeated_translate_rejected(self):
        c=copy.deepcopy(self.cert)
        c["groups"][0]["translate_indices"][1]=c["groups"][0]["translate_indices"][0]
        with self.assertRaisesRegex(ValueError,"block coverage"):
            tb.verify(c)
    def test_lattice_prime_audit(self):
        from lattice_prime_audit import audit
        witness=CERT.with_name("lattice-prime-audit.json")
        got=audit(CERT)
        self.assertEqual(got,json.loads(witness.read_text()))
        self.assertEqual(got["nondividing_primes"],[109,157,229,277,397,433,457,601,733,997])
        self.assertEqual(got["dividing_primes"],[])
    def test_regenerate(self):
        self.assertEqual(tb.construct(),self.cert)

if __name__=="__main__":
    unittest.main()
