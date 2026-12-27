# SPDX-License-Identifier: MIT OR Apache-2.0
"""Isolated contract tests; no live model, signing keys or memory writes."""
import importlib
import sys
import types
import unittest
from pathlib import Path

pkg=types.ModuleType("_muse_memory_contract_test")
pkg.__path__=[str(Path(__file__).resolve().parents[1]/"src"/"xavi_memory")]
sys.modules[pkg.__name__]=pkg
mod=importlib.import_module(pkg.__name__+".muse_witness_learning_v1")

class ReplayTests(unittest.TestCase):
    def setUp(self):
        self.data={"memory://input/fixture":b"Estimate feasibility of a synthetic task.",
                   "memory://output/fixture":b"A bounded experiment is feasible."}
        prompt=mod.content_digest(self.data["memory://input/fixture"])[7:]
        output=mod.content_digest(self.data["memory://output/fixture"])
        task={"schema":"xavi.wg.shared-muse-task/v1","provider":"meta_muse_code_subscription",
              "principal":"xavi.wg-sfm","purpose":"feasibility_analysis","task_id":"muse-fixture-1",
              "model":"muse-wonder-full-1.0","prompt_sha256":prompt}
        self.binding={**task,"task_digest":mod.identity(b"xavi.wg.shared-muse-task/v1",task)}
        self.receipt={"schema":"xavi.muse_code.task_receipt.v1","task_id":task["task_id"],
                      "model":task["model"],"provider":task["provider"],"kind":"coding_task",
                      "prompt_sha256":prompt,"execution_status":"completed","timed_out":False,
                      "production_promotion_allowed":False,"credential_delivery":"broker_stdin",
                      "exit_code":0,"stdout_sha256":"a"*64}
        self.contract={"authority_profile":"sandbox-test-only","production_eligible":False,
                       "authority_namespace":"fixture.sandbox","evidence_environment":"offline-fixture",
                       "trust_registry_snapshot_id":"fixture-registry","cryptographic_suite_id":"fixture-suite",
                       "contract_version":"v1.6-draft-5.3.18","descriptor_digest":"fixture-descriptor"}
        self.execution={"dispatch":{"fixture":True},"authenticated_inference":True,
                        "provider_revision":"fixture-revision","input_ref":"memory://input/fixture",
                        "output_ref":"memory://output/fixture","output_digest":output}
        self.semantic={"issuer_family":"wg-srnn","witness_digest":"shake256-512:"+"b"*128,
                       "validated_output_digest":output,"task_digest":self.binding["task_digest"],"passed":True}
        self.learning=dict.fromkeys(("outcomeWitnessed","temporalCreditAvailable",
                         "dependencyCreditAvailable","validationPassed","lineageSafe"),True)
    def run_bridge(self,**changes):
        args={"binding":self.binding,"worker_receipt":self.receipt,"execution_evidence":self.execution,
              "semantic_evidence":self.semantic,"learning_evidence":self.learning,
              "resolve_content":self.data.__getitem__,
              "verify_dispatch":lambda e,p: e==self.execution["dispatch"],
              "verify_execution":lambda e,p: e==self.execution and p["output_digest"]==self.execution["output_digest"],
              "verify_semantics":lambda e,p: e==self.semantic and p["task_digest"]==self.binding["task_digest"],
              "verify_learning":lambda e,p: e==self.learning and p["semantic_witness_digest"]==self.semantic["witness_digest"],
              "contract_context":self.contract,"verify_contract_context":lambda e:e==self.contract}
        args.update(changes)
        return mod.project_teacher_replay(**args)
    def test_valid_fixture_only(self):
        result=self.run_bridge()
        self.assertEqual(result["training_target_owner"],"wg-sfm")
        self.assertTrue(result["replay_admission"]["trainingEligible"])
        self.assertFalse(result["production_eligible"])
        self.assertFalse(result["automatic_training"])
        self.assertFalse(result["memory_write_authority"])
        self.assertFalse(result["automatic_promotion"])
        self.assertEqual(result["state"],"SandboxReplayCandidateOnly")
        self.assertEqual(result,self.run_bridge())
    def test_denied_contract(self):
        with self.assertRaisesRegex(ValueError,"contract_context_unverified"):
            self.run_bridge(verify_contract_context=lambda e:False)
    def test_no_domain_relabel(self):
        for change in ({"production_eligible":True},{"authority_profile":"production"},{"trust_registry_snapshot_id":"other"}):
            with self.subTest(change=change),self.assertRaisesRegex(ValueError,"contract_context_unverified"):
                self.run_bridge(contract_context=dict(self.contract,**change))
    def test_dispatch_tamper(self):
        with self.assertRaisesRegex(ValueError,"dispatch_digest_mismatch"):
            self.run_bridge(binding=dict(self.binding,purpose="semantic_review"))
    def test_no_verified_dispatch(self):
        with self.assertRaisesRegex(ValueError,"dispatch_unverified"):
            self.run_bridge(verify_dispatch=lambda e,p:False)
    def test_worker_failure(self):
        with self.assertRaisesRegex(ValueError,"worker_receipt_mismatch"):
            self.run_bridge(worker_receipt=dict(self.receipt,exit_code=1))
    def test_no_authentication(self):
        with self.assertRaisesRegex(ValueError,"authenticated_inference_unverified"):
            self.run_bridge(execution_evidence=dict(self.execution,authenticated_inference=False))
    def test_input_tamper(self):
        with self.assertRaisesRegex(ValueError,"content_digest_mismatch"):
            self.run_bridge(resolve_content=lambda ref:b"tampered")
    def test_output_tamper(self):
        with self.assertRaisesRegex(ValueError,"output_digest_mismatch"):
            self.run_bridge(resolve_content=lambda ref:self.data[ref] if "input" in ref else b"tampered")
    def test_no_execution_witness(self):
        with self.assertRaisesRegex(ValueError,"execution_unverified"):
            self.run_bridge(verify_execution=lambda e,p:False)
    def test_teacher_cannot_self_label(self):
        with self.assertRaisesRegex(ValueError,"independent_semantics_unverified"):
            self.run_bridge(semantic_evidence=dict(self.semantic,issuer_family=self.binding["model"]))
    def test_no_semantic_witness(self):
        with self.assertRaisesRegex(ValueError,"independent_semantics_unverified"):
            self.run_bridge(verify_semantics=lambda e,p:False)
    def test_no_learning_witness(self):
        with self.assertRaisesRegex(ValueError,"learning_evidence_unverified"):
            self.run_bridge(verify_learning=lambda e,p:False)
    def test_missing_temporal_credit(self):
        with self.assertRaisesRegex(ValueError,"learning_evidence_unverified"):
            self.run_bridge(learning_evidence=dict(self.learning,temporalCreditAvailable=False))

class AccountReplayTests(ReplayTests):
    def setUp(self):
        super().setUp()
        import json
        body=dict(self.binding)
        body.pop("task_digest")
        body["model"]="muse-spark-1.3"
        body["credential_delivery"]="account_login"
        prompt=self.data["memory://input/fixture"]
        output=self.data["memory://output/fixture"]
        task={"schema":"xavi.muse.reviewed-routing-task/v1","data_scope":"synthetic_public_safe",
              "task_id":body["task_id"],"model":body["model"],"max_model_steps":1,
              "allow_paid_api":False,"production_authority":False,"training_admitted":False,
              "prompt":prompt.decode()}
        task_bytes=json.dumps(task).encode()
        run={"kind":"run","id":"fixture-run"}
        def event(kind,**payload):
            return {"payload_type":kind,"payload":{"run_stream":run,**payload}}
        self.events=[
            event("run.model.configured",provider_id="meta",model_id=body["model"]),
            event("turn.input.user",prompt=prompt.decode()),
            event("run.usage",calls=1,completed_calls=1,failed_calls=0,cancelled_calls=0,
                  allowance={"source":"stream"},models=[{"model":body["model"],"calls":1,
                      "input_tokens":19519,"output_tokens":234,"cached_tokens":0,"reasoning_tokens":219}]),
            event("run.terminal.completed",terminal="completed",text=output.decode())]
        events_bytes=b"\n".join(json.dumps(e).encode() for e in self.events)
        self.data.update({"memory://task/fixture":task_bytes,"memory://events/fixture":events_bytes})
        body["reviewed_task_sha256"]=mod.content_digest(task_bytes)[7:]
        self.binding={**body,"task_digest":mod.identity(b"xavi.wg.shared-muse-task/v1",body)}
        self.receipt={"schema":"xavi.muse.reviewed-task-receipt/v1","task_id":body["task_id"],
                      "model":body["model"],"auth_mode":"account_login","exit_code":0,
                      "terminal":"completed","model_calls":1,"completed_calls":1,
                      "subscription_allowance_observed":True,"training_admitted":False,
                      "production_authority":False,"task_sha256":body["reviewed_task_sha256"],
                      "prompt_sha256":body["prompt_sha256"],
                      "stdout_sha256":mod.content_digest(events_bytes)[7:]}
        self.execution.update(reviewed_task_ref="memory://task/fixture",stdout_ref="memory://events/fixture")
        self.semantic["task_digest"]=self.binding["task_digest"]
    def test_account_credential_bound_to_dispatch(self):
        def verify(e,p):
            return p["credential_delivery"]=="account_login" and p["reviewed_task_digest"]=="sha256:"+self.binding["reviewed_task_sha256"]
        result=self.run_bridge(verify_dispatch=verify)
        self.assertFalse(result["automatic_training"])
    def test_account_no_raw_events(self):
        with self.assertRaisesRegex(ValueError,"missing_content_ref"):
            self.run_bridge(execution_evidence=dict(self.execution,stdout_ref=None))
    def test_account_wrong_auth_mode(self):
        with self.assertRaisesRegex(ValueError,"worker_receipt_mismatch"):
            self.run_bridge(worker_receipt=dict(self.receipt,auth_mode="api_key"))
    def change_events(self):
        import json
        raw=b"\n".join(json.dumps(e).encode() for e in self.events)
        self.data["memory://events/fixture"]=raw
        self.receipt["stdout_sha256"]=mod.content_digest(raw)[7:]
    def test_account_rehashed_substitution(self):
        self.events[-1]["payload"]["text"]="substituted"
        self.change_events()
        with self.assertRaisesRegex(ValueError,"account_event_content_mismatch"):
            self.run_bridge()
    def test_account_rehashed_missing_allowance(self):
        self.events[2]["payload"]["allowance"]=None
        self.change_events()
        with self.assertRaisesRegex(ValueError,"account_allowance_or_model_usage_missing"):
            self.run_bridge()
    def test_account_duplicate_terminal(self):
        self.events.append(self.events[-1])
        self.change_events()
        with self.assertRaisesRegex(ValueError,"account_event_cardinality"):
            self.run_bridge()
    def test_account_other_run(self):
        self.events[2]["payload"]["run_stream"]={"kind":"run","id":"other"}
        self.change_events()
        with self.assertRaisesRegex(ValueError,"account_run_mismatch"):
            self.run_bridge()
    def test_account_false_success(self):
        self.events[2]["payload"]["completed_calls"]=True
        self.change_events()
        with self.assertRaisesRegex(ValueError,"account_usage_mismatch"):
            self.run_bridge()
    def test_output_tamper(self):
        with self.assertRaisesRegex(ValueError,"account_event_content_mismatch"):
            self.run_bridge(resolve_content=lambda ref:b"tampered" if ref=="memory://output/fixture" else self.data[ref])
    def test_input_tamper(self):
        with self.assertRaisesRegex(ValueError,"content_digest_mismatch"):
            self.run_bridge(resolve_content=lambda ref:b"tampered" if ref=="memory://input/fixture" else self.data[ref])

if __name__=="__main__":
    unittest.main()
