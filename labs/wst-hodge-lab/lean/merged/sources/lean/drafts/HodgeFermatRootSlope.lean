import HodgeFermatLocalGraph
import Mathlib.Tactic.FieldSimp

/-! Ordinary complex difference-quotient limit for the actual sixth-root
branch, without importing the unavailable Mathlib differential-calculus
oleans. No HasDerivAt, DifferentiableOn, chart transition or orientation
assertion is made here. -/
namespace WST.Hodge.FermatRootSlope
open WST.Hodge.FermatLocalRootCore WST.Hodge.FermatLocalGraph
open Set Filter Function Topology
noncomputable section

def slope (f : ℂ → ℂ) (z w : ℂ) : ℂ := (f w - f z) / (w - z)

theorem slope_factor_inv {f : ℂ → ℂ} {z w : ℂ}
    (hz : f z ^ 6 = z) (hw : f w ^ 6 = w) (hne : w ≠ z) :
    slope f z w = (factor6 (f w) (f z))⁻¹ := by
  have he : (f w - f z) * factor6 (f w) (f z) = w - z := by
    rw [factor6_identity, hw, hz]
  have hs : f w - f z ≠ 0 := by
    intro h
    apply hne
    apply sub_eq_zero.mp
    rw [← he, h, zero_mul]
  have hq : factor6 (f w) (f z) ≠ 0 := by
    intro h
    apply hne
    apply sub_eq_zero.mp
    rw [← he, h, mul_zero]
  unfold slope
  rw [← he]
  field_simp [hs, hq]

theorem sixthRoot_slope_limit {f : ℂ → ℂ} {z : ℂ}
    (hc : ContinuousAt f z) (hz : f z ^ 6 = z)
    (hpow : ∀ᶠ w in 𝓝 z, f w ^ 6 = w) (hn : f z ≠ 0) :
    Tendsto (slope f z) (𝓝[{w : ℂ | w ≠ z}] z) (𝓝 ((6 * f z^5)⁻¹)) := by
  let F : ℂ → ℂ × ℂ := fun w => (f w, f z)
  let Q : ℂ → ℂ := factorPair ∘ F
  have hF : ContinuousAt F z := hc.prodMk continuousAt_const
  have hQ : ContinuousAt Q z :=
    ContinuousAt.comp (f := F) (g := factorPair) factorPair_continuous.continuousAt hF
  have hq : Q z ≠ 0 := by
    change factor6 (f z) (f z) ≠ 0
    rw [factor6_diag]
    exact mul_ne_zero (by norm_num) (pow_ne_zero _ hn)
  have hInv : ContinuousAt (fun w => (Q w)⁻¹) z := hQ.inv₀ hq
  have hlim : Tendsto (fun w => (Q w)⁻¹) (𝓝[{w : ℂ | w ≠ z}] z) (𝓝 ((Q z)⁻¹)) :=
    hInv.tendsto.mono_left nhdsWithin_le_nhds
  have hpow' : ∀ᶠ w in 𝓝[{w : ℂ | w ≠ z}] z, f w ^ 6 = w :=
    Filter.Eventually.filter_mono nhdsWithin_le_nhds hpow
  have hne : ∀ᶠ w in 𝓝[{w : ℂ | w ≠ z}] z, w ≠ z := self_mem_nhdsWithin
  have heq : (fun w => (Q w)⁻¹) =ᶠ[𝓝[{w : ℂ | w ≠ z}] z] slope f z := by
    filter_upwards [hpow', hne] with w hw hne'
    exact (slope_factor_inv hz hw hne').symm
  have h := Filter.Tendsto.congr' heq hlim
  change Tendsto (slope f z) (𝓝[{w : ℂ | w ≠ z}] z)
    (𝓝 ((factor6 (f z) (f z))⁻¹)) at h
  rw [factor6_diag] at h
  exact h

theorem root6_slope_limit {z : ℂ} (hz : z ∈ Complex.slitPlane) :
    Tendsto (slope root6 z) (𝓝[{w : ℂ | w ≠ z}] z) (𝓝 ((6 * root6 z^5)⁻¹)) := by
  apply sixthRoot_slope_limit (root6_continuousAt hz)
    (root6_pow z (Complex.mem_slitPlane_iff_arg.mp hz).2) _ (root6_ne z)
  filter_upwards [Complex.isOpen_slitPlane.mem_nhds hz] with w hw
  exact root6_pow w (Complex.mem_slitPlane_iff_arg.mp hw).2

def scaledDomain (a : ℂ) : Set ℂ := {w | w / a^6 ∈ Complex.slitPlane}

theorem scaledDomain_isOpen (a : ℂ) : IsOpen (scaledDomain a) :=
  Complex.isOpen_slitPlane.preimage (continuous_id.div_const _)

def scaledRoot (a w : ℂ) : ℂ := a * root6 (w / a^6)

theorem scaledRoot_ne {a : ℂ} (ha : a ≠ 0) (w : ℂ) : scaledRoot a w ≠ 0 :=
  mul_ne_zero ha (root6_ne _)

theorem scaledRoot_pow {a w : ℂ} (ha : a ≠ 0) (hw : w ∈ scaledDomain a) :
    scaledRoot a w ^ 6 = w := by
  unfold scaledRoot
  rw [mul_pow, root6_pow _ (Complex.mem_slitPlane_iff_arg.mp hw).2]
  field_simp [ha]

theorem scaledRoot_continuousOn (a : ℂ) :
    ContinuousOn (scaledRoot a) (scaledDomain a) := by
  have hratio : Continuous (fun w : ℂ => w / a^6) := continuous_id.div_const _
  have hlog : ContinuousOn (fun w : ℂ => Complex.log (w / a^6)) (scaledDomain a) :=
    hratio.continuousOn.clog (fun w hw => hw)
  have hexp : ContinuousOn (fun w : ℂ => Complex.exp (Complex.log (w / a^6) / 6))
      (scaledDomain a) := Complex.continuous_exp.comp_continuousOn (hlog.div_const 6)
  exact continuousOn_const.mul hexp

theorem scaledRoot_slope_limit {a w : ℂ} (ha : a ≠ 0) (hw : w ∈ scaledDomain a) :
    Tendsto (slope (scaledRoot a) w) (𝓝[{z : ℂ | z ≠ w}] w)
      (𝓝 ((6 * scaledRoot a w ^ 5)⁻¹)) := by
  have hc : ContinuousAt (scaledRoot a) w :=
    ((scaledRoot_continuousOn a) w hw).continuousAt ((scaledDomain_isOpen a).mem_nhds hw)
  apply sixthRoot_slope_limit hc (scaledRoot_pow ha hw) _ (scaledRoot_ne ha w)
  filter_upwards [(scaledDomain_isOpen a).mem_nhds hw] with z hz
  exact scaledRoot_pow ha hz

#print axioms slope_factor_inv
#print axioms sixthRoot_slope_limit
#print axioms root6_slope_limit
#print axioms scaledDomain_isOpen
#print axioms scaledRoot_pow
#print axioms scaledRoot_continuousOn
#print axioms scaledRoot_slope_limit
end
end WST.Hodge.FermatRootSlope
