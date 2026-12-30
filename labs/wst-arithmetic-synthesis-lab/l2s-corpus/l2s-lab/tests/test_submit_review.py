import sys,tempfile,unittest
from pathlib import Path
from unittest.mock import patch
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from submit_review import publish
class PublicationTests(unittest.TestCase):
    def test_no_implicit_upload(self):
        with self.assertRaises(ValueError):publish("/unused","fixture","/unused","hash","theblobinc","/unused",False)
    def test_uncertain_attempt_not_replayed(self):
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)/"attempt.json";p.write_text("{}")
            with patch("submit_review.publication_preflight") as pre:
                with self.assertRaises(ValueError):publish(d,"fixture","/unused","hash","theblobinc",p,True)
                pre.assert_not_called()
if __name__=="__main__":unittest.main()
