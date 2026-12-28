# AS-07: destination-multiplicity and auxiliary lower bound

## Model and bound

Consider a replacement window in the positive, bounded integer arithmetic machine
(addition, subtraction, multiplication, exact division; sources read before destination
overwrite). Let (s) be the incoming register values, (e) the required final values
on the live-out registers, and (M) the set of distinct targets whose coverage must
still be supplied in the window. A target already covered before the window is not in
(M). Let (D_v) count the live-out registers whose incoming value differs from the
required final value (v). A required undefined final register that is defined on
entry is impossible because the instruction set cannot undefine a register.

For positive required values, set

```
O = { v : D_v > 0 or v in M }
B = sum_v max(D_v, indicator(v in M)).
```

Any successful window has at least (B) instructions whose output is in (O).
Indeed, for each such value (v), every changed live-out register must receive its
last write to (v), requiring (D_v) distinct instructions. If (v) also belongs to
(M), at least one instruction must produce it. These demands can overlap (a first
birth might be a final write), so charge their maximum, not their sum. Instructions
producing different values cannot be the same instruction. This proves the bound
without double counting target first births.

Every instruction producing a value outside (O) is disjoint from the obligations
counted in (B). Consequently, if (a) is any sound lower bound on the number of
outside-(O) productions, then (B+a) is a sound window-length lower bound. For
example, ignore register limits and keep all values monotonically. Repeatedly close
the incoming defined-value set under legal arithmetic outputs in (O). If it does
not contain (O), at least one outside-(O) output is needed. Enumerate every legal
single outside-(O) output from this closure and reclose under (O); if none reaches
(O), at least two are needed. Before the sole outside-(O) production, a real trace
can generate only required-label values; the initial closure already contains them.
After the production the second closure contains every possible remaining required
label reached by that trace. This proves the two-auxiliary test. The test is an
overapproximation: it grants unlimited storage, ignores duplicate destinations, and
can ignore order constraints other than reachability. Exhaustion must be complete;
an interrupted enumeration does not prove failure. Weighted modular auxiliary
search can also supply (a), provided its paid residue outputs are outside the
residue image of (O) and its simulation is justified.

## Reproducible synthetic witness

Use four registers, initially (r_0=1) and all others undefined; value limit 100.
The only changed live-out requirements are (r_1=r_2=5); targets 6 and 7 are not
covered on entry. Thus (B=2+1+1=4), (O=\{5,6,7\}). The following small exact
check exhausts the zero- and one-auxiliary relaxation and verifies a six-instruction
concrete window. It uses only the Python standard library and writes no files.

```python
O = {5, 6, 7}
limit = 100

def outputs(V):
    return {z for a in V for b in V
            for z in (a+b, a-b, a*b, a//b if a%b == 0 else 0)
            if 1 <= z <= limit}

def closure(seed):
    V = set(seed)
    while True:
        W = V | (outputs(V) & O)
        if W == V:
            return V
        V = W

C = closure({1})
assert C == {1}
aux = outputs(C) - C - O
assert aux == {2}
assert all(not O <= closure(C | {x}) for x in aux)

# Concrete verifier semantics: both sources read before destination overwrite.
p = [('+', 0, 0, 3), ('*', 3, 3, 3),
     ('+', 3, 0, 1), ('+', 3, 0, 2),
     ('+', 1, 0, 3), ('+', 3, 0, 3)]
r = [1, None, None, None]
covered = set()
for op, a, b, d in p:
    x, y = r[a], r[b]
    assert x is not None and y is not None
    z = x+y if op == '+' else x*y
    assert 1 <= z <= limit
    r[d] = z
    covered.add(z)
assert r[1] == r[2] == 5 and {6, 7} <= covered
assert len(p) == 6
print("exact optimum", 6)
```

The bound is six and the witness attains it, so no length-five or shorter window
can meet these requirements. This is a small proof-backed synthetic example, not
a measured gain on Prize data. The same argument can prune a local search only
when all assumptions match the actual window and the auxiliary bound is certified.
Independent full-program replay and the Prize collector remain authoritative.
