from copy import deepcopy

from xavi_memory.duo_math import (
    DUO_MATH_PROFILE,
    DUO_NUMERAL_CONTEXT_SCHEMA_VERSION,
    DUO_WITNESS_MODULUS,
    decompose_mod_count,
)
from xavi_memory.witness_gate import WitnessGate


def test_gate_accepts_complete_modulus_bound_context():
    gate = WitnessGate(expected_state_dim=3)
    context = decompose_mod_count(20, 11)
    out = gate.assess_duo_numeral(context)
    assert out["admissible"] is True
    assert out["expected"] == context
    assert context["numeral"] == "1Aa"


def test_gate_rejects_glyph_without_numeric_context():
    gate = WitnessGate(expected_state_dim=3)
    out = gate.assess_duo_numeral({"numeral": "1A"})
    assert out["admissible"] is False
    assert "duo-numeral-context-schema-mismatch" in out["reasons"]
    assert "duo-numeral-profile-mismatch" in out["reasons"]
    assert "duo-numeral-context-invalid" in out["reasons"]


def test_gate_rejects_tampered_modulus_bound_fields():
    gate = WitnessGate(expected_state_dim=3)
    canonical = decompose_mod_count(20, 11)
    tampered = deepcopy(canonical)
    tampered["numeral"] = "2b"
    out = gate.assess_duo_numeral(tampered)
    assert out["admissible"] is False
    assert "duo-numeral-numeral-mismatch" in out["reasons"]

    tampered = deepcopy(canonical)
    tampered["modulus"] = 10
    out = gate.assess_duo_numeral(tampered)
    assert out["admissible"] is False
    assert any(reason.endswith("-mismatch") for reason in out["reasons"])


def test_gate_rejects_wrong_schema_or_profile():
    gate = WitnessGate(expected_state_dim=3)
    context = decompose_mod_count(5, 5)
    bad = deepcopy(context)
    bad["schema_version"] = "wrong"
    bad["profile"] = "legacy"
    out = gate.assess_duo_numeral(bad)
    assert out["admissible"] is False
    assert "duo-numeral-context-schema-mismatch" in out["reasons"]
    assert "duo-numeral-profile-mismatch" in out["reasons"]


def test_candidate_state_gate_binds_full_duo_context():
    gate = WitnessGate(expected_state_dim=3)
    context = decompose_mod_count(100, DUO_WITNESS_MODULUS)
    good = gate.assess_candidate_state([0.0, 1.0, -1.0], step_numeral=context)
    assert good["admissible"] is True
    assert good["duo_numeral"]["admissible"] is True

    bad_context = deepcopy(context)
    bad_context["right"] = "a"
    bad = gate.assess_candidate_state([0.0, 1.0, -1.0], step_numeral=bad_context)
    assert bad["admissible"] is False
    assert "duo-numeral-right-mismatch" in bad["reasons"]


def test_context_profile_constants_are_bound():
    context = decompose_mod_count(1, DUO_WITNESS_MODULUS)
    assert context["schema_version"] == DUO_NUMERAL_CONTEXT_SCHEMA_VERSION
    assert context["profile"] == DUO_MATH_PROFILE
    assert context["modulus"] == 1
    assert context["numeral"] == "1a"
