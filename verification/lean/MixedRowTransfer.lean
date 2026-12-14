import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! Finite transfer at a common quotient. No analytic estimates are axioms here. -/
namespace MixedRowTransfer
open Finset

noncomputable def pair (x u y : ℝ) := -(x*y) / (|x|+u)

noncomputable def overlap (x y : ℝ) :=
  if x*y < 0 then min |x| |y| else (0:ℝ)

theorem magnitude {x b u y : ℝ} (hb : |b| ≤ u) :
    |x| - u - |x+b+y| ≤ overlap x y := by
  have hlow := (abs_le.mp hb).1
  have hupp := (abs_le.mp hb).2
  have he := le_abs_self (x+b+y)
  have hn := neg_le_abs (x+b+y)
  have hp := abs_nonneg (x+b+y)
  have hu := (abs_nonneg b).trans hb
  unfold overlap
  split
  · apply le_min
    · linarith
    · rcases le_total 0 x with hx | hx
      · rw [abs_of_nonneg hx]
        linarith [neg_le_abs y]
      · rw [abs_of_nonpos hx]
        linarith [le_abs_self y]
  · rename_i hs
    rcases le_total 0 x with hx | hx
    · rw [abs_of_nonneg hx]
      rcases hx.eq_or_lt with hx | hx
      · linarith
      · have hy : 0 ≤ y := le_of_not_gt (fun h => hs (mul_neg_of_pos_of_neg hx h))
        linarith
    · rw [abs_of_nonpos hx]
      rcases hx.eq_or_lt with hx | hx
      · linarith
      · have hy : y ≤ 0 := le_of_not_gt (fun h => hs (mul_neg_of_neg_of_pos hx h))
        linarith

theorem mixed {x b u y : ℝ} (hb : |b| ≤ u) :
    (|x| - u)/2 + (|x|-u)^2 / (2*(|x|+u)) - |x+b+y| ≤ pair x u y := by
  have hu : 0 ≤ u := (abs_nonneg b).trans hb
  have hx := abs_nonneg x
  have he := abs_nonneg (x+b+y)
  have he1 : x*(x+b+y) ≤ |x| * |x+b+y| := by
    rw [← abs_mul]
    exact le_abs_self _
  have hb1 : -(x*b) ≤ |x| * u := by
    have t := mul_le_mul_of_nonneg_left hb hx
    rw [← abs_mul] at t
    exact (neg_le_abs _).trans t
  unfold pair
  by_cases h : |x|+u = 0
  · rw [h]
    simp only [mul_zero, div_zero, add_zero]
    linarith
  have hpos : 0 < |x|+u := lt_of_le_of_ne (by positivity) (Ne.symm h)
  rw [le_div_iff₀ hpos]
  have hc : (|x|-u)^2/(2*(|x|+u)) * (|x|+u) = (|x|-u)^2/2 := by
    rw [div_mul_eq_div_div, div_mul_cancel₀ _ h]
  rw [sub_mul, add_mul, hc]
  nlinarith [sq_abs x, mul_nonneg hu he]

theorem weighted {α : Type*} (s : Finset α) (x b u y w : α → ℝ)
    (hw : ∀ a ∈ s, 0 ≤ w a) (hb : ∀ a ∈ s, |b a| ≤ u a) :
    (∑ a ∈ s, w a * (|x a| - u a - |x a + b a + y a|))
      ≤ ∑ a ∈ s, w a * overlap (x a) (y a) ∧
    (∑ a ∈ s, w a * ((|x a|-u a)/2 - |x a+b a+y a|))
      ≤ ∑ a ∈ s, w a * pair (x a) (u a) (y a) := by
  constructor
  · exact sum_le_sum fun a ha => mul_le_mul_of_nonneg_left
        (magnitude (y := y a) (x := x a) (hb a ha)) (hw a ha)
  · apply sum_le_sum
    intro a ha
    apply mul_le_mul_of_nonneg_left _ (hw a ha)
    have hu := (abs_nonneg _).trans (hb a ha)
    have hr : 0 ≤ (|x a|-u a)^2 / (2*(|x a|+u a)) := by positivity
    linarith [mixed (y := y a) (x := x a) (hb a ha)]

theorem constants :
    (0.0016738:ℝ) = 0.9795898 - 0.000016 - 0.9779 ∧
    (0.0008369:ℝ) = (0.9795898 - 0.000016 - 0.9779) / 2 := by
  norm_num

#print axioms magnitude
#print axioms mixed
#print axioms weighted
#print axioms constants
end MixedRowTransfer
