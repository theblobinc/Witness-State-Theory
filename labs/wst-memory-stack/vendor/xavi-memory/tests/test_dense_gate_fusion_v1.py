import numpy as np
import pytest

from xavi_memory.dense_gate_fusion import DenseGateFusionError, compile_gate_pair


def test_fused_pair_matches_legacy_equations_exactly_for_seeded_case():
    rng = np.random.default_rng(7)
    d = 64
    Wz = rng.normal(size=(d, d)); Uz = rng.normal(size=(d, d)); bz = rng.normal(size=d)
    Wx = rng.normal(size=(d, d)); Uh = rng.normal(size=(d, d)); bh = rng.normal(size=d)
    x = rng.normal(size=d); h = rng.normal(size=d)
    fused = compile_gate_pair(Wz, Uz, bz, Wx, Uh, bh)
    z, c = fused.forward(x, h)
    legacy_z = Wz @ x + Uz @ h + bz
    legacy_c = Wx @ x + Uh @ h + bh
    assert np.array_equal(z, legacy_z)
    assert np.array_equal(c, legacy_c)


def test_matches_across_rectangular_input_and_recurrent_dimensions():
    rng = np.random.default_rng(19)
    out_dim, input_dim, state_dim = 17, 23, 29
    W1 = rng.normal(size=(out_dim, input_dim)); U1 = rng.normal(size=(out_dim, state_dim)); b1 = rng.normal(size=out_dim)
    W2 = rng.normal(size=(out_dim, input_dim)); U2 = rng.normal(size=(out_dim, state_dim)); b2 = rng.normal(size=out_dim)
    x = rng.normal(size=input_dim); h = rng.normal(size=state_dim)
    fused = compile_gate_pair(W1, U1, b1, W2, U2, b2)
    a, b = fused.forward(x, h)
    legacy_a = W1 @ x + U1 @ h + b1
    legacy_b = W2 @ x + U2 @ h + b2
    assert np.allclose(a, legacy_a, rtol=1e-14, atol=1e-14)
    assert np.allclose(b, legacy_b, rtol=1e-14, atol=1e-14)


def test_rejects_shape_mismatch():
    with pytest.raises(DenseGateFusionError):
        compile_gate_pair(np.eye(4), np.eye(4), np.zeros(4), np.ones((5, 4)), np.ones((5, 4)), np.zeros(5))


def test_rejects_bad_runtime_vector_dimension():
    fused = compile_gate_pair(np.eye(4), np.eye(4), np.zeros(4), np.eye(4), np.eye(4), np.zeros(4))
    with pytest.raises(DenseGateFusionError):
        fused.forward([1, 2, 3], [1, 2, 3, 4])


def test_metadata_preserves_authority_boundaries():
    fused = compile_gate_pair(np.eye(4), np.eye(4), np.zeros(4), np.eye(4), np.eye(4), np.zeros(4))
    m = fused.metadata()
    assert m["legacy_matvec_count"] == 4
    assert m["fused_matvec_count"] == 2
    assert m["equations_changed"] is False
    assert m["bitwise_equivalence_claimed"] is False
    assert m["floating_point_order_may_differ"] is True
    assert m["witnessed_parity_required_before_promotion"] is True
    assert m["parameter_authority"] is False
    assert m["truth_authority"] is False
    assert m["pruning_authority"] is False
    assert m["promotion_authority"] is False
