import itertools, os
import sys
S=sys.argv[1] if len(sys.argv)>1 else "/datastore2/xavi-wg/math/wst-collatz-lab/staging628"
os.makedirs(S, exist_ok=True)
def residuals(k):
    res=[]
    for w in itertools.product(range(1,12), repeat=k):
        s=0; ok=True
        for j in range(k-1):
            s+=w[j]
            if 2**s > 3**(j+1): ok=False; break
        if not ok: continue
        if 9*2**sum(w) <= (k+9)*3**k: res.append(w)
    return res
R6=residuals(6); R7=residuals(7)
assert len(R6)==42 and len(R7)==85, (len(R6),len(R7))
print("R6",R6); print("R7 count",len(R7))

def powlemma(name, bound, maxm):
    # 2^m <= bound -> m <= maxm ; final pow = 2^(maxm+1)
    lines=[f"theorem {name} : forall m : Nat, 2 ^ m <= {bound} -> m <= {maxm} := by","  intro m h"]
    # nested cases: variables m, m1, m2, ...
    # generate recursively
    def rec(var, depth, indent):
        # depth = number of succ peeled so far; if depth == maxm+1 -> final contradiction branch
        if depth==maxm+1:
            prev = f"m{depth-1}" if depth>1 else "m"
            # in this branch var is the remaining tail? Structure in 627: they case on successive vars, each succ introduces next var, and at deepest succ they do have e.
            pass
        return
    # Simpler iterative textual generation following 627 pattern:
    # cases m with | zero => omega | succ m1 => cases m1 with ... at level maxm+1 (succ m_{maxm+1}) do final
    out=lines
    indent="  "
    vars=["m"]+[f"m{i}" for i in range(1,maxm+2)]
    for lvl in range(maxm+2):
        v=vars[lvl]
        out.append(f"{indent}cases {v} with")
        out.append(f"{indent}| zero => omega")
        if lvl < maxm+1:
            out.append(f"{indent}| succ {vars[lvl+1]} =>")
            indent+="  "
        else:
            # final: exponent = tail + (maxm+1)
            tail=vars[lvl]  # this is the var introduced? Wait: at lvl maxm+1, we are casing vars[maxm+1]; its succ branch introduces new var
            out.append(f"{indent}| succ mX =>")
            indent+="  "
            P=2**(maxm+1)
            out.append(f'{indent}have e : (2 : Nat) ^ (mX + {maxm+1}) = {P} * 2 ^ mX := by')
            out.append(f"{indent}  rw [Nat.pow_add]")
            out.append(f"{indent}  have h{P} : (2 : Nat) ^ {maxm+1} = {P} := rfl")
            out.append(f"{indent}  rw [h{P}, Nat.mul_comm]")
            out.append(f"{indent}have h' : 2 ^ (mX + {maxm+1}) <= {bound} := h")
            out.append(f"{indent}rw [e] at h'")
            out.append(f"{indent}have hpos : (1 : Nat) <= 2 ^ mX := Nat.one_le_pow mX 2 (by decide)")
            out.append(f"{indent}have hge : {P} * 1 <= {P} * 2 ^ mX := Nat.mul_le_mul_left {P} hpos")
            out.append(f"{indent}omega")
    return "\n".join(out)+"\n"

# Check pow lemma pattern vs 627: in 627 pow2_le81 (maxm=6): cases go m,m1..m6 then succ m7 branch does final with m7+7. That means lvl count: they cased m..m6 (7 vars), final branch is succ of m6 introducing m7. So final lvl = maxm, not maxm+1.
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

vars6=['a','b','c','d','e','f']
def or_expr(idx, total, atom):
    if idx==total-1:
        return "("+"Or.inr ("*(total-1)+atom+")"*(total-1)+")" if total>1 else atom
    s=atom
    for i in range(idx):
        s="Or.inr ("+s+")" if False else s
    # build: (Or.inr (... (Or.inl atom)))
    inner="Or.inl "+atom
    return "("+"Or.inr ("*idx+inner+")"*idx+")"

def leaf_expr(idx,total):
    if total==1: return "rfl"
    if idx<total-1:
        return "Or.inr ("*idx + "Or.inl rfl" + ")"*idx
    else:
        return "Or.inr ("*(total-1) + "rfl" + ")"*(total-1)

# Residual lemma: nested branching
# bounds per position given prefix sum s_{i} (sum of first i entries, i from 0)
# prefix bound for position i (0-indexed, choosing var i, i>=1): sum_{i+1} <= floor(log2(3^{i+1})) for i+1 <=5 ; for last var use total <=10
import math
def prefix_cap(j): # sum of first j entries <= this
    return int(math.floor(j*math.log2(3)))
bounds_summary = [prefix_cap(j) for j in range(1,6)]  # 1,3,4,6,7
print("prefix caps",bounds_summary, "total cap", int(math.floor(math.log2((15*729)//9))))
TOTALCAP=10
lines=[]
lines.append(powlemma2("pow2_le243_628",243,7))
lines.append(powlemma2("pow2_le1215_628",1215,10))
# residual theorem statement
disj = " ∨ ".join(f"[a, b, c, d, e, f] = [{', '.join(str(x) for x in w)}]" for w in R6)
lines.append(f"theorem residual_len6_628 : forall a b c d e f : Nat, 1 <= a -> 1 <= b -> 1 <= c -> 1 <= d -> 1 <= e -> 1 <= f -> PreProper623 0 0 [a, b, c, d, e, f] -> 9 * 2 ^ ([a, b, c, d, e, f] : List Nat).sum <= (([a, b, c, d, e, f] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e, f] : List Nat).length -> {disj} := by")
lines.append("  intro a b c d e f ha hb hc hd he hf hpre hcap")
lines.append("  have hs : ([a, b, c, d, e, f] : List Nat).sum = a + (b + (c + (d + (e + f)))) := rfl")
lines.append("  have hl : ([a, b, c, d, e, f] : List Nat).length = 6 := rfl")
lines.append("  rw [hs, hl] at hcap")
lines.append("  have h729 : (3 : Nat) ^ 6 = 729 := rfl")
lines.append("  rw [h729] at hcap")
lines.append("  have hle1215 : 2 ^ (a + (b + (c + (d + (e + f))))) <= 1215 := by omega")
lines.append("  have hsum := pow2_le1215_628 (a + (b + (c + (d + (e + f))))) hle1215")
# destruct PreProper: 6 nodes? PreProper on list: obtain chain: hpre gives node0 (2^0<=3^0) and rest... In 627 with 5 entries they obtained h0..h4 + hr5. For 6 entries: h0..h5 + hr6(nil)
lines.append("  obtain ⟨h0, hr⟩ := hpre")
for i in range(1,6):
    lines.append(f"  obtain ⟨h{i}, hr{i+1}⟩ := hr" + ("" if i==1 else str(i)))
# Actually above loop naming messy; redo manually:
lines = lines[:-6]
lines.append("  obtain ⟨h0, hr⟩ := hpre")
lines.append("  obtain ⟨h1, hr2⟩ := hr")
lines.append("  obtain ⟨h2, hr3⟩ := hr2")
lines.append("  obtain ⟨h3, hr4⟩ := hr3")
lines.append("  obtain ⟨h4, hr5⟩ := hr4")
lines.append("  obtain ⟨h5, hr6⟩ := hr5")
# prefix bounds extraction following 627 pattern
def prefix_block(varsum, j, boundval, powname, hname, outname):
    # varsum like "a + b + c"
    terms = varsum.split(" + ")
    e1lhs = "(0 : Nat) + " + " + ".join(terms) if len(terms)>1 else "(0 : Nat) + "+terms[0]
    # In 627: e1 for a alone: (0)+a = a ; for a+b: (0)+a+b ; etc, parsed left assoc - their strings: "(0 : Nat) + a + b = a + b"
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
lines += prefix_block("a",1,3,"pow2_le3_624","h1","ha2b")
lines += prefix_block("a + b",2,9,"pow2_le9_625","h2","hab")
lines += prefix_block("a + b + c",3,27,"pow2_le27_626","h3","habc")
lines += prefix_block("a + b + c + d",4,81,"pow2_le81_627","h4","habcd")
lines += prefix_block("a + b + c + d + e",5,243,"pow2_le243_628","h5","habcde")
lines.append("  have haa : a = 1 := by omega")
lines.append("  subst haa")
# nested branching generation
idx_counter=[0]
def gen(pos, prefix, indent):
    # pos 1..5 (b..f ; a already subst 1, prefix sum s = 1+sum chosen)
    var = vars6[pos]
    s = 1+sum(prefix)
    if pos<5:
        cap = bounds_summary[pos]  # sum of first pos+1 entries <= cap
        maxv = cap - s
    else:
        maxv = TOTALCAP - s
    vals = list(range(1, maxv+1))
    # sanity: vals must cover residual values at this pos for this prefix
    allowed = sorted(set(w[pos] for w in R6 if w[:pos]==tuple([1]+prefix)))
    assert vals==allowed or set(allowed)<=set(vals), (pos,prefix,vals,allowed)
    disjv = " ∨ ".join(f"{var} = {v}" for v in vals)
    lines.append(f"{indent}have hx{pos}_{'_'.join(map(str,prefix)) or 'r'} : {disjv} := by omega")
    hname=f"hx{pos}_{'_'.join(map(str,prefix)) or 'r'}"
    lines.append(f"{indent}cases {hname} with")
    for vi,v in enumerate(vals):
        hv=f"hv{pos}_{v}"
        if vi==0:
            lines.append(f"{indent}| inl {hv} =>")
        else:
            # nested inr chain: need cases on the remainder... 627 style: | inr hr => cases hr with | inl hv => ... | inr ...
            pass
    # The 627 style uses nested cases on inr repeatedly, not flat multi-branch. Generate that style instead in gen2.

# Use gen2 nested style
def gen2(pos, prefix, indent):
    var=vars6[pos]
    s=1+sum(prefix)
    if pos<5:
        maxv=bounds_summary[pos]-s
    else:
        maxv=TOTALCAP-s
    vals=list(range(1,maxv+1))
    allowed=sorted(set(w[pos] for w in R6 if w[:pos]==tuple([1]+prefix)))
    assert set(allowed)<=set(vals), (pos,prefix,vals,allowed)
    # only branch on allowed values? omega must prove disjunction of allowed only - if vals strictly larger, branching on vals leads to extra leaves that are not residuals -> those leaves need contradiction.
    # Extra leaves: word satisfying prefix bounds+cap? If pos<5 extra values might be completable only to non-residuals? Actually any completion satisfying all bounds+cap IS a residual, so if v in vals but not allowed, then no completion exists: at deeper levels allowed set empty -> contradiction derivable? At last pos, v in vals but not allowed means word not in R6 despite satisfying stated bounds - impossible since R6 defined exactly by those bounds... wait prefix bounds used here are only up to pos, deeper prefix bounds may kill it. At leaf (pos5) vals==allowed must hold because leaf conditions = full definition. Check:
    if pos==5:
        assert vals==allowed, (prefix,vals,allowed)
    disjv=" ∨ ".join(f"{var} = {v}" for v in vals)
    tag='_'.join(map(str,prefix)) or 'r'
    lines.append(f"{indent}have hx{pos}{tag} : {disjv} := by omega")
    # nested cases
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
    if pos==5:
        w=tuple([1]+prefix)
        assert w in R6, w
        i=R6.index(w)
        lines.append(f"{indent}exact {leaf_expr(i, len(R6))}")
    else:
        gen2(pos+1, prefix, indent)

gen2(1, [], "  ")
residual_block="\n".join(lines)+"\n"

# Band theorem
bl=[]
disjb = " ∨ ".join(f"w = [{', '.join(str(x) for x in w)}]" for w in R6)
bl.append(f"theorem band6_classify628 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreProper623 0 0 w -> (forall a, a ∈ w -> 1 <= a) -> w.length = 6 -> 3 <= n -> iterA616 w n < n ∨ {disjb} := by")
bl.append("  intro w n hex hpre hmem hlen hn")
bl.append("  cases w with")
bl.append("  | nil =>")
bl.append("    have hf : False := by simp at hlen")
bl.append("    exact hf.elim")
# nested cons destructuring for lengths <6, =6, >6
names=['a','b','c','d','e','f']
def cons_rec(depth, indent):
    # depth = number already destructed
    if depth<6:
        var=names[depth]; rest = 'as' if depth==0 else (f"{names[depth-1]}s")
        newrest = f"{var}s"
        bl.append(f"{indent}| cons {var} {newrest} =>")
        ind2=indent+"  "
        bl.append(f"{ind2}cases {newrest} with")
        # nil branch: length = depth+1 <6 -> false unless depth+1==6 impossible here
        bl.append(f"{ind2}| nil =>")
        lst = "["+", ".join(names[:depth+1])+"]"
        bl.append(f"{ind2}  have hf : False := by")
        bl.append(f"{ind2}    have e : ({lst} : List Nat).length = {depth+1} := rfl")
        bl.append(f"{ind2}    rw [e] at hlen; omega")
        bl.append(f"{ind2}  exact hf.elim")
        cons_rec(depth+1, ind2)
    else:
        # depth 6: we are inside cons f fs, cases fs
        pass

# Simpler: write band destructuring manually following 627 pattern extended
bl = bl[:4]  # keep intro + nil
bl.append("    have hf : False := by simp at hlen")
bl.append("    exact hf.elim")
# manual:
bl.append("  | cons a as =>")
bl.append("    cases as with")
bl.append("    | nil =>")
bl.append("      have hf : False := by")
bl.append("        have e : ([a] : List Nat).length = 1 := rfl")
bl.append("        rw [e] at hlen; omega")
bl.append("      exact hf.elim")
bl.append("    | cons b bs =>")
bl.append("      cases bs with")
bl.append("      | nil =>")
bl.append("        have hf : False := by")
bl.append("          have e : ([a, b] : List Nat).length = 2 := rfl")
bl.append("          rw [e] at hlen; omega")
bl.append("        exact hf.elim")
bl.append("      | cons c cs =>")
bl.append("        cases cs with")
bl.append("        | nil =>")
bl.append("          have hf : False := by")
bl.append("            have e : ([a, b, c] : List Nat).length = 3 := rfl")
bl.append("            rw [e] at hlen; omega")
bl.append("          exact hf.elim")
bl.append("        | cons d ds =>")
bl.append("          cases ds with")
bl.append("          | nil =>")
bl.append("            have hf : False := by")
bl.append("              have e : ([a, b, c, d] : List Nat).length = 4 := rfl")
bl.append("              rw [e] at hlen; omega")
bl.append("            exact hf.elim")
bl.append("          | cons e es =>")
bl.append("            cases es with")
bl.append("            | nil =>")
bl.append("              have hf : False := by")
bl.append("                have e : ([a, b, c, d, e] : List Nat).length = 5 := rfl")
bl.append("                rw [e] at hlen; omega")
bl.append("              exact hf.elim")
bl.append("            | cons f fs =>")
bl.append("              cases fs with")
bl.append("              | nil =>")
IND=" "*16
bl.append(f"{IND}by_cases hv : (([a, b, c, d, e, f] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e, f] : List Nat).length < 9 * 2 ^ ([a, b, c, d, e, f] : List Nat).sum")
bl.append(f"{IND}· exact Or.inl (preproper_prune623 [a, b, c, d, e, f] n hex hpre hn hv)")
bl.append(f"{IND}· have hcap : 9 * 2 ^ ([a, b, c, d, e, f] : List Nat).sum <= (([a, b, c, d, e, f] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e, f] : List Nat).length := by omega")
for v in names:
    bl.append(f"{IND}  have h{v} : 1 <= {v} := hmem {v} (by simp)")
bl.append(f"{IND}  have hw := residual_len6_628 a b c d e f ha hb hc hd he hf hpre hcap")
# nested cases on hw: total alternatives = 43 including descent? hw has 42. Band conclusion has 43 (descent + 42). Mapping: hw index i -> band index i+1.
def band_leaf(i, total_hw):
    # returns exact expression
    band_total = total_hw+1
    bi = i+1
    if bi < band_total-1:
        return "exact " + "Or.inr ("*bi + "Or.inl h" + ")"*bi
    else:
        return "exact " + "Or.inr ("*(band_total-1) + "h" + ")"*(band_total-1)
# nested cases generation like 627: cases hw with | inl h => leaf0 | inr hr42 => cases hr42 with ...
N=len(R6)
def hw_rec(k, ind):
    # k = index being handled
    if k==0:
        bl.append(f"{ind}cases hw with")
        bl.append(f"{ind}| inl h => {band_leaf(0,N)}")
        bl.append(f"{ind}| inr hr{N} =>")
        hw_rec(1, ind+"  ")
    elif k < N-1:
        bl.append(f"{ind}cases hr{N-k+1} with")
        bl.append(f"{ind}| inl h => {band_leaf(k,N)}")
        bl.append(f"{ind}| inr hr{N-k} =>")
        hw_rec(k+1, ind+"  ")
    else:
        bl.append(f"{ind}cases hr2 with")
        bl.append(f"{ind}| inl h => {band_leaf(N-2,N)}")
        # last: hr2's inr is the final alternative value, named hr1? In 627 final: | inr hr2 => exact ... (hr2) where the cases var was hr3? Let's follow: at k=N-2 we cased hr3? Hmm track: hw inr = hr{N}; each step decreases. When k=N-2, current var is hr2? Let's simulate: k=1 var hr42(=N), produces hr41... at step k, var = hr{N-k+1}. For k=N-2: var=hr3, produces hr2 as inr value which IS last alternative.
        # So this branch handled in elif with k=N-2? Our else triggers k=N-1 incorrectly.
        pass
# redo hw_rec correctly:
bl2_mark=len(bl)
def hw_rec2(k, ind):
    if k==N-1:
        # current inr value name is hr1? At k=N-1 the remaining value is a single alternative (not a disjunction) - actually after casing hr2, inr branch gives h_last directly.
        return
    varname = "hw" if k==0 else f"hr{N-k+1}"
    nextname = f"hr{N-k}"
    bl.append(f"{ind}cases {varname} with")
    bl.append(f"{ind}| inl h => {band_leaf(k,N)}")
    if k==N-2:
        bl.append(f"{ind}| inr h => {band_leaf(N-1,N).replace('exact ','exact ',1)}")
        # band_leaf for last uses h (the inr value)
    else:
        bl.append(f"{ind}| inr {nextname} =>")
        hw_rec2(k+1, ind+"  ")
hw_rec2(0, IND+"  ")
bl.append("              | cons g gs =>")
bl.append("                have hf : False := by")
bl.append("                  have e2 : (a :: b :: c :: d :: e :: f :: g :: gs).length = gs.length + 7 := rfl")
bl.append("                  rw [e2] at hlen; omega")
bl.append("                exact hf.elim")
band_block="\n".join(bl)+"\n"
open(S+"/block628.txt","w").write(residual_block+band_block)
print("block bytes", len(residual_block+band_block))
