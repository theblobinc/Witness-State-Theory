"""Topology-preserving functional synthesis of polygonal links.

The prescribed object is a linking profile: a tuple (m_1, ..., m_k),
1 <= k <= 3, |m_i| <= 3, of integers.  The linking profile is a
functional on pairs of components -- it prescribes the value the
exact linking functional of wsqit.polygonal_linking must take on
every pair of the synthesized link: Lk(C_0, C_i) = m_i for the
satellites, Lk(C_i, C_j) = 0 for i, j >= 1, and Lk(C_i, C_i) = 0.
Synthesis is the inverse problem to the linking computation of
queue item 2: construct explicit geometry whose computed topology
is exactly the prescribed functional values, and return it only
after exact verification.

Construction (all coordinates integers).  The reference component
C_0 is the rectangle with corners (x, +/-3, 0) spanning every
satellite slab.  Satellite i occupies its own x-slab, disjoint from
the others, so any two satellites are separated by a plane x = const
and have linking number 0.  A satellite with m_i != 0 is a
rectangular helix coiling |m_i| times around the bottom edge of
C_0 (the segment y = -3, z = 0): its vertices cycle through the
(y, z) corners (-7, -4), (-7, 4), (1, 4), (1, -4) while x advances
by 2 per vertex, and it closes along a return rail at
(y, z) = (-9 - 2i, -6 - 2i), outside every other satellite's coil
rectangle and slab.  As built, the coil has linking number -|m_i|
with C_0 (one signed winding per turn); reversing the vertex order
reverses the orientation and gives +|m_i|.  A satellite with
m_i = 0 is a rectangle inside its own slab in the plane
z = -25 - 10i with its y-range shifted by -6i (so two zero
satellites never share a plane or an edge line, keeping generic
projections available), separated from C_0 by a horizontal plane
and from the other satellites by vertical planes, hence unlinked
with everything.

The returned record keeps the prescribed profile and the realized
linking matrix as distinct typed parts: the profile is what was
asked for, the matrix is what the exact linking functional computed
on the synthesized geometry, and synthesis raises ArithmeticError
rather than returning a record when the two disagree.  Nothing is
returned on prescription alone.
"""
from .polygonal_linking import polygonal_link
from .wst_scalar import pack, unpack

MAX_SATELLITES = 3
MAX_TURNS = 3
_CORNERS = ((-7, -4), (-7, 4), (1, 4), (1, -4))


def _coil(x0, idx, turns):
    """One satellite coil: `turns` windings around the reference
    component's bottom edge, closing on its own return rail."""
    ry, rz = -9 - 2 * idx, -6 - 2 * idx
    pts = [(x0, ry, rz)]
    n = 4 * turns
    for k in range(n):
        y, z = _CORNERS[k % 4]
        pts.append((x0 + 2 * k, y, z))
    pts.append((x0 + 2 * (n - 1), ry, rz))
    return tuple(pts)


def _components(profile):
    """The synthesized components for a validated profile, as tuples
    of integer vertex triples, reference component first."""
    slabs = []
    cursor = 0
    for m in profile:
        width = 8 * abs(m) + 6 if m else 14
        slabs.append((cursor, cursor + width))
        cursor += width + 6
    reference = ((-4, -3, 0), (cursor + 2, -3, 0),
                 (cursor + 2, 3, 0), (-4, 3, 0))
    comps = [reference]
    for i, m in enumerate(profile):
        x0, x1 = slabs[i]
        if m == 0:
            y0, y1, z = -7 - 6 * i, 1 - 6 * i, -25 - 10 * i
            comps.append(((x0, y0, z), (x1, y0, z),
                          (x1, y1, z), (x0, y1, z)))
        else:
            coil = _coil(x0, i, abs(m))
            comps.append(coil if m < 0 else tuple(reversed(coil)))
    return tuple(comps)


def _validate(profile):
    if type(profile) is not tuple or not 1 <= len(profile) <= MAX_SATELLITES:
        raise ValueError("profile tuple of 1..3 entries required")
    for m in profile:
        if type(m) is not int or not -MAX_TURNS <= m <= MAX_TURNS:
            raise ValueError("profile entries are integers with |m| <= 3")
    return profile


def _realized_matrix(comps):
    n = len(comps)
    matrix = [[0] * n for _ in range(n)]
    for i in range(n):
        for j in range(i + 1, n):
            lk = unpack(polygonal_link(comps[i], comps[j])["linking"], "Z")
            matrix[i][j] = lk
            matrix[j][i] = lk
    return matrix


def _target_matrix(profile):
    n = len(profile) + 1
    matrix = [[0] * n for _ in range(n)]
    for i, m in enumerate(profile, start=1):
        matrix[0][i] = m
        matrix[i][0] = m
    return matrix


def synthesize_linking_profile(profile):
    """Synthesize a polygonal link realizing the prescribed linking
    profile exactly, verified by the exact linking functional."""
    profile = _validate(profile)
    comps = _components(profile)
    realized = _realized_matrix(comps)
    if realized != _target_matrix(profile):
        raise ArithmeticError("synthesized geometry misses the profile")
    return {
        "profile": "wsqit-topology-synthesis/v1",
        "target_profile": [pack("Z", m) for m in profile],
        "components": [[[pack("Z", c) for c in v] for v in comp]
                       for comp in comps],
        "realized_matrix": [[pack("Z", v) for v in row]
                            for row in realized],
        "vertex_counts": [pack("Z", len(comp)) for comp in comps],
        "total_vertices": pack("Z", sum(len(comp) for comp in comps)),
        "component_count": pack("Z", len(comps)),
    }
