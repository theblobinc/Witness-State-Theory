
import sys
sys.setrecursionlimit(1000000)
# Bridge coupling at exactly k=21 (run 577 launch, background): traverse only
# non-crossing prefixes of length <21, process first-crossing words at step 21.
# Same definitions/checks as runs 573-575 (identity + bridge equivalence).
KT = 22
st = {"proc":0, "genuine":0, "id_fail":0, "equiv_fail":0, "active":0, "drop2":0,
      "bad":0, "bad_ex":[], "auto":0, "active_ex":[]}
def simulate(r, word):
    n = r
    for a in word:
        x = 3*n + 1
        v = (x & -x).bit_length() - 1
        if v != a: return None
        n = x >> v
    return n
def process(word, A, S):
    k = len(word); D = 1 << A; P = 3**k
    st["proc"] += 1
    r = ((-S) * pow(P, -1, D)) % D
    if r == 0: r = D
    nk = simulate(r, word)
    if nk is None: return
    st["genuine"] += 1
    drop = r - nk
    if D*drop != r*(D-P) - S: st["id_fail"] += 1
    lhs = ((drop - 2) % (D - P) == 0); rhs = ((S + 2*P) % (D - P) == 0)
    if lhs != rhs: st["equiv_fail"] += 1
    if lhs:
        st["active"] += 1
        if len(st["active_ex"]) < 10: st["active_ex"].append((list(word), r, drop))
    if drop == 2: st["drop2"] += 1
    if drop <= 0 and r > 1:
        st["bad"] += 1
        if len(st["bad_ex"]) < 5: st["bad_ex"].append((list(word), r, drop))
def rec(word, A, S):
    k = len(word); j = k + 1; Pj = 3**j; S2 = 3*S + (1 << A)
    a = 1
    while True:
        A2 = A + a; D2 = 1 << A2
        if j < KT:
            if D2 <= Pj:
                rec(word + [a], A2, S2); a += 1; continue
            break
        # j == KT: crossing step
        if D2 <= Pj:
            a += 1; continue
        if D2 - Pj <= S2:
            process(word + [a], A2, S2); a += 1; continue
        process(word + [a], A2, S2); st["auto"] += 1
        break
rec([], 0, 0)
print("BRIDGE577 KTARGET", KT)
print("BRIDGE577 processed crossing words", st["proc"])
print("BRIDGE577 genuine least-residue", st["genuine"], "auto-descent representatives", st["auto"])
print("BRIDGE577 identity failures", st["id_fail"], "equiv failures", st["equiv_fail"])
print("BRIDGE577 bridge-active", st["active"], "examples", st["active_ex"])
print("BRIDGE577 drop==2 genuine", st["drop2"])
print("BRIDGE577 genuine drop<=0 with r>1", st["bad"], "examples", st["bad_ex"])
print("BRIDGE577 done")
