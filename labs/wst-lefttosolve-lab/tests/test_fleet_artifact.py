import json
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from fleet_artifact import digest, load, export

class FleetArtifactTests(unittest.TestCase):
    def test_wrong_hash_refused_before_load(self):
        with tempfile.TemporaryDirectory() as d:
            p=Path(d);a=p/"img.oci";a.write_bytes(b"not a real archive")
            m=p/"manifest.json"
            m.write_text(json.dumps({"schema":"wst-lts-fleet-artifact-v1","image_id":"sha256:"+"a"*64,
                                     "archive_sha256":digest(a),"bytes":a.stat().st_size}))
            with patch("fleet_artifact.subprocess.run") as run:
                with self.assertRaises(ValueError):load(a,m,"wrong")
                run.assert_not_called()
    def test_unqualified_export_refused(self):
        with tempfile.TemporaryDirectory() as d:
            p=Path(d);q=p/"qualification.json";q.write_text("{}")
            with patch("fleet_artifact.inspect") as inspect:
                with self.assertRaises(ValueError):export("sha256:"+"a"*64,q,p/"img.oci",p/"manifest.json")
                inspect.assert_not_called()
