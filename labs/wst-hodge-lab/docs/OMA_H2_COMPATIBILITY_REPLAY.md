# OMA H2 compatibility replay (2026-12-28)

The original exact blob 9831cb8d80bdf16b753c43f948796d0502a3d813
from lefttosolve2/open-math-agents produced 17 diagnostics on Lean 4.35.0.
That negative exact-source receipt remains valid. The upstream source
is Apache-2.0 (Astrio attribution/third-party notice in the original);
it is not vendored or relicensed. The research compatibility diff is
in src/patches/oma-h2-lean435.patch and should be applied only to the
pinned upstream blob, preserving its original copyright and notices.

The port repairs ENat.card coercion, coefficient API changes, coproduct
map orientation, ContDiff elaboration and the transition between the
legacy barycentric subtype and the new Mathlib StdSimplex by an explicit
homeomorphism respecting simplex maps. No H2 statement or hypothesis is
changed. It compiles against the pinned dependency commits recorded in
witnesses/oma-h2-compat-replay-20261228.json. The exact diff was applied
with no fuzz to a separate temporary source file and byte-checked
against the successfully compiled file.

The composed adapter imports the verified H2 and the previously
verified WST/Patrick R2 adapter. Both OMA.solution and
WST.Hodge.ExternalOMAAdapter.conditional_H1_H3 depend on precisely
propext, Classical.choice, Quot.sound. Neither depends on sorryAx.
This establishes H2 for the precise OMA framework via the compatible
port. H1 and H3 remain explicit assumptions; it is not a proof of the
unconditional Hodge conjecture. The middle-degree fourfold target
already bypasses H2, so this is complementary to the geometric lane.

Replay from the Hodge lab root:

    python3 src/audit_oma_h2_compat.py --project ../../campaign/wst435/proj435 --json-out /tmp/oma-h2-port.json

The script can take --sources pointing to a directory of the four
verified Git blobs under the declared module paths. It builds in a
temporary directory, checks dependencies, patch application, the
concrete adapter and axiom lists. It does not vendor external code.
