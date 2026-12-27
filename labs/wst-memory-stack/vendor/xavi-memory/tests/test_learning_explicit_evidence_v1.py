# SPDX-License-Identifier: MIT OR Apache-2.0
"""Read-only regression for explicit learning evidence; no training or deployment."""
import importlib.util
from pathlib import Path
import unittest

path = Path(__file__).resolve().parents[1] / "src/xavi_memory/wg_model_learning.py"
spec = importlib.util.spec_from_file_location("typed_learning_fixture", path)
mod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(mod)

FIELDS = ("outcomeWitnessed", "temporalCreditAvailable",
          "dependencyCreditAvailable", "validationPassed", "lineageSafe")

class TypedLearningRequirements(unittest.TestCase):
    def setUp(self):
        self.evidence = dict.fromkeys(FIELDS, True)
        self.proposal = mod.project_model_proposal({
            "model": {"modelId": "fixture/model", "revision": "fixture"},
            "inputDigest": "sha256:input", "outputDigest": "sha256:output",
            "inputRef": "memory://fixture/input",
            "proposalWitnessDigest": "sha256:proposal"})
        self.label = {"origin": "external-observed", "epistemicStatus": "observed",
                      "witnessDigest": "sha256:independent", "authorityFamily": "fixture-evaluator",
                      "contentDigest": "sha256:target", "contentRef": "memory://fixture/target"}

    def test_all_affirmative(self):
        self.assertEqual(mod.learning_requirements(self.evidence), self.evidence)
        self.assertIs(mod.assess_replay_admission(self.proposal, self.evidence, self.label)["trainingEligible"], True)

    def test_missing_requirements(self):
        for field in FIELDS:
            with self.subTest(field=field):
                ev = dict(self.evidence)
                del ev[field]
                self.assertIs(mod.learning_requirements(ev)[field], False)
                self.assertIs(mod.assess_replay_admission(self.proposal, ev, self.label)["trainingEligible"], False)

    def test_non_affirmative_and_typed_values(self):
        for field in FIELDS:
            for value in (False, None, 0, 1, "false", "true", "Unobserved",
                          "Absent", {"state": "Unobserved"}, {"state": "Absent"}, []):
                with self.subTest(field=field, value=value):
                    ev = dict(self.evidence, **{field: value})
                    self.assertIs(mod.learning_requirements(ev)[field], False)
                    self.assertIs(mod.assess_replay_admission(self.proposal, ev, self.label)["trainingEligible"], False)

    def test_explicit_label_status_for_both_origins(self):
        for origin in ("external-observed", "validated-proposal"):
            for state in ("observed", "supported", "Unobserved", "Absent",
                          "reported", "contested", "rejected", "", None,
                          False, 1, {"state": "Unobserved"}):
                with self.subTest(origin=origin, state=state):
                    label = dict(self.label, origin=origin, epistemicStatus=state)
                    if origin == "validated-proposal":
                        label["contentDigest"] = self.proposal["outputDigest"]
                    gate = mod.assess_replay_admission(self.proposal, self.evidence, label)
                    expected = state in ("observed", "supported")
                    self.assertIs(gate["trainingEligible"], expected)
                    self.assertIs(gate["checks"]["targetSemanticsValid"], expected)
                    if isinstance(state, str) and state:
                        self.assertEqual(gate["labelEpistemicStatus"], state)

    def test_label_metadata_not_inferred(self):
        for field in ("origin", "epistemicStatus"):
            with self.subTest(field=field):
                label = dict(self.label)
                del label[field]
                gate = mod.assess_replay_admission(self.proposal, self.evidence, label)
                self.assertFalse(gate["trainingEligible"])
                self.assertIn("targetSemanticsValid", gate["blockers"])

    def test_unknown_origins_not_coerced(self):
        for origin in ("Unobserved", "Absent", "", None, True,
                       {"state": "Unobserved"}, " external-observed"):
            with self.subTest(origin=origin):
                gate = mod.assess_replay_admission(
                    self.proposal, self.evidence, dict(self.label, origin=origin))
                self.assertFalse(gate["trainingEligible"])
                self.assertIn("targetSemanticsValid", gate["blockers"])

    def test_checkpoint_counts_preserve_unknown(self):
        def fixture():
            return {
                "model": {"modelId": "fixture/model", "revision": "fixture"},
                "artifactDigest": "sha256:artifact",
                "artifactRef": "file:///fixture/model",
                "replayManifestDigest": "sha256:replay",
                "trainingReceiptDigest": "sha256:training",
                "evaluationWitnessDigest": "sha256:external",
                "evaluationAuthorityFamily": "fixture-evaluator",
                "admittedReplayCount": 20,
                "rejectedReplayCount": 0,
                "metrics": {"heldoutCount": 32, "candidateScore": .81,
                            "incumbentScore": .79, "maxComponentRegression": .01},
            }
        valid = mod.project_candidate_checkpoint(fixture())
        self.assertEqual(valid["rejectedReplayCount"], 0)
        self.assertTrue(mod.assess_checkpoint_promotion(valid)["checks"]["replayClosed"])
        for field, blocker in (("admittedReplayCount", "replayPresent"),
                               ("rejectedReplayCount", "replayClosed"),
                               ("heldoutCount", "heldoutSufficient")):
            for malformed in (None, False, True, -1, .4, "0", "Unobserved",
                              {"state": "Absent"}, "missing"):
                with self.subTest(field=field, malformed=malformed):
                    raw = fixture()
                    target = raw["metrics"] if field == "heldoutCount" else raw
                    if malformed == "missing":
                        del target[field]
                    else:
                        target[field] = malformed
                    projected = mod.project_candidate_checkpoint(raw)
                    observed = projected["metrics"] if field == "heldoutCount" else projected
                    self.assertIsNone(observed[field])
                    result = mod.assess_checkpoint_promotion(projected)
                    self.assertIn(blocker, result["blockers"])
                    self.assertFalse(result["eligibleForExternalPromotion"])
                    self.assertFalse(result["automaticPromotion"])

if __name__ == "__main__":
    unittest.main()
