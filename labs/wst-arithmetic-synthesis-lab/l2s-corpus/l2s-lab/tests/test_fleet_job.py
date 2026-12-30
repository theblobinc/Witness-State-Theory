import importlib.util
from pathlib import Path
import tempfile
import unittest
import hashlib

module_path = Path(__file__).resolve().parents[1] / "infra/fleet_job.py"
spec = importlib.util.spec_from_file_location("fleet_job", module_path)
fleet = importlib.util.module_from_spec(spec)
spec.loader.exec_module(fleet)
IMAGE = "registry.example/wst/checker@sha256:" + "a" * 64

class FleetJobTest(unittest.TestCase):
    def test_probe_isolated(self):
        policy, job = fleet.render(IMAGE, "lts-probe")["items"]
        self.assertEqual(policy["spec"]["egress"], [])
        pod = job["spec"]["template"]["spec"]
        self.assertFalse(pod["automountServiceAccountToken"])
        self.assertNotIn("volumes", pod)
        self.assertTrue(pod["securityContext"]["runAsNonRoot"])
        c = pod["containers"][0]
        self.assertFalse(c["securityContext"]["allowPrivilegeEscalation"])
        self.assertEqual(c["securityContext"]["capabilities"]["drop"], ["ALL"])
        self.assertEqual(c["args"], ["probe"])
    def test_exact_candidate(self):
        with tempfile.TemporaryDirectory() as d:
            p = Path(d) / "test.lean"
            p.write_text("theorem x : True := trivial\n")
            _, cfg, job = fleet.render(IMAGE, "lts-test", problem="foo.bar", candidate=p)["items"]
            self.assertTrue(cfg["immutable"])
            self.assertEqual(cfg["data"]["candidate.lean"], p.read_text())
            self.assertIn(hashlib.sha256(p.read_bytes()).hexdigest(), job["spec"]["template"]["spec"]["containers"][0]["args"])
    def test_refuse_mutable_or_incomplete(self):
        for image in ["registry.example/wst/checker:latest", "foo", IMAGE + "x"]:
            with self.assertRaises(ValueError):
                fleet.render(image, "lts-probe")
        with self.assertRaises(ValueError):
            fleet.render(IMAGE, "lts-probe", problem="foo")
        with self.assertRaises(ValueError):
            fleet.render(IMAGE, "bad/name")
