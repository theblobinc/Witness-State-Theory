import HodgeTameManifestSelectors

/-! Finite row-source descriptor binding. Exact literal group runs and
orbit words are extracted from the published row-order witnesses:
src/explicit_spanning_replay.py blob 98a03cdea9d7be7e86908de516e43398b2c623bb
src/tame_selected_source_binding.mjs blob ec1548c5f56e52f88d928e9037a6da462018182b
witnesses/translate-basis-certificate.json blob 5813d4b9e4a8c83b03a2bc29e2ffb8342f913638
witnesses/orbit-enlargement.json blob 98c527a491789bc85e707e047b0d760e607cb4e1
witnesses/orbit-closure-3.json blob 3bb631c3f683388be2863e05bf996f95452dd48e
witnesses/new-family-search.json blob b5d38861ad6ed4b3f5564deb6a26e8ab7bdcac77
witnesses/contact-conic-search.json blob 8b5b4492fe4e02947073e63e1c1ae7f6709d26b6
witnesses/cone-completion.json blob 8188801a8db40171eb8c1aa766a6cf58730f22c8
witnesses/explicit-spanning-replay.json blob d147c5b06d963c24e43d1b93c1db91c462b31600.
Adjacent identical family/permutation entries in enlargement lists are
compressed without reordering. No evaluation, action or geometry is
asserted by these typed metadata selectors. -/
namespace WST.Hodge.TameSourceDescriptorRegistry
open WST.Hodge.TameManifestSelectors
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000

inductive SeedFamily where
  | linear | aokiShioda | type3 | aokiDiagonal | weightedLinear
  | aokiWeighted | diagonalWeighted | weightedWeighted
  deriving DecidableEq

structure SeedRaw where
  family : SeedFamily
  permutation : List Nat
  translateIndex : Nat

structure SeedGroup where
  family : SeedFamily
  permutation : List Nat
  translateIndices : List Nat

def expandGroups (groups : List SeedGroup) : List SeedRaw :=
  groups.flatMap (fun g => g.translateIndices.map
    (fun t => ⟨g.family,g.permutation,t⟩))

def ValidSeed (s : SeedRaw) : Prop :=
  s.permutation.length = 6 ∧ s.permutation.Nodup ∧
  (∀ i : Fin s.permutation.length, s.permutation.get i < 6) ∧
  s.translateIndex < 7776

instance (s : SeedRaw) : Decidable (ValidSeed s) := by
  unfold ValidSeed
  infer_instance

def ValidWord (w : List Nat) : Prop :=
  ∀ i : Fin w.length, w.get i < 10

instance (w : List Nat) : Decidable (ValidWord w) := by
  unfold ValidWord
  infer_instance

def allValidSeeds (xs : List SeedRaw) : Bool := xs.all (fun s => decide (ValidSeed s))
def allValidWords (xs : List (List Nat)) : Bool := xs.all (fun w => decide (ValidWord w))

theorem validSeedAt (xs : List SeedRaw) (h : allValidSeeds xs = true)
    (i : Fin xs.length) : ValidSeed (xs.get i) := by
  have hh := (List.all_eq_true.mp h) (xs.get i) (List.get_mem _ i)
  exact of_decide_eq_true hh

theorem validWordAt (xs : List (List Nat)) (h : allValidWords xs = true)
    (i : Fin xs.length) : ValidWord (xs.get i) := by
  have hh := (List.all_eq_true.mp h) (xs.get i) (List.get_mem _ i)
  exact of_decide_eq_true hh

def basisGroups : List SeedGroup := [
  ⟨.linear,[0,1,2,3,4,5],[0,1,2,3,6,7,8,9,10,11,12,13,14,15,17,18,19,20,21,23,26,27,28,29,30,31,32,33,36,37,38,39,42,43,44,45,47,48,49,50,51,53,54,56,57,58,59,60,62,63,64,67,68,69,71,72,74,75,76,77,78,80,81,83,84,85,86,87,88,89,92,93,94,95,96,98,99,100,101,104,105,108,110,111,112,113,116,118,122,128,129,130,135,140,141,146,147,149,151,154,157,158,159,160,162,165,166,170,171,181,187,192,195,198,217,222,224,233,234,244,263,274,293,321,326]⟩,
  ⟨.linear,[0,1,2,4,3,5],[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,56,57,58,59,60,62,63,64,65,67,68,69,70,71,73,74,75,76,78,79,80,81,82,83,85,86,87,88,90,92,93,94,95,97,98,99,100,101,103,104,105,106,108,109,118]⟩,
  ⟨.linear,[0,1,2,4,5,3],[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,53,54,55,56,57,58,59,60,61,65,66,67,68,69,70,71,72,73,77,78,79,82,83,84,86,87,88,90,95]⟩,
  ⟨.linear,[0,2,1,3,4,5],[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,51,52,53,54,55,56,57,58,59,63,64,68,69,74,77,79,84,85,86,87,88,89,90,94,95,96,100,104,105,110,115,120,121,123,124,125,126,130,143,151,157,162,181,187,192,193,198,211,223,275]⟩,
  ⟨.linear,[0,2,1,4,3,5],[0,1,2,3,4,5,6,7,8,9,10,11,13,14,15,16,17,18,19,20,21,22,23,24,26,27,28,29,30,32,33,34,35,38,39,40,41,44,45,46,47,49,50,51,52,53,54,56,57,58,59,60,62,63,64,65,68,70,71,75,77,79,80,83,86,88,99,107,116,118,200,219,230,266,296,304,315,323,334,353]⟩,
  ⟨.linear,[0,2,1,4,5,3],[0,1,2,3,4,5,6,7,8,9,10,12,13,14,15,17,18,19,20,21,23,24,25,26,28,29,30,31,32,34,36,37,38,39,40,42,43,45,47,48,49,50,51,53,54,55,56,57,58,59,60,61,62,64,66,67,70,73,75,76,77,78,79,91]⟩,
  ⟨.linear,[0,2,3,1,4,5],[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,60,61,62,63,67,68,70,71,72,76,77,79,80,81,85,86,87,90,95,96,98]⟩,
  ⟨.linear,[0,2,3,4,1,5],[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,64,65,66]⟩,
  ⟨.linear,[0,2,3,4,5,1],[0,1,2,3,4,5,6,7,8,9,10,11,13,14,15,16,18,19,20,22,24,25,26,27,29,30,33,34,35,37,39,40,41,43,44,45,46,50,51,52,54,55,56,60,61,63,65,70,73,75,80,91]⟩,
  ⟨.linear,[0,2,4,1,3,5],[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,34,35,36,37,38,39,40,43,44,45,46,47,50,51,53,54,55,56,57,60,61,65,66,68,70,71,72,73,75,76,81]⟩,
  ⟨.linear,[0,2,4,1,5,3],[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,32,33,35,36,37,38,39,40,41,43,44,45,46,47,49,50,51]⟩,
  ⟨.linear,[0,2,4,3,1,5],[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,30,31,34,35,36,37,38,39,40,43,48,49,57,58,59,67,68,69,76]⟩,
  ⟨.linear,[0,2,4,3,5,1],[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,34,35,36]⟩,
  ⟨.linear,[0,2,4,5,1,3],[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,31,32,33,34,35,36]⟩,
  ⟨.linear,[0,2,4,5,3,1],[0,1,2,3,4,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,25,26]⟩,
  ⟨.aokiShioda,[0,1,2,3,4,5],[0,1,2,6,10,11,12,13,19,20,21,23,29,30,31,33,38,39,40,42]⟩,
  ⟨.aokiShioda,[0,1,2,4,3,5],[0,1,2,3,4,5,6,7,8,10,12,13,14,15,17,25]⟩,
  ⟨.aokiShioda,[0,1,2,4,5,3],[0,1,2,3,4,5,6,7,8,10,11,12,16,17,19,30]⟩,
  ⟨.aokiShioda,[0,1,3,2,4,5],[0,1,2,3,10,11,12,13,19,21,23,24,29,30,31,34,38,39,40,43]⟩,
  ⟨.aokiShioda,[0,1,3,4,2,5],[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,17]⟩,
  ⟨.aokiShioda,[0,1,3,4,5,2],[0,1,2,3,4,5,6,7,8,9,10,11]⟩,
  ⟨.aokiShioda,[0,1,4,2,3,5],[0,1,2,3,4,5,6,7,8,9,12,13]⟩,
  ⟨.aokiShioda,[0,1,4,2,5,3],[0,1,2,3,4,5,6,7,8,9,10,11]⟩,
  ⟨.aokiShioda,[0,1,4,3,2,5],[0,1,2,3,4,5,6,7,11,13,14,15]⟩,
  ⟨.aokiShioda,[0,1,4,3,5,2],[0,1,2,3,6,7,11,13]⟩,
  ⟨.aokiShioda,[0,1,4,5,2,3],[0,1,2,3,6,7,8,9]⟩,
  ⟨.aokiShioda,[0,1,4,5,3,2],[0,1,2,3,6,7,8,9]⟩,
  ⟨.aokiShioda,[0,3,1,2,4,5],[0,2,5,7,10,11,13,16,19,21,22,26,29,30,32,33,38,39,41,43]⟩,
  ⟨.aokiShioda,[0,3,1,4,2,5],[0,2,3,4,5,7,8,10,14,15,16,19,24,26,27,30]⟩,
  ⟨.aokiShioda,[0,3,1,4,5,2],[0,2,3,4,5,7,8,11,14,15,29,34]⟩,
  ⟨.aokiShioda,[0,3,4,1,2,5],[0,1,2,3,4,5,6,7,8,9,19,20]⟩,
  ⟨.aokiShioda,[0,3,4,1,5,2],[0,1,2,3,4,5,6,8]⟩,
  ⟨.aokiShioda,[0,3,4,5,1,2],[0,1,10,11]⟩,
  ⟨.aokiShioda,[0,4,1,2,3,5],[0,1,2,3,4,6,7,8]⟩,
  ⟨.aokiShioda,[0,4,1,2,5,3],[0,1,2,3,4,6,7,8]⟩,
  ⟨.aokiShioda,[0,4,1,3,2,5],[0,1,2,3,4,5,6,8]⟩,
  ⟨.aokiShioda,[0,4,1,3,5,2],[0,1,2,4]⟩,
  ⟨.aokiShioda,[0,4,1,5,2,3],[0,1,2,6]⟩,
  ⟨.aokiShioda,[0,4,1,5,3,2],[0,1,2,6]⟩,
  ⟨.aokiShioda,[0,4,3,1,2,5],[0,1,2,3,5,6,7,11]⟩,
  ⟨.aokiShioda,[0,4,3,1,5,2],[0,1,2,3]⟩,
  ⟨.aokiShioda,[1,0,2,3,4,5],[0,1,10,11,19,20,29,30,38,39]⟩,
  ⟨.aokiShioda,[1,0,2,4,3,5],[0,1,2,3,4,5,6,13]⟩,
  ⟨.aokiShioda,[1,0,2,4,5,3],[0,1,2,3,4,5,6,19]⟩,
  ⟨.aokiShioda,[1,0,3,2,4,5],[0,1,10,11,19,21,29,30,38,39]⟩,
  ⟨.aokiShioda,[1,0,3,4,2,5],[0,1,2,3,4,5,6,9]⟩,
  ⟨.aokiShioda,[1,0,3,4,5,2],[0,1,2,3,4,9]⟩,
  ⟨.aokiShioda,[1,0,4,2,3,5],[0,1,2,3,4,8]⟩,
  ⟨.aokiShioda,[1,0,4,2,5,3],[0,1,2,3,4,8]⟩,
  ⟨.aokiShioda,[1,0,4,3,2,5],[0,1,2,3,4,14]⟩,
  ⟨.aokiShioda,[1,0,4,3,5,2],[0,1,2,3]⟩,
  ⟨.aokiShioda,[1,0,4,5,2,3],[0,1,3,6]⟩,
  ⟨.aokiShioda,[1,0,4,5,3,2],[0,1,3,6]⟩,
  ⟨.aokiShioda,[1,3,0,2,4,5],[0,2,10,11,19,21,29,30,38,39]⟩,
  ⟨.aokiShioda,[1,3,0,4,2,5],[0,2,3,4,5,7,8,10]⟩,
  ⟨.aokiShioda,[1,3,0,4,5,2],[0,2,3,4,5,8]⟩,
  ⟨.aokiShioda,[1,3,4,0,2,5],[0,1,2,3,4,5,6,10]⟩,
  ⟨.aokiShioda,[1,3,4,0,5,2],[0,1,2,3,4,5]⟩,
  ⟨.aokiShioda,[1,3,4,5,0,2],[0,1,2,6,7,12]⟩,
  ⟨.aokiShioda,[1,4,0,2,3,5],[0,1,2,3,4,9]⟩,
  ⟨.aokiShioda,[1,4,0,2,5,3],[0,1,2,3,4,9]⟩,
  ⟨.aokiShioda,[1,4,0,3,2,5],[0,1,2,3,4,5]⟩,
  ⟨.aokiShioda,[1,4,0,3,5,2],[0,1,3,4]⟩,
  ⟨.aokiShioda,[1,4,0,5,2,3],[0,1,3,4]⟩,
  ⟨.aokiShioda,[1,4,0,5,3,2],[0,1,3,4]⟩,
  ⟨.aokiShioda,[1,4,3,0,2,5],[0,1,2,3,4,5]⟩,
  ⟨.aokiShioda,[1,4,3,0,5,2],[0,1,2,3]⟩,
  ⟨.aokiShioda,[1,4,3,5,0,2],[0,1,2,5]⟩,
  ⟨.aokiShioda,[1,4,5,0,2,3],[0,1,3,4]⟩,
  ⟨.aokiShioda,[1,4,5,0,3,2],[0,1,3,4]⟩,
  ⟨.aokiShioda,[1,4,5,3,0,2],[0,1,2,5]⟩,
  ⟨.aokiShioda,[3,0,1,2,4,5],[0,2,3,7,10,11,13,14,19,20,21,26,29,30,32,33,38,39,41,43]⟩,
  ⟨.aokiShioda,[3,0,1,4,2,5],[0,2,3,4,5,7,8,10,11,13,14,15,16,18,19,22]⟩,
  ⟨.aokiShioda,[3,0,1,4,5,2],[0,2,3,4,5,7,8,11,14,15,29,34]⟩,
  ⟨.aokiShioda,[3,0,4,1,2,5],[0,1,2,3,4,5,6,7,8,11,12,16]⟩,
  ⟨.aokiShioda,[3,0,4,1,5,2],[0,1,2,3,4,5,6,10]⟩,
  ⟨.aokiShioda,[3,0,4,5,1,2],[0,1,10,11]⟩,
  ⟨.aokiShioda,[3,1,0,2,4,5],[0,3,10,11,19,20,29,30,38,39]⟩,
  ⟨.aokiShioda,[3,1,0,4,2,5],[0,2,3,4,5,7,8,18]⟩,
  ⟨.aokiShioda,[3,1,0,4,5,2],[0,2,3,4,5,8]⟩,
  ⟨.aokiShioda,[3,1,4,0,2,5],[0,1,2,3,4,5,6,7]⟩,
  ⟨.aokiShioda,[3,1,4,0,5,2],[0,1,2,3,5,7]⟩,
  ⟨.aokiShioda,[3,1,4,5,0,2],[0,1,2,6,7,12]⟩,
  ⟨.aokiShioda,[3,4,0,1,2,5],[0,1,2,3,4,5,6,7,8,9,11,12]⟩,
  ⟨.aokiShioda,[3,4,0,1,5,2],[0,1,2,3,4,5,6,9]⟩,
  ⟨.aokiShioda,[3,4,0,5,1,2],[0,1,10,11]⟩,
  ⟨.aokiShioda,[3,4,1,0,2,5],[0,1,2,3,5,6]⟩,
  ⟨.aokiShioda,[3,4,1,0,5,2],[0,1,3,5]⟩,
  ⟨.aokiShioda,[3,4,1,5,0,2],[0,1,2,5]⟩,
  ⟨.aokiShioda,[3,4,5,0,1,2],[0,2,10,11]⟩,
  ⟨.aokiShioda,[3,4,5,1,0,2],[0,2]⟩,
  ⟨.aokiShioda,[4,0,1,2,3,5],[0,1,2,3,4,6,7,9]⟩,
  ⟨.aokiShioda,[4,0,1,2,5,3],[0,1,2,3,4,6,7,9]⟩,
  ⟨.aokiShioda,[4,0,1,3,2,5],[0,1,2,3,4,5,6,9]⟩,
  ⟨.aokiShioda,[4,0,1,3,5,2],[0,1,2,4]⟩,
  ⟨.aokiShioda,[4,0,1,5,2,3],[0,1,2,6]⟩,
  ⟨.aokiShioda,[4,0,1,5,3,2],[0,1,2,6]⟩,
  ⟨.aokiShioda,[4,0,3,1,2,5],[0,1,2,3,4,5,6,15]⟩,
  ⟨.aokiShioda,[4,0,3,1,5,2],[0,1,4,6]⟩,
  ⟨.aokiShioda,[4,1,0,2,3,5],[0,1,2,3]⟩,
  ⟨.aokiShioda,[4,1,0,2,5,3],[0,1,2,3]⟩,
  ⟨.aokiShioda,[4,1,0,3,2,5],[0,1,2,5]⟩,
  ⟨.aokiShioda,[4,1,0,3,5,2],[0,1]⟩,
  ⟨.aokiShioda,[4,1,0,5,2,3],[0,1]⟩,
  ⟨.aokiShioda,[4,1,0,5,3,2],[0,1]⟩,
  ⟨.aokiShioda,[4,1,3,0,2,5],[0,1,4,5]⟩,
  ⟨.aokiShioda,[4,1,3,0,5,2],[0,4]⟩,
  ⟨.aokiShioda,[4,1,3,5,0,2],[0,4]⟩,
  ⟨.aokiShioda,[4,1,5,0,2,3],[0,1]⟩,
  ⟨.aokiShioda,[4,1,5,0,3,2],[0,1]⟩,
  ⟨.aokiShioda,[4,1,5,3,0,2],[0,1]⟩,
  ⟨.aokiShioda,[4,3,0,1,2,5],[0,1,2,3,8,11,20,21]⟩,
  ⟨.aokiShioda,[4,3,0,1,5,2],[0,1,8,20]⟩,
  ⟨.aokiShioda,[4,3,1,0,2,5],[0,1,2,3]⟩,
  ⟨.aokiShioda,[4,3,1,0,5,2],[0,1]⟩,
  ⟨.aokiShioda,[4,3,1,5,0,2],[0,1]⟩,
  ⟨.type3,[0,1,2,3,4,5],[0,1,2,4,10,11,12,13]⟩,
  ⟨.type3,[0,1,2,4,3,5],[0,1,2,4]⟩,
  ⟨.type3,[0,1,3,2,4,5],[0,1,10,12]⟩,
  ⟨.type3,[0,1,3,4,2,5],[0,1]⟩,
  ⟨.type3,[0,1,4,2,3,5],[0,1]⟩,
  ⟨.type3,[1,0,2,3,4,5],[0,1,10,12]⟩,
  ⟨.type3,[1,0,2,4,3,5],[0,1]⟩,
  ⟨.type3,[1,0,4,2,3,5],[0,1]⟩,
  ⟨.type3,[1,4,0,2,3,5],[0,1]⟩
]

def orbitEnlargementGroups : List SeedGroup := [
  ⟨.linear,[0,2,4,5,3,1],[5]⟩,
  ⟨.aokiShioda,[0,1,4,2,3,5],[11]⟩,
  ⟨.aokiShioda,[0,1,4,5,2,3],[5]⟩,
  ⟨.type3,[0,1,2,3,4,5],[6]⟩,
  ⟨.type3,[0,1,2,4,3,5],[3]⟩,
  ⟨.type3,[1,0,2,3,4,5],[2,3]⟩,
  ⟨.linear,[0,2,4,5,3,1],[23]⟩
]

def orbitClosureGroups : List SeedGroup := [
  ⟨.aokiShioda,[0,4,5,1,3,2],[0]⟩,
  ⟨.aokiShioda,[4,0,5,1,3,2],[0]⟩,
  ⟨.aokiShioda,[4,5,1,0,2,3],[3690,2725]⟩,
  ⟨.aokiShioda,[4,5,1,0,3,2],[3690]⟩,
  ⟨.aokiShioda,[4,5,1,3,0,2],[3690,2725]⟩,
  ⟨.aokiShioda,[4,5,0,1,3,2],[3690]⟩
]

def newFamilyGroups : List SeedGroup := [

]

def contactConicGroups : List SeedGroup := [
  ⟨.aokiDiagonal,[0,1,2,3,4,5],[3973,6811]⟩,
  ⟨.aokiDiagonal,[1,0,2,3,4,5],[3973]⟩,
  ⟨.aokiDiagonal,[0,1,3,2,4,5],[3973,6811]⟩,
  ⟨.aokiDiagonal,[1,0,3,2,4,5],[3973]⟩,
  ⟨.aokiDiagonal,[0,3,1,2,4,5],[3973]⟩,
  ⟨.aokiDiagonal,[0,1,3,4,2,5],[3973]⟩,
  ⟨.aokiDiagonal,[0,3,1,2,4,5],[5449]⟩,
  ⟨.aokiDiagonal,[0,1,3,4,2,5],[6811]⟩,
  ⟨.aokiDiagonal,[1,3,0,2,4,5],[3973]⟩,
  ⟨.aokiDiagonal,[1,0,3,4,2,5],[3973]⟩,
  ⟨.aokiDiagonal,[3,0,1,2,4,5],[3973]⟩,
  ⟨.aokiDiagonal,[0,3,1,4,2,5],[3973]⟩,
  ⟨.aokiDiagonal,[0,1,3,4,5,2],[3973]⟩,
  ⟨.aokiDiagonal,[3,0,1,2,4,5],[5449]⟩,
  ⟨.aokiDiagonal,[0,3,1,4,2,5],[5449]⟩,
  ⟨.aokiDiagonal,[3,1,0,2,4,5],[3973]⟩,
  ⟨.aokiDiagonal,[1,3,0,4,2,5],[3973]⟩,
  ⟨.aokiDiagonal,[1,0,3,4,5,2],[3973]⟩,
  ⟨.aokiDiagonal,[3,0,1,4,2,5],[3973]⟩,
  ⟨.aokiDiagonal,[0,3,4,1,2,5],[3973]⟩,
  ⟨.aokiDiagonal,[0,3,1,4,5,2],[3973]⟩,
  ⟨.aokiDiagonal,[3,0,1,4,2,5],[5449]⟩,
  ⟨.aokiDiagonal,[0,3,4,1,2,5],[5053]⟩,
  ⟨.aokiDiagonal,[3,1,0,4,2,5],[3973]⟩,
  ⟨.aokiDiagonal,[1,3,4,0,2,5],[3973]⟩,
  ⟨.aokiDiagonal,[1,3,0,4,5,2],[3973]⟩,
  ⟨.aokiDiagonal,[3,0,4,1,2,5],[3973]⟩,
  ⟨.aokiDiagonal,[3,0,1,4,5,2],[3973]⟩,
  ⟨.aokiDiagonal,[0,3,4,1,5,2],[3973]⟩,
  ⟨.aokiDiagonal,[3,0,4,1,2,5],[5053]⟩,
  ⟨.aokiDiagonal,[3,1,4,0,2,5],[3973]⟩,
  ⟨.aokiDiagonal,[3,1,0,4,5,2],[3973]⟩,
  ⟨.aokiDiagonal,[1,3,4,0,5,2],[3973]⟩,
  ⟨.aokiDiagonal,[3,4,0,1,2,5],[3973]⟩,
  ⟨.aokiDiagonal,[3,0,4,1,5,2],[3973]⟩,
  ⟨.aokiDiagonal,[3,4,0,1,2,5],[5053]⟩,
  ⟨.aokiDiagonal,[3,4,1,0,2,5],[3973]⟩,
  ⟨.aokiDiagonal,[3,1,4,0,5,2],[3973]⟩,
  ⟨.aokiDiagonal,[1,3,4,5,0,2],[3973]⟩,
  ⟨.aokiDiagonal,[3,4,0,1,5,2],[3973]⟩,
  ⟨.aokiDiagonal,[3,4,1,0,5,2],[3973]⟩,
  ⟨.aokiDiagonal,[3,1,4,5,0,2],[3973]⟩,
  ⟨.aokiDiagonal,[3,4,1,5,0,2],[3973]⟩,
  ⟨.weightedLinear,[0,1,2,3,4,5],[3973,2677]⟩,
  ⟨.weightedLinear,[1,0,2,3,4,5],[3973]⟩,
  ⟨.weightedLinear,[0,2,1,3,4,5],[3973]⟩,
  ⟨.weightedLinear,[0,1,3,2,4,5],[3973]⟩,
  ⟨.weightedLinear,[0,1,2,4,3,5],[3973]⟩,
  ⟨.weightedLinear,[0,1,2,3,4,5],[1381]⟩,
  ⟨.weightedLinear,[1,0,2,3,4,5],[2677]⟩,
  ⟨.weightedLinear,[0,2,1,3,4,5],[2677]⟩,
  ⟨.weightedLinear,[0,1,3,2,4,5],[2677]⟩,
  ⟨.weightedLinear,[0,1,2,4,3,5],[5053]⟩,
  ⟨.weightedLinear,[1,0,3,2,4,5],[3973]⟩,
  ⟨.weightedLinear,[1,0,2,4,3,5],[3973]⟩,
  ⟨.weightedLinear,[0,2,3,1,4,5],[3973]⟩,
  ⟨.weightedLinear,[0,2,1,4,3,5],[3973]⟩,
  ⟨.weightedLinear,[0,3,1,2,4,5],[3973]⟩,
  ⟨.weightedLinear,[0,1,3,4,2,5],[3973]⟩,
  ⟨.weightedLinear,[0,1,4,2,3,5],[3973]⟩,
  ⟨.weightedLinear,[0,1,2,4,5,3],[3973]⟩,
  ⟨.weightedLinear,[0,1,2,3,4,5],[85]⟩,
  ⟨.weightedLinear,[1,0,2,3,4,5],[1381]⟩,
  ⟨.weightedLinear,[0,2,1,3,4,5],[1381]⟩,
  ⟨.weightedLinear,[0,1,3,2,4,5],[1381]⟩,
  ⟨.weightedLinear,[0,1,2,4,3,5],[6133]⟩,
  ⟨.weightedLinear,[0,1,2,3,5,4],[1521]⟩,
  ⟨.weightedLinear,[1,0,3,2,4,5],[2677]⟩,
  ⟨.weightedLinear,[1,0,2,4,3,5],[5053]⟩,
  ⟨.weightedLinear,[0,2,3,1,4,5],[2677]⟩,
  ⟨.weightedLinear,[0,2,1,4,3,5],[5053]⟩,
  ⟨.weightedLinear,[0,3,1,2,4,5],[2677]⟩,
  ⟨.weightedLinear,[0,1,3,4,2,5],[5053]⟩,
  ⟨.weightedLinear,[0,1,4,2,3,5],[5449]⟩,
  ⟨.weightedLinear,[0,1,2,4,5,3],[5053]⟩,
  ⟨.weightedLinear,[1,3,0,2,4,5],[3973]⟩,
  ⟨.weightedLinear,[1,0,3,4,2,5],[3973]⟩,
  ⟨.weightedLinear,[1,0,4,2,3,5],[3973]⟩,
  ⟨.weightedLinear,[1,0,2,4,5,3],[3973]⟩,
  ⟨.weightedLinear,[0,3,2,1,4,5],[3973]⟩,
  ⟨.weightedLinear,[0,2,3,4,1,5],[3973]⟩,
  ⟨.weightedLinear,[0,2,4,1,3,5],[3973]⟩,
  ⟨.weightedLinear,[0,2,1,4,5,3],[3973]⟩,
  ⟨.weightedLinear,[3,0,1,2,4,5],[3973]⟩,
  ⟨.weightedLinear,[0,3,1,4,2,5],[3973]⟩,
  ⟨.weightedLinear,[0,1,4,3,2,5],[3973]⟩,
  ⟨.weightedLinear,[0,1,3,4,5,2],[3973]⟩,
  ⟨.weightedLinear,[0,4,1,2,3,5],[3973]⟩,
  ⟨.weightedLinear,[0,1,4,2,5,3],[3973]⟩,
  ⟨.weightedLinear,[0,1,2,4,5,3],[2677]⟩,
  ⟨.weightedLinear,[1,0,2,3,4,5],[85]⟩,
  ⟨.weightedLinear,[0,2,1,3,4,5],[85]⟩,
  ⟨.weightedLinear,[0,1,3,2,4,5],[85]⟩,
  ⟨.weightedLinear,[0,1,2,4,3,5],[7213]⟩,
  ⟨.weightedLinear,[1,0,3,2,4,5],[1381]⟩,
  ⟨.weightedLinear,[1,0,2,4,3,5],[6133]⟩,
  ⟨.weightedLinear,[1,0,2,3,5,4],[1521]⟩,
  ⟨.weightedLinear,[0,2,3,1,4,5],[1381]⟩,
  ⟨.weightedLinear,[0,2,1,4,3,5],[6133]⟩,
  ⟨.weightedLinear,[0,3,1,2,4,5],[1381]⟩,
  ⟨.weightedLinear,[0,1,3,4,2,5],[6133]⟩,
  ⟨.weightedLinear,[0,1,4,2,3,5],[6925]⟩,
  ⟨.weightedLinear,[1,3,0,2,4,5],[2677]⟩,
  ⟨.weightedLinear,[1,0,3,4,2,5],[5053]⟩,
  ⟨.weightedLinear,[1,0,4,2,3,5],[5449]⟩,
  ⟨.weightedLinear,[1,0,2,4,5,3],[5053]⟩,
  ⟨.weightedLinear,[0,3,2,1,4,5],[2677]⟩,
  ⟨.weightedLinear,[0,2,3,4,1,5],[5053]⟩,
  ⟨.weightedLinear,[0,2,4,1,3,5],[5449]⟩,
  ⟨.weightedLinear,[0,2,1,4,5,3],[5053]⟩,
  ⟨.weightedLinear,[3,0,1,2,4,5],[2677]⟩,
  ⟨.weightedLinear,[0,3,1,4,2,5],[5053]⟩,
  ⟨.weightedLinear,[0,1,4,3,2,5],[5449]⟩,
  ⟨.weightedLinear,[0,1,3,4,5,2],[5053]⟩,
  ⟨.weightedLinear,[0,4,1,2,3,5],[6811]⟩,
  ⟨.weightedLinear,[0,1,4,2,5,3],[5449]⟩,
  ⟨.weightedLinear,[3,1,0,2,4,5],[3973]⟩,
  ⟨.weightedLinear,[1,3,0,4,2,5],[3973]⟩,
  ⟨.weightedLinear,[1,0,4,3,2,5],[3973]⟩,
  ⟨.weightedLinear,[1,0,3,4,5,2],[3973]⟩,
  ⟨.weightedLinear,[1,4,0,2,3,5],[3973]⟩,
  ⟨.weightedLinear,[1,0,4,2,5,3],[3973]⟩,
  ⟨.weightedLinear,[1,0,2,4,5,3],[2677]⟩,
  ⟨.weightedLinear,[3,0,2,1,4,5],[3973]⟩,
  ⟨.weightedLinear,[0,3,2,4,1,5],[3973]⟩,
  ⟨.weightedLinear,[0,2,4,3,1,5],[3973]⟩,
  ⟨.weightedLinear,[0,2,3,4,5,1],[3973]⟩,
  ⟨.weightedLinear,[0,4,2,1,3,5],[3973]⟩,
  ⟨.weightedLinear,[0,2,4,1,5,3],[3973]⟩,
  ⟨.weightedLinear,[0,2,1,4,5,3],[2677]⟩,
  ⟨.weightedLinear,[3,0,1,4,2,5],[3973]⟩,
  ⟨.weightedLinear,[0,3,4,1,2,5],[3973]⟩,
  ⟨.weightedLinear,[0,3,1,4,5,2],[3973]⟩,
  ⟨.weightedLinear,[0,4,1,3,2,5],[3973]⟩,
  ⟨.weightedLinear,[0,1,4,3,5,2],[3973]⟩,
  ⟨.weightedLinear,[0,1,3,4,5,2],[2677]⟩,
  ⟨.weightedLinear,[4,0,1,2,3,5],[3973]⟩,
  ⟨.weightedLinear,[0,4,1,2,5,3],[3973]⟩,
  ⟨.weightedLinear,[0,1,4,5,2,3],[3973]⟩,
  ⟨.weightedLinear,[1,0,3,2,4,5],[85]⟩,
  ⟨.weightedLinear,[1,0,2,4,3,5],[7213]⟩,
  ⟨.weightedLinear,[0,2,1,4,3,5],[7213]⟩,
  ⟨.weightedLinear,[0,1,3,4,2,5],[7213]⟩,
  ⟨.weightedLinear,[1,3,0,2,4,5],[1381]⟩,
  ⟨.weightedLinear,[1,0,3,4,2,5],[6133]⟩,
  ⟨.weightedLinear,[1,0,3,2,5,4],[1521]⟩,
  ⟨.weightedLinear,[1,0,4,2,3,5],[6925]⟩,
  ⟨.weightedLinear,[0,2,4,1,3,5],[6925]⟩,
  ⟨.weightedLinear,[0,1,4,3,2,5],[6925]⟩,
  ⟨.weightedLinear,[0,4,1,2,3,5],[1873]⟩,
  ⟨.weightedLinear,[3,1,0,2,4,5],[2677]⟩,
  ⟨.weightedLinear,[1,3,0,4,2,5],[5053]⟩,
  ⟨.weightedLinear,[1,0,4,3,2,5],[5449]⟩,
  ⟨.weightedLinear,[1,0,3,4,5,2],[5053]⟩,
  ⟨.weightedLinear,[1,4,0,2,3,5],[6811]⟩,
  ⟨.weightedLinear,[1,0,4,2,5,3],[5449]⟩,
  ⟨.weightedLinear,[3,0,2,1,4,5],[2677]⟩,
  ⟨.weightedLinear,[0,3,2,4,1,5],[5053]⟩,
  ⟨.weightedLinear,[0,2,4,3,1,5],[5449]⟩,
  ⟨.weightedLinear,[0,2,3,4,5,1],[5053]⟩,
  ⟨.weightedLinear,[0,4,2,1,3,5],[6811]⟩,
  ⟨.weightedLinear,[0,2,4,1,5,3],[5449]⟩,
  ⟨.weightedLinear,[3,0,1,4,2,5],[5053]⟩,
  ⟨.weightedLinear,[0,3,4,1,2,5],[5449]⟩,
  ⟨.weightedLinear,[0,4,1,3,2,5],[6811]⟩,
  ⟨.weightedLinear,[0,1,4,3,5,2],[5449]⟩,
  ⟨.weightedLinear,[4,0,1,2,3,5],[7038]⟩,
  ⟨.weightedLinear,[0,4,1,2,5,3],[6811]⟩,
  ⟨.weightedLinear,[3,1,0,4,2,5],[3973]⟩,
  ⟨.weightedLinear,[1,3,4,0,2,5],[3973]⟩,
  ⟨.weightedLinear,[1,3,0,4,5,2],[3973]⟩,
  ⟨.weightedLinear,[1,4,0,3,2,5],[3973]⟩,
  ⟨.weightedLinear,[1,0,4,3,5,2],[3973]⟩,
  ⟨.weightedLinear,[1,0,3,4,5,2],[2677]⟩,
  ⟨.weightedLinear,[4,1,0,2,3,5],[3973]⟩,
  ⟨.weightedLinear,[1,4,0,2,5,3],[3973]⟩,
  ⟨.weightedLinear,[1,0,4,5,2,3],[3973]⟩,
  ⟨.weightedLinear,[3,0,2,4,1,5],[3973]⟩,
  ⟨.weightedLinear,[0,3,4,2,1,5],[3973]⟩,
  ⟨.weightedLinear,[0,3,2,4,5,1],[3973]⟩,
  ⟨.weightedLinear,[0,4,2,3,1,5],[3973]⟩,
  ⟨.weightedLinear,[0,2,4,3,5,1],[3973]⟩,
  ⟨.weightedLinear,[4,0,2,1,3,5],[3973]⟩,
  ⟨.weightedLinear,[0,4,2,1,5,3],[3973]⟩,
  ⟨.weightedLinear,[0,2,4,1,5,3],[2677]⟩,
  ⟨.weightedLinear,[0,2,4,5,1,3],[3973]⟩,
  ⟨.weightedLinear,[3,0,4,1,2,5],[3973]⟩,
  ⟨.weightedLinear,[3,0,1,4,5,2],[3973]⟩,
  ⟨.weightedLinear,[0,4,3,1,2,5],[3973]⟩,
  ⟨.weightedLinear,[0,3,4,1,5,2],[3973]⟩,
  ⟨.weightedLinear,[4,0,1,3,2,5],[3973]⟩,
  ⟨.weightedLinear,[0,4,1,3,5,2],[3973]⟩,
  ⟨.weightedLinear,[0,1,4,5,3,2],[3973]⟩,
  ⟨.weightedLinear,[4,0,1,2,5,3],[3973]⟩,
  ⟨.weightedLinear,[0,4,1,5,2,3],[3973]⟩,
  ⟨.weightedLinear,[1,3,0,2,4,5],[85]⟩,
  ⟨.weightedLinear,[1,0,3,4,2,5],[7213]⟩,
  ⟨.weightedLinear,[3,1,0,2,4,5],[1381]⟩,
  ⟨.weightedLinear,[1,3,0,4,2,5],[6133]⟩,
  ⟨.weightedLinear,[1,0,4,3,2,5],[6925]⟩,
  ⟨.weightedLinear,[1,4,0,2,3,5],[1873]⟩,
  ⟨.weightedLinear,[0,4,2,1,3,5],[1873]⟩,
  ⟨.weightedLinear,[0,4,1,3,2,5],[1873]⟩,
  ⟨.weightedLinear,[4,0,1,2,3,5],[2327]⟩,
  ⟨.weightedLinear,[3,1,0,4,2,5],[5053]⟩,
  ⟨.weightedLinear,[1,3,4,0,2,5],[5449]⟩,
  ⟨.weightedLinear,[1,3,0,4,5,2],[5053]⟩,
  ⟨.weightedLinear,[1,4,0,3,2,5],[6811]⟩,
  ⟨.weightedLinear,[1,0,4,3,5,2],[5449]⟩,
  ⟨.weightedLinear,[4,1,0,2,3,5],[7038]⟩,
  ⟨.weightedLinear,[1,4,0,2,5,3],[6811]⟩,
  ⟨.weightedLinear,[3,0,2,4,1,5],[5053]⟩,
  ⟨.weightedLinear,[0,3,4,2,1,5],[5449]⟩,
  ⟨.weightedLinear,[0,3,2,4,5,1],[5053]⟩,
  ⟨.weightedLinear,[4,0,2,1,3,5],[7038]⟩,
  ⟨.weightedLinear,[0,4,2,1,5,3],[6811]⟩,
  ⟨.weightedLinear,[0,2,4,5,1,3],[5449]⟩,
  ⟨.weightedLinear,[3,0,4,1,2,5],[5449]⟩,
  ⟨.weightedLinear,[4,0,1,3,2,5],[7038]⟩,
  ⟨.weightedLinear,[0,4,1,3,5,2],[6811]⟩,
  ⟨.weightedLinear,[4,0,1,2,5,3],[7038]⟩,
  ⟨.weightedLinear,[3,1,4,0,2,5],[3973]⟩,
  ⟨.weightedLinear,[3,1,0,4,5,2],[3973]⟩,
  ⟨.weightedLinear,[1,4,3,0,2,5],[3973]⟩,
  ⟨.weightedLinear,[1,3,4,0,5,2],[3973]⟩,
  ⟨.weightedLinear,[1,3,0,4,5,2],[2677]⟩,
  ⟨.weightedLinear,[4,1,0,3,2,5],[3973]⟩,
  ⟨.weightedLinear,[1,4,0,3,5,2],[3973]⟩,
  ⟨.weightedLinear,[1,0,4,5,3,2],[3973]⟩,
  ⟨.weightedLinear,[4,1,0,2,5,3],[3973]⟩,
  ⟨.weightedLinear,[1,4,0,5,2,3],[3973]⟩,
  ⟨.weightedLinear,[3,0,4,2,1,5],[3973]⟩,
  ⟨.weightedLinear,[3,0,2,4,5,1],[3973]⟩,
  ⟨.weightedLinear,[0,4,3,2,1,5],[3973]⟩,
  ⟨.weightedLinear,[0,3,4,2,5,1],[3973]⟩,
  ⟨.weightedLinear,[4,0,2,3,1,5],[3973]⟩,
  ⟨.weightedLinear,[0,4,2,3,5,1],[3973]⟩,
  ⟨.weightedLinear,[0,2,4,5,3,1],[3973]⟩,
  ⟨.weightedLinear,[4,0,2,1,5,3],[3973]⟩,
  ⟨.weightedLinear,[0,4,2,5,1,3],[3973]⟩,
  ⟨.weightedLinear,[0,2,4,5,1,3],[5053]⟩,
  ⟨.weightedLinear,[3,4,0,1,2,5],[3973]⟩,
  ⟨.weightedLinear,[3,0,4,1,5,2],[3973]⟩,
  ⟨.weightedLinear,[4,0,3,1,2,5],[3973]⟩,
  ⟨.weightedLinear,[0,3,4,5,1,2],[3973]⟩,
  ⟨.weightedLinear,[4,0,1,3,5,2],[3973]⟩,
  ⟨.weightedLinear,[0,4,1,5,3,2],[3973]⟩,
  ⟨.weightedLinear,[4,0,1,5,2,3],[3973]⟩,
  ⟨.weightedLinear,[0,4,5,1,2,3],[3973]⟩,
  ⟨.weightedLinear,[1,3,0,4,2,5],[7213]⟩,
  ⟨.weightedLinear,[1,3,4,0,2,5],[6925]⟩,
  ⟨.weightedLinear,[1,4,0,3,2,5],[1873]⟩,
  ⟨.weightedLinear,[4,1,0,2,3,5],[2327]⟩,
  ⟨.weightedLinear,[4,0,2,1,3,5],[2327]⟩,
  ⟨.weightedLinear,[4,0,1,3,2,5],[2327]⟩,
  ⟨.weightedLinear,[3,1,4,0,2,5],[5449]⟩,
  ⟨.weightedLinear,[1,4,3,0,2,5],[6811]⟩,
  ⟨.weightedLinear,[1,3,4,0,5,2],[5449]⟩,
  ⟨.weightedLinear,[4,1,0,3,2,5],[7038]⟩,
  ⟨.weightedLinear,[1,4,0,3,5,2],[6811]⟩,
  ⟨.weightedLinear,[4,1,0,2,5,3],[7038]⟩,
  ⟨.weightedLinear,[3,0,4,2,1,5],[5449]⟩,
  ⟨.weightedLinear,[3,0,2,4,5,1],[5053]⟩,
  ⟨.weightedLinear,[0,3,4,2,5,1],[5449]⟩,
  ⟨.weightedLinear,[4,0,2,1,5,3],[7038]⟩,
  ⟨.weightedLinear,[0,4,2,5,1,3],[6811]⟩,
  ⟨.weightedLinear,[3,4,0,1,2,5],[6811]⟩,
  ⟨.weightedLinear,[4,0,1,3,5,2],[7038]⟩,
  ⟨.weightedLinear,[3,4,1,0,2,5],[3973]⟩,
  ⟨.weightedLinear,[3,1,4,0,5,2],[3973]⟩,
  ⟨.weightedLinear,[4,1,3,0,2,5],[3973]⟩,
  ⟨.weightedLinear,[1,4,3,0,5,2],[3973]⟩,
  ⟨.weightedLinear,[1,3,4,0,5,2],[2677]⟩,
  ⟨.weightedLinear,[1,3,4,5,0,2],[3973]⟩,
  ⟨.weightedLinear,[4,1,0,3,5,2],[3973]⟩,
  ⟨.weightedLinear,[1,4,0,5,3,2],[3973]⟩,
  ⟨.weightedLinear,[4,1,0,5,2,3],[3973]⟩,
  ⟨.weightedLinear,[1,4,5,0,2,3],[3973]⟩,
  ⟨.weightedLinear,[3,4,0,2,1,5],[3973]⟩,
  ⟨.weightedLinear,[3,0,4,2,5,1],[3973]⟩,
  ⟨.weightedLinear,[4,0,3,2,1,5],[3973]⟩,
  ⟨.weightedLinear,[0,4,3,2,5,1],[3973]⟩,
  ⟨.weightedLinear,[0,3,4,5,2,1],[3973]⟩,
  ⟨.weightedLinear,[4,0,2,3,5,1],[3973]⟩,
  ⟨.weightedLinear,[0,4,2,5,3,1],[3973]⟩,
  ⟨.weightedLinear,[4,0,2,5,1,3],[3973]⟩,
  ⟨.weightedLinear,[0,4,5,2,1,3],[3973]⟩,
  ⟨.weightedLinear,[4,3,0,1,2,5],[3973]⟩,
  ⟨.weightedLinear,[3,4,0,1,5,2],[3973]⟩,
  ⟨.weightedLinear,[3,0,4,5,1,2],[3973]⟩,
  ⟨.weightedLinear,[4,0,1,5,3,2],[3973]⟩,
  ⟨.weightedLinear,[0,4,5,1,3,2],[3973]⟩,
  ⟨.weightedLinear,[4,0,5,1,2,3],[3973]⟩,
  ⟨.weightedLinear,[1,3,4,0,2,5],[625]⟩,
  ⟨.weightedLinear,[1,4,3,0,2,5],[1873]⟩,
  ⟨.weightedLinear,[4,1,0,3,2,5],[2327]⟩,
  ⟨.weightedLinear,[3,4,1,0,2,5],[6811]⟩,
  ⟨.weightedLinear,[4,1,3,0,2,5],[7038]⟩,
  ⟨.weightedLinear,[1,4,3,0,5,2],[6811]⟩,
  ⟨.weightedLinear,[1,3,4,5,0,2],[5449]⟩,
  ⟨.weightedLinear,[4,1,0,3,5,2],[7038]⟩,
  ⟨.weightedLinear,[3,4,0,2,1,5],[6811]⟩,
  ⟨.weightedLinear,[3,0,4,2,5,1],[5449]⟩,
  ⟨.weightedLinear,[4,0,2,5,1,3],[7038]⟩,
  ⟨.weightedLinear,[4,3,1,0,2,5],[3973]⟩,
  ⟨.weightedLinear,[3,4,1,0,5,2],[3973]⟩,
  ⟨.weightedLinear,[3,1,4,5,0,2],[3973]⟩,
  ⟨.weightedLinear,[4,1,3,0,5,2],[3973]⟩,
  ⟨.weightedLinear,[1,4,3,5,0,2],[3973]⟩,
  ⟨.weightedLinear,[1,3,4,5,0,2],[5053]⟩,
  ⟨.weightedLinear,[4,1,0,5,3,2],[3973]⟩,
  ⟨.weightedLinear,[1,4,5,0,3,2],[3973]⟩,
  ⟨.weightedLinear,[4,1,5,0,2,3],[3973]⟩,
  ⟨.weightedLinear,[4,3,0,2,1,5],[3973]⟩,
  ⟨.weightedLinear,[3,4,0,2,5,1],[3973]⟩,
  ⟨.weightedLinear,[3,0,4,5,2,1],[3973]⟩,
  ⟨.weightedLinear,[4,0,3,2,5,1],[3973]⟩,
  ⟨.weightedLinear,[4,0,2,5,3,1],[3973]⟩,
  ⟨.weightedLinear,[4,0,5,2,1,3],[3973]⟩,
  ⟨.weightedLinear,[3,4,0,5,1,2],[3973]⟩,
  ⟨.weightedLinear,[4,0,5,1,3,2],[3973]⟩,
  ⟨.weightedLinear,[4,5,0,1,2,3],[3973]⟩,
  ⟨.weightedLinear,[4,1,3,0,2,5],[2327]⟩,
  ⟨.weightedLinear,[4,1,3,0,5,2],[7038]⟩,
  ⟨.weightedLinear,[1,4,3,5,0,2],[6811]⟩,
  ⟨.weightedLinear,[3,4,0,2,5,1],[6811]⟩,
  ⟨.weightedLinear,[3,4,1,5,0,2],[3973]⟩,
  ⟨.weightedLinear,[4,1,3,5,0,2],[3973]⟩,
  ⟨.weightedLinear,[1,4,5,3,0,2],[3973]⟩,
  ⟨.weightedLinear,[4,1,5,0,3,2],[3973]⟩,
  ⟨.weightedLinear,[4,5,1,0,2,3],[3973]⟩,
  ⟨.weightedLinear,[4,3,0,2,5,1],[3973]⟩,
  ⟨.weightedLinear,[3,4,0,5,2,1],[3973]⟩,
  ⟨.weightedLinear,[4,5,0,2,1,3],[3973]⟩,
  ⟨.weightedLinear,[3,4,5,0,1,2],[3973]⟩,
  ⟨.weightedLinear,[4,5,0,1,3,2],[3973]⟩,
  ⟨.weightedLinear,[4,1,3,5,0,2],[7038]⟩,
  ⟨.weightedLinear,[3,4,5,1,0,2],[3973]⟩,
  ⟨.weightedLinear,[4,1,5,3,0,2],[3973]⟩,
  ⟨.weightedLinear,[4,5,1,0,3,2],[3973]⟩,
  ⟨.weightedLinear,[3,4,5,0,2,1],[3973]⟩,
  ⟨.weightedLinear,[4,5,1,3,0,2],[3973]⟩,
  ⟨.aokiWeighted,[0,1,2,3,4,5],[3973,6811]⟩,
  ⟨.aokiWeighted,[1,0,2,3,4,5],[3973]⟩,
  ⟨.aokiWeighted,[0,1,3,2,4,5],[3973]⟩,
  ⟨.aokiWeighted,[0,1,2,4,3,5],[3973]⟩,
  ⟨.aokiWeighted,[0,1,2,3,5,4],[3973]⟩,
  ⟨.aokiWeighted,[0,1,2,4,3,5],[6811]⟩,
  ⟨.aokiWeighted,[0,1,2,3,5,4],[6811]⟩,
  ⟨.aokiWeighted,[1,0,2,4,3,5],[3973]⟩,
  ⟨.aokiWeighted,[1,0,2,3,5,4],[3973]⟩,
  ⟨.aokiWeighted,[0,1,3,4,2,5],[3973]⟩,
  ⟨.aokiWeighted,[0,1,3,2,5,4],[3973]⟩,
  ⟨.aokiWeighted,[0,1,4,2,3,5],[3973,6811]⟩,
  ⟨.aokiWeighted,[1,0,4,2,3,5],[3973]⟩,
  ⟨.aokiWeighted,[0,1,4,3,2,5],[3973]⟩,
  ⟨.aokiWeighted,[0,1,3,4,5,2],[3973]⟩,
  ⟨.aokiWeighted,[0,1,3,5,2,4],[3973]⟩,
  ⟨.aokiWeighted,[0,4,1,2,3,5],[3973,5449]⟩,
  ⟨.aokiWeighted,[1,4,0,2,3,5],[3973]⟩,
  ⟨.aokiWeighted,[0,4,1,3,2,5],[3973]⟩,
  ⟨.aokiWeighted,[0,1,4,3,5,2],[3973]⟩,
  ⟨.aokiWeighted,[0,1,3,5,4,2],[3973]⟩,
  ⟨.aokiWeighted,[4,0,1,2,3,5],[3973,5449]⟩,
  ⟨.aokiWeighted,[4,1,0,2,3,5],[3973]⟩,
  ⟨.aokiWeighted,[4,0,1,3,2,5],[3973]⟩,
  ⟨.aokiWeighted,[0,4,1,3,5,2],[3973]⟩,
  ⟨.aokiWeighted,[4,0,1,3,5,2],[3973]⟩,
  ⟨.diagonalWeighted,[0,1,2,3,4,5],[3973]⟩,
  ⟨.diagonalWeighted,[0,1,3,2,4,5],[3973]⟩,
  ⟨.diagonalWeighted,[0,1,2,4,3,5],[3973]⟩,
  ⟨.diagonalWeighted,[0,1,2,3,5,4],[3973]⟩,
  ⟨.diagonalWeighted,[0,3,1,2,4,5],[3973]⟩,
  ⟨.diagonalWeighted,[0,1,3,4,2,5],[3973]⟩,
  ⟨.diagonalWeighted,[0,1,3,2,5,4],[3973]⟩,
  ⟨.diagonalWeighted,[0,1,4,2,3,5],[3973]⟩,
  ⟨.diagonalWeighted,[3,0,1,2,4,5],[3973]⟩,
  ⟨.diagonalWeighted,[0,3,1,4,2,5],[3973]⟩,
  ⟨.diagonalWeighted,[0,3,1,2,5,4],[3973]⟩,
  ⟨.diagonalWeighted,[0,1,4,3,2,5],[3973]⟩,
  ⟨.diagonalWeighted,[0,1,3,4,5,2],[3973]⟩,
  ⟨.diagonalWeighted,[0,1,3,5,2,4],[3973]⟩,
  ⟨.diagonalWeighted,[0,4,1,2,3,5],[3973]⟩,
  ⟨.diagonalWeighted,[3,0,1,4,2,5],[3973]⟩,
  ⟨.diagonalWeighted,[3,0,1,2,5,4],[3973]⟩,
  ⟨.diagonalWeighted,[0,3,4,1,2,5],[3973]⟩,
  ⟨.diagonalWeighted,[0,3,1,4,5,2],[3973]⟩,
  ⟨.diagonalWeighted,[0,3,1,5,2,4],[3973]⟩,
  ⟨.diagonalWeighted,[0,4,1,3,2,5],[3973]⟩,
  ⟨.diagonalWeighted,[0,1,4,3,5,2],[3973]⟩,
  ⟨.diagonalWeighted,[0,1,3,5,4,2],[3973]⟩,
  ⟨.diagonalWeighted,[3,0,4,1,2,5],[3973]⟩,
  ⟨.diagonalWeighted,[3,0,1,4,5,2],[3973]⟩,
  ⟨.diagonalWeighted,[3,0,1,5,2,4],[3973]⟩,
  ⟨.diagonalWeighted,[0,4,3,1,2,5],[3973]⟩,
  ⟨.diagonalWeighted,[0,3,4,1,5,2],[3973]⟩,
  ⟨.diagonalWeighted,[0,3,1,5,4,2],[3973]⟩,
  ⟨.diagonalWeighted,[0,3,5,1,2,4],[3973]⟩,
  ⟨.diagonalWeighted,[0,4,1,3,5,2],[3973]⟩,
  ⟨.diagonalWeighted,[3,0,4,1,5,2],[3973]⟩,
  ⟨.diagonalWeighted,[3,0,1,5,4,2],[3973]⟩,
  ⟨.diagonalWeighted,[3,0,5,1,2,4],[3973]⟩,
  ⟨.diagonalWeighted,[0,4,3,1,5,2],[3973]⟩,
  ⟨.diagonalWeighted,[0,3,4,5,1,2],[3973]⟩,
  ⟨.diagonalWeighted,[0,3,5,1,4,2],[3973]⟩,
  ⟨.diagonalWeighted,[3,0,4,5,1,2],[3973]⟩,
  ⟨.diagonalWeighted,[3,0,5,1,4,2],[3973]⟩,
  ⟨.diagonalWeighted,[3,5,0,1,2,4],[3973]⟩,
  ⟨.diagonalWeighted,[0,4,3,5,1,2],[3973]⟩,
  ⟨.diagonalWeighted,[0,3,5,4,1,2],[3973]⟩,
  ⟨.diagonalWeighted,[3,0,5,4,1,2],[3973]⟩,
  ⟨.diagonalWeighted,[3,5,0,1,4,2],[3973]⟩,
  ⟨.diagonalWeighted,[3,5,0,4,1,2],[3973]⟩,
  ⟨.weightedWeighted,[0,1,2,3,4,5],[3973]⟩,
  ⟨.weightedWeighted,[1,0,2,3,4,5],[3973]⟩,
  ⟨.weightedWeighted,[0,2,1,3,4,5],[3973]⟩,
  ⟨.weightedWeighted,[0,1,3,2,4,5],[3973]⟩,
  ⟨.weightedWeighted,[0,1,2,4,3,5],[3973]⟩,
  ⟨.weightedWeighted,[0,1,2,3,5,4],[3973]⟩,
  ⟨.weightedWeighted,[1,0,3,2,4,5],[3973]⟩,
  ⟨.weightedWeighted,[1,0,2,4,3,5],[3973]⟩,
  ⟨.weightedWeighted,[1,0,2,3,5,4],[3973]⟩,
  ⟨.weightedWeighted,[0,2,3,1,4,5],[3973]⟩,
  ⟨.weightedWeighted,[0,2,1,4,3,5],[3973]⟩,
  ⟨.weightedWeighted,[0,2,1,3,5,4],[3973]⟩,
  ⟨.weightedWeighted,[0,3,1,2,4,5],[3973]⟩,
  ⟨.weightedWeighted,[0,1,3,4,2,5],[3973]⟩,
  ⟨.weightedWeighted,[0,1,3,2,5,4],[3973]⟩,
  ⟨.weightedWeighted,[0,1,4,2,3,5],[3973]⟩,
  ⟨.weightedWeighted,[1,3,0,2,4,5],[3973]⟩,
  ⟨.weightedWeighted,[1,0,3,4,2,5],[3973]⟩,
  ⟨.weightedWeighted,[1,0,3,2,5,4],[3973]⟩,
  ⟨.weightedWeighted,[1,0,4,2,3,5],[3973]⟩,
  ⟨.weightedWeighted,[0,3,2,1,4,5],[3973]⟩,
  ⟨.weightedWeighted,[0,2,3,4,1,5],[3973]⟩,
  ⟨.weightedWeighted,[0,2,3,1,5,4],[3973]⟩,
  ⟨.weightedWeighted,[0,2,4,1,3,5],[3973]⟩,
  ⟨.weightedWeighted,[3,0,1,2,4,5],[3973]⟩,
  ⟨.weightedWeighted,[0,3,1,4,2,5],[3973]⟩,
  ⟨.weightedWeighted,[0,3,1,2,5,4],[3973]⟩,
  ⟨.weightedWeighted,[0,1,4,3,2,5],[3973]⟩,
  ⟨.weightedWeighted,[0,1,3,4,5,2],[3973]⟩,
  ⟨.weightedWeighted,[0,1,3,5,2,4],[3973]⟩,
  ⟨.weightedWeighted,[0,4,1,2,3,5],[3973]⟩,
  ⟨.weightedWeighted,[3,1,0,2,4,5],[3973]⟩,
  ⟨.weightedWeighted,[1,3,0,4,2,5],[3973]⟩,
  ⟨.weightedWeighted,[1,3,0,2,5,4],[3973]⟩,
  ⟨.weightedWeighted,[1,0,4,3,2,5],[3973]⟩,
  ⟨.weightedWeighted,[1,0,3,4,5,2],[3973]⟩,
  ⟨.weightedWeighted,[1,0,3,5,2,4],[3973]⟩,
  ⟨.weightedWeighted,[1,4,0,2,3,5],[3973]⟩,
  ⟨.weightedWeighted,[3,0,2,1,4,5],[3973]⟩,
  ⟨.weightedWeighted,[0,3,2,1,5,4],[3973]⟩,
  ⟨.weightedWeighted,[0,2,4,3,1,5],[3973]⟩,
  ⟨.weightedWeighted,[0,2,3,4,5,1],[3973]⟩,
  ⟨.weightedWeighted,[0,2,3,5,1,4],[3973]⟩,
  ⟨.weightedWeighted,[0,4,2,1,3,5],[3973]⟩,
  ⟨.weightedWeighted,[3,0,1,4,2,5],[3973]⟩,
  ⟨.weightedWeighted,[3,0,1,2,5,4],[3973]⟩,
  ⟨.weightedWeighted,[0,3,1,5,2,4],[3973]⟩,
  ⟨.weightedWeighted,[0,1,4,3,5,2],[3973]⟩,
  ⟨.weightedWeighted,[0,1,3,5,4,2],[3973]⟩,
  ⟨.weightedWeighted,[4,0,1,2,3,5],[3973]⟩,
  ⟨.weightedWeighted,[3,1,0,2,5,4],[3973]⟩,
  ⟨.weightedWeighted,[1,3,4,0,2,5],[3973]⟩,
  ⟨.weightedWeighted,[1,4,0,3,2,5],[3973]⟩,
  ⟨.weightedWeighted,[1,0,3,5,4,2],[3973]⟩,
  ⟨.weightedWeighted,[4,1,0,2,3,5],[3973]⟩,
  ⟨.weightedWeighted,[3,0,2,1,5,4],[3973]⟩,
  ⟨.weightedWeighted,[0,3,2,5,1,4],[3973]⟩,
  ⟨.weightedWeighted,[0,2,3,5,4,1],[3973]⟩,
  ⟨.weightedWeighted,[1,4,3,0,2,5],[3973]⟩,
  ⟨.weightedWeighted,[3,0,2,5,1,4],[3973]⟩
]

def coneWords : List (List Nat) := [[],[6],[7],[9],[6,5],[6,7],[6,9],[7,6],[6,5,7],[6,5,9],[6,7,6],[6,7,8],[6,7,9],[7,6,5],[6,5,7,6],[6,5,7,8],[6,5,7,9],[6,7,6,5],[6,7,6,8],[6,7,8,9],[6,7,9,8],[6,5,7,6,5],[6,5,7,6,8],[6,5,7,6,9],[6,5,7,8,9],[6,5,7,9,8],[6,7,6,5,8],[6,7,6,8,9],[6,7,8,9,8],[6,5,7,6,5,8],[6,5,7,6,8,7],[6,5,7,6,8,9],[6,5,7,6,9,8],[6,5,7,8,9,8],[6,7,6,5,8,9],[6,5,7,6,5,8,7],[6,5,7,6,5,8,9],[6,5,7,6,8,7,9],[6,5,7,6,8,9,8],[6,5,7,6,9,8,7],[6,5,7,6,5,8,7,9],[6,5,7,6,8,7,9,8],[6,5,7,6,8,9,8,7],[6,5,7,6,5,8,7,9,8],[6,5,7,6,8,7,9,8,7]]


def basisRows := expandGroups basisGroups
def orbitEnlargementRows := expandGroups orbitEnlargementGroups
def orbitClosureRows := expandGroups orbitClosureGroups
def newFamilyRows := expandGroups newFamilyGroups
def contactConicRows := expandGroups contactConicGroups
def extraRows := orbitEnlargementRows ++ orbitClosureRows ++ newFamilyRows ++ contactConicRows

theorem basis_group_count : basisGroups.length = 125 := by decide
theorem basisRows_len : basisRows.length = 1751 := by decide
theorem enlargement_len : orbitEnlargementRows.length = 8 := by decide
theorem closure_len : orbitClosureRows.length = 8 := by decide
theorem newFamily_len : newFamilyRows.length = 0 := by decide
theorem contactConic_len : contactConicRows.length = 480 := by decide
theorem extraRows_len : extraRows.length = 496 := by decide
theorem coneWords_len : coneWords.length = 45 := by decide
theorem row_total : basisRows.length + 1 + extraRows.length + coneWords.length = 2293 := by decide

theorem basisRows_valid : allValidSeeds basisRows = true := by decide
theorem extraRows_valid : allValidSeeds extraRows = true := by decide
theorem coneWords_valid : allValidWords coneWords = true := by decide

inductive RawDescriptor where
  | seed (s : SeedRaw)
  | ambient
  | cone (w : List Nat)

def ValidRaw : RawDescriptor → Prop
  | .seed s => ValidSeed s
  | .ambient => True
  | .cone w => ValidWord w

-- Actual reconstructed row order, not sorting or a default lookup.
def rawRow (i : Fin 2293) : RawDescriptor :=
  if hi : i.val < 1751 then
    .seed (basisRows.get ⟨i.val, by rw [basisRows_len]; exact hi⟩)
  else if ha : i.val = 1751 then .ambient
  else if hb : i.val < 2248 then
    .seed (extraRows.get ⟨i.val - 1752, by rw [extraRows_len]; omega⟩)
  else .cone (coneWords.get ⟨i.val - 2248, by rw [coneWords_len]; omega⟩)

theorem rawRow_valid (i : Fin 2293) : ValidRaw (rawRow i) := by
  unfold rawRow
  split
  · exact validSeedAt basisRows basisRows_valid _
  · split
    · exact True.intro
    · split
      · exact validSeedAt extraRows extraRows_valid _
      · exact validWordAt coneWords coneWords_valid _

theorem rawRow_ambient_iff (i : Fin 2293) : rawRow i = .ambient ↔ i.val = 1751 := by
  by_cases ha : i.val = 1751
  · have hi : ¬ i.val < 1751 := by omega
    simp [rawRow, ha, hi]
  · by_cases hi : i.val < 1751
    · simp [rawRow, ha, hi]
    · by_cases hb : i.val < 2248
      · simp [rawRow, ha, hi, hb]
      · simp [rawRow, ha, hi, hb]

structure SeedDescriptor where
  family : SeedFamily
  permutation : Fin 6 ≃ Fin 6
  translateIndex : Fin 7776

inductive Descriptor where
  | seed (s : SeedDescriptor)
  | ambient
  | cone (w : List (Fin 10))

noncomputable def typedSeed (s : SeedRaw) (h : ValidSeed s) : SeedDescriptor := by
  rcases h with ⟨hlen,hnd,hb,ht⟩
  exact ⟨s.family,
    Equiv.ofBijective (checkedLookup hlen hb)
      (checkedLookup_injective hlen hb hnd).bijective_of_finite,
    ⟨s.translateIndex,ht⟩⟩

def typedWord (w : List Nat) (h : ValidWord w) : List (Fin 10) :=
  List.ofFn (fun i : Fin w.length => ⟨w.get i, h i⟩)

noncomputable def typedDescriptor : (r : RawDescriptor) → ValidRaw r → Descriptor
  | .seed s, h => .seed (typedSeed s h)
  | .ambient, _ => .ambient
  | .cone w, h => .cone (typedWord w h)

theorem typedDescriptor_ne_ambient (r : RawDescriptor) (h : ValidRaw r)
    (hn : r ≠ .ambient) : typedDescriptor r h ≠ .ambient := by
  cases r <;> simp_all [typedDescriptor]

noncomputable def typedRow (i : Fin 2293) : Descriptor :=
  typedDescriptor (rawRow i) (rawRow_valid i)

noncomputable def selectedDescriptor2 (b : Fin 122) (i : Fin (block2 b).rank) : Descriptor :=
  typedRow (row2 b i)
noncomputable def selectedDescriptor3 (b : Fin 32) (i : Fin (block3 b).rank) : Descriptor :=
  typedRow (row3 b i)

theorem selectedDescriptor2_nonambient (b : Fin 122) (i : Fin (block2 b).rank) :
    selectedDescriptor2 b i ≠ .ambient := by
  apply typedDescriptor_ne_ambient
  intro h
  exact rowSelector_avoids_ambient (block2 b) (block2_valid b) i
    ((rawRow_ambient_iff (row2 b i)).mp h)

theorem selectedDescriptor3_nonambient (b : Fin 32) (i : Fin (block3 b).rank) :
    selectedDescriptor3 b i ≠ .ambient := by
  apply typedDescriptor_ne_ambient
  intro h
  exact rowSelector_avoids_ambient (block3 b) (block3_valid b) i
    ((rawRow_ambient_iff (row3 b i)).mp h)

#print axioms validSeedAt
#print axioms validWordAt
#print axioms basis_group_count
#print axioms basisRows_len
#print axioms enlargement_len
#print axioms closure_len
#print axioms newFamily_len
#print axioms contactConic_len
#print axioms extraRows_len
#print axioms coneWords_len
#print axioms row_total
#print axioms basisRows_valid
#print axioms extraRows_valid
#print axioms coneWords_valid
#print axioms rawRow_valid
#print axioms rawRow_ambient_iff
#print axioms typedSeed
#print axioms typedWord
#print axioms typedDescriptor_ne_ambient
#print axioms selectedDescriptor2_nonambient
#print axioms selectedDescriptor3_nonambient
end WST.Hodge.TameSourceDescriptorRegistry
