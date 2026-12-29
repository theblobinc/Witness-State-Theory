import HodgeSignedConeSurfaceArithmetic
/-! Exact sparse bucket proof of the four homogeneous coordinate norm
relations of the qualified signed cone surface integer profile. The
216-entry signedTarget is bound once to 161 nonzero entries; all sums
use sparse values from that source. Three axis and one diagonal
36-fibre bucket systems enumerate six addresses each. Generic sum
transport preserves the zero complement. No actual geometric Pham
relation realization, field DFT or projected-rank claim. -/
namespace WST.Hodge.SignedConeSurfaceNorms
open WST.Hodge.SignedConeSurfaceArithmetic
set_option maxRecDepth 14000
set_option maxHeartbeats 15000000

abbrev Address := Fin 216
abbrev Key := Fin 36

def addresses : List Address := List.ofFn id
def residues : List (Fin 6) := List.ofFn id
def denseEntries : List (Address × Int) :=
  addresses.map (fun i => (i,signedSurfaceAt i))

def sparseEntries : List (Address × Int) := [
  (0,1),
  (1,1),
  (2,2),
  (3,-6),
  (4,1),
  (5,1),
  (6,1),
  (7,-1),
  (8,1),
  (9,3),
  (10,-2),
  (11,-2),
  (12,-1),
  (13,1),
  (14,-2),
  (16,2),
  (19,1),
  (21,-1),
  (22,-1),
  (23,1),
  (24,-2),
  (26,3),
  (28,-1),
  (30,1),
  (31,-2),
  (32,-4),
  (33,4),
  (34,1),
  (36,-1),
  (37,1),
  (38,4),
  (39,-2),
  (40,-4),
  (41,2),
  (42,1),
  (43,-2),
  (45,2),
  (46,2),
  (47,-3),
  (51,-2),
  (52,1),
  (53,1),
  (55,1),
  (57,1),
  (58,-2),
  (60,-1),
  (61,-2),
  (62,1),
  (63,2),
  (66,1),
  (67,2),
  (68,-5),
  (69,-1),
  (70,3),
  (72,-1),
  (73,-1),
  (74,3),
  (75,4),
  (76,-5),
  (79,-1),
  (80,-2),
  (82,4),
  (83,-1),
  (84,1),
  (86,1),
  (87,-2),
  (88,-1),
  (89,1),
  (92,1),
  (93,1),
  (95,-2),
  (97,-2),
  (98,-2),
  (99,2),
  (100,1),
  (101,1),
  (103,4),
  (104,-1),
  (105,-5),
  (106,1),
  (107,1),
  (109,-2),
  (110,-2),
  (111,6),
  (113,-2),
  (114,-1),
  (115,2),
  (116,-2),
  (117,-3),
  (118,2),
  (119,2),
  (122,2),
  (124,-2),
  (127,-2),
  (128,1),
  (130,2),
  (131,-1),
  (132,2),
  (134,-3),
  (137,1),
  (138,-1),
  (139,2),
  (140,4),
  (141,-3),
  (142,-2),
  (146,-5),
  (147,2),
  (148,4),
  (149,-1),
  (150,-1),
  (151,2),
  (152,1),
  (153,-3),
  (154,-2),
  (155,3),
  (157,-1),
  (158,1),
  (159,2),
  (160,-1),
  (161,-1),
  (163,-1),
  (164,-1),
  (166,1),
  (167,1),
  (168,2),
  (169,2),
  (170,-1),
  (171,-2),
  (173,-1),
  (174,-1),
  (175,-2),
  (176,5),
  (177,1),
  (178,-2),
  (179,-1),
  (180,1),
  (181,1),
  (182,-2),
  (183,-4),
  (184,4),
  (188,2),
  (189,1),
  (190,-4),
  (191,1),
  (194,-2),
  (195,2),
  (196,1),
  (197,-1),
  (199,1),
  (200,-1),
  (201,-1),
  (203,1),
  (204,-1),
  (205,2),
  (206,2),
  (207,-2),
  (209,-1),
  (211,-4),
  (212,1),
  (213,4),
  (214,-1)
]

theorem sparse_count : sparseEntries.length = 161 := by decide
theorem sparse_exact :
    denseEntries.filter (fun p => p.2 ≠ 0) = sparseEntries := by decide

#print axioms sparse_count
#print axioms sparse_exact

inductive Direction where
  | x | y | z | diagonal
  deriving DecidableEq

def keyPair (a b : Fin 6) : Key := ⟨6*a.val+b.val,by omega⟩
def key0 (k : Key) : Fin 6 := ⟨k.val/6,by omega⟩
def key1 (k : Key) : Fin 6 := ⟨k.val%6,by omega⟩

theorem key0_pair : ∀ a b : Fin 6, key0 (keyPair a b) = a := by decide
theorem key1_pair : ∀ a b : Fin 6, key1 (keyPair a b) = b := by decide

def bucketKey (d : Direction) (i : Address) : Key :=
  let (a,b,c) := decode i
  match d with
  | .x => keyPair b c
  | .y => keyPair a c
  | .z => keyPair a b
  | .diagonal => keyPair (minus b a) (minus c a)

def bucketPred (d : Direction) (k : Key) (i : Address) : Bool :=
  decide (bucketKey d i = k)

-- The varying (first for diagonal) coordinate is the natural lexicographic
-- order, so the bucket filter and these fibres match in exact list order.
def fiberIndex (d : Direction) (k : Key) (t : Fin 6) : Address :=
  match d with
  | .x => encode (t,key0 k,key1 k)
  | .y => encode (key0 k,t,key1 k)
  | .z => encode (key0 k,key1 k,t)
  | .diagonal => encode (t,plus (key0 k) t,plus (key1 k) t)

def fiber (d : Direction) (k : Key) : List Address :=
  residues.map (fiberIndex d k)

def sparseBucket (d : Direction) (k : Key) : Int :=
  (sparseEntries.map (fun p => if bucketPred d k p.1 then p.2 else 0)).sum

theorem bucket_x_exact : ∀ k : Key, addresses.filter (bucketPred .x k) = fiber .x k := by decide
theorem bucket_y_exact : ∀ k : Key, addresses.filter (bucketPred .y k) = fiber .y k := by decide
theorem bucket_z_exact : ∀ k : Key, addresses.filter (bucketPred .z k) = fiber .z k := by decide
theorem bucket_diag_exact : ∀ k : Key, addresses.filter (bucketPred .diagonal k) = fiber .diagonal k := by decide

theorem bucket_addresses_exact (d : Direction) (k : Key) :
    addresses.filter (bucketPred d k) = fiber d k := by
  cases d
  · exact bucket_x_exact k
  · exact bucket_y_exact k
  · exact bucket_z_exact k
  · exact bucket_diag_exact k

#print axioms key0_pair
#print axioms key1_pair
#print axioms bucket_x_exact
#print axioms bucket_y_exact
#print axioms bucket_z_exact
#print axioms bucket_diag_exact
#print axioms bucket_addresses_exact

theorem bucket_x_zero : ∀ k : Key, sparseBucket .x k = 0 := by decide
theorem bucket_y_zero : ∀ k : Key, sparseBucket .y k = 0 := by decide
theorem bucket_z_zero : ∀ k : Key, sparseBucket .z k = 0 := by decide
theorem bucket_diag_zero : ∀ k : Key, sparseBucket .diagonal k = 0 := by decide

theorem all_buckets_zero (d : Direction) (k : Key) : sparseBucket d k = 0 := by
  cases d
  · exact bucket_x_zero k
  · exact bucket_y_zero k
  · exact bucket_z_zero k
  · exact bucket_diag_zero k

-- Dropping a zero coefficient does not change any bucket sum.
theorem sum_drop_zero {α : Type} (xs : List (α × Int)) (p : α → Bool) :
    ((xs.filter (fun x => x.2 ≠ 0)).map
      (fun x => if p x.1 then x.2 else 0)).sum =
    (xs.map (fun x => if p x.1 then x.2 else 0)).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    by_cases h : x.2 = 0 <;> simp [h] <;> simpa using ih

theorem sum_filter_int {α : Type} (xs : List α) (p : α → Bool) (f : α → Int) :
    (xs.map (fun x => if p x then f x else 0)).sum =
      ((xs.filter p).map f).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases h : p x <;> simp [h,ih]

theorem sparse_bucket_eq_dense (d : Direction) (k : Key) :
    sparseBucket d k = ((addresses.filter (bucketPred d k)).map signedSurfaceAt).sum := by
  unfold sparseBucket
  rw [← sparse_exact,sum_drop_zero]
  unfold denseEntries
  simp only [List.map_map,Function.comp]
  exact sum_filter_int _ _ _

theorem fiber_norm (d : Direction) (k : Key) :
    ((fiber d k).map signedSurfaceAt).sum = 0 := by
  have h := all_buckets_zero d k
  rw [sparse_bucket_eq_dense,bucket_addresses_exact] at h
  exact h

#print axioms bucket_x_zero
#print axioms bucket_y_zero
#print axioms bucket_z_zero
#print axioms bucket_diag_zero
#print axioms all_buckets_zero
#print axioms sum_drop_zero
#print axioms sum_filter_int
#print axioms sparse_bucket_eq_dense
#print axioms fiber_norm

def surfaceValue (a b c : Fin 6) : Int := signedSurfaceAt (encode (a,b,c))

theorem surface_norm0 (b c : Fin 6) :
    (residues.map (fun a => surfaceValue a b c)).sum = 0 := by
  have h := fiber_norm .x (keyPair b c)
  unfold fiber at h
  rw [List.map_map] at h
  have he : (signedSurfaceAt ∘ fiberIndex .x (keyPair b c)) =
      (fun a => surfaceValue a b c) := by
    funext a
    change signedSurfaceAt (encode (a,key0 (keyPair b c),key1 (keyPair b c))) =
      signedSurfaceAt (encode (a,b,c))
    rw [key0_pair,key1_pair]
  rw [he] at h
  exact h

theorem surface_norm1 (a c : Fin 6) :
    (residues.map (fun b => surfaceValue a b c)).sum = 0 := by
  have h := fiber_norm .y (keyPair a c)
  unfold fiber at h
  rw [List.map_map] at h
  have he : (signedSurfaceAt ∘ fiberIndex .y (keyPair a c)) =
      (fun b => surfaceValue a b c) := by
    funext b
    change signedSurfaceAt (encode (key0 (keyPair a c),b,key1 (keyPair a c))) =
      signedSurfaceAt (encode (a,b,c))
    rw [key0_pair,key1_pair]
  rw [he] at h
  exact h

theorem surface_norm2 (a b : Fin 6) :
    (residues.map (fun c => surfaceValue a b c)).sum = 0 := by
  have h := fiber_norm .z (keyPair a b)
  unfold fiber at h
  rw [List.map_map] at h
  have he : (signedSurfaceAt ∘ fiberIndex .z (keyPair a b)) =
      (fun c => surfaceValue a b c) := by
    funext c
    change signedSurfaceAt (encode (key0 (keyPair a b),key1 (keyPair a b),c)) =
      signedSurfaceAt (encode (a,b,c))
    rw [key0_pair,key1_pair]
  rw [he] at h
  exact h

-- Translate the canonical diagonal fibre by an arbitrary starting label.
theorem rotation_perm : ∀ a : Fin 6,
    (residues.map (fun t => plus a t)).Perm residues := by decide

theorem plus_minus_common : ∀ a b t : Fin 6,
    plus (minus b a) (plus a t) = plus b t := by decide

theorem perm_sum_map {α : Type} {xs ys : List α} (h : xs.Perm ys) (f : α → Int) :
    (xs.map f).sum = (ys.map f).sum := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y l => simp [Int.add_assoc,Int.add_comm,Int.add_left_comm]
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem surface_diagonal_norm (a b c : Fin 6) :
    (residues.map (fun t => surfaceValue (plus a t) (plus b t) (plus c t))).sum = 0 := by
  let k := keyPair (minus b a) (minus c a)
  have hzero : (residues.map (fun t => signedSurfaceAt (fiberIndex .diagonal k t))).sum = 0 := by
    have h := fiber_norm .diagonal k
    unfold fiber at h
    rw [List.map_map] at h
    change (residues.map (fun t => signedSurfaceAt (fiberIndex .diagonal k t))).sum = 0 at h
    exact h
  have hp := perm_sum_map (rotation_perm a) (fun t => signedSurfaceAt (fiberIndex .diagonal k t))
  rw [hzero,List.map_map] at hp
  have he : ((fun t => signedSurfaceAt (fiberIndex .diagonal k t)) ∘ fun t => plus a t) =
      (fun t => surfaceValue (plus a t) (plus b t) (plus c t)) := by
    funext t
    change signedSurfaceAt (encode (plus a t,plus (key0 k) (plus a t),plus (key1 k) (plus a t))) =
      signedSurfaceAt (encode (plus a t,plus b t,plus c t))
    have h0 : key0 k = minus b a := key0_pair _ _
    have h1 : key1 k = minus c a := key1_pair _ _
    rw [h0,h1,plus_minus_common a b t,plus_minus_common a c t]
  rw [he] at hp
  exact hp

#print axioms surface_norm0
#print axioms surface_norm1
#print axioms surface_norm2
#print axioms rotation_perm
#print axioms plus_minus_common
#print axioms perm_sum_map
#print axioms surface_diagonal_norm
end WST.Hodge.SignedConeSurfaceNorms
