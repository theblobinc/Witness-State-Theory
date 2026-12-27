import Std
namespace WSQIT.PolygonAlgebra
-- Abstract operator word coefficients, with identity word supplied by the carrier.
def tensorCoeff {A B : Type} (f : A → Int) (g : B → Int) (p : A × B) :=
  f p.1 * g p.2
def marginalLeft {A B : Type} (idB : B) (h : A × B → Int) (a : A) :=
  h (a,idB)
def marginalRight {A B : Type} (idA : A) (h : A × B → Int) (b : B) :=
  h (idA,b)
theorem tensor_marginal_left {A B : Type} (f : A → Int) (g : B → Int)
    (idB : B) (hg : g idB = 1) :
    marginalLeft idB (tensorCoeff f g) = f := by
  funext a
  simp [marginalLeft,tensorCoeff,hg]
theorem tensor_marginal_right {A B : Type} (f : A → Int) (g : B → Int)
    (idA : A) (hf : f idA = 1) :
    marginalRight idA (tensorCoeff f g) = g := by
  funext b
  simp [marginalRight,tensorCoeff,hf]
theorem tensor_assoc {A B C : Type} (f : A → Int) (g : B → Int) (h : C → Int)
    (a : A) (b : B) (c : C) :
    tensorCoeff (tensorCoeff f g) h ((a,b),c) =
      tensorCoeff f (tensorCoeff g h) (a,(b,c)) := by
  simp [tensorCoeff, Int.mul_assoc]
theorem marginal_composition {A B C : Type} (idB : B) (idC : C)
    (h : (A × B) × C → Int) :
    marginalLeft idB (marginalLeft idC h) = fun a => h ((a,idB),idC) := rfl
end WSQIT.PolygonAlgebra
