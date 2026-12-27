"""Run747 patch: add arm_regsched (liveness DCE register-schedule
rewriting of the incumbent program) to par_solvers.py on prod4.
Idempotent: no-op if already present."""
import pathlib
p = pathlib.Path("par_stage/src/par_solvers.py")
s = p.read_text()
if "arm_regsched" in s:
    print("ALREADY_PRESENT")
else:
    fn = '''

def arm_regsched(starting, targets, limit, incumbent, cap_s, ctx):
    """Register-schedule optimisation line (run 747): exact-simulate the
    incumbent, then iteratively delete instructions whose produced value
    is neither a target at production time nor read later before its
    register is overwritten (liveness DCE under the official semantics:
    targets stay credited once produced, operands read before write).
    Sound by construction; the gate re-verifies with the exact verifier.
    Returns the shortened program, or the incumbent unchanged."""
    tset = set(targets)
    prog = [list(x) for x in incumbent]

    def simulate(pr):
        regs = {i: v for i, v in enumerate(starting)}
        vals = []
        for op, a, b, d in pr:
            if a not in regs or b not in regs:
                return None
            va, vb = regs[a], regs[b]
            if op == '+':
                r = va + vb
            elif op == '-':
                r = va - vb
            elif op == '*':
                r = va * vb
            elif op == '/':
                if vb == 0 or va % vb != 0:
                    return None
                r = va // vb
            else:
                return None
            if r <= 0 or r > limit:
                return None
            regs[d] = r
            vals.append(r)
        return vals

    if simulate(prog) is None:
        return incumbent
    changed = True
    while changed:
        changed = False
        vals = simulate(prog)
        if vals is None:
            return incumbent
        dead = []
        for i, (op, a, b, d) in enumerate(prog):
            if vals[i] in tset:
                continue
            used = False
            for j in range(i + 1, len(prog)):
                if prog[j][3] == d:
                    break
                if prog[j][1] == d or prog[j][2] == d:
                    used = True
                    break
            if not used:
                dead.append(i)
        if dead:
            ds = set(dead)
            prog = [x for k, x in enumerate(prog) if k not in ds]
            changed = True
    return prog if len(prog) < len(incumbent) else incumbent

'''
    s = s.replace("\nARMS = {", fn + "\nARMS = {")
    s = s.replace("ARMS = {", "ARMS = {\n    'regsched': arm_regsched,", 1)
    p.write_text(s)
    print("PATCHED", len(s))
