import io
import json
import sys
import tempfile
import time
import unittest
from pathlib import Path
from unittest.mock import patch
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from problem_discovery import Catalogue, problem_id
from research_matching import match
from lease_manager import LocalReservations
from lean_verify import sha, check, FORMAL_COMMIT
from submission import prepare

class AdapterTests(unittest.TestCase):
    def test_ids(self):
        self.assertEqual(problem_id("a.R1.H2"),"a.R1.H2")
        for x in ("../x","a/b","--help","a?b","a..b","a\n",None):
            with self.assertRaises(ValueError): problem_id(x)

    def test_catalogue_schema(self):
        class Opener:
            def open(self, request, timeout):
                assert request.full_url.startswith("https://lefttosolve.com/api/problems?")
                return io.BytesIO(b'{"items":[{"id":"abc"}],"total":1,"upstream":{"commit":"x"}}')
        self.assertEqual(Catalogue(opener=Opener()).search("Hodge")["items"][0]["id"],"abc")

    def test_schema_reject(self):
        class Opener:
            def open(self, request, timeout): return io.BytesIO(b'{"unexpected":[]}')
        with self.assertRaises(ValueError): Catalogue(opener=Opener()).search("Hodge")

    def test_matching(self):
        row={"id":"a","title":"Fourier identities","kind":"known"}
        values=[row,dict(row,id="b",solved=True),dict(row,id="c",pending=True),dict(row,id="d",state="reported"),dict(row,id="e",claimed=True),dict(row,id="f",source="not formalized"),dict(row,id="g",kind="unformalized")]
        self.assertEqual([x["id"] for x in match(values,{"hodge":["fourier"]})],["a"])

    def test_local_reservation(self):
        with tempfile.TemporaryDirectory() as tmp:
            x=LocalReservations(tmp)
            x.modify("abc","muse",60,now=100)
            with self.assertRaises(ValueError): x.modify("abc","codex",60,now=101)
            x.modify("abc","codex",60,now=161)
            with self.assertRaises(ValueError): x.modify("abc","muse",release=True,now=162)
            self.assertIsNone(x.modify("abc","codex",release=True,now=162))

    def test_checker_requires_permission(self):
        with self.assertRaises(ValueError): check("/invalid","0"*40,"abc","/invalid",False)

    def test_submission_not_sent_and_hash_bound(self):
        with tempfile.TemporaryDirectory() as tmp:
            p=Path(tmp); (p/"proofs").mkdir(); (p/"tools").mkdir()
            proof=p/"proofs/abc.lean"; proof.write_text("theorem example : True := True.intro")
            (p/"lean-toolchain").write_text("pin"); (p/"tools/oma.sh").write_text("reviewed")
            v={"id":"abc","accepted":True,"rc":0,"fresh_verdict":True,"checked_file":"proofs/abc.lean","proof_sha256":sha(proof),"client_commit":"0"*40,"formal_conjectures_commit":FORMAL_COMMIT,"checked_at":time.time(),"toolchain_sha256":sha(p/"lean-toolchain"),"checker_sha256":sha(p/"tools/oma.sh")}
            receipt=p/"receipt.json"; receipt.write_text(json.dumps(v))
            with patch("submission.approved_checkout",return_value=p), patch("submission.toolchain_path",return_value=p/"lean-toolchain"):
                out=prepare(p,"abc",receipt,p/"handoff.json",sha(proof),"theblobinc")
                self.assertEqual(out["state"],"reviewed handoff; not sent")
                proof.write_text("changed")
                with self.assertRaises(ValueError): prepare(p,"abc",receipt,p/"handoff.json",v["proof_sha256"],"theblobinc")
                with self.assertRaises(ValueError): prepare(p,"abc",receipt,p/"handoff.json",sha(proof),"other")

if __name__=="__main__": unittest.main()
