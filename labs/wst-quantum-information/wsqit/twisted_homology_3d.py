"""Three-dimensional flat rational local coefficient systems on explicit
witness 3-complexes.

Extension of ``weighted_twisted_homology`` (2-complexes) to filled 3-cells.
Cells are declared explicitly: edges name their endpoints, face cycles name
their edge steps, and a 3-cell boundary names each face occurrence with a
sign and a *whisker* -- an explicit edge path from the 3-cell base vertex to
that face's base vertex.  The degree-3 boundary block for a face occurrence
is the sign times transport along its whisker.  Algebraic inverses do not
create physical hops: every whisker and cycle step must traverse a declared
edge in a declared direction from the current vertex.

Flatness (every face holonomy the identity) is checked first; a nonflat
record is returned without groups, exactly as in the 2-dimensional module.
When flat, both chain conditions D1*D2 == 0 and D2*D3 == 0 are verified
exactly before any group is computed; failure raises ArithmeticError.
"""
import sympy as s
from .weighted_homology_representatives import _degree
from .weighted_assembly_invariants import rational
from .multivariate_wire import _q
from .wst_scalar import pack, unpack

MAX_DIM = 96
MAX_FIBER = 8
MAX_CELLS = 64


def _wire(M):
    return [[_q(rational(v)) for v in row] for row in M.tolist()]


def twisted_3d(vertices, edges, faces, solids, transports, rank=1):
    """vertices: tuple of names.
    edges: tuple of (name, tail, head).
    faces: tuple of (name, base_vertex, cycle) with cycle a tuple of
    (edge_name, +1/-1) steps forming a closed walk at base_vertex.
    solids: tuple of (name, base_vertex, boundary) with boundary a tuple of
    (face_name, sign, whisker); whisker a tuple of (edge_name, +1/-1) steps
    from the solid base vertex to the face base vertex.  A face may occur
    more than once in one boundary (quotient identifications).
    transports: tuple of (edge_name, rank x rank rational matrix tuple).
    """
    if type(rank) is not int or not 1 <= rank <= MAX_FIBER:
        raise ValueError("fiber rank")
    for seq in (vertices, edges, faces, solids):
        if type(seq) is not tuple or len(seq) > MAX_CELLS:
            raise ValueError("explicit bounded cell tuples required")
    if type(transports) is not tuple or len(transports) != len(edges):
        raise ValueError("explicit edge coverage")
    maps = dict(transports)
    if len(maps) != len(edges) or set(maps) != {e[0] for e in edges}:
        raise ValueError("edge coverage mismatch")
    vset = set(vertices)
    if len(vset) != len(vertices):
        raise ValueError("distinct vertices")
    enames = [e[0] for e in edges]
    if len(set(enames)) != len(enames):
        raise ValueError("distinct edges")
    for e in edges:
        if type(e) is not tuple or len(e) != 3 or e[1] not in vset or e[2] not in vset:
            raise ValueError("edge endpoints")
    ei = {name: i for i, name in enumerate(enames)}
    ends = [(e[1], e[2]) for e in edges]

    def bounded(M):
        for v in M:
            rational(v)
        return M

    I = s.eye(rank)
    T, R = [], []
    for name in enames:
        m = maps[name]
        if type(m) is not tuple or len(m) != rank or any(
                type(row) is not tuple or len(row) != rank for row in m):
            raise ValueError("square fiber map")
        A = s.Matrix([[rational(v) for v in row] for row in m])
        if A.det() == 0:
            raise ValueError("singular edge transport")
        T.append(A)
        R.append(bounded(A.inv()))

    def transport_along(steps, start):
        if type(steps) is not tuple:
            raise ValueError("explicit step tuple")
        cur, P = start, I
        for step in steps:
            if type(step) is not tuple or len(step) != 2 or step[0] not in ei \
                    or step[1] not in (1, -1):
                raise ValueError("declared edge step")
            i = ei[step[0]]
            u, v = ends[i]
            if step[1] == 1:
                if cur != u:
                    raise ValueError("step tail mismatch")
                P = bounded(T[i] * P)
                cur = v
            else:
                if cur != v:
                    raise ValueError("step head mismatch")
                P = bounded(R[i] * P)
                cur = u
        return P, cur

    nv, ne, nf, ns = len(vertices), len(edges), len(faces), len(solids)
    sizes = [nv, ne, nf, ns]
    if max(sizes) * rank > MAX_DIM:
        raise ValueError("twisted chain dimension bound")
    vi = {v: i for i, v in enumerate(vertices)}
    fi = {}
    for j, f in enumerate(faces):
        if type(f) is not tuple or len(f) != 3 or f[1] not in vset or f[0] in fi:
            raise ValueError("face declaration")
        fi[f[0]] = j

    D1 = s.zeros(nv * rank, ne * rank)
    for j, e in enumerate(edges):
        D1[vi[e[1]] * rank:(vi[e[1]] + 1) * rank, j * rank:(j + 1) * rank] += -I
        D1[vi[e[2]] * rank:(vi[e[2]] + 1) * rank, j * rank:(j + 1) * rank] += T[j]

    D2 = s.zeros(ne * rank, nf * rank)
    face_records = []
    for j, (fname, base, cycle) in enumerate(faces):
        P, cur = I, base
        for step in cycle:
            if type(step) is not tuple or len(step) != 2 or step[0] not in ei \
                    or step[1] not in (1, -1):
                raise ValueError("declared edge step")
            i = ei[step[0]]
            u, v = ends[i]
            if step[1] == 1:
                if cur != u:
                    raise ValueError("face step mismatch")
                D2[i * rank:(i + 1) * rank, j * rank:(j + 1) * rank] += P
                P = bounded(T[i] * P)
                cur = v
            else:
                if cur != v:
                    raise ValueError("face step mismatch")
                P = bounded(R[i] * P)
                D2[i * rank:(i + 1) * rank, j * rank:(j + 1) * rank] -= P
                cur = u
        if cur != base:
            raise ValueError("face cycle not closed")
        face_records.append({"face": fname, "base_vertex": base,
                             "holonomy": _wire(P), "flat": P == I})

    record = {"profile": "wsqit-flat-local-coefficient-homology-3d/v1",
              "fiber_rank": pack("Z", rank),
              "cell_counts": [pack("Z", n) for n in sizes],
              "edge_maps": [{"edge": e[0], "matrix": _wire(A)}
                            for e, A in zip(edges, T)],
              "face_holonomies": face_records,
              "status": "nonflat", "twisted": None}
    if not all(f["flat"] for f in face_records):
        return record

    D3 = s.zeros(nf * rank, ns * rank)
    for j, sol in enumerate(solids):
        if type(sol) is not tuple or len(sol) != 3 or sol[1] not in vset:
            raise ValueError("solid declaration")
        sname, base, boundary = sol
        if type(boundary) is not tuple:
            raise ValueError("explicit solid boundary")
        for occ in boundary:
            if type(occ) is not tuple or len(occ) != 3 or occ[0] not in fi \
                    or occ[1] not in (1, -1):
                raise ValueError("face occurrence")
            W, endv = transport_along(occ[2], base)
            if endv != faces[fi[occ[0]]][1]:
                raise ValueError("whisker endpoint is not the face base")
            f = fi[occ[0]]
            D3[f * rank:(f + 1) * rank, j * rank:(j + 1) * rank] += occ[1] * W

    if D1 * D2 != s.zeros(D1.rows, D2.cols) or D2 * D3 != s.zeros(D2.rows, D3.cols):
        raise ArithmeticError("twisted chain condition")
    dims = [n * rank for n in sizes]
    ds = [s.zeros(0, dims[0]), D1, D2, D3, s.zeros(dims[3], 0)]
    groups = []
    for k in range(4):
        G, U = _degree(ds[k], ds[k + 1])
        groups.append({"degree": pack("Z", k), "betti": pack("Z", G.cols),
                       "cycles": [_wire(G[:, i]) for i in range(G.cols)],
                       "dual_cocycles": [_wire(U[i, :]) for i in range(U.rows)]})
    if sum((-1) ** k * unpack(g["betti"], "Z") for k, g in enumerate(groups)) \
            != sum((-1) ** k * n for k, n in enumerate(dims)):
        raise ArithmeticError("twisted Euler residual")
    record["status"] = "flat"
    record["twisted"] = {"dimensions": [pack("Z", n) for n in dims],
                         "boundaries": [_wire(D1), _wire(D2), _wire(D3)],
                         "groups": groups, "chain_condition_verified": True}
    return record
