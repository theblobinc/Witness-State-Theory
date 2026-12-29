import Init
/-! Standalone six-coordinate signed affine word normalization (finite
arithmetic only). The recorded 45 words are exact literals from the
published cone-completion.json (Git blob
8188801a8db40171eb8c1aa766a6cf58730f22c8). Reverse operation order,
affine permutation/phase update, and sign convention follow
tame_selected_source_binding.mjs (blob
ec1548c5f56e52f88d928e9037a6da462018182b). No source geometry,
cohomology, field-character action, DFT, or projected rank claimed.
This standalone module deliberately imports only Lean Init. -/
namespace WST.Hodge.SignedConeWordNormalization
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000

abbrev Label6 := Fin 6 → Fin 6

def plus (a b : Fin 6) : Fin 6 :=
  ⟨(a.val+b.val)%6,Nat.mod_lt _ (by decide)⟩

theorem plus_assoc6 : ∀ a b c : Fin 6,
    plus (plus a b) c = plus a (plus b c) := by decide
theorem plus_zero6 : ∀ a : Fin 6, plus a 0 = a := by decide

structure Normal where
  order : Fin 6 → Fin 6
  phase : Label6
  negative : Bool

def initial : Normal := ⟨id,fun _ => 0,false⟩

def swapIndex (j : Fin 10) (i : Fin 6) : Fin 6 :=
  let a : Fin 6 := ⟨(j.val-5)%6,Nat.mod_lt _ (by decide)⟩
  let b : Fin 6 := ⟨(j.val-4)%6,Nat.mod_lt _ (by decide)⟩
  if i = a then b else if i = b then a else i

def normStep (n : Normal) (j : Fin 10) : Normal :=
  if j.val < 5 then
    ⟨n.order,fun i => if i.val = j.val then plus (n.phase i) 1 else n.phase i,n.negative⟩
  else ⟨fun i => n.order (swapIndex j i),fun i => n.phase (swapIndex j i),!n.negative⟩

def labelStep (s : Label6 × Bool) (j : Fin 10) : Label6 × Bool :=
  if j.val < 5 then
    (fun i => if i.val = j.val then plus (s.1 i) 1 else s.1 i,s.2)
  else (fun i => s.1 (swapIndex j i),!s.2)

def materialize (n : Normal) (g : Label6) : Label6 × Bool :=
  (fun i => plus (g (n.order i)) (n.phase i),n.negative)

theorem initial_materialize (g : Label6) :
    materialize initial g = (g,false) := by
  apply Prod.ext
  · funext i
    exact plus_zero6 _
  · rfl

theorem normalize_step (n : Normal) (g : Label6) (j : Fin 10) :
    materialize (normStep n j) g = labelStep (materialize n g) j := by
  by_cases hj : j.val < 5
  · apply Prod.ext
    · funext i
      by_cases hi : i.val = j.val
      · simp [normStep,labelStep,materialize,hj,hi,plus_assoc6]
      · simp [normStep,labelStep,materialize,hj,hi]
    · simp [normStep,labelStep,materialize,hj]
  · simp [normStep,labelStep,materialize,hj]

theorem normalize_fold (w : List (Fin 10)) (n : Normal) (g : Label6) :
    materialize (w.foldl normStep n) g =
      w.foldl labelStep (materialize n g) := by
  induction w generalizing n with
  | nil => rfl
  | cons j w ih =>
    simp only [List.foldl_cons]
    rw [ih,normalize_step]

-- Recorded determinant words act from right to left on labels.
def normalized (w : List (Fin 10)) : Normal := w.reverse.foldl normStep initial
def runWord (w : List (Fin 10)) (g : Label6) : Label6 × Bool :=
  w.reverse.foldl labelStep (g,false)

theorem normalized_eq_word (w : List (Fin 10)) (g : Label6) :
    materialize (normalized w) g = runWord w g := by
  unfold normalized runWord
  rw [normalize_fold,initial_materialize]


-- The pointwise identity descends to any supplied signed profile,
-- without inspecting its values or assuming a geometric comparison.
def evalSigned (f : Label6 → Int) (s : Label6 × Bool) : Int :=
  if s.2 then -f s.1 else f s.1

theorem evaluate_normalized (f : Label6 → Int) (w : List (Fin 10)) (g : Label6) :
    evalSigned f (materialize (normalized w) g) =
      evalSigned f (runWord w g) := by
  rw [normalized_eq_word]

#print axioms plus_assoc6
#print axioms plus_zero6
#print axioms initial_materialize
#print axioms normalize_step
#print axioms normalize_fold
#print axioms normalized_eq_word
#print axioms evaluate_normalized

abbrev Summary := List Nat × List Nat × Bool

def summarize (n : Normal) : Summary :=
  (List.ofFn (fun i : Fin 6 => (n.order i).val),
   List.ofFn (fun i : Fin 6 => (n.phase i).val),n.negative)

def literalWords : List (List (Fin 10)) := [
  [],
  [6],
  [7],
  [9],
  [6,5],
  [6,7],
  [6,9],
  [7,6],
  [6,5,7],
  [6,5,9],
  [6,7,6],
  [6,7,8],
  [6,7,9],
  [7,6,5],
  [6,5,7,6],
  [6,5,7,8],
  [6,5,7,9],
  [6,7,6,5],
  [6,7,6,8],
  [6,7,8,9],
  [6,7,9,8],
  [6,5,7,6,5],
  [6,5,7,6,8],
  [6,5,7,6,9],
  [6,5,7,8,9],
  [6,5,7,9,8],
  [6,7,6,5,8],
  [6,7,6,8,9],
  [6,7,8,9,8],
  [6,5,7,6,5,8],
  [6,5,7,6,8,7],
  [6,5,7,6,8,9],
  [6,5,7,6,9,8],
  [6,5,7,8,9,8],
  [6,7,6,5,8,9],
  [6,5,7,6,5,8,7],
  [6,5,7,6,5,8,9],
  [6,5,7,6,8,7,9],
  [6,5,7,6,8,9,8],
  [6,5,7,6,9,8,7],
  [6,5,7,6,5,8,7,9],
  [6,5,7,6,8,7,9,8],
  [6,5,7,6,8,9,8,7],
  [6,5,7,6,5,8,7,9,8],
  [6,5,7,6,8,7,9,8,7]
]

def expectedForms : List Summary := [
  ([0,1,2,3,4,5],[0,0,0,0,0,0],false),
  ([0,2,1,3,4,5],[0,0,0,0,0,0],true),
  ([0,1,3,2,4,5],[0,0,0,0,0,0],true),
  ([0,1,2,3,5,4],[0,0,0,0,0,0],true),
  ([1,2,0,3,4,5],[0,0,0,0,0,0],false),
  ([0,3,1,2,4,5],[0,0,0,0,0,0],false),
  ([0,2,1,3,5,4],[0,0,0,0,0,0],false),
  ([0,2,3,1,4,5],[0,0,0,0,0,0],false),
  ([1,3,0,2,4,5],[0,0,0,0,0,0],true),
  ([1,2,0,3,5,4],[0,0,0,0,0,0],true),
  ([0,3,2,1,4,5],[0,0,0,0,0,0],true),
  ([0,4,1,2,3,5],[0,0,0,0,0,0],true),
  ([0,3,1,2,5,4],[0,0,0,0,0,0],true),
  ([1,2,3,0,4,5],[0,0,0,0,0,0],true),
  ([2,3,0,1,4,5],[0,0,0,0,0,0],false),
  ([1,4,0,2,3,5],[0,0,0,0,0,0],false),
  ([1,3,0,2,5,4],[0,0,0,0,0,0],false),
  ([1,3,2,0,4,5],[0,0,0,0,0,0],false),
  ([0,4,2,1,3,5],[0,0,0,0,0,0],false),
  ([0,5,1,2,3,4],[0,0,0,0,0,0],false),
  ([0,4,1,2,5,3],[0,0,0,0,0,0],false),
  ([2,3,1,0,4,5],[0,0,0,0,0,0],true),
  ([2,4,0,1,3,5],[0,0,0,0,0,0],true),
  ([2,3,0,1,5,4],[0,0,0,0,0,0],true),
  ([1,5,0,2,3,4],[0,0,0,0,0,0],true),
  ([1,4,0,2,5,3],[0,0,0,0,0,0],true),
  ([1,4,2,0,3,5],[0,0,0,0,0,0],true),
  ([0,5,2,1,3,4],[0,0,0,0,0,0],true),
  ([0,5,1,2,4,3],[0,0,0,0,0,0],true),
  ([2,4,1,0,3,5],[0,0,0,0,0,0],false),
  ([3,4,0,1,2,5],[0,0,0,0,0,0],false),
  ([2,5,0,1,3,4],[0,0,0,0,0,0],false),
  ([2,4,0,1,5,3],[0,0,0,0,0,0],false),
  ([1,5,0,2,4,3],[0,0,0,0,0,0],false),
  ([1,5,2,0,3,4],[0,0,0,0,0,0],false),
  ([3,4,1,0,2,5],[0,0,0,0,0,0],true),
  ([2,5,1,0,3,4],[0,0,0,0,0,0],true),
  ([3,5,0,1,2,4],[0,0,0,0,0,0],true),
  ([2,5,0,1,4,3],[0,0,0,0,0,0],true),
  ([3,4,0,1,5,2],[0,0,0,0,0,0],true),
  ([3,5,1,0,2,4],[0,0,0,0,0,0],false),
  ([4,5,0,1,2,3],[0,0,0,0,0,0],false),
  ([3,5,0,1,4,2],[0,0,0,0,0,0],false),
  ([4,5,1,0,2,3],[0,0,0,0,0,0],true),
  ([4,5,0,1,3,2],[0,0,0,0,0,0],true)
]

theorem literal_count : literalWords.length = 45 := by decide
theorem exact_forms : literalWords.map (fun w => summarize (normalized w)) = expectedForms := by decide

def inversionCount : List Nat → Nat
  | [] => 0
  | a::as => (as.filter (fun b => b < a)).length + inversionCount as

def validForm (s : Summary) : Bool :=
  decide (s.1.length = 6 ∧ s.2.1.length = 6) &&
  (List.range 6).all (fun i => s.1.contains i) &&
  s.2.1.all (fun i => i < 6) &&
  decide (s.2.2 = decide (inversionCount s.1 % 2 = 1))

theorem exact_forms_valid : expectedForms.all validForm = true := by decide
theorem negative_forms_count : (expectedForms.filter (fun s => s.2.2)).length = 24 := by decide

#print axioms literal_count
#print axioms exact_forms
#print axioms exact_forms_valid
#print axioms negative_forms_count
end WST.Hodge.SignedConeWordNormalization
