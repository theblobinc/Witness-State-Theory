import itertools, os, sys, math
S=sys.argv[1] if len(sys.argv)>1 else "/datastore2/xavi-wg/math/wst-collatz-lab/staging633"
os.makedirs(S, exist_ok=True)
K=9
def residuals(k):
    caps=[int(math.floor(j*math.log2(3))) for j in range(1,k)]
    total=int(math.floor(math.log2(((k+9)*3**k)//9)))
    res=[]
    def rec(pos,prefix,s):
        if pos==k:
            if 9*2**s <= (k+9)*3**k: res.append(tuple(prefix))
            return
        maxv=(caps[pos]-s) if pos<k-1 else (total-s)
        for v in range(1,maxv+1):
            rec(pos+1,prefix+[v],s+v)
    rec(0,[],0)
    return res
R=residuals(K)
assert len(R)==649, len(R)
print("R9 count", len(R))
def powlemma2(name, bound, maxm):
    out=[f"theorem {name} : forall m : Nat, 2 ^ m <= {bound} -> m <= {maxm} := by","  intro m h"]
    indent="  "
    vars=["m"]+[f"m{i}" for i in range(1,maxm+1)]
    for lvl in range(maxm+1):
        v=vars[lvl]
        out.append(f"{indent}cases {v} with")
        out.append(f"{indent}| zero => omega")
        nxt = f"m{lvl+1}"
        out.append(f"{indent}| succ {nxt} =>")
        indent+="  "
        if lvl==maxm:
            P=2**(maxm+1)
            out.append(f'{indent}have e : (2 : Nat) ^ ({nxt} + {maxm+1}) = {P} * 2 ^ {nxt} := by')
            out.append(f"{indent}  rw [Nat.pow_add]")
            out.append(f"{indent}  have h{P} : (2 : Nat) ^ {maxm+1} = {P} := rfl")
            out.append(f"{indent}  rw [h{P}, Nat.mul_comm]")
            out.append(f"{indent}have h' : 2 ^ ({nxt} + {maxm+1}) <= {bound} := h")
            out.append(f"{indent}rw [e] at h'")
            out.append(f"{indent}have hpos : (1 : Nat) <= 2 ^ {nxt} := Nat.one_le_pow {nxt} 2 (by decide)")
            out.append(f"{indent}have hge : {P} * 1 <= {P} * 2 ^ {nxt} := Nat.mul_le_mul_left {P} hpos")
            out.append(f"{indent}omega")
    return "\n".join(out)+"\n"
def leaf_expr(idx,total):
    if total==1: return "rfl"
    if idx<total-1:
        return "Or.inr ("*idx + "Or.inl rfl" + ")"*idx
    else:
        return "Or.inr ("*(total-1) + "rfl" + ")"*(total-1)
VARS=['a','b','c','d','e','f','g','h','i']
LST=", ".join(VARS)
def prefix_cap(j): return int(math.floor(j*math.log2(3)))
CAPS=[prefix_cap(j) for j in range(1,K)]  # caps for sums of first j entries, j=1..6: 1,3,4,6,7,9
TOTALCAP=int(math.floor(math.log2(((K+9)*3**K)//9)))  # 2^S <= 3888 -> S<=11
assert TOTALCAP==15, TOTALCAP
lines=[]
lines.append("set_option maxRecDepth 8192\nset_option maxHeartbeats 1600000")
lines.append(powlemma2("pow2_le6561_633",6561,12))
lines.append(powlemma2("pow2_le39366_633",39366,15))
disj = " ∨ ".join(f"[{LST}] = [{', '.join(str(x) for x in w)}]" for w in R)
hyp = " -> ".join(f"1 <= {v}" for v in VARS)
lines.append(f"theorem residual_len9_633 : forall {' '.join(VARS)} : Nat, {hyp} -> PreProper623 0 0 [{LST}] -> 9 * 2 ^ ([{LST}] : List Nat).sum <= (([{LST}] : List Nat).length + 9) * 3 ^ ([{LST}] : List Nat).length -> {disj} := by")
lines.append(f"  intro {' '.join(VARS)} " + " ".join(f"h{v}" for v in VARS) + " hpre hcap")
# nested sum expression: a + (b + (c + ... ))
def nest(vs):
    if len(vs)==1: return vs[0]
    return vs[0]+" + ("+nest(vs[1:])+")"
NS=nest(VARS)
lines.append(f"  have hs : ([{LST}] : List Nat).sum = {NS} := rfl")
lines.append(f"  have hl : ([{LST}] : List Nat).length = 9 := rfl")
lines.append("  rw [hs, hl] at hcap")
lines.append("  have h19683 : (3 : Nat) ^ 9 = 19683 := rfl")
lines.append("  rw [h19683] at hcap")
lines.append(f"  have hle39366 : 2 ^ ({NS}) <= 39366 := by omega")
lines.append(f"  have hsum := pow2_le39366_633 ({NS}) hle12393")
lines.append("  obtain ⟨h0, hr⟩ := hpre")
for i in range(1,K):
    src = "hr" if i==1 else f"hr{i}"
    lines.append(f"  obtain ⟨h{i}, hr{i+1}⟩ := {src}")
POWS=[("pow2_le3_624",3),("pow2_le9_625",9),("pow2_le27_626",27),("pow2_le81_627",81),("pow2_le243_628",243),("pow2_le729_630",729),("pow2_le2187_631",2187),("pow2_le6561_633",6561)]
OUTN=["ha2b","hab","habc","habcd","habcde","habcdef","habcdefg","habcdefgh"]
def prefix_block(varsum, j, boundval, powname, hname, outname):
    terms = varsum.split(" + ")
    e1 = f"(0 : Nat) + {' + '.join(terms)} = {' + '.join(terms)}"
    e2 = f"(0 : Nat) + {' + '.join(['1']*j)} = {j}"
    L=[]
    L.append(f"  have h{outname}v : 2 ^ ({varsum}) <= {boundval} := by")
    L.append(f"    have e1 : {e1} := by omega")
    L.append(f"    have e2 : {e2} := by omega")
    L.append(f"    rw [e1, e2] at {hname}")
    L.append(f"    have hv : (3 : Nat) ^ {j} = {boundval} := rfl")
    L.append(f"    rw [hv] at {hname}")
    L.append(f"    exact {hname}")
    L.append(f"  have {outname} := {powname} ({varsum}) h{outname}v")
    return L
for j in range(1,K):
    vs=" + ".join(VARS[:j])
    pn,bv=POWS[j-1]
    lines += prefix_block(vs, j, bv, pn, f"h{j}", OUTN[j-1])
lines.append("  have haa : a = 1 := by omega")
lines.append("  subst haa")
def gen2(pos, prefix, indent):
    var=VARS[pos]
    s=1+sum(prefix)
    if pos<K-1:
        maxv=CAPS[pos]-s
    else:
        maxv=TOTALCAP-s
    vals=list(range(1,maxv+1))
    allowed=sorted(set(w[pos] for w in R if w[:pos]==tuple([1]+prefix)))
    assert set(allowed)<=set(vals), (pos,prefix,vals,allowed)
    if pos==K-1:
        assert vals==allowed, (prefix,vals,allowed)
    disjv=" ∨ ".join(f"{var} = {v}" for v in vals)
    tag='_'.join(map(str,prefix)) or 'r'
    lines.append(f"{indent}have hx{pos}{tag} : {disjv} := by omega")
    def rec(k, ind):
        v=vals[k]
        hv=f"hv{pos}{tag}_{v}"
        if k < len(vals)-1:
            if k==0:
                lines.append(f"{ind}cases hx{pos}{tag} with")
                lines.append(f"{ind}| inl {hv} =>")
                lines.append(f"{ind}  subst {hv}")
                branch(pos,prefix+[v],ind+"  ")
                lines.append(f"{ind}| inr hr{pos}{tag}_{k} =>")
                rec(k+1, ind+"  ")
            else:
                lines.append(f"{ind}cases hr{pos}{tag}_{k-1} with")
                lines.append(f"{ind}| inl {hv} =>")
                lines.append(f"{ind}  subst {hv}")
                branch(pos,prefix+[v],ind+"  ")
                lines.append(f"{ind}| inr hr{pos}{tag}_{k} =>")
                rec(k+1, ind+"  ")
        else:
            if len(vals)==1:
                lines.append(f"{ind}subst hx{pos}{tag}")
                branch(pos,prefix+[v],ind)
            elif k==0:
                lines.append(f"{ind}cases hx{pos}{tag} with")
                lines.append(f"{ind}| inl {hv} =>")
                lines.append(f"{ind}  subst {hv}")
                branch(pos,prefix+[v],ind+"  ")
                lines.append(f"{ind}| inr {hv} =>")
                lines.append(f"{ind}  subst {hv}")
                branch(pos,prefix+[v],ind+"  ")
            else:
                lines.append(f"{ind}subst hr{pos}{tag}_{k-1}")
                branch(pos,prefix+[v],ind)
    rec(0, indent)
def branch(pos, prefix, indent):
    if pos==K-1:
        w=tuple([1]+prefix)
        assert w in R, w
        i=R.index(w)
        lines.append(f"{indent}exact {leaf_expr(i, len(R))}")
    else:
        gen2(pos+1, prefix, indent)
gen2(1, [], "  ")
residual_block="\n".join(lines)+"\n"
# Band theorem
bl=[]
disjb = " ∨ ".join(f"w = [{', '.join(str(x) for x in w)}]" for w in R)
bl.append(f"theorem band9_classify633 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreProper623 0 0 w -> (forall a, a ∈ w -> 1 <= a) -> w.length = 9 -> 3 <= n -> iterA616 w n < n ∨ {disjb} := by")
bl.append("  intro w n hex hpre hmem hlen hn")
bl.append("  cases w with")
bl.append("  | nil =>")
bl.append("    have hf : False := by simp at hlen")
bl.append("    exact hf.elim")
# manual nested cons destructuring
ind="  "
# build nested structure iteratively with explicit lines
levels=[]
cur_indent="  "
# We'll emit using a recursive emitter into bl
def emit_cons(depth, indent):
    # depth entries already bound; we are at `cases <rest> with` context handled by caller
    pass
# Manual unrolled generation:
names=VARS[:]
restnames=['as','bs','cs','ds','es','fs','gs','hs','is']
# Start: after nil case, cons a as
bl.append("  | cons a as =>")
indent="    "
rest='as'
for depth in range(1,K):
    var=names[depth]; newrest=restnames[depth]
    bl.append(f"{indent}cases {rest} with")
    bl.append(f"{indent}| nil =>")
    lst="["+", ".join(names[:depth])+"]"
    bl.append(f"{indent}  have hf : False := by")
    bl.append(f"{indent}    have e : ({lst} : List Nat).length = {depth} := rfl")
    bl.append(f"{indent}    rw [e] at hlen; omega")
    bl.append(f"{indent}  exact hf.elim")
    bl.append(f"{indent}| cons {var} {newrest} =>")
    indent+="  "
    rest=newrest
# now depth=K: cases gs with nil => main; cons h hs => false
bl.append(f"{indent}cases {rest} with")
bl.append(f"{indent}| nil =>")
IND=indent+"  "
bl.append(f"{IND}by_cases hv : (([{LST}] : List Nat).length + 9) * 3 ^ ([{LST}] : List Nat).length < 9 * 2 ^ ([{LST}] : List Nat).sum")
bl.append(f"{IND}· exact Or.inl (preproper_prune623 [{LST}] n hex hpre hn hv)")
bl.append(f"{IND}· have hcap : 9 * 2 ^ ([{LST}] : List Nat).sum <= (([{LST}] : List Nat).length + 9) * 3 ^ ([{LST}] : List Nat).length := by omega")
for v in names:
    bl.append(f"{IND}  have h{v} : 1 <= {v} := hmem {v} (by simp)")
bl.append(f"{IND}  have hw := residual_len9_633 {' '.join(names)} " + " ".join(f"h{v}" for v in names) + " hpre hcap")
N=len(R)
def band_leaf(i):
    band_total=N+1; bi=i+1
    if bi < band_total-1:
        return "exact " + "Or.inr ("*bi + "Or.inl h" + ")"*bi
    else:
        return "exact " + "Or.inr ("*(band_total-1) + "h" + ")"*(band_total-1)
def hw_rec2(k, ind):
    if k==N-1: return
    varname = "hw" if k==0 else f"hr{N-k+1}"
    nextname = f"hr{N-k}"
    bl.append(f"{ind}cases {varname} with")
    bl.append(f"{ind}| inl h => {band_leaf(k)}")
    if k==N-2:
        bl.append(f"{ind}| inr h => {band_leaf(N-1)}")
    else:
        bl.append(f"{ind}| inr {nextname} =>")
        hw_rec2(k+1, ind+"  ")
hw_rec2(0, IND+"  ")
bl.append(f"{indent}| cons x xs =>")
bl.append(f"{indent}  have hf : False := by")
bl.append(f"{indent}    have e2 : (a :: b :: c :: d :: e :: f :: g :: h :: i :: x :: xs).length = xs.length + 10 := rfl")
bl.append(f"{indent}    rw [e2] at hlen; omega")
bl.append(f"{indent}  exact hf.elim")
band_block="\n".join(bl)+"\n"
open(S+"/block633.txt","w").write(residual_block+band_block)
print("block bytes", len(residual_block+band_block))
