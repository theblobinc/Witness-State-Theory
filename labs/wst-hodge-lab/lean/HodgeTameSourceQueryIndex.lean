import HodgeTameSourceDescriptorRegistry
import HodgeTameCanonicalCRT
import Mathlib.Data.List.OfFn

/-! Concrete source-query addressing, not a field action or a DFT proof.
The five-digit lexicographic layout is the one in
src/bind_signed_profiles.py (blob b1c591a6bd0e810fdc8ca727d96906cfe253a0da)
and src/export_tame_projection_shards.py (blob b78ef07bea7c566e9ca901a659cf056d1337fd73):
P6 = [1296,216,36,6,1], g = (q*w+p*t) mod 6.
The source matrix is still supplied; no geometric evaluation asserted. -/
namespace WST.Hodge.TameSourceQueryIndex
open WST.Hodge.TameManifestSelectors WST.Hodge.TameSourceDescriptorRegistry
open HodgeTameCanonicalCRT
set_option maxRecDepth 20000
set_option maxHeartbeats 15000000

structure Digits (b : Nat) where
  d0 : Fin b
  d1 : Fin b
  d2 : Fin b
  d3 : Fin b
  d4 : Fin b
  deriving DecidableEq

def mapDigits {a b : Nat} (f : Fin a → Fin b) (x : Digits a) : Digits b :=
  ⟨f x.d0,f x.d1,f x.d2,f x.d3,f x.d4⟩
def zipDigits {a b c : Nat} (f : Fin a → Fin b → Fin c)
    (x : Digits a) (y : Digits b) : Digits c :=
  ⟨f x.d0 y.d0,f x.d1 y.d1,f x.d2 y.d2,f x.d3 y.d3,f x.d4 y.d4⟩

def encode2 (x : Digits 2) : Fin 32 :=
  ⟨16*x.d0.val+8*x.d1.val+4*x.d2.val+2*x.d3.val+1*x.d4.val, by
    have h0 := x.d0.isLt; have h1 := x.d1.isLt; have h2 := x.d2.isLt
    have h3 := x.d3.isLt; have h4 := x.d4.isLt
    omega⟩

def decode2 (i : Fin 32) : Digits 2 :=
  ⟨⟨(i.val/16)%2, by omega⟩,
   ⟨(i.val/8)%2, by omega⟩,
   ⟨(i.val/4)%2, by omega⟩,
   ⟨(i.val/2)%2, by omega⟩,
   ⟨(i.val/1)%2, by omega⟩⟩

theorem encode_decode2 : ∀ i : Fin 32, encode2 (decode2 i) = i := by decide

theorem decode_encode2_table : ∀ a b c d e : Fin 2,
    decode2 (encode2 ⟨a,b,c,d,e⟩) = ⟨a,b,c,d,e⟩ := by decide

theorem decode_encode2 (x : Digits 2) : decode2 (encode2 x) = x := by
  cases x with
  | mk a b c d e => exact decode_encode2_table a b c d e

theorem encode2_horner (x : Digits 2) :
    (encode2 x).val =
      (((x.d0.val*2+x.d1.val)*2+x.d2.val)*2+x.d3.val)*2+x.d4.val := by
  simp [encode2] <;> omega

def encode3 (x : Digits 3) : Fin 243 :=
  ⟨81*x.d0.val+27*x.d1.val+9*x.d2.val+3*x.d3.val+1*x.d4.val, by
    have h0 := x.d0.isLt; have h1 := x.d1.isLt; have h2 := x.d2.isLt
    have h3 := x.d3.isLt; have h4 := x.d4.isLt
    omega⟩

def decode3 (i : Fin 243) : Digits 3 :=
  ⟨⟨(i.val/81)%3, by omega⟩,
   ⟨(i.val/27)%3, by omega⟩,
   ⟨(i.val/9)%3, by omega⟩,
   ⟨(i.val/3)%3, by omega⟩,
   ⟨(i.val/1)%3, by omega⟩⟩

theorem encode_decode3 : ∀ i : Fin 243, encode3 (decode3 i) = i := by decide

theorem decode_encode3_table : ∀ a b c d e : Fin 3,
    decode3 (encode3 ⟨a,b,c,d,e⟩) = ⟨a,b,c,d,e⟩ := by decide

theorem decode_encode3 (x : Digits 3) : decode3 (encode3 x) = x := by
  cases x with
  | mk a b c d e => exact decode_encode3_table a b c d e

theorem encode3_horner (x : Digits 3) :
    (encode3 x).val =
      (((x.d0.val*3+x.d1.val)*3+x.d2.val)*3+x.d3.val)*3+x.d4.val := by
  simp [encode3] <;> omega

def encode6 (x : Digits 6) : Fin 7776 :=
  ⟨1296*x.d0.val+216*x.d1.val+36*x.d2.val+6*x.d3.val+1*x.d4.val, by
    have h0 := x.d0.isLt; have h1 := x.d1.isLt; have h2 := x.d2.isLt
    have h3 := x.d3.isLt; have h4 := x.d4.isLt
    omega⟩

def decode6 (i : Fin 7776) : Digits 6 :=
  ⟨⟨(i.val/1296)%6, by omega⟩,
   ⟨(i.val/216)%6, by omega⟩,
   ⟨(i.val/36)%6, by omega⟩,
   ⟨(i.val/6)%6, by omega⟩,
   ⟨(i.val/1)%6, by omega⟩⟩

theorem encode_decode6 : ∀ i : Fin 7776, encode6 (decode6 i) = i := by
  intro i
  apply Fin.ext
  have hi := i.isLt
  simp [encode6,decode6] <;> omega

theorem decode_encode6_table : ∀ a b c d e : Fin 6,
    decode6 (encode6 ⟨a,b,c,d,e⟩) = ⟨a,b,c,d,e⟩ := by decide

theorem decode_encode6 (x : Digits 6) : decode6 (encode6 x) = x := by
  cases x with
  | mk a b c d e => exact decode_encode6_table a b c d e

theorem encode6_horner (x : Digits 6) :
    (encode6 x).val =
      (((x.d0.val*6+x.d1.val)*6+x.d2.val)*6+x.d3.val)*6+x.d4.val := by
  simp [encode6] <;> omega
-- The previously qualified one-coordinate CRT is used five times;
-- the new proofs concern the concrete radix layout and full grid address.
theorem unzip4 (w : Digits 2) (t : Digits 3) :
    (mapDigits (fun g => (decode4 g).1) (zipDigits crt4 w t),
     mapDigits (fun g => (decode4 g).2) (zipDigits crt4 w t)) = (w,t) := by
  cases w; cases t
  simp [mapDigits,zipDigits,decode_crt4]

theorem unzip3 (w : Digits 3) (t : Digits 2) :
    (mapDigits (fun g => (HodgeTameCanonicalCRT.decode3 g).1) (zipDigits crt3 w t),
     mapDigits (fun g => (HodgeTameCanonicalCRT.decode3 g).2) (zipDigits crt3 w t)) = (w,t) := by
  cases w; cases t
  simp [mapDigits,zipDigits,decode_crt3]

theorem zip_decode4 (g : Digits 6) :
    zipDigits crt4 (mapDigits (fun x => (decode4 x).1) g)
      (mapDigits (fun x => (decode4 x).2) g) = g := by
  cases g
  simp [mapDigits,zipDigits,crt_decode4]

theorem zip_decode3 (g : Digits 6) :
    zipDigits crt3 (mapDigits (fun x => (HodgeTameCanonicalCRT.decode3 x).1) g)
      (mapDigits (fun x => (HodgeTameCanonicalCRT.decode3 x).2) g) = g := by
  cases g
  simp [mapDigits,zipDigits,crt_decode3]

def queryIndex2 (w : Fin 32) (t : Fin 243) : Fin 7776 :=
  encode6 (zipDigits crt4 (decode2 w) (decode3 t))
def queryIndex3 (w : Fin 243) (t : Fin 32) : Fin 7776 :=
  encode6 (zipDigits crt3 (decode3 w) (decode2 t))

def queryDecode2 (g : Fin 7776) : Fin 32 × Fin 243 :=
  (encode2 (mapDigits (fun x => (decode4 x).1) (decode6 g)),
   encode3 (mapDigits (fun x => (decode4 x).2) (decode6 g)))
def queryDecode3 (g : Fin 7776) : Fin 243 × Fin 32 :=
  (encode3 (mapDigits (fun x => (HodgeTameCanonicalCRT.decode3 x).1) (decode6 g)),
   encode2 (mapDigits (fun x => (HodgeTameCanonicalCRT.decode3 x).2) (decode6 g)))

theorem queryDecode2_queryIndex2 (w : Fin 32) (t : Fin 243) :
    queryDecode2 (queryIndex2 w t) = (w,t) := by
  unfold queryDecode2 queryIndex2
  rw [decode_encode6]
  have hh := unzip4 (decode2 w) (decode3 t)
  have hw := congrArg (fun x : Digits 2 × Digits 3 => x.1) hh
  have ht := congrArg (fun x : Digits 2 × Digits 3 => x.2) hh
  simp only [Prod.fst,Prod.snd] at hw ht
  rw [hw,ht,encode_decode2,encode_decode3]

theorem queryDecode3_queryIndex3 (w : Fin 243) (t : Fin 32) :
    queryDecode3 (queryIndex3 w t) = (w,t) := by
  unfold queryDecode3 queryIndex3
  rw [decode_encode6]
  have hh := unzip3 (decode3 w) (decode2 t)
  have hw := congrArg (fun x : Digits 3 × Digits 2 => x.1) hh
  have ht := congrArg (fun x : Digits 3 × Digits 2 => x.2) hh
  simp only [Prod.fst,Prod.snd] at hw ht
  rw [hw,ht,encode_decode3,encode_decode2]

theorem queryIndex2_queryDecode2 (g : Fin 7776) :
    queryIndex2 (queryDecode2 g).1 (queryDecode2 g).2 = g := by
  unfold queryIndex2 queryDecode2
  simp only [decode_encode2,decode_encode3]
  rw [zip_decode4,encode_decode6]

theorem queryIndex3_queryDecode3 (g : Fin 7776) :
    queryIndex3 (queryDecode3 g).1 (queryDecode3 g).2 = g := by
  unfold queryIndex3 queryDecode3
  simp only [decode_encode3,decode_encode2]
  rw [zip_decode3,encode_decode6]

def queryGrid2 : (Fin 32 × Fin 243) ≃ Fin 7776 where
  toFun x := queryIndex2 x.1 x.2
  invFun := queryDecode2
  left_inv x := by cases x with | mk w t => exact queryDecode2_queryIndex2 w t
  right_inv := queryIndex2_queryDecode2

def queryGrid3 : (Fin 243 × Fin 32) ≃ Fin 7776 where
  toFun x := queryIndex3 x.1 x.2
  invFun := queryDecode3
  left_inv x := by cases x with | mk w t => exact queryDecode3_queryIndex3 w t
  right_inv := queryIndex3_queryDecode3

-- Actual source address and typed descriptor used by the shard exporter.
def sourceAddress2 (b : Fin 122) (i j : Fin (block2 b).rank)
    (t : Fin 243) : Fin 2293 × Fin 7776 :=
  (row2 b i,queryIndex2 (wild2 b j) t)
def sourceAddress3 (b : Fin 32) (i j : Fin (block3 b).rank)
    (t : Fin 32) : Fin 2293 × Fin 7776 :=
  (row3 b i,queryIndex3 (wild3 b j) t)

noncomputable def descriptorQuery2 (b : Fin 122) (i j : Fin (block2 b).rank)
    (t : Fin 243) : Descriptor × Fin 7776 :=
  (selectedDescriptor2 b i,(sourceAddress2 b i j t).2)
noncomputable def descriptorQuery3 (b : Fin 32) (i j : Fin (block3 b).rank)
    (t : Fin 32) : Descriptor × Fin 7776 :=
  (selectedDescriptor3 b i,(sourceAddress3 b i j t).2)

def signedInput2 (src : Fin 2293 → Fin 7776 → Int)
    (b : Fin 122) (i j : Fin (block2 b).rank) : List Int :=
  List.ofFn (fun t : Fin 243 => src (sourceAddress2 b i j t).1 (sourceAddress2 b i j t).2)
def signedInput3 (src : Fin 2293 → Fin 7776 → Int)
    (b : Fin 32) (i j : Fin (block3 b).rank) : List Int :=
  List.ofFn (fun t : Fin 32 => src (sourceAddress3 b i j t).1 (sourceAddress3 b i j t).2)

theorem signedInput2_length (src : Fin 2293 → Fin 7776 → Int)
    (b : Fin 122) (i j : Fin (block2 b).rank) : (signedInput2 src b i j).length = 243 := by
  simp [signedInput2]
theorem signedInput3_length (src : Fin 2293 → Fin 7776 → Int)
    (b : Fin 32) (i j : Fin (block3 b).rank) : (signedInput3 src b i j).length = 32 := by
  simp [signedInput3]

-- The source-list index for five tame digits is exactly the Horner index
-- of the pilot (encode3_horner / encode2_horner); no out-of-range default.
theorem signedInput2_get (src : Fin 2293 → Fin 7776 → Int)
    (b : Fin 122) (i j : Fin (block2 b).rank) (t : Digits 3) :
    (signedInput2 src b i j).get
      (Fin.cast (signedInput2_length src b i j).symm (encode3 t)) =
      src (row2 b i) (encode6 (zipDigits crt4 (decode2 (wild2 b j)) t)) := by
  unfold signedInput2
  rw [List.get_ofFn]
  change src (row2 b i) (queryIndex2 (wild2 b j) (encode3 t)) =
    src (row2 b i) (encode6 (zipDigits crt4 (decode2 (wild2 b j)) t))
  rw [queryIndex2,decode_encode3]
theorem signedInput3_get (src : Fin 2293 → Fin 7776 → Int)
    (b : Fin 32) (i j : Fin (block3 b).rank) (t : Digits 2) :
    (signedInput3 src b i j).get
      (Fin.cast (signedInput3_length src b i j).symm (encode2 t)) =
      src (row3 b i) (encode6 (zipDigits crt3 (decode3 (wild3 b j)) t)) := by
  unfold signedInput3
  rw [List.get_ofFn]
  change src (row3 b i) (queryIndex3 (wild3 b j) (encode2 t)) =
    src (row3 b i) (encode6 (zipDigits crt3 (decode3 (wild3 b j)) t))
  rw [queryIndex3,decode_encode2]

#print axioms encode_decode2
#print axioms decode_encode2_table
#print axioms decode_encode2
#print axioms encode2_horner
#print axioms encode_decode3
#print axioms decode_encode3_table
#print axioms decode_encode3
#print axioms encode3_horner
#print axioms encode_decode6
#print axioms decode_encode6_table
#print axioms decode_encode6
#print axioms encode6_horner
#print axioms unzip4
#print axioms unzip3
#print axioms zip_decode4
#print axioms zip_decode3
#print axioms queryDecode2_queryIndex2
#print axioms queryDecode3_queryIndex3
#print axioms queryIndex2_queryDecode2
#print axioms queryIndex3_queryDecode3
#print axioms queryGrid2
#print axioms queryGrid3
#print axioms signedInput2_length
#print axioms signedInput3_length
#print axioms signedInput2_get
#print axioms signedInput3_get
end WST.Hodge.TameSourceQueryIndex
