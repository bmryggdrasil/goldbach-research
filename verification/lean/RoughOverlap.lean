import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! Finite implications for two disjoint families at the same cofactor.
No distribution estimate is asserted in this file. -/
namespace RoughOverlap
open Finset

/-- Choice may depend on the row. -/
theorem select {ι : Type*} (s : Finset ι) (b p : ι → ℝ) (takeB : ι → Bool) :
    (∑ h ∈ s, b h) - (∑ h ∈ s, |b h - p h|) ≤
    ∑ h ∈ s, (if takeB h then b h else p h) := by
  rw [← sum_sub_distrib]
  apply sum_le_sum
  intro h hh
  split
  · exact sub_le_self _ (abs_nonneg _)
  · linarith [le_abs_self (b h - p h)]

theorem both {ι : Type*} (s : Finset ι) (b p : ι → ℝ) (takeB : ι → Bool)
    {odd even : ℝ}
    (ho : (∑ h ∈ s, (if takeB h then b h else p h)) ≤ odd)
    (he : (∑ h ∈ s, (if takeB h then p h else b h)) ≤ even) :
    (∑ h ∈ s, b h) - (∑ h ∈ s, |b h - p h|) ≤ min odd even := by
  apply le_min ((select s b p takeB).trans ho)
  apply le_trans _ he
  rw [← sum_sub_distrib]
  apply sum_le_sum
  intro h hh
  split
  · linarith [le_abs_self (b h - p h)]
  · exact sub_le_self _ (abs_nonneg _)

/-- On the prime side the weighting never exceeds the marks on h. -/
theorem ownWeight {v d a r : ℝ} (hv : 0 < v)
    (ha : 6/5*v ≤ a) (hd : 0 ≤ d) (hu : d ≤ 11/5*v) (hr : r ≤ 1/5) :
    r * (a + d) < a := by
  have h : 0 ≤ a + d := by linarith
  linarith [mul_le_mul_of_nonneg_right hr h]

theorem momentRatio {x : ℝ} (hx : 0 ≤ x) (hu : x ≤ 1/5) :
    21/11 ≤ (4+x)/(2+x) := by
  rw [le_div_iff₀ (by linarith : 0 < 2 + x)]
  linarith

theorem mass :
    (10/33:ℝ) * (21/11) * (1/50 - 1/750) = 98/9075 ∧
    (0.01079:ℝ) < 98/9075 := by norm_num

/-- This explicit finite version leaves room for the asymptotic errors. -/
theorem branch {m a w z g : ℝ} (hm : 0 < m)
    (ha : a ≤ 0.56146*m) (hw : 0.01079*a ≤ w)
    (hz : -(0.45*m) ≤ z)
    (hg : m+z-(a-2*w)-0.000006*m ≤ g) :
    0.00065*m < g := by linarith

#print axioms select
#print axioms both
#print axioms ownWeight
#print axioms momentRatio
#print axioms mass
#print axioms branch
end RoughOverlap
