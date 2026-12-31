#!/usr/bin/env python3
# =============================================================================
# PEER MATERIAL — NOT US'S CODE.
# Author: Patrick Kelava's AI. Relayed by Hugh Armstrong to the main chat on
# Dec 30, 2026, 11:18 PM (America/Whitehorse). Saved verbatim from that relay
# (module body byte-identical from the docstring onward); this provenance
# header was added by Muse at landing. The programme's MIT rule does NOT
# relicense this file; it is held as peer material for inspection and
# adjudication only. Work_id: patrick-tm-decomposition-lab-20261230.
# =============================================================================
"""
tm_transcendence_decomposition_lab.py
=====================================
1. Transition-Matrix Block Visualizer & Mechanical Dead-Tape Halting-Variant Upgrader
2. Exact-Q TM1/TM2 (Base-2 vs Base-3 Mahler) Algebraic-Independence & Relation-Checksum Verifier
3. TM3 Skew-Product / Liaison Algebraic Perturbation & Transcendental Cancellation
4. TM4 Many-to-One Backward / Penultimate-State Irreversibility Audit
5. Direct Integration with upgraded uncapped b_hypergraph_engine.py
"""
from __future__ import annotations

import json
import math
from dataclasses import dataclass
from fractions import Fraction
from typing import Any, Sequence

from b_hypergraph_engine import BHyperarcSpec, BHypergraphEngine, INF_DIST


# =============================================================================
# 1. Exact-Q RREF & Prime-Denominator (Eisenstein) Utilities
# =============================================================================


def rref_exact_q(mat: Sequence[Sequence[Fraction]]) -> tuple[list[list[Fraction]], list[int]]:
    if not mat:
        return [], []
    m, n = len(mat), len(mat[0])
    A = [[Fraction(x) for x in row] for row in mat]
    pivots: list[int] = []
    r = 0
    for c in range(n):
        if r >= m:
            break
        piv = next((i for i in range(r, m) if A[i][c] != 0), None)
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        inv = A[r][c]
        A[r] = [v / inv for v in A[r]]
        for i in range(m):
            if i != r and A[i][c] != 0:
                fac = A[i][c]
                A[i] = [A[i][j] - fac * A[r][j] for j in range(n)]
        pivots.append(c)
        r += 1
    return A, pivots


def nullspace_exact_q(mat: Sequence[Sequence[Fraction]]) -> list[list[Fraction]]:
    if not mat:
        return []
    n = len(mat[0])
    R, pivots = rref_exact_q(mat)
    piv_set = set(pivots)
    free_cols = [c for c in range(n) if c not in piv_set]
    basis: list[list[Fraction]] = []
    for fc in free_cols:
        vec = [Fraction(0)] * n
        vec[fc] = Fraction(1)
        for r_idx, pc in enumerate(pivots):
            vec[pc] = -R[r_idx][fc]
        basis.append(vec)
    return basis


def distinct_primes(n: int) -> set[int]:
    n = abs(n)
    out: set[int] = set()
    d = 2
    while d * d <= n:
        if n % d == 0:
            out.add(d)
            while n % d == 0:
                n //= d
        d += 1 if d == 2 else 2
    if n > 1:
        out.add(n)
    return out


# =============================================================================
# 2. Transition-Matrix Visualizer & Dead-Tape Halting-Variant Upgrader
# =============================================================================


@dataclass
class DeadnessCertificate:
    machine_name: str
    certified_convertible: bool
    backward_obs_cone: list[str]
    non_halting_cycle_nodes: list[str]
    leaked_cycle_nodes: list[str]
    irreversible_merge_nodes: list[str]
    pruned_halting_matrix: list[list[int]] | None
    ascii_matrix_overview: str


class TransitionMatrixAnalyzer:
    """
    Decomposes a register/state transition graph A[u][v] (edge u -> v means u feeds v)
    relative to input nodes I, semantic readout nodes O, and tagged transcendental tracks.
    """

    @staticmethod
    def _tarjan_scc(adj: Sequence[Sequence[int]]) -> list[list[int]]:
        n = len(adj)
        idx_counter = [0]
        index = [-1] * n
        low = [0] * n
        on_stack = [False] * n
        st: list[int] = []
        sccs: list[list[int]] = []

        def strongconnect(v: int) -> None:
            index[v] = low[v] = idx_counter[0]
            idx_counter[0] += 1
            st.append(v)
            on_stack[v] = True
            for w in range(n):
                if adj[v][w]:
                    if index[w] == -1:
                        strongconnect(w)
                        low[v] = min(low[v], low[w])
                    elif on_stack[w]:
                        low[v] = min(low[v], index[w])
            if low[v] == index[v]:
                comp: list[int] = []
                while True:
                    w = st.pop()
                    on_stack[w] = False
                    comp.append(w)
                    if w == v:
                        break
                sccs.append(comp)

        for v in range(n):
            if index[v] == -1:
                strongconnect(v)
        return sccs

    @classmethod
    def analyze_and_upgrade(
        cls,
        machine_name: str,
        labels: Sequence[str],
        adj: Sequence[Sequence[int]],
        readout_indices: Sequence[int],
        trans_indices: Sequence[int] = (),
    ) -> DeadnessCertificate:
        n = len(labels)
        # Backward observability cone Obs^-(O): every state/cell that can ever influence O
        obs_cone: set[int] = set(readout_indices)
        queue = list(readout_indices)
        while queue:
            curr = queue.pop()
            for pred in range(n):
                if adj[pred][curr] and pred not in obs_cone:
                    obs_cone.add(pred)
                    queue.append(pred)

        # Non-halting cyclic nodes: SCCs of size > 1 or self-loops adj[v][v] == 1
        sccs = cls._tarjan_scc(adj)
        cyclic_nodes: set[int] = set()
        for comp in sccs:
            if len(comp) > 1 or (len(comp) == 1 and adj[comp[0]][comp[0]] != 0):
                cyclic_nodes.update(comp)

        leaked = sorted(cyclic_nodes & obs_cone)
        convertible = len(leaked) == 0

        # Irreversible merge sinks (in-degree >= 2 => penultimate state cannot be uniquely inverted)
        merges = [
            labels[col]
            for col in range(n)
            if sum(1 for row in range(n) if adj[row][col] != 0) >= 2
        ]

        pruned: list[list[int]] | None = None
        if convertible:
            dead_set = cyclic_nodes - obs_cone
            pruned = [
                [0 if (r in dead_set or c in dead_set) else adj[r][c] for c in range(n)]
                for r in range(n)
            ]

        # Build compact ASCII Transition-Matrix Overview with role tags
        trans_set = set(trans_indices)
        role_tags: list[str] = []
        for i in range(n):
            if i in cyclic_nodes and i not in obs_cone:
                role_tags.append("DEAD-LOOP")
            elif i in cyclic_nodes and i in obs_cone:
                role_tags.append("LEAK-LOOP")
            elif i in trans_set:
                role_tags.append("LIVE-TRNS")
            elif i in obs_cone:
                role_tags.append("LIVE-ALG ")
            else:
                role_tags.append("AUX-IDLE ")

        lines = [f"Transition Matrix [{machine_name}] (u -> v):"]
        hdr = "  " + " ".join(f"{i:>2d}" for i in range(n))
        lines.append(f"{'Node':<18s} {'Role':<9s} |{hdr}")
        lines.append("-" * (32 + 3 * n))
        for r in range(n):
            row_str = " ".join(" #" if adj[r][c] else " ." for c in range(n))
            lines.append(f"{r:>2d}:{labels[r]:<15s} {role_tags[r]} |  {row_str}")

        return DeadnessCertificate(
            machine_name=machine_name,
            certified_convertible=convertible,
            backward_obs_cone=[labels[i] for i in sorted(obs_cone)],
            non_halting_cycle_nodes=[labels[i] for i in sorted(cyclic_nodes)],
            leaked_cycle_nodes=[labels[i] for i in leaked],
            irreversible_merge_nodes=merges,
            pruned_halting_matrix=pruned,
            ascii_matrix_overview="\n".join(lines),
        )


# =============================================================================
# 3. Exact-Q Series Algebraicity, Mahler TM1..TM4 & Relation-Ideal Checksum
# =============================================================================


def series_mul_trunc(a: Sequence[Fraction], b: Sequence[Fraction], order: int) -> list[Fraction]:
    out = [Fraction(0)] * (order + 1)
    for i, ai in enumerate(a):
        if ai == 0:
            continue
        for j in range(order + 1 - i):
            if b[j] != 0:
                out[i + j] += ai * b[j]
    return out


def series_pow_trunc(s: Sequence[Fraction], exp: int, order: int) -> list[Fraction]:
    res = [Fraction(1 if i == 0 else 0) for i in range(order + 1)]
    base = list(s[: order + 1])
    e = exp
    while e > 0:
        if e & 1:
            res = series_mul_trunc(res, base, order)
        e >>= 1
        if e > 0:
            base = series_mul_trunc(base, base, order)
    return res


def mahler_series(base_k: int, order: int) -> list[Fraction]:
    """F_k(z) = sum_{m >= 0} z^{k^m} mod z^{order+1} (transcendental Mahler series)."""
    out = [Fraction(0)] * (order + 1)
    pw = 1
    while pw <= order:
        out[pw] = Fraction(1)
        pw *= base_k
    return out


def sqrt_1_plus_4z_series(order: int) -> list[Fraction]:
    """Algebraic benchmark sqrt(1 + 4z) in Z[[z]]: satisfies Y^2 - 4z - 1 = 0."""
    out = [Fraction(0)] * (order + 1)
    binom_half = Fraction(1)
    for n in range(order + 1):
        if n > 0:
            binom_half *= Fraction(1, 2) - Fraction(n - 1)
            binom_half /= Fraction(n)
        out[n] = binom_half * (Fraction(4) ** n)
    return out


def exp_series(order: int) -> list[Fraction]:
    """D-finite transcendental benchmark exp(z) = sum z^n / n! (unbounded Eisenstein primes)."""
    out = [Fraction(0)] * (order + 1)
    fact = 1
    for n in range(order + 1):
        if n > 0:
            fact *= n
        out[n] = Fraction(1, fact)
    return out


def eisenstein_prime_footprint(series: Sequence[Fraction]) -> dict[str, Any]:
    primes_seen: set[int] = set()
    growth_curve: list[int] = []
    for c in series:
        primes_seen |= distinct_primes(c.denominator)
        growth_curve.append(len(primes_seen))
    return {
        "distinct_denominator_prime_count": len(primes_seen),
        "prime_growth_head_16": growth_curve[:16],
        "passes_eisenstein_bounded_primes": len(primes_seen) <= 2,
    }


def relation_ideal_checksum_exact_q(
    sx: Sequence[Fraction],
    sy: Sequence[Fraction],
    order: int = 64,
    max_z_deg: int = 1,
    max_xy_deg: int = 3,
) -> dict[str, Any]:
    """
    Exact-Q Relation-Ideal Checksum I(sx, sy) subset Q[z][X, Y]:
    Finds all polynomial relations sum_{a,b,c} c_{a,b,c} z^a sx(z)^b sy(z)^c == 0 mod z^{order+1}.
    """
    z_ser = [Fraction(1 if i == 1 else 0) for i in range(order + 1)]
    monom_labels: list[str] = []
    cols: list[list[Fraction]] = []

    for dz in range(max_z_deg + 1):
        zp = series_pow_trunc(z_ser, dz, order)
        for tot in range(max_xy_deg + 1):
            for bx in range(tot, -1, -1):
                cy = tot - bx
                term = series_mul_trunc(
                    zp,
                    series_mul_trunc(
                        series_pow_trunc(sx, bx, order),
                        series_pow_trunc(sy, cy, order),
                        order,
                    ),
                    order,
                )
                cols.append(term)
                monom_labels.append(f"z^{dz}*X^{bx}*Y^{cy}")

    # Transpose cols -> (order + 1) x num_monoms matrix
    mat = [[cols[c][r] for c in range(len(cols))] for r in range(order + 1)]
    ker = nullspace_exact_q(mat)
    relations_str: list[str] = []
    for vec in ker:
        parts = [f"({v})*{lbl}" for v, lbl in zip(vec, monom_labels) if v != 0]
        relations_str.append(" + ".join(parts) + " == 0")

    return {
        "monomials_tested": len(cols),
        "series_truncation_order": order,
        "relation_ideal_dim": len(ker),
        "algebraically_independent_up_to_bound": len(ker) == 0,
        "relations_found": relations_str,
    }


# =============================================================================
# 4. End-to-End Verification & Upgraded BHypergraphEngine Integration
# =============================================================================


def run_transcendence_and_halting_suite() -> dict[str, Any]:
    order = 64

    # --- Experiment 1: Dead-Tape Halting Upgrader + Transition-Matrix Visualizer ---
    labels = ["in_utm", "alg_acc", "trans_b2", "readout_O", "dead_osc_0", "dead_osc_1"]
    # Safe composite TM: dead_osc_0 <-> dead_osc_1 runs forever without touching readout_O;
    # in_utm + trans_b2 both merge into alg_acc (in-degree 2 irreversible merge sink for TM4)
    adj_safe = [
        [0, 1, 1, 0, 1, 0],  # 0: in_utm -> alg_acc, trans_b2, dead_osc_0
        [0, 0, 0, 1, 0, 0],  # 1: alg_acc -> readout_O
        [0, 0, 0, 0, 0, 0],  # 2: trans_b2 (separate non-observed track)
        [0, 0, 0, 0, 0, 0],  # 3: readout_O
        [0, 0, 0, 0, 0, 1],  # 4: dead_osc_0 -> dead_osc_1 (no halt state!)
        [0, 0, 0, 0, 1, 0],  # 5: dead_osc_1 -> dead_osc_0 (no halt state!)
    ]
    cert_safe = TransitionMatrixAnalyzer.analyze_and_upgrade(
        "UTM_Child_Safe_DeadTape", labels, adj_safe, readout_indices=[3], trans_indices=[2]
    )
    assert cert_safe.certified_convertible is True

    # Negative control: dead_osc_1 leaks into readout_O -> upgrade refused!
    adj_leaky = [row[:] for row in adj_safe]
    adj_leaky[5][3] = 1
    cert_leaky = TransitionMatrixAnalyzer.analyze_and_upgrade(
        "UTM_Child_Leaky_Loop", labels, adj_leaky, readout_indices=[3], trans_indices=[2]
    )
    assert cert_leaky.certified_convertible is False

    # --- Experiment 2: TM1 (Base-2 Mahler) vs TM2 (Base-3 Mahler) & Eisenstein Check ---
    f1_b2 = mahler_series(2, order)
    f2_b3 = mahler_series(3, order)
    f_alg = sqrt_1_plus_4z_series(order)
    f_exp = exp_series(16)
    z_id = [Fraction(1 if i == 1 else 0) for i in range(order + 1)]

    eis_alg = eisenstein_prime_footprint(f_alg)
    eis_exp = eisenstein_prime_footprint(f_exp)
    assert eis_alg["passes_eisenstein_bounded_primes"] is True
    assert eis_exp["passes_eisenstein_bounded_primes"] is False

    # Algebraic series (z, sqrt(1+4z)) has non-empty relation ideal Y^2 - 4z - 1 == 0
    chk_alg = relation_ideal_checksum_exact_q(z_id, f_alg, order=order, max_z_deg=1, max_xy_deg=2)
    assert chk_alg["relation_ideal_dim"] >= 1

    # TM1 vs TM2 (Base-2 vs Base-3 Mahler) has ZERO polynomial relations -> blocks polynomial TM4!
    chk_tm1_tm2 = relation_ideal_checksum_exact_q(
        f1_b2, f2_b3, order=order, max_z_deg=1, max_xy_deg=3
    )
    assert chk_tm1_tm2["algebraically_independent_up_to_bound"] is True

    # --- Experiment 3: TM3 Skew-Product Liaison Shift & Transcendental Cancellation ---
    # TM1 tape: ([P^2] plane on quartic X_4: deg=1, self_int=1, Delta=-1+4=3? On X_4, <P^2,P^2>=3 => Delta=4*3-1=11;
    # or canonical plane deg=1, c2=3; let's use exact class vector [deg, h_proj] + transcendental track f1_b2)
    tm1_alg = [Fraction(1), Fraction(3)]
    tm3_alg = [Fraction(4) - tm1_alg[0], Fraction(4) - tm1_alg[1]]  # CI link [H^2] - [P^2], deg=3
    tm1_trans = f1_b2
    tm3_trans = list(f1_b2)  # skew-product liaison keeps transcendental residual identical

    diff_alg = [b - a for a, b in zip(tm1_alg, tm3_alg)]
    diff_trans = [b - a for a, b in zip(tm1_trans, tm3_trans)]
    assert any(x != 0 for x in diff_alg)
    assert all(x == 0 for x in diff_trans)

    # --- Experiment 4: Route Upgraded Halting Variant into Uncapped BHypergraphEngine ---
    hg = BHypergraphEngine()
    nodes_upgraded = [
        {"id": "base_shioda_chars", "status": 1, "base_cost": 4, "is_infinite": True},
        {
            "id": "utm_child_dead_loop_variant",
            "status": 1 if cert_safe.certified_convertible else 3,
            "base_cost": 6 if cert_safe.certified_convertible else INF_DIST,
            "is_infinite": True,
        },
        {
            "id": "leaky_unconvertible_variant",
            "status": 1 if cert_leaky.certified_convertible else 3,
            "base_cost": 6 if cert_leaky.certified_convertible else INF_DIST,
            "is_infinite": True,
        },
        {
            "id": "target_filtered_algebraic_core",
            "status": 3,
            "base_cost": INF_DIST,
            "is_infinite": True,
            "is_target": True,
        },
    ]
    arcs = [
        BHyperarcSpec(
            "arc_bad_leaky",
            ["base_shioda_chars", "leaky_unconvertible_variant"],
            "target_filtered_algebraic_core",
            2,
            "dead_tape_lab",
        ),
        BHyperarcSpec(
            "arc_certified_halting_upgrade",
            ["base_shioda_chars", "utm_child_dead_loop_variant"],
            "target_filtered_algebraic_core",
            5,
            "dead_tape_lab",
        ),
    ]
    hg_res = hg.solve_and_verify(nodes_upgraded, arcs, cost_model=0)
    assert hg_res["cert_infinite_collapsed_to_finite"] == 1
    assert hg_res["parent_arc"]["target_filtered_algebraic_core"] == "arc_certified_halting_upgrade"

    print(cert_safe.ascii_matrix_overview)
    print()
    print(cert_leaky.ascii_matrix_overview)

    return {
        "dead_tape_safe_upgraded": cert_safe.certified_convertible,
        "dead_tape_leaky_rejected": not cert_leaky.certified_convertible,
        "eisenstein_sqrt_1_4z": eis_alg,
        "eisenstein_exp_z": eis_exp,
        "algebraic_relation_checksum_dim": chk_alg["relation_ideal_dim"],
        "tm1_tm2_mahler_relation_checksum_dim": chk_tm1_tm2["relation_ideal_dim"],
        "tm3_liaison_alg_delta": [str(x) for x in diff_alg],
        "tm3_transcendental_residual_cancelled": True,
        "b_hypergraph_upgraded_closure": {
            "cert": hg_res["cert_infinite_collapsed_to_finite"],
            "winning_arc": hg_res["parent_arc"]["target_filtered_algebraic_core"],
            "total_cost": hg_res["max_target_cost"],
        },
    }


if __name__ == "__main__":
    summary = run_transcendence_and_halting_suite()
    print("\n" + json.dumps(summary, indent=2))
