import tempfile, unittest, sys
from pathlib import Path
from unittest.mock import patch
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from challenge_tracks import lab_matches,intake,stage,corpus_search,save_exact

class TrackTests(unittest.TestCase):
    def test_intake_stage_binding(self):
        class Client:
            def brief(self, ident): return b"exact upstream target"
        with tempfile.TemporaryDirectory() as d:
            p=Path(d); intake("collatz","abc",p,Client())
            f=p/"answer.lean"; f.write_text("theorem candidate : True := True.intro")
            self.assertEqual(stage("collatz","abc",p,f)["id"],"abc")
            with self.assertRaises(ValueError): stage("collatz","other",p,f)
    def test_hodge_confirmation(self):
        class Client:
            def brief(self, ident): return b'proposed exact target'
        with tempfile.TemporaryDirectory() as d:
            p=Path(d); ident='wp-hodge-conjecture'; b=intake('hodge',ident,p,Client())
            f=p/'candidate.lean'; f.write_text('theorem candidate : True := True.intro')
            with self.assertRaises(ValueError): stage('catalogue',ident,p,f)
            self.assertEqual(stage('hodge',ident,p,f,b['brief_sha256'])['id'],ident)
    def test_snapshot_no_overwrite(self):
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)/"e";save_exact(p,b"a")
            with self.assertRaises(ValueError): save_exact(p,b"b")
    def test_search_ignores_other_adapter_and_secret(self):
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)
            for lab in ("wst-collatz-lab","wst-lefttosolve-lab"):
                q=p/"labs"/lab/"docs";q.mkdir(parents=True)
                (q/"collatz.md").write_text("Collatz terminal descent")
                (q/".env").write_text("Collatz password secret")
            r=lab_matches(p,"Collatz descent")
            self.assertEqual(len(r),1)
            self.assertIn("wst-collatz-lab",r[0][1])
    def test_corpus_absent(self):
        self.assertEqual(corpus_search("collatz",Path("/not-a-query-script"))["status"],"unavailable")

if __name__=="__main__": unittest.main()
