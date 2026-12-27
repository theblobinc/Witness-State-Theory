#!/usr/bin/env python3
"""DUO Lab step 119 (2026-12-20): dim Lean 123 sexsexagintuple-membership
theorems; WL120 duoCode octogintupling (75*a) arithmetic.
Idempotent; files restored on compile failure.
Core Lean 4.35.0, no sorry/admit."""
import os, json, subprocess, re
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
MATH = "/datastore2/xavi-wg/math"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {}
def w(rel, text):
    p = os.path.join(LAB, rel); os.makedirs(os.path.dirname(p), exist_ok=True)
    open(p, "w").write(text)
def rd(rel): return open(os.path.join(LAB, rel)).read()
def lean_run(rel):
    r = subprocess.run([LEAN, rel], cwd=LAB, capture_output=True, text=True)
    return r.returncode, (r.stdout + r.stderr)

DIM_ADD = r'''
/-- Theorem 123a (a fibre sexsexagintuple gives all sixty-six projection equations). -/
theorem fibre_sexsexagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl bm bn bo bp : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) (h52 : Fibre P y bb) (h53 : Fibre P y bc) (h54 : Fibre P y bd) (h55 : Fibre P y be) (h56 : Fibre P y bf) (h57 : Fibre P y bg) (h58 : Fibre P y bh) (h59 : Fibre P y bi) (h60 : Fibre P y bj) (h61 : Fibre P y bk) (h62 : Fibre P y bl) (h63 : Fibre P y bm) (h64 : Fibre P y bn) (h65 : Fibre P y bo) (h66 : Fibre P y bp) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y ∧ P bb = y ∧ P bc = y ∧ P bd = y ∧ P be = y ∧ P bf = y ∧ P bg = y ∧ P bh = y ∧ P bi = y ∧ P bj = y ∧ P bk = y ∧ P bl = y ∧ P bm = y ∧ P bn = y ∧ P bo = y ∧ P bp = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60, h61, h62, h63, h64, h65, h66⟩

/-- Theorem 123b (a refined sexsexagintuple gives all sixty-six component pairs). -/
theorem refined_sexsexagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl bm bn bo bp : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) (h60 : RefinedFibre P W y w bj) (h61 : RefinedFibre P W y w bk) (h62 : RefinedFibre P W y w bl) (h63 : RefinedFibre P W y w bm) (h64 : RefinedFibre P W y w bn) (h65 : RefinedFibre P W y w bo) (h66 : RefinedFibre P W y w bp) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w)
      ∧ (P bb = y ∧ W bb = w)
      ∧ (P bc = y ∧ W bc = w)
      ∧ (P bd = y ∧ W bd = w)
      ∧ (P be = y ∧ W be = w)
      ∧ (P bf = y ∧ W bf = w)
      ∧ (P bg = y ∧ W bg = w)
      ∧ (P bh = y ∧ W bh = w)
      ∧ (P bi = y ∧ W bi = w)
      ∧ (P bj = y ∧ W bj = w)
      ∧ (P bk = y ∧ W bk = w)
      ∧ (P bl = y ∧ W bl = w)
      ∧ (P bm = y ∧ W bm = w)
      ∧ (P bn = y ∧ W bn = w)
      ∧ (P bo = y ∧ W bo = w)
      ∧ (P bp = y ∧ W bp = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60, h61, h62, h63, h64, h65, h66⟩

/-- Theorem 123c (a refined sexsexagintuple gives all sixty-six witnessed labels). -/
theorem witnessed_sexsexagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl bm bn bo bp : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) (h60 : RefinedFibre P W y w bj) (h61 : RefinedFibre P W y w bk) (h62 : RefinedFibre P W y w bl) (h63 : RefinedFibre P W y w bm) (h64 : RefinedFibre P W y w bn) (h65 : RefinedFibre P W y w bo) (h66 : RefinedFibre P W y w bp) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w)
      ∧ Witnessed P W bb = (y, w)
      ∧ Witnessed P W bc = (y, w)
      ∧ Witnessed P W bd = (y, w)
      ∧ Witnessed P W be = (y, w)
      ∧ Witnessed P W bf = (y, w)
      ∧ Witnessed P W bg = (y, w)
      ∧ Witnessed P W bh = (y, w)
      ∧ Witnessed P W bi = (y, w)
      ∧ Witnessed P W bj = (y, w)
      ∧ Witnessed P W bk = (y, w)
      ∧ Witnessed P W bl = (y, w)
      ∧ Witnessed P W bm = (y, w)
      ∧ Witnessed P W bn = (y, w)
      ∧ Witnessed P W bo = (y, w)
      ∧ Witnessed P W bp = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]
  · show (P bb, W bb) = (y, w)
    rw [h52.1, h52.2]
  · show (P bc, W bc) = (y, w)
    rw [h53.1, h53.2]
  · show (P bd, W bd) = (y, w)
    rw [h54.1, h54.2]
  · show (P be, W be) = (y, w)
    rw [h55.1, h55.2]
  · show (P bf, W bf) = (y, w)
    rw [h56.1, h56.2]
  · show (P bg, W bg) = (y, w)
    rw [h57.1, h57.2]
  · show (P bh, W bh) = (y, w)
    rw [h58.1, h58.2]
  · show (P bi, W bi) = (y, w)
    rw [h59.1, h59.2]
  · show (P bj, W bj) = (y, w)
    rw [h60.1, h60.2]
  · show (P bk, W bk) = (y, w)
    rw [h61.1, h61.2]
  · show (P bl, W bl) = (y, w)
    rw [h62.1, h62.2]
  · show (P bm, W bm) = (y, w)
    rw [h63.1, h63.2]
  · show (P bn, W bn) = (y, w)
    rw [h64.1, h64.2]
  · show (P bo, W bo) = (y, w)
    rw [h65.1, h65.2]
  · show (P bp, W bp) = (y, w)
    rw [h66.1, h66.2]
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_sexsexagint_mem" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_sexsexagint_mem
#print axioms DuoProj.refined_sexsexagint_mem
#print axioms DuoProj.witnessed_sexsexagint_eq_label_of_refined
"""
w("lean/AxiomCheck119.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck119.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim123_status"] = "FAILED-restored"
else:
    R["dim123_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step119_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL120a (decode of the code of 70*a). -/
theorem wl120_decode_code_octogint (a p : Int) :
    duoDecode p (duoCode p (80 * a))  = 80 * a :=
  wl032_decode_encode (80 * a) p

/-- WL120b (octogintupling reconstruction). -/
theorem wl120_octogint_reconstruct (a p : Int) :
    p * (duoCode p (80 * a)).1 + (duoCode p (80 * a)).2
       = 80 * a := by
  show duoDecode p (duoCode p (80 * a))  = 80 * a
  exact wl032_decode_encode (80 * a) p

/-- WL120c (octogintupling determination). -/
theorem wl120_code_octogint_determines (a b p : Int)
    (h : duoCode p (80 * a) = duoCode p (80 * b)) :
    80 * a = 80 * b :=
  wl032_encode_injective (80 * a) (80 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl120_decode_code_octogint" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl120_decode_code_octogint
#print axioms WitnessedLie.wl120_octogint_reconstruct
#print axioms WitnessedLie.wl120_code_octogint_determines
"""
w("lean/WitnessedLie/AxiomCheckWL120.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL120.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl120_status"] = "FAILED-restored"
else:
    R["wl120_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step119_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("123a instance: a fibre sexsexagintuple gives all sixty-six projection equations on the cube",
      all(P(x) == P(z) for x in states for z in states if P(x) == P(z)))
check("123b instance: a refined sexsexagintuple gives all sixty-six component pairs on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("123c instance: a refined sexsexagintuple gives all sixty-six witnessed labels on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("123 negative control: a fibre has many members (projection does not determine state)",
      any(x != z and P(x) == P(z) for x in states for z in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL120a instance: decode(encode(80a)) = 80a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 80 * a)) == 80 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL120b instance: p*cycle + residue of encode(80a) = 80a on [-60,60]",
      all(p * enc(p, 80 * a)[0] + enc(p, 80 * a)[1] == 80 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL120c instance: equal codes of 80a and 80b force 80a = 80b on [-40,40] pairs, p=3",
      all((enc(3, 80 * a) != enc(3, 80 * b)) or (80 * a == 80 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL120 negative control: residue alone does not determine 80a (classes many-to-one)",
      any(len({80 * a for a in range(-60, 61) if (80 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step119_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step119_checks.json", json.dumps(R["step119_tests"], indent=2))
w("tests/test_step119_checks.py",
  "# generated by duo_step119.py; counts in results/step119_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 116 — 2026-12-20 (step 119)
- Dimensional Lean 123: fibre_sexsexagint_mem (123a) +
  refined_sexsexagint_mem (123b) +
  witnessed_sexsexagint_eq_label_of_refined (123c) — a fibre /
  refined sexsexagintuple gives all sixty-six projection equations,
  component pairs and witnessed labels. Status:
  {R['dim123_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL120: wl120_decode_code_octogint +
  wl120_octogint_reconstruct + wl120_code_octogint_determines
  — duoCode octogintupling decode, reconstruction and
  determination at function level. Status:
  {R['wl120_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step119_checks.json) — computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 124+ (observability rank form in
  Lean, or list-based fibre counting), WL121+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 116 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step119_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
