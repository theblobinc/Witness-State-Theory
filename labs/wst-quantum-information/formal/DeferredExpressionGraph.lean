import Std
namespace WSQIT.DeferredExpressionGraph
-- Abstract integer evaluation; degree and rational carrier checks are external.
inductive Expr where
  | atom : Int → Expr
  | add : Expr → Expr → Expr
  | mul : Expr → Expr → Expr
  | neg : Expr → Expr
def eval : Expr → Int
  | .atom n => n
  | .add a b => eval a + eval b
  | .mul a b => eval a * eval b
  | .neg a => -(eval a)
theorem deferred_cancel (e : Expr) : eval (.add e (.neg e)) = 0 := by
  simp only [eval]
  omega
theorem checkpoint_preserves_value (e : Expr) :
    eval (.atom (eval e)) = eval e := rfl
theorem deferred_cancel_then_add (e f : Expr) :
    eval (.add (.add e (.neg e)) f) = eval f := by
  simp only [eval]
  omega
end WSQIT.DeferredExpressionGraph
