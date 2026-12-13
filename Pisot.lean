import Mathlib.Algebra.BigOperators.Module
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Polynomial
import Mathlib.RingTheory.Algebraic.Defs

namespace Pisot

/-- Majoration du terme de la série par un terme géométrique. -/
theorem abs_sin_term_le (x y : ℝ) (n : ℕ) :
    |Real.sin (y * x ^ n)| ≤ |y| * |x| ^ n := by
  calc
    |Real.sin (y * x ^ n)| ≤ |y * x ^ n| := Real.abs_sin_le_abs
    _ = |y| * |x| ^ n := by rw [abs_mul, abs_pow]

#print axioms abs_sin_term_le

/-- La série des valeurs absolues converge pour tout `y` dès que `|x| < 1`. -/
theorem summable_abs_sin_of_abs_lt_one (x y : ℝ) (hx : |x| < 1) :
    Summable (fun n : ℕ => |Real.sin (y * x ^ n)|) := by
  apply Summable.of_nonneg_of_le (fun _ => abs_nonneg _) (abs_sin_term_le x y)
  exact (summable_geometric_of_lt_one (abs_nonneg x) hx).mul_left |y|

#print axioms summable_abs_sin_of_abs_lt_one

/-- Identité exacte pour le sinus d'une différence, avec les demi-angles `a` et `b`. -/
theorem sin_double_sub (a b : ℝ) :
    Real.sin (2 * (b - a)) = Real.sin (2 * b) - Real.sin (2 * a) +
      4 * Real.sin b * Real.sin a * Real.sin (b - a) := by
  rw [Real.sin_two_mul, Real.sin_sub_sin]
  rw [show (2 * b - 2 * a) / 2 = b - a by ring,
      show (2 * b + 2 * a) / 2 = b + a by ring]
  have h := Real.two_mul_sin_mul_sin b a
  linear_combination -2 * Real.sin (b - a) * h

#print axioms sin_double_sub

/-- Le reste après télescopage de deux sinus d'accroissements se factorise. -/
theorem sin_double_sub_pair (a b c : ℝ) :
    Real.sin (2 * (b - a)) + Real.sin (2 * (c - b)) -
      (Real.sin (2 * c) - Real.sin (2 * a)) =
        -4 * Real.sin (c - a) * Real.sin b * Real.sin (b - a - c) := by
  rw [Real.sin_add_sin, Real.sin_sub_sin]
  rw [show (2 * (b - a) + 2 * (c - b)) / 2 = c - a by ring,
      show (2 * (b - a) - 2 * (c - b)) / 2 = 2 * b - a - c by ring,
      show (2 * c - 2 * a) / 2 = c - a by ring,
      show (2 * c + 2 * a) / 2 = a + c by ring]
  rw [← mul_sub, Real.cos_sub_cos]
  rw [show (2 * b - a - c + (a + c)) / 2 = b by ring,
      show (2 * b - a - c - (a + c)) / 2 = b - a - c by ring]
  ring

#print axioms sin_double_sub_pair

/-- Somme des `2 * N` premiers sinus d'accroissements, factorisée par paires. -/
theorem sum_sin_double_sub_pairs (v : ℕ → ℝ) (N : ℕ) :
    (∑ n ∈ Finset.range (2 * N), Real.sin (2 * (v (n + 1) - v n))) =
      Real.sin (2 * v (2 * N)) - Real.sin (2 * v 0) -
        4 * (∑ n ∈ Finset.range N, Real.sin (v (2 * n + 2) - v (2 * n)) *
          Real.sin (v (2 * n + 1)) * Real.sin (v (2 * n + 1) - v (2 * n) - v (2 * n + 2))) := by
  induction N with
  | zero => simp
  | succ N ih =>
      rw [show 2 * (N + 1) = (2 * N + 1) + 1 by omega,
        Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ, ih]
      rw [show 2 * N + 1 + 1 = 2 * N + 2 by omega]
      linear_combination sin_double_sub_pair (v (2 * N)) (v (2 * N + 1)) (v (2 * N + 2))

#print axioms sum_sin_double_sub_pairs

/-- Le sinus d'une différence détermine le cosinus du second angle dans `K`
dès que le sinus du premier angle est non nul. -/
theorem cos_mem_of_sin_sub_mem (K : Subfield ℝ) (a b : ℝ)
    (hsa : Real.sin a ∈ K) (hca : Real.cos a ∈ K) (hsb : Real.sin b ∈ K)
    (hsub : Real.sin (b - a) ∈ K) (ha : Real.sin a ≠ 0) : Real.cos b ∈ K := by
  have hcos : Real.cos b = (Real.sin b * Real.cos a - Real.sin (b - a)) / Real.sin a := by
    rw [eq_div_iff ha, Real.sin_sub]
    ring
  rw [hcos]
  exact K.div_mem (K.sub_mem (K.mul_mem hsb hca) hsub) hsa

#print axioms cos_mem_of_sin_sub_mem

/-- Le sinus du double du premier angle peut servir à déterminer son cosinus
et celui du second angle dans le même sous-corps. -/
theorem sin_two_mul_mem_of_sin_sub_mem (K : Subfield ℝ) (a b : ℝ)
    (hsa : Real.sin a ∈ K) (hsb : Real.sin b ∈ K) (hsub : Real.sin (b - a) ∈ K)
    (hdouble : Real.sin (2 * a) ∈ K) (ha : Real.sin (2 * a) ≠ 0) :
    Real.sin (2 * b) ∈ K := by
  have hsa₀ : Real.sin a ≠ 0 := by
    intro hz
    exact ha (by simp [Real.sin_two_mul, hz])
  have hcos : Real.cos a = Real.sin (2 * a) / (2 * Real.sin a) := by
    rw [eq_div_iff (mul_ne_zero (by norm_num) hsa₀), Real.sin_two_mul]
    ring
  have htwo : (2 : ℝ) ∈ K := by simp
  have hca : Real.cos a ∈ K := by
    rw [hcos]
    exact K.div_mem hdouble (K.mul_mem htwo hsa)
  rw [Real.sin_two_mul]
  exact K.mul_mem (K.mul_mem htwo hsb) (cos_mem_of_sin_sub_mem K a b hsa hca hsb hsub hsa₀)

#print axioms sin_two_mul_mem_of_sin_sub_mem

/-- La formule du cosinus de la différence propage le sinus dans le corps
contenant les trois cosinus et le sinus du premier angle. -/
theorem sin_mem_of_cos_sub_mem (K : Subfield ℝ) (a b : ℝ)
    (hca : Real.cos a ∈ K) (hcb : Real.cos b ∈ K) (hsub : Real.cos (b - a) ∈ K)
    (hsa : Real.sin a ∈ K) (ha : Real.sin a ≠ 0) : Real.sin b ∈ K := by
  have hsin : Real.sin b = (Real.cos (b - a) - Real.cos b * Real.cos a) / Real.sin a := by
    rw [eq_div_iff ha, Real.cos_sub]
    ring
  rw [hsin]
  exact K.div_mem (K.sub_mem hsub (K.mul_mem hcb hca)) hsa

#print axioms sin_mem_of_cos_sub_mem

/-- Identité qui exprime le cosinus du premier angle à partir de trois sinus. -/
theorem two_mul_sin_mul_sin_sub_mul_cos (u v : ℝ) :
    2 * Real.sin v * Real.sin (v - u) * Real.cos u =
      Real.sin v ^ 2 + Real.sin (v - u) ^ 2 - Real.sin u ^ 2 := by
  rw [Real.sin_sub]
  linear_combination Real.sin v ^ 2 * (Real.sin_sq_add_cos_sq u) -
    Real.sin u ^ 2 * (Real.sin_sq_add_cos_sq v)

#print axioms two_mul_sin_mul_sin_sub_mul_cos

/-- Les sinus de `u`, de `v` et de `v - u` déterminent le cosinus de `u`
dans le même sous-corps si les deux derniers sinus sont non nuls. -/
theorem cos_mem_of_three_sines (K : Subfield ℝ) (u v : ℝ)
    (hsu : Real.sin u ∈ K) (hsv : Real.sin v ∈ K) (hsub : Real.sin (v - u) ∈ K)
    (hv : Real.sin v ≠ 0) (hvu : Real.sin (v - u) ≠ 0) : Real.cos u ∈ K := by
  have hden : 2 * Real.sin v * Real.sin (v - u) ≠ 0 :=
    mul_ne_zero (mul_ne_zero (by norm_num) hv) hvu
  have hcos : Real.cos u =
      (Real.sin v ^ 2 + Real.sin (v - u) ^ 2 - Real.sin u ^ 2) /
        (2 * Real.sin v * Real.sin (v - u)) := by
    rw [eq_div_iff hden, mul_comm (Real.cos u), two_mul_sin_mul_sin_sub_mul_cos]
  have htwo : (2 : ℝ) ∈ K := by simp
  rw [hcos]
  exact K.div_mem (K.sub_mem (K.add_mem (K.pow_mem hsv 2) (K.pow_mem hsub 2)) (K.pow_mem hsu 2))
    (K.mul_mem (K.mul_mem htwo hsv) hsub)

#print axioms cos_mem_of_three_sines

open Filter Topology

/-- Sur `[-1, 1]`, un écart de phases est au plus le double de l'écart de leurs sinus. -/
theorem abs_sub_le_two_mul_abs_sin_sub_sin (u v : ℝ) (hu : |u| ≤ 1) (hv : |v| ≤ 1) :
    |u - v| ≤ 2 * |Real.sin u - Real.sin v| := by
  wlog huv : v ≤ u generalizing u v
  · simpa only [abs_sub_comm v u, abs_sub_comm (Real.sin v) (Real.sin u)] using
      this v u hv hu (le_of_not_ge huv)
  have hderiv (x : ℝ) (hx : x ∈ interior (Set.Icc (-1 : ℝ) 1)) :
      (1 / 2 : ℝ) ≤ deriv Real.sin x := by
    have hx_closed : x ∈ Set.Icc (-1 : ℝ) 1 := interior_subset hx
    have hx_abs : |x| ≤ 1 := abs_le.mpr hx_closed
    have hx_sq : x ^ 2 ≤ 1 := by
      simpa only [sq_abs, one_pow] using pow_le_pow_left₀ (abs_nonneg x) hx_abs 2
    rw [Real.deriv_sin]
    linarith [Real.one_sub_sq_div_two_le_cos (x := x)]
  have hsin := (convex_Icc (-1 : ℝ) 1).mul_sub_le_image_sub_of_le_deriv
    Real.continuous_sin.continuousOn Real.differentiable_sin.differentiableOn hderiv
    v (abs_le.mp hv) u (abs_le.mp hu) huv
  calc
    |u - v| = u - v := abs_of_nonneg (sub_nonneg.mpr huv)
    _ ≤ 2 * (Real.sin u - Real.sin v) := by linarith
    _ ≤ 2 * |Real.sin u - Real.sin v| := mul_le_mul_of_nonneg_left (le_abs_self _) (by norm_num)

#print axioms abs_sub_le_two_mul_abs_sin_sub_sin

/-- La même borne s'applique à partir d'un certain rang pour deux phases tendant vers zéro. -/
theorem eventually_abs_sub_le_two_mul_abs_sin_sub_sin (u v : ℕ → ℝ)
    (hu : Tendsto u atTop (𝓝 0)) (hv : Tendsto v atTop (𝓝 0)) :
    ∀ᶠ n in atTop, |u n - v n| ≤ 2 * |Real.sin (u n) - Real.sin (v n)| := by
  have hIoo : Set.Ioo (-1 : ℝ) 1 ∈ 𝓝 0 := Ioo_mem_nhds (by norm_num) (by norm_num)
  filter_upwards [hu hIoo, hv hIoo] with n hun hvn
  exact abs_sub_le_two_mul_abs_sin_sub_sin (u n) (v n)
    (abs_le.mpr ⟨hun.1.le, hun.2.le⟩) (abs_le.mpr ⟨hvn.1.le, hvn.2.le⟩)

#print axioms eventually_abs_sub_le_two_mul_abs_sin_sub_sin

/-- Limites des sommes partielles ordinaires des sinus des accroissements et du
triple produit associé. Pour les erreurs d'arrondi, prendre `u n = π * r n`. -/
theorem tendsto_sum_sin_difference_iff (u : ℕ → ℝ)
    (hu : Tendsto u atTop (𝓝 0)) (L : ℝ) :
    Tendsto (fun N => ∑ n ∈ Finset.range N, Real.sin (2 * (u (n + 1) - u n)))
      atTop (𝓝 (4 * L - Real.sin (2 * u 0))) ↔
    Tendsto (fun N => ∑ n ∈ Finset.range N,
      Real.sin (u (n + 1)) * Real.sin (u n) * Real.sin (u (n + 1) - u n))
      atTop (𝓝 L) := by
  let T (N : ℕ) := ∑ n ∈ Finset.range N,
    Real.sin (u (n + 1)) * Real.sin (u n) * Real.sin (u (n + 1) - u n)
  have hsum (N : ℕ) :
      (∑ n ∈ Finset.range N, Real.sin (2 * (u (n + 1) - u n))) =
        Real.sin (2 * u N) - Real.sin (2 * u 0) + 4 * T N := by
    simp_rw [sin_double_sub, Finset.sum_add_distrib]
    rw [Finset.sum_range_sub (fun n => Real.sin (2 * u n))]
    simp [T, Finset.mul_sum, mul_assoc]
  have hend : Tendsto (fun N => Real.sin (2 * u N)) atTop (𝓝 0) := by
    simpa [Function.comp_def] using (Real.continuous_sin.tendsto (2 * 0)).comp (hu.const_mul 2)
  simp_rw [hsum]
  change _ ↔ Tendsto T atTop (𝓝 L)
  constructor
  · intro h
    have hh := ((h.sub hend).add_const (Real.sin (2 * u 0))).div_const 4
    have cancel (a b t : ℝ) : (a - b + 4 * t - a + b) / 4 = t := by ring
    have hL (b : ℝ) : (4 * L - b - 0 + b) / 4 = L := by ring
    simpa only [cancel, hL] using hh
  · intro h
    rw [show 4 * L - Real.sin (2 * u 0) = 0 - Real.sin (2 * u 0) + 4 * L by ring]
    exact (hend.sub_const (Real.sin (2 * u 0))).add (h.const_mul 4)

#print axioms tendsto_sum_sin_difference_iff

/-- Si les deux termes centraux ont des parités différentes, au moins un des
deux mineurs de Hankel consécutifs d'ordre deux est impair. -/
theorem odd_hankel_minor_of_ne_mod_two (a b c d : ℤ)
    (hbc : b % 2 ≠ c % 2) : Odd (a * c - b ^ 2) ∨ Odd (b * d - c ^ 2) := by
  rcases Int.emod_two_eq_zero_or_one b with hb | hb <;>
    rcases Int.emod_two_eq_zero_or_one c with hc | hc
  · exact (hbc (hb.trans hc.symm)).elim
  · exact Or.inr (((Int.even_iff.mpr hb).mul_right d).sub_odd (Int.odd_iff.mpr hc).pow)
  · exact Or.inl (((Int.even_iff.mpr hc).mul_left a).sub_odd (Int.odd_iff.mpr hb).pow)
  · exact (hbc (hb.trans hc.symm)).elim

#print axioms odd_hankel_minor_of_ne_mod_two

/-- Facteur réel `(-1)^a` associé à la parité d'un entier. -/
def paritySign (a : ℤ) : ℝ := if Even a then 1 else -1

private theorem abs_parity_sign_add (b c : ℤ) (s t : ℝ) :
    |paritySign c * t + paritySign b * s| =
      if b % 2 = c % 2 then |t + s| else |t - s| := by
  rcases Int.emod_two_eq_zero_or_one b with hb | hb <;>
    rcases Int.emod_two_eq_zero_or_one c with hc | hc
  · simp [paritySign, Int.even_iff, hb, hc]
  · simpa [paritySign, Int.even_iff, hb, hc, sub_eq_add_neg, add_comm] using abs_sub_comm s t
  · simp [paritySign, Int.even_iff, hb, hc, sub_eq_add_neg]
  · simp only [paritySign, Int.even_iff, hb, hc, one_ne_zero, ite_false, ite_true, neg_mul, one_mul]
    rw [← neg_add, abs_neg]

/-- Le changement de parité est contrôlé par les deux mineurs adjacents. -/
theorem abs_parity_sign_add_le_of_hankel_minors (a b c d : ℤ) (s t : ℝ) :
    |paritySign c * t + paritySign b * s| ≤ |t + s| +
      2 * (if Odd (a * c - b ^ 2) then |s| else 0) +
      2 * (if Odd (b * d - c ^ 2) then |t| else 0) := by
  have hnonneg (k : ℤ) (z : ℝ) : 0 ≤ (if Odd k then |z| else 0) := by
    split_ifs <;> positivity
  have hbound (v w : ℝ) : |v - w| ≤ |v + w| + 2 * |w| := by
    calc
      |v - w| = |(v + w) - 2 * w| := by ring_nf
      _ ≤ |v + w| + |2 * w| := abs_sub _ _
      _ = |v + w| + 2 * |w| := by rw [abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
  rw [abs_parity_sign_add]
  by_cases hbc : b % 2 = c % 2
  · rw [ite_eq_left hbc]
    linarith only [hnonneg (a * c - b ^ 2) s, hnonneg (b * d - c ^ 2) t]
  · rw [ite_eq_right hbc]
    rcases odd_hankel_minor_of_ne_mod_two a b c d hbc with hleft | hright
    · rw [ite_eq_left hleft]
      linarith only [hbound t s, hnonneg (b * d - c ^ 2) t]
    · rw [ite_eq_left hright, abs_sub_comm t s, add_comm t s]
      linarith only [hbound s t, hnonneg (a * c - b ^ 2) s]

#print axioms abs_parity_sign_add_le_of_hankel_minors

/-- Estimation quadratique avec un terme de correction pour chaque mineur
impair. -/
theorem sq_parity_sign_add_le_of_hankel_minors (a b c d : ℤ) (s t : ℝ) :
    (paritySign c * t + paritySign b * s) ^ 2 ≤ 3 * (t + s) ^ 2 +
      12 * (if Odd (a * c - b ^ 2) then s ^ 2 else 0) +
      12 * (if Odd (b * d - c ^ 2) then t ^ 2 else 0) := by
  have hsq (x y z : ℝ) : (x + 2 * y + 2 * z) ^ 2 ≤ 3 * x ^ 2 + 12 * y ^ 2 + 12 * z ^ 2 := by
    nlinarith only [sq_nonneg (x - 2 * y), sq_nonneg (x - 2 * z), sq_nonneg (2 * y - 2 * z)]
  have hbound := pow_le_pow_left₀ (abs_nonneg _) (abs_parity_sign_add_le_of_hankel_minors a b c d s t) 2
  rw [sq_abs] at hbound
  refine hbound.trans ((hsq _ _ _).trans_eq ?_)
  split_ifs <;> simp [sq_abs]

#print axioms sq_parity_sign_add_le_of_hankel_minors

/-- La sommabilité quadratique des écarts au pas `h` est préservée par les
facteurs de parité si l'énergie aux centres des mineurs impairs est finie. -/
theorem summable_sq_parity_sign_add_of_hankel_minors
    (a : ℕ → ℤ) (u : ℕ → ℝ) (h : ℕ) (η : ℝ) (hη : |η| = 1)
    (hu : Summable (fun n => (u (n + h) + η * u n) ^ 2))
    (hm : Summable (fun n =>
      if Odd (a n * a (n + h + h) - a (n + h) ^ 2) then u (n + h) ^ 2 else 0)) :
    Summable (fun n =>
      (paritySign (a (n + h)) * u (n + h) + η * (paritySign (a n) * u n)) ^ 2) := by
  have hηsq : η ^ 2 = 1 := by rw [← sq_abs, hη, one_pow]
  have huShift := (summable_nat_add_iff h).mpr hu
  have hmShift := (summable_nat_add_iff h).mpr hm
  apply (summable_nat_add_iff h).mp
  refine Summable.of_nonneg_of_le (fun _ => sq_nonneg _) ?_
    (((huShift.mul_left 3).add (hm.mul_left 12)).add (hmShift.mul_left 12))
  intro n
  simpa only [mul_pow, hηsq, one_mul, mul_left_comm (paritySign (a (n + h))) η] using
    sq_parity_sign_add_le_of_hankel_minors (a n) (a (n + h)) (a (n + h + h))
      (a (n + h + h + h)) (η * u (n + h)) (u (n + h + h))

#print axioms summable_sq_parity_sign_add_of_hankel_minors

/-- Le mineur d'ordre deux s'exprime linéairement en fonction des deux
différences entre termes successifs et de raison `t`. -/
theorem hankel_minor_eq_of_step (a b c t u v w : ℝ)
    (hab : b - t * a = t * u - v) (hbc : c - t * b = t * v - w) :
    a * c - b ^ 2 = a * (t * v - w) - b * (t * u - v) := by
  rw [← hab, ← hbc]
  ring

#print axioms hankel_minor_eq_of_step

/-- Si le module du premier reste domine les deux suivants et que le rapport
`b / a` est suffisamment grand, le mineur a le signe opposé au premier reste. -/
theorem mul_hankel_minor_neg_of_ratio_gt (a b c t u v w : ℝ)
    (ha : 0 < a) (hb : 0 < b) (ht : 1 < t) (hu : u ≠ 0)
    (hv : |v| ≤ |u|) (hw : |w| ≤ |u|) (hratio : (t + 1) / (t - 1) < b / a)
    (hab : b - t * a = t * u - v) (hbc : c - t * b = t * v - w) :
    u * (a * c - b ^ 2) < 0 := by
  have hratio' : a * (t + 1) < b * (t - 1) := by
    rw [mul_comm a]
    exact (div_lt_div_iff₀ (sub_pos.mpr ht) ha).mp hratio
  have hprod (z : ℝ) (hz : |z| ≤ |u|) : |u * z| ≤ u ^ 2 := by
    calc
      |u * z| = |u| * |z| := abs_mul _ _
      _ ≤ |u| * |u| := mul_le_mul_of_nonneg_left hz (abs_nonneg _)
      _ = u ^ 2 := by rw [abs_mul_abs_self, pow_two]
  have huv := (le_abs_self (u * v)).trans (hprod v hv)
  have huw := (neg_le_neg (hprod w hw)).trans (neg_abs_le (u * w))
  have hstep₁ : (t - 1) * u ^ 2 ≤ u * (t * u - v) := by
    nlinarith only [huv]
  have hstep₂ : u * (t * v - w) ≤ (t + 1) * u ^ 2 := by
    have ht₀ : 0 ≤ t := by linarith
    nlinarith only [mul_le_mul_of_nonneg_left huv ht₀, huw]
  rw [hankel_minor_eq_of_step a b c t u v w hab hbc]
  calc
    _ = a * (u * (t * v - w)) - b * (u * (t * u - v)) := by ring
    _ ≤ a * ((t + 1) * u ^ 2) - b * ((t - 1) * u ^ 2) :=
      sub_le_sub (mul_le_mul_of_nonneg_left hstep₂ ha.le)
        (mul_le_mul_of_nonneg_left hstep₁ hb.le)
    _ = (a * (t + 1) - b * (t - 1)) * u ^ 2 := by ring
    _ < 0 := mul_neg_of_neg_of_pos (sub_neg.mpr hratio') (sq_pos_of_ne_zero hu)

#print axioms mul_hankel_minor_neg_of_ratio_gt

/-- Écart exact entre l'entier au rang `n + 2*h` et le quotient quadratique
des deux entiers précédents dans la progression de pas `h`. -/
theorem rounding_innovation (θ c : ℝ) (a : ℕ → ℤ) (r : ℕ → ℝ)
    (horbit : ∀ j, c * θ ^ j = (a j : ℝ) + r j)
    (n h : ℕ) (ha : a n ≠ 0) :
    (a (n + 2 * h) : ℝ) - (a (n + h) : ℝ) ^ 2 / (a n : ℝ) =
      -(r (n + 2 * h) - 2 * θ ^ h * r (n + h) + (θ ^ h) ^ 2 * r n) -
        (θ ^ h * r n - r (n + h)) ^ 2 / (a n : ℝ) := by
  have step (j : ℕ) :
      (a (j + h) : ℝ) = θ ^ h * ((a j : ℝ) + r j) - r (j + h) := by
    apply eq_sub_iff_add_eq.mpr
    rw [← horbit, ← horbit, pow_add]
    ring
  rw [show n + 2 * h = n + h + h by omega, step (n + h), step n]
  have hq : (a n : ℝ) ≠ 0 := by exact_mod_cast ha
  field_simp [hq]
  ring

#print axioms rounding_innovation

/-- Trois approximations d'une progression géométrique contrôlent le terme
suivant prédit par le quotient quadratique. -/
theorem abs_rounding_innovation_le (θ t a b c ρ : ℝ) (ha : a ≠ 0)
    (h₀ : |a - t| ≤ ρ) (h₁ : |b - θ * t| ≤ ρ) (h₂ : |c - θ ^ 2 * t| ≤ ρ) :
    |c - b ^ 2 / a| ≤ (1 + |b / a|) * (1 + |θ|) * ρ := by
  have step (s u v : ℝ) (hu : |u - s| ≤ ρ) (hv : |v - θ * s| ≤ ρ) :
      |v - θ * u| ≤ (1 + |θ|) * ρ := by
    calc
      |v - θ * u| ≤ |v - θ * s| + |θ * s - θ * u| := abs_sub_le _ _ _
      _ = |v - θ * s| + |θ| * |u - s| := by rw [← mul_sub, abs_mul, abs_sub_comm s u]
      _ ≤ ρ + |θ| * ρ := add_le_add hv (mul_le_mul_of_nonneg_left hu (abs_nonneg _))
      _ = (1 + |θ|) * ρ := by ring
  have hbc := step (θ * t) b c h₁ (by simpa [pow_two, mul_assoc] using h₂)
  have hab : |θ * a - b| ≤ (1 + |θ|) * ρ := by
    rw [abs_sub_comm]
    exact step t a b h₀ h₁
  calc
    |c - b ^ 2 / a| = |(c - θ * b) + (b / a) * (θ * a - b)| := by
      congr 1
      field_simp [ha]
      ring
    _ ≤ |c - θ * b| + |(b / a) * (θ * a - b)| := abs_add_le _ _
    _ = |c - θ * b| + |b / a| * |θ * a - b| := by rw [abs_mul]
    _ ≤ (1 + |θ|) * ρ + |b / a| * ((1 + |θ|) * ρ) :=
      add_le_add hbc (mul_le_mul_of_nonneg_left hab (abs_nonneg _))
    _ = (1 + |b / a|) * (1 + |θ|) * ρ := by ring

#print axioms abs_rounding_innovation_le

/-- À tout pas fixé, l'écart du quotient quadratique à l'entier suivant
tend vers zéro lorsque les restes de l'orbite tendent vers zéro. -/
theorem tendsto_rounding_innovation (θ c : ℝ) (a : ℕ → ℤ) (r : ℕ → ℝ)
    (hθ : 1 < θ) (hc : c ≠ 0) (horbit : ∀ j, c * θ ^ j = (a j : ℝ) + r j)
    (hr : Tendsto r atTop (𝓝 0)) (h : ℕ) :
    Tendsto (fun n => (a (n + 2 * h) : ℝ) - (a (n + h) : ℝ) ^ 2 / (a n : ℝ))
      atTop (𝓝 0) := by
  have hpow := tendsto_pow_atTop_atTop_of_one_lt hθ
  have hθ0 : θ ≠ 0 := by linarith
  have hratio (n : ℕ) : (a n : ℝ) / θ ^ n = c - r n / θ ^ n := by
    apply eq_sub_iff_add_eq.mpr
    rw [← add_div, ← horbit, mul_div_cancel_right₀ _ (pow_ne_zero _ hθ0)]
  have hnorm : Tendsto (fun n => (a n : ℝ) / θ ^ n) atTop (𝓝 c) := by
    simp_rw [hratio]
    simpa using tendsto_const_nhds.sub (hr.div_atTop hpow)
  have ha : ∀ᶠ n in atTop, a n ≠ 0 := by
    filter_upwards [hnorm.eventually_ne hc] with n hn
    intro hz
    exact hn (by simp [hz])
  have hinv : Tendsto (fun n => (a n : ℝ)⁻¹) atTop (𝓝 0) := by
    simpa [div_eq_mul_inv, mul_assoc, mul_comm, mul_left_comm, hθ0] using
      (hnorm.inv₀ hc).mul hpow.inv_tendsto_atTop
  have hshift (k : ℕ) : Tendsto (fun n => r (n + k)) atTop (𝓝 0) :=
    hr.comp (tendsto_add_atTop_nat k)
  have hquad : Tendsto (fun n => (θ ^ h * r n - r (n + h)) ^ 2 / (a n : ℝ))
      atTop (𝓝 0) := by
    simpa [div_eq_mul_inv] using (((hr.const_mul (θ ^ h)).sub (hshift h)).pow 2).mul hinv
  have hlinear := (((hshift (2 * h)).sub ((hshift h).const_mul (2 * θ ^ h))).add
    (hr.const_mul ((θ ^ h) ^ 2))).neg
  apply Tendsto.congr' (ha.mono fun n hn => (rounding_innovation θ c a r horbit n h hn).symm)
  simpa using hlinear.sub hquad

#print axioms tendsto_rounding_innovation

private theorem collision_phase (A B : ℝ) (h : |Real.sin A| = |Real.sin B|) :
    ∃ s m : ℚ, s ≠ 0 ∧ B + (s : ℝ) * A = (m : ℝ) * Real.pi := by
  have hcos : Real.cos (2 * A) = Real.cos (2 * B) := by
    rw [Real.cos_two_mul_eq_one_sub, Real.cos_two_mul_eq_one_sub,
      ← sq_abs (Real.sin A), ← sq_abs (Real.sin B), h]
  obtain ⟨k, hk | hk⟩ := Real.cos_eq_cos_iff.mp hcos
  · refine ⟨-1, k, by norm_num, ?_⟩
    push_cast
    linarith
  · refine ⟨1, k, by norm_num, ?_⟩
    push_cast
    linarith

open Polynomial in
/-- À ordonnée non nulle et abscisse transcendante, il y a au plus une paire
d'indices distincts pour laquelle les sinus ont la même valeur absolue. -/
theorem unique_abs_sin_collision {x y : ℝ} (hx : Transcendental ℚ x) (hy : y ≠ 0)
    {i j k l : ℕ} (hij : i < j) (hkl : k < l)
    (h₁ : |Real.sin (y * x ^ i)| = |Real.sin (y * x ^ j)|)
    (h₂ : |Real.sin (y * x ^ k)| = |Real.sin (y * x ^ l)|) : i = k ∧ j = l := by
  let P (i j : ℕ) (s : ℚ) : ℚ[X] := monomial j 1 + monomial i s
  have phase {i j : ℕ} (hij : i < j)
      (h : |Real.sin (y * x ^ i)| = |Real.sin (y * x ^ j)|) :
      ∃ s m : ℚ, s ≠ 0 ∧ m ≠ 0 ∧ y * aeval x (P i j s) = (m : ℝ) * Real.pi := by
    obtain ⟨s, m, hs, hm⟩ := collision_phase _ _ h
    have hval : y * aeval x (P i j s) = (m : ℝ) * Real.pi := by
      simp [P, aeval_monomial]
      linear_combination hm
    refine ⟨s, m, hs, ?_, hval⟩
    intro hm0
    have hz := (mul_eq_zero.mp (by simpa [hm0] using hval :
      y * aeval x (P i j s) = 0)).resolve_left hy
    have hp := transcendental_iff.mp hx (P i j s) hz
    have := congrArg (fun p : ℚ[X] => p.coeff j) hp
    simp [P, coeff_monomial, hij.ne] at this
  obtain ⟨s, m, hs, hm, hp⟩ := phase hij h₁
  obtain ⟨t, v, ht, hv, hq⟩ := phase hkl h₂
  have heq : C v * P i j s = C m * P k l t := by
    apply sub_eq_zero.mp
    apply transcendental_iff.mp hx
    rw [map_sub, sub_eq_zero, map_mul, map_mul, aeval_C, aeval_C]
    simp only [eq_ratCast]
    apply mul_left_cancel₀ hy
    linear_combination (v : ℝ) * hp - (m : ℝ) * hq
  have coeff (d : ℕ) := congrArg (fun p : ℚ[X] => p.coeff d) heq
  simp only [P, coeff_C_mul, coeff_add, coeff_monomial] at coeff
  have hjl : j = l := by
    rcases lt_trichotomy j l with h | h | h
    · have := coeff l
      simp [h.ne, (hij.trans h).ne, hkl.ne] at this
      exact (hm this.symm).elim
    · exact h
    · have := coeff j
      simp [h.ne, (hkl.trans h).ne, hij.ne, hv] at this
  refine ⟨?_, hjl⟩
  subst l
  by_contra hne
  have := coeff i
  simp [hij.ne', Ne.symm hne, hs, hv] at this

#print axioms unique_abs_sin_collision

/-- La différence télescopique approche le sinus d'un accroissement même si
les deux arguments sont de signes opposés et de modules très voisins. -/
theorem abs_sin_sub_remainder_le_cube_variation (a b : ℝ) :
    |Real.sin (b - a) - (Real.sin (2 * b) - Real.sin (2 * a)) / 2| ≤
      (2 / 3 : ℝ) * abs (|b| ^ 3 - |a| ^ 3) := by
  have hid : Real.sin (b - a) - (Real.sin (2 * b) - Real.sin (2 * a)) / 2 =
      Real.sin (b - a) * (1 - Real.cos (b + a)) := by
    rw [Real.sin_sub_sin,
      show (2 * b - 2 * a) / 2 = b - a by ring, show (2 * b + 2 * a) / 2 = b + a by ring]
    ring
  have hprod : |b - a| * |b + a| = abs (|b| - |a|) * (|b| + |a|) := by
    calc
      |b - a| * |b + a| = |b ^ 2 - a ^ 2| := by rw [← abs_mul]; congr 1; ring
      _ = abs ((|b| - |a|) * (|b| + |a|)) := by
        congr 1
        rw [sub_mul, mul_add, mul_add, ← sq, ← sq, sq_abs, sq_abs]
        ring
      _ = _ := by rw [abs_mul, abs_of_nonneg (add_nonneg (abs_nonneg b) (abs_nonneg a))]
  have hcubes : abs (|b| ^ 3 - |a| ^ 3) =
      abs (|b| - |a|) * (|b| ^ 2 + |b| * |a| + |a| ^ 2) := by
    rw [show |b| ^ 3 - |a| ^ 3 = (|b| - |a|) * (|b| ^ 2 + |b| * |a| + |a| ^ 2) by ring,
      abs_mul, abs_of_nonneg (by positivity : 0 ≤ |b| ^ 2 + |b| * |a| + |a| ^ 2)]
  have hcos : |1 - Real.cos (b + a)| ≤ |b + a| ^ 2 / 2 := by
    rw [abs_of_nonneg (sub_nonneg.mpr (Real.cos_le_one _)), sq_abs]
    linarith [Real.one_sub_sq_div_two_le_cos (x := b + a)]
  rw [hid, abs_mul, hcubes]
  calc
    _ ≤ |b - a| * (|b + a| ^ 2 / 2) :=
      mul_le_mul Real.abs_sin_le_abs hcos (abs_nonneg _) (abs_nonneg _)
    _ = (abs (|b| - |a|) * (|b| + |a|)) * |b + a| / 2 := by rw [← hprod]; ring
    _ ≤ abs (|b| - |a|) * ((|b| + |a|) ^ 2 / 2) := by
      calc
        _ ≤ (abs (|b| - |a|) * (|b| + |a|)) * (|b| + |a|) / 2 := by
          gcongr
          exact abs_add_le b a
        _ = _ := by ring
    _ ≤ _ := by
      rw [mul_comm (2 / 3 : ℝ), mul_assoc]
      apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
      nlinarith [sq_nonneg (|b| - |a|)]

#print axioms abs_sin_sub_remainder_le_cube_variation

/-- Erreur produite par le déplacement du centre après soustraction de sa partie linéaire. -/
theorem abs_sin_add_sub_sin_sub_le (a b : ℝ) :
    |Real.sin (a + b) - Real.sin a - b| ≤ |b| * (|a| + |b|) ^ 2 / 2 := by
  let f (t : ℝ) := Real.sin (a + t * b) - t * b
  have hder (t : ℝ) : HasDerivAt f ((Real.cos (a + t * b) - 1) * b) t := by
    have hb := (hasDerivAt_id t).mul_const b
    simpa only [f, id_eq, one_mul, sub_mul, Pi.sub_apply, Function.comp_def] using
      (((hb.const_add a).sin).fun_sub hb)
  have h := norm_image_sub_le_of_norm_deriv_le_segment_01'
    (f := f) (fun t _ => (hder t).hasDerivWithinAt)
    (C := |b| * (|a| + |b|) ^ 2 / 2) (by
      intro t ht
      rw [Real.norm_eq_abs, abs_mul, abs_of_nonpos (sub_nonpos.mpr (Real.cos_le_one _))]
      have hcos : -(Real.cos (a + t * b) - 1) ≤ |a + t * b| ^ 2 / 2 := by
        rw [sq_abs]
        linarith [Real.one_sub_sq_div_two_le_cos (x := a + t * b)]
      have hab : |a + t * b| ≤ |a| + |b| := by
        calc
          _ ≤ |a| + |t * b| := abs_add_le _ _
          _ ≤ _ := by
            rw [abs_mul, abs_of_nonneg ht.1]
            exact add_le_add_right (mul_le_of_le_one_left (abs_nonneg b) ht.2.le) _
      calc
        _ ≤ (|a + t * b| ^ 2 / 2) * |b| :=
          mul_le_mul_of_nonneg_right hcos (abs_nonneg b)
        _ ≤ ((|a| + |b|) ^ 2 / 2) * |b| := by gcongr
        _ = _ := by ring)
  simpa [f, Real.norm_eq_abs, sub_right_comm] using h

#print axioms abs_sin_add_sub_sin_sub_le

/-- Convergence ordinaire des sinus des accroissements d'une suite écrite comme
un reste centré et un centre mobile. Le déplacement du centre est pondéré par
le carré de l'amplitude des accroissements. -/
theorem converges_sin_increments_of_moving_center (w c : ℕ → ℝ)
    (hw : Tendsto w atTop (𝓝 0)) (hc : Tendsto c atTop (𝓝 0))
    (hvar : Summable (fun n : ℕ => abs (|w (n + 1)| ^ 3 - |w n| ^ 3)))
    (hmove : Summable (fun n : ℕ => |c (n + 1) - c n| *
      (|w (n + 1) - w n| + |c (n + 1) - c n|) ^ 2)) :
    ∃ L : ℝ, Tendsto (fun N => ∑ n ∈ Finset.range N,
      Real.sin ((w (n + 1) + c (n + 1)) - (w n + c n))) atTop (𝓝 L) := by
  let dw (n : ℕ) := w (n + 1) - w n
  let dc (n : ℕ) := c (n + 1) - c n
  let v (n : ℕ) := Real.sin (2 * w n) / 2 + c n
  let e (n : ℕ) := Real.sin (dw n + dc n) - Real.sin (dw n) - dc n
  let g (n : ℕ) := Real.sin (dw n) -
    (Real.sin (2 * w (n + 1)) - Real.sin (2 * w n)) / 2
  have he : Summable e := by
    apply (hmove.mul_left (1 / 2 : ℝ)).of_norm_bounded
    intro n
    rw [Real.norm_eq_abs]
    exact (abs_sin_add_sub_sin_sub_le (dw n) (dc n)).trans_eq (by dsimp [dw, dc]; ring)
  have hg : Summable g := by
    apply (hvar.mul_left (2 / 3 : ℝ)).of_norm_bounded
    intro n
    exact abs_sin_sub_remainder_le_cube_variation (w n) (w (n + 1))
  have hsum (N : ℕ) : (∑ n ∈ Finset.range N,
      Real.sin ((w (n + 1) + c (n + 1)) - (w n + c n))) =
      (v N - v 0) + ∑ n ∈ Finset.range N, (e n + g n) := by
    rw [← Finset.sum_range_sub v N, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro n _
    dsimp [e, g, dw, dc, v]
    rw [show (w (n + 1) + c (n + 1)) - (w n + c n) =
        (w (n + 1) - w n) + (c (n + 1) - c n) by ring]
    ring
  have h₂ : Tendsto (fun n => 2 * w n) atTop (𝓝 0) := by simpa using hw.const_mul 2
  have hv : Tendsto v atTop (𝓝 0) := by
    simpa [v, Function.comp_def] using
      (((Real.continuous_sin.tendsto 0).comp h₂).div_const 2).add hc
  refine ⟨(0 - v 0) + ∑' n, (e n + g n), ?_⟩
  simp_rw [hsum]
  exact (hv.sub_const (v 0)).add (he.add hg).hasSum.tendsto_sum_nat

#print axioms converges_sin_increments_of_moving_center

private theorem sin_shifted_ordinate_eq (x c : ℝ) (k : ℕ → ℤ) (r : ℕ → ℝ)
    (horbit : ∀ n, c * x ^ n = (k n : ℝ) + r n) (n : ℕ) :
    Real.sin ((2 * Real.pi * c * (x - 1)) * x ^ n) =
      Real.sin (2 * Real.pi * (r (n + 1) - r n)) := by
  have hnext := horbit (n + 1)
  rw [pow_succ] at hnext
  have harg : (2 * Real.pi * c * (x - 1)) * x ^ n =
      2 * Real.pi * (r (n + 1) - r n) +
      ((k (n + 1) - k n : ℤ) : ℝ) * (2 * Real.pi) := by
    push_cast
    linear_combination 2 * Real.pi * (hnext - horbit n)
  rw [harg, Real.sin_add_int_mul_two_pi]

/-- Pour tout facteur réel `t`, la sommabilité absolue des produits par paires
des restes entraîne la convergence des sinus des accroissements dans l'ordre naturel. -/
theorem converges_sin_increments_of_summable_pair_products (r : ℕ → ℝ) (t : ℝ)
    (hr : Tendsto r atTop (𝓝 0))
    (hprod : Summable (fun n : ℕ => |(r (2 * n + 2) - r (2 * n)) *
      r (2 * n + 1) * (r (2 * n + 1) - r (2 * n) - r (2 * n + 2))|)) :
    ∃ L : ℝ, Tendsto (fun N => ∑ n ∈ Finset.range N,
      Real.sin (t * (r (n + 1) - r n))) atTop (𝓝 L) := by
  let v (n : ℕ) := (t / 2) * r n
  let f (n : ℕ) := Real.sin (2 * (v (n + 1) - v n))
  let p (n : ℕ) := Real.sin (v (2 * n + 2) - v (2 * n)) *
    Real.sin (v (2 * n + 1)) * Real.sin (v (2 * n + 1) - v (2 * n) - v (2 * n + 2))
  let S (N : ℕ) := ∑ n ∈ Finset.range N, f n
  let L := (0 - Real.sin (2 * v 0)) - 4 * ∑' n, p n
  have hp : Summable p := by
    apply (hprod.mul_left (|t / 2| ^ 3)).of_norm_bounded
    intro n
    rw [Real.norm_eq_abs]
    calc
      |p n| ≤ |v (2 * n + 2) - v (2 * n)| * |v (2 * n + 1)| *
          |v (2 * n + 1) - v (2 * n) - v (2 * n + 2)| := by
        simp only [p, abs_mul]
        exact mul_le_mul
          (mul_le_mul Real.abs_sin_le_abs Real.abs_sin_le_abs (abs_nonneg _) (abs_nonneg _))
          Real.abs_sin_le_abs (abs_nonneg _) (mul_nonneg (abs_nonneg _) (abs_nonneg _))
      _ = _ := by
        dsimp only [v]
        rw [← mul_sub, ← mul_sub, ← mul_sub]
        simp only [abs_mul]
        ring
  have hv : Tendsto v atTop (𝓝 0) := by simpa [v] using hr.const_mul (t / 2)
  have hindex : Tendsto (fun n : ℕ => 2 * n) atTop atTop := by
    refine tendsto_atTop.2 fun m => eventually_atTop.2 ⟨m, fun n hn => ?_⟩
    omega
  have hdouble : Tendsto (fun n => 2 * v n) atTop (𝓝 0) := by
    simpa using hv.const_mul 2
  have hboundary : Tendsto (fun n => Real.sin (2 * v (2 * n))) atTop (𝓝 0) := by
    simpa only [Function.comp_def, Real.sin_zero] using
      (Real.continuous_sin.tendsto 0).comp (hdouble.comp hindex)
  have heven : Tendsto (fun n => S (2 * n)) atTop (𝓝 L) := by
    have hsum (N : ℕ) : S (2 * N) =
        Real.sin (2 * v (2 * N)) - Real.sin (2 * v 0) - 4 * ∑ n ∈ Finset.range N, p n :=
      sum_sin_double_sub_pairs v N
    simp_rw [hsum]
    exact (hboundary.sub_const _).sub (hp.hasSum.tendsto_sum_nat.const_mul 4)
  have hdiff : Tendsto (fun n => v (n + 1) - v n) atTop (𝓝 0) := by
    simpa only [Function.comp_def, sub_zero] using (hv.comp (tendsto_add_atTop_nat 1)).sub hv
  have hf : Tendsto f atTop (𝓝 0) := by
    have h : Tendsto (fun n => 2 * (v (n + 1) - v n)) atTop (𝓝 0) := by
      simpa using hdiff.const_mul 2
    simpa only [f, Function.comp_def, Real.sin_zero] using (Real.continuous_sin.tendsto 0).comp h
  have hodd : Tendsto (fun n => S (2 * n + 1)) atTop (𝓝 L) := by
    simpa only [S, Finset.sum_range_succ, Function.comp_def, add_zero] using
      heven.add (hf.comp hindex)
  have hphase (n : ℕ) : f n = Real.sin (t * (r (n + 1) - r n)) := by
    dsimp only [f, v]
    congr 1
    ring
  refine ⟨L, ?_⟩
  simp_rw [← hphase]
  change Tendsto S atTop (𝓝 L)
  refine tendsto_iff_eventually.2 fun s hs => ?_
  obtain ⟨Ne, hNe⟩ := eventually_atTop.1 (heven.eventually hs)
  obtain ⟨No, hNo⟩ := eventually_atTop.1 (hodd.eventually hs)
  refine eventually_atTop.2 ⟨2 * max Ne No, fun N hN => ?_⟩
  have hNe' : Ne ≤ N / 2 := by omega
  have hNo' : No ≤ N / 2 := by omega
  have hparity : N = 2 * (N / 2) ∨ N = 2 * (N / 2) + 1 := by omega
  rcases hparity with h | h
  · rw [h]
    exact hNe (N / 2) hNe'
  · rw [h]
    exact hNo (N / 2) hNo'

#print axioms converges_sin_increments_of_summable_pair_products

/-- Le critère par paires donne la convergence ordinaire aux multiples entiers
de l'ordonnée décalée, pour une base réelle de signe quelconque. -/
theorem converges_at_shifted_ordinate_of_summable_pair_products (x c : ℝ) (m : ℤ)
    (k : ℕ → ℤ) (r : ℕ → ℝ)
    (horbit : ∀ n, c * x ^ n = (k n : ℝ) + r n) (hr : Tendsto r atTop (𝓝 0))
    (hprod : Summable (fun n : ℕ => |(r (2 * n + 2) - r (2 * n)) *
      r (2 * n + 1) * (r (2 * n + 1) - r (2 * n) - r (2 * n + 2))|)) :
    ∃ L : ℝ, Tendsto (fun N => ∑ n ∈ Finset.range N,
      Real.sin ((2 * Real.pi * ((m : ℝ) * c) * (x - 1)) * x ^ n)) atTop (𝓝 L) := by
  have horbit' (n : ℕ) : ((m : ℝ) * c) * x ^ n =
      ((m * k n : ℤ) : ℝ) + (m : ℝ) * r n := by
    push_cast
    linear_combination (m : ℝ) * horbit n
  have hphase (n : ℕ) :
      Real.sin ((2 * Real.pi * ((m : ℝ) * c) * (x - 1)) * x ^ n) =
        Real.sin ((2 * Real.pi * (m : ℝ)) * (r (n + 1) - r n)) := by
    rw [sin_shifted_ordinate_eq x ((m : ℝ) * c) (fun n => m * k n)
      (fun n => (m : ℝ) * r n) horbit' n]
    congr 1
    ring
  simp_rw [hphase]
  exact converges_sin_increments_of_summable_pair_products r (2 * Real.pi * (m : ℝ)) hr hprod

#print axioms converges_at_shifted_ordinate_of_summable_pair_products

/-- À l'ordonnée `2πc(x-1)`, la série converge dans son ordre naturel
si les restes tendent vers zéro et que les cubes de leurs accroissements
en valeur absolue sont sommables. -/
theorem converges_at_shifted_ordinate_of_summable_cube (x c : ℝ) (k : ℕ → ℤ) (r : ℕ → ℝ)
    (horbit : ∀ n, c * x ^ n = (k n : ℝ) + r n) (hr : Tendsto r atTop (𝓝 0))
    (hcube : Summable (fun n : ℕ => |r (n + 1) - r n| ^ 3)) :
    ∃ L : ℝ, Tendsto (fun N => ∑ n ∈ Finset.range N,
      Real.sin ((2 * Real.pi * c * (x - 1)) * x ^ n)) atTop (𝓝 L) := by
  let T := 2 * Real.pi
  let h (n : ℕ) := r (n + 1) - r n
  let e (n : ℕ) := T * h n - Real.sin (T * h n)
  have he : Summable e := by
    apply (hcube.mul_left (|T| ^ 3 / 6)).of_norm_bounded
    intro n
    calc
      ‖e n‖ = |T * h n - Real.sin (T * h n)| := Real.norm_eq_abs _
      _ ≤ |T * h n| ^ 3 / 6 := Real.abs_sub_sin_le _
      _ = (|T| ^ 3 / 6) * |h n| ^ 3 := by rw [abs_mul, mul_pow]; ring
  have phase (n : ℕ) :
      Real.sin ((2 * Real.pi * c * (x - 1)) * x ^ n) = Real.sin (T * h n) :=
    sin_shifted_ordinate_eq x c k r horbit n
  have hsum (N : ℕ) : (∑ n ∈ Finset.range N, Real.sin ((2 * Real.pi * c * (x - 1)) * x ^ n)) =
      T * (r N - r 0) - ∑ n ∈ Finset.range N, e n := by
    rw [← Finset.sum_range_sub r N, Finset.mul_sum, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro n _
    rw [phase]
    dsimp [e, h]
    ring
  refine ⟨T * (0 - r 0) - ∑' n, e n, ?_⟩
  simp_rw [hsum]
  exact ((hr.sub_const (r 0)).const_mul T).sub he.hasSum.tendsto_sum_nat

#print axioms converges_at_shifted_ordinate_of_summable_cube

/-- À l'ordonnée décalée, la variation finie de la suite des modules au cube
suffit à la convergence ordinaire, quels que soient les signes des restes. -/
theorem converges_at_shifted_ordinate_of_cube_variation (x c : ℝ) (k : ℕ → ℤ) (r : ℕ → ℝ)
    (horbit : ∀ n, c * x ^ n = (k n : ℝ) + r n) (hr : Tendsto r atTop (𝓝 0))
    (hvar : Summable (fun n : ℕ => abs (|r (n + 1)| ^ 3 - |r n| ^ 3))) :
    ∃ L : ℝ, Tendsto (fun N => ∑ n ∈ Finset.range N,
      Real.sin ((2 * Real.pi * c * (x - 1)) * x ^ n)) atTop (𝓝 L) := by
  let T := 2 * Real.pi
  let u (n : ℕ) := T * r n
  let v (n : ℕ) := Real.sin (2 * u n) / 2
  let e (n : ℕ) := Real.sin (u (n + 1) - u n) - (v (n + 1) - v n)
  have he : Summable e := by
    apply (hvar.mul_left ((2 / 3 : ℝ) * |T| ^ 3)).of_norm_bounded
    intro n
    calc
      ‖e n‖ = |Real.sin (u (n + 1) - u n) -
          (Real.sin (2 * u (n + 1)) - Real.sin (2 * u n)) / 2| := by
        rw [Real.norm_eq_abs]; dsimp [e, v]; congr 1; ring
      _ ≤ _ := abs_sin_sub_remainder_le_cube_variation (u n) (u (n + 1))
      _ = _ := by
        have hu_abs (i : ℕ) : |u i| ^ 3 = |T| ^ 3 * |r i| ^ 3 := by
          change |T * r i| ^ 3 = _
          rw [abs_mul, mul_pow]
        rw [hu_abs, hu_abs, ← mul_sub, abs_mul,
          abs_of_nonneg (by positivity : 0 ≤ |T| ^ 3), mul_assoc]
  have hsum (N : ℕ) : (∑ n ∈ Finset.range N,
      Real.sin ((2 * Real.pi * c * (x - 1)) * x ^ n)) =
      (v N - v 0) + ∑ n ∈ Finset.range N, e n := by
    rw [← Finset.sum_range_sub v N, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro n _
    rw [sin_shifted_ordinate_eq x c k r horbit, mul_sub]
    dsimp only [e, u, T]
    ring
  have hu : Tendsto u atTop (𝓝 0) := by simpa [u] using hr.const_mul T
  have hv : Tendsto v atTop (𝓝 0) := by
    have h₂ : Tendsto (fun n => 2 * u n) atTop (𝓝 0) := by simpa using hu.const_mul 2
    simpa [v, Function.comp_def] using
      ((Real.continuous_sin.tendsto 0).comp h₂).div_const 2
  refine ⟨(0 - v 0) + ∑' n, e n, ?_⟩
  simp_rw [hsum]
  exact (hv.sub_const (v 0)).add he.hasSum.tendsto_sum_nat

#print axioms converges_at_shifted_ordinate_of_cube_variation

/-- Des distances aux entiers décroissantes à partir d'un rang et de limite nulle
donnent une série de sinus convergente à l'ordonnée décalée. -/
theorem converges_at_shifted_ordinate_of_eventually_decreasing_abs
    (x c : ℝ) (k : ℕ → ℤ) (r : ℕ → ℝ)
    (horbit : ∀ n, c * x ^ n = (k n : ℝ) + r n) (hr : Tendsto r atTop (𝓝 0))
    (hdec : ∀ᶠ n in atTop, |r (n + 1)| ≤ |r n|) :
    ∃ L : ℝ, Tendsto (fun N => ∑ n ∈ Finset.range N,
      Real.sin ((2 * Real.pi * c * (x - 1)) * x ^ n)) atTop (𝓝 L) := by
  apply converges_at_shifted_ordinate_of_cube_variation x c k r horbit hr
  obtain ⟨N, hN⟩ := eventually_atTop.1 hdec
  apply (summable_nat_add_iff N).mp
  let u (n : ℕ) := |r (n + N)| ^ 3
  have hterm (n : ℕ) : abs (|r (n + N + 1)| ^ 3 - |r (n + N)| ^ 3) = u n - u (n + 1) := by
    have hle := pow_le_pow_left₀ (abs_nonneg _) (hN (n + N) (by omega)) 3
    rw [abs_of_nonpos (sub_nonpos.mpr hle), neg_sub]
    simp [u, Nat.add_right_comm]
  apply summable_of_sum_range_le (c := u 0) (fun _ => abs_nonneg _)
  intro m
  change (∑ n ∈ Finset.range m, abs (|r (n + N + 1)| ^ 3 - |r (n + N)| ^ 3)) ≤ u 0
  simp_rw [hterm]
  have htel : (∑ n ∈ Finset.range m, (u n - u (n + 1))) = u 0 - u m := by
    induction m with
    | zero => simp
    | succ m ih => rw [Finset.sum_range_succ, ih]; ring
  rw [htel]
  exact sub_le_self _ (pow_nonneg (abs_nonneg _) _)

#print axioms converges_at_shifted_ordinate_of_eventually_decreasing_abs

/-- Si chaque ligne est divisible par une puissance de `p`, le déterminant
est divisible par le produit de ces puissances. -/
theorem pow_sum_dvd_det_of_rows {m : ℕ} (B : Matrix (Fin m) (Fin m) ℤ)
    (p : ℤ) (k : Fin m → ℕ) (h : ∀ i j, p ^ k i ∣ B i j) :
    p ^ (∑ i, k i) ∣ B.det := by
  choose q hq using h
  let Q : Matrix (Fin m) (Fin m) ℤ := Matrix.of q
  have hB : B = Matrix.of (fun i j => p ^ k i * Q i j) := by
    ext i j
    exact hq i j
  refine ⟨Q.det, ?_⟩
  rw [hB, Matrix.det_mul_column, Finset.prod_pow_eq_pow_sum]

#print axioms pow_sum_dvd_det_of_rows

/-- À la ligne `i`, on soustrait la ligne `f i` de la matrice initiale
si elle précède strictement `i`. -/
def subEarlierRows {m : ℕ} (A : Matrix (Fin m) (Fin m) ℤ) (f : Fin m → Fin m) :
    Matrix (Fin m) (Fin m) ℤ :=
  Matrix.of fun i j => if f i < i then A i j - A (f i) j else A i j

/-- Les soustractions simultanées de lignes antérieures préservent le déterminant. -/
theorem det_subEarlierRows {m : ℕ} (A : Matrix (Fin m) (Fin m) ℤ) (f : Fin m → Fin m) :
    (subEarlierRows A f).det = A.det := by
  let L : Matrix (Fin m) (Fin m) ℤ :=
    Matrix.of fun i j => if f i < i ∧ f i = j then 1 else 0
  have htri : (1 - L).IsLowerTriangular := by
    intro i j hij
    change i < j at hij
    have hzero : ¬ (f i < i ∧ f i = j) := by
      rintro ⟨hlt, heq⟩
      exact (not_lt_of_ge hij.le) (heq ▸ hlt)
    simp [L, hij.ne, hzero]
  have hdet : (1 - L).det = 1 := by
    rw [Matrix.det_of_isLowerTriangular _ htri]
    apply Finset.prod_eq_one
    intro i _
    have hzero : ¬ (f i < i ∧ f i = i) := fun h => h.1.ne h.2
    simp [L, hzero]
  have hmul : (1 - L) * A = subEarlierRows A f := by
    rw [sub_mul, one_mul]
    ext i j
    by_cases h : f i < i <;>
      simp [subEarlierRows, Matrix.mul_apply, L, h, ite_mul]
  rw [← hmul, Matrix.det_mul, hdet, one_mul]

#print axioms det_subEarlierRows

/-- Critère applicable directement aux différences de lignes d'une matrice de Hankel. -/
theorem pow_sum_dvd_det_of_subEarlierRows {m : ℕ} (A : Matrix (Fin m) (Fin m) ℤ)
    (f : Fin m → Fin m) (p : ℤ) (k : Fin m → ℕ)
    (h : ∀ i j, p ^ k i ∣ subEarlierRows A f i j) :
    p ^ (∑ i, k i) ∣ A.det := by
  rw [← det_subEarlierRows A f]
  exact pow_sum_dvd_det_of_rows _ p k h

#print axioms pow_sum_dvd_det_of_subEarlierRows

/-- Sur un alphabet fini, si deux blocs identiques de longueur `L` situés après
le rang `N` ont toujours le même successeur, la suite est finalement périodique. -/
theorem eventually_periodic_of_determined_blocks {α : Type*} (u : ℕ → α)
    (alphabet : Finset α) (N L : ℕ) (hvalues : ∀ n ≥ N, u n ∈ alphabet)
    (hnext : ∀ i ≥ N, ∀ j ≥ N, (∀ k < L, u (i + k) = u (j + k)) →
      u (i + L) = u (j + L)) :
    ∃ start period : ℕ, 0 < period ∧ ∀ n ≥ start, u (n + period) = u n := by
  classical
  let block (n : ℕ) : Fin L → ↥alphabet := fun k =>
    ⟨u (N + n + k), hvalues _ (by omega)⟩
  obtain ⟨i, j, hij, heq⟩ := Set.finite_univ.exists_lt_map_eq_of_forall_mem (f := block)
    (fun _ => Set.mem_univ _)
  have agree (t : ℕ) : u (N + i + t) = u (N + j + t) := by
    induction t using Nat.strong_induction_on with
    | h t ih =>
      by_cases ht : t < L
      · exact congrArg Subtype.val (congrFun heq ⟨t, ht⟩)
      · have h := hnext (N + i + (t - L)) (by omega) (N + j + (t - L)) (by omega) (by
          intro k hk
          simpa only [Nat.add_assoc] using ih (t - L + k) (by omega))
        simpa only [Nat.add_assoc, Nat.sub_add_cancel (Nat.le_of_not_gt ht)] using h
  refine ⟨N + i, j - i, by omega, ?_⟩
  intro n hn
  calc
    u (n + (j - i)) = u (N + j + (n - (N + i))) := congrArg u (by omega)
    _ = u (N + i + (n - (N + i))) := (agree _).symm
    _ = u n := congrArg u (by omega)

#print axioms eventually_periodic_of_determined_blocks

/-- Un conjugué réel inférieur à un empêche que `b - 1` soit un carré dans ℚ(b). -/
theorem not_square_sub_one_in_adjoin_of_conjugate_lt_one {b b' : ℝ}
    (hb : IsAlgebraic ℚ b) (hpoly : minpoly ℚ b = minpoly ℚ b') (hb' : b' < 1) :
    ¬ ∃ u ∈ IntermediateField.adjoin ℚ ({b} : Set ℝ), u ^ 2 = b - 1 := by
  rintro ⟨u, hu, heq⟩
  let v : IntermediateField.adjoin ℚ ({b} : Set ℝ) := ⟨u, hu⟩
  have hv : v ^ 2 = IntermediateField.AdjoinSimple.gen ℚ b - 1 := Subtype.ext heq
  have hmap := congrArg (minpoly.algEquiv hb hpoly) hv
  rw [map_pow, map_sub, map_one, minpoly.algEquiv_apply] at hmap
  have he : ((minpoly.algEquiv hb hpoly v : ℝ)) ^ 2 = b' - 1 :=
    congrArg Subtype.val hmap
  linarith [sq_nonneg ((minpoly.algEquiv hb hpoly v : ℝ))]

#print axioms not_square_sub_one_in_adjoin_of_conjugate_lt_one

/-- Cas utilisé pour les entiers algébriques réciproques approchant l'orbite. -/
theorem sqrt_sub_one_not_mem_adjoin_of_reciprocal {b : ℝ} (hb : 1 < b)
    (halg : IsAlgebraic ℚ b) (hrec : minpoly ℚ b = minpoly ℚ b⁻¹) :
    Real.sqrt (b - 1) ∉ IntermediateField.adjoin ℚ ({b} : Set ℝ) := by
  intro hmem
  exact not_square_sub_one_in_adjoin_of_conjugate_lt_one halg hrec (inv_lt_one_of_one_lt₀ hb)
    ⟨_, hmem, Real.sq_sqrt (by linarith)⟩

#print axioms sqrt_sub_one_not_mem_adjoin_of_reciprocal

/-- Quatre valeurs entières d'une paire de modes réciproques imposent
une équation quadratique entière à leur base. -/
theorem quadratic_relation_of_four_integral_traces (t a b : ℝ) (ht : 1 < t) (ha : a ≠ 0)
    (z : ℕ → ℤ) (hz : ∀ n : ℕ, n < 4 → (z n : ℝ) = a * t ^ n + b * t⁻¹ ^ n) :
    ∃ p q : ℤ, q ≠ 0 ∧ (q : ℝ) * (t ^ 2 + 1) = (p : ℝ) * t := by
  have ht0 : t ≠ 0 := by linarith
  have hrec (n : ℕ) (hn : n < 2) :
      (z (n + 1) : ℝ) * (t ^ 2 + 1) = ((z (n + 2) + z n : ℤ) : ℝ) * t := by
    push_cast
    rw [hz n (by omega), hz (n + 1) (by omega), hz (n + 2) (by omega)]
    simp only [pow_succ]
    field_simp
    ring
  by_cases h₁ : z 1 = 0
  · have h₂ : z 2 ≠ 0 := by
      intro hz₂
      have eq₁ := hz 1 (by decide)
      have eq₂ := hz 2 (by decide)
      rw [h₁] at eq₁
      rw [hz₂] at eq₂
      simp only [Int.cast_zero, pow_one] at eq₁ eq₂
      field_simp at eq₁ eq₂
      have hfactor : a * t ^ 2 * (t ^ 2 - 1) = 0 := by linarith [eq₁, eq₂]
      have ht2 : 0 < t ^ 2 - 1 := by nlinarith
      exact (mul_ne_zero (mul_ne_zero ha (pow_ne_zero 2 ht0)) ht2.ne') hfactor
    exact ⟨z 3 + z 1, z 2, h₂, hrec 1 (by decide)⟩
  · exact ⟨z 2 + z 0, z 1, h₁, hrec 0 (by decide)⟩

#print axioms quadratic_relation_of_four_integral_traces

/-- Sommation par parties des carrés des termes, écrits comme différences
de deux restes successifs de la série dans son ordre naturel. -/
theorem sum_sq_eq_tail_boundary (u v : ℕ → ℝ) (hv : ∀ n, v n = u n - u (n + 1))
    (N : ℕ) :
    (∑ n ∈ Finset.range N, v n ^ 2) =
      u 0 * v 0 - u N * v N +
        ∑ n ∈ Finset.range N, u (n + 1) * (v (n + 1) - v n) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Finset.sum_range_succ, Finset.sum_range_succ, ih]
    linear_combination v N * (hv N)

#print axioms sum_sq_eq_tail_boundary

/-- Déterminant de deux lignes consécutives pour une récurrence quadratique. -/
theorem quadratic_recurrence_minor (u : ℕ → ℝ) (a b : ℝ)
    (h : ∀ n, u (n + 2) = a * u (n + 1) + b * u n) (n : ℕ) :
    u n * u (n + 2) - u (n + 1) ^ 2 =
      (-b) ^ n * (u 0 * u 2 - u 1 ^ 2) := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      _ = (-b) * (u n * u (n + 2) - u (n + 1) ^ 2) := by
        rw [h (n + 1), h n]
        ring
      _ = _ := by rw [ih, pow_succ]; ring

#print axioms quadratic_recurrence_minor

/-- Le candidat linéaire de germe (5,17) satisfait l'arrondi strict
à tous les rangs, avec une marge uniforme. -/
theorem rounding_certificate_five_seventeen (u : ℕ → ℤ) (h₀ : u 0 = 5) (h₁ : u 1 = 17)
    (h : ∀ n, u (n + 2) = 4 * u (n + 1) - 2 * u n) (n : ℕ) :
    |(u (n + 2) : ℝ) - (u (n + 1) : ℝ) ^ 2 / (u n : ℝ)| ≤ 1 / 5 := by
  let w (k : ℕ) : ℝ := u k
  have hw (k : ℕ) : w (k + 2) = 4 * w (k + 1) + (-2) * w k := by
    dsimp [w]
    rw [h k]
    push_cast
    ring
  have hw₀ : w 0 = 5 := by simp [w, h₀]
  have hw₁ : w 1 = 17 := by simp [w, h₁]
  have hg (k : ℕ) : 5 * 2 ^ k ≤ w k ∧ 2 * w k ≤ w (k + 1) := by
    induction k with
    | zero => norm_num [hw₀, hw₁]
    | succ k ih =>
      constructor
      · rw [pow_succ]
        linarith [ih.1, ih.2]
      · rw [hw k]
        have hp : 0 < (2 : ℝ) ^ k := by positivity
        linarith [ih.1, ih.2]
  have hminor := quadratic_recurrence_minor w 4 (-2) hw n
  have hw₂ : w 2 = 58 := by
    have htwo := hw 0
    norm_num [hw₀, hw₁] at htwo
    exact htwo
  norm_num [hw₀, hw₁, hw₂] at hminor
  have hp : 0 < (2 : ℝ) ^ n := by positivity
  have hwpos : 0 < w n := by linarith [(hg n).1]
  change |w (n + 2) - w (n + 1) ^ 2 / w n| ≤ 1 / 5
  have heq : w (n + 2) - w (n + 1) ^ 2 / w n = 2 ^ n / w n := by
    field_simp
    linarith [hminor]
  rw [heq, abs_of_nonneg (div_nonneg hp.le hwpos.le), div_le_iff₀ hwpos]
  linarith [(hg n).1]

#print axioms rounding_certificate_five_seventeen

private theorem first_difference_interval (f : ℕ → ℝ) (hf : (Set.range f).Finite)
    (t l u : ℝ) (ht : 1 ≤ t)
    (hb : ∀ n, t * f n - f (n + 1) ∈ Set.Icc l u) (n : ℕ) :
    (t - 1) * f n ∈ Set.Icc l u := by
  classical
  have hne : hf.toFinset.Nonempty := ⟨f 0, hf.mem_toFinset.mpr ⟨0, rfl⟩⟩
  obtain ⟨x, hx, hmin⟩ := hf.toFinset.exists_min_image id hne
  obtain ⟨y, hy, hmax⟩ := hf.toFinset.exists_max_image id hne
  obtain ⟨i, rfl⟩ := hf.mem_toFinset.mp hx
  obtain ⟨j, rfl⟩ := hf.mem_toFinset.mp hy
  have hlo (k : ℕ) : f i ≤ f k := hmin _ (hf.mem_toFinset.mpr ⟨k, rfl⟩)
  have hhi (k : ℕ) : f k ≤ f j := hmax _ (hf.mem_toFinset.mpr ⟨k, rfl⟩)
  constructor
  · calc
      l ≤ (t - 1) * f i := by linarith [(hb i).1, hlo (i + 1)]
      _ ≤ _ := mul_le_mul_of_nonneg_left (hlo n) (sub_nonneg.mpr ht)
  · calc
      _ ≤ (t - 1) * f j := mul_le_mul_of_nonneg_left (hhi n) (sub_nonneg.mpr ht)
      _ ≤ u := by linarith [(hb j).2, hhi (j + 1)]

private theorem no_upward_integer_step (k : ℕ → ℤ) (hk : (Set.range k).Finite)
    (T : ℝ) (hT : 0 ≤ T)
    (h : ∀ n, T * ((k (n + 1) : ℝ) - k n) - ((k (n + 2) : ℝ) - k (n + 1)) < T)
    (n : ℕ) : k (n + 1) ≤ k n := by
  by_contra! hn
  have step (j : ℕ) (hj : k j < k (j + 1)) : k (j + 1) < k (j + 2) := by
    have hi : (k j : ℝ) + 1 ≤ k (j + 1) := by exact_mod_cast (show k j + 1 ≤ _ by omega)
    have hpos : (k (j + 1) : ℝ) < k (j + 2) := by
      linarith [h j, mul_nonneg hT (show 0 ≤ (k (j + 1) : ℝ) - k j - 1 by linarith)]
    exact_mod_cast hpos
  have hs (a : ℕ) : k (n + a) < k (n + a + 1) := by
    induction a with
    | zero => simpa using hn
    | succ a ih => exact step (n + a) ih
  have hm : StrictMono (fun a : ℕ => k (n + a)) := strictMono_nat_of_lt_succ hs
  obtain ⟨a, b, hab, he⟩ := hk.exists_lt_map_eq_of_forall_mem
    (fun a : ℕ => Set.mem_range_self (n + a) : ∀ a : ℕ, k (n + a) ∈ Set.range k)
  exact (hm hab).ne he

/-- Une suite entière à valeurs dans un ensemble fini est constante si son second
écart de paramètre θ reste dans un intervalle de longueur strictement inférieure à θ². -/
theorem integer_rigidity_of_second_difference (k : ℕ → ℤ) (hk : (Set.range k).Finite)
    (θ l u : ℝ) (hθ : 1 < θ) (hwidth : u - l < θ ^ 2)
    (h : ∀ n, (k (n + 2) : ℝ) - 2 * θ * k (n + 1) + θ ^ 2 * k n ∈ Set.Icc l u)
    (n : ℕ) : k n = k 0 := by
  let f (i : ℕ) : ℝ := k i
  let d (i : ℕ) := θ * f i - f (i + 1)
  have hf : (Set.range f).Finite :=
    (hk.image (fun z : ℤ => (z : ℝ))).subset (by rintro _ ⟨i, rfl⟩; exact ⟨_, ⟨i, rfl⟩, rfl⟩)
  have hd : (Set.range d).Finite :=
    (Set.Finite.image2 (fun x y : ℝ => θ * x - y) hf hf).subset (by
      rintro _ ⟨i, rfl⟩
      exact ⟨_, ⟨i, rfl⟩, _, ⟨i + 1, rfl⟩, rfl⟩)
  have hdd (i : ℕ) : θ * d i - d (i + 1) ∈ Set.Icc l u := by
    convert h i using 1 <;> dsimp [d, f] <;> ring
  have h₁ := first_difference_interval d hd θ l u hθ.le hdd
  let g (i : ℕ) := (θ - 1) * f i
  have hg : (Set.range g).Finite :=
    (hf.image (fun x => (θ - 1) * x)).subset (by
      rintro _ ⟨i, rfl⟩; exact ⟨_, ⟨i, rfl⟩, rfl⟩)
  have h₂ (i : ℕ) : θ * g i - g (i + 1) ∈ Set.Icc l u := by
    convert h₁ i using 1 <;> dsimp [g, d] <;> ring
  have hmid := first_difference_interval g hg θ l u hθ.le h₂
  have hj (i : ℕ) :
      |θ ^ 2 * ((k (i + 1) : ℝ) - k i) - ((k (i + 2) : ℝ) - k (i + 1))| < θ ^ 2 := by
    obtain ⟨hb₁, hb₂⟩ := hmid (i + 1)
    dsimp [g, f] at hb₁ hb₂
    obtain ⟨ha₁, ha₂⟩ := h i
    exact abs_lt.mpr ⟨by linarith, by linarith⟩
  have hneg : (Set.range (fun i => -k i)).Finite :=
    (hk.image Neg.neg).subset (by rintro _ ⟨i, rfl⟩; exact ⟨_, ⟨i, rfl⟩, rfl⟩)
  have hconst (i : ℕ) : k (i + 1) = k i := by
    apply le_antisymm (no_upward_integer_step k hk _ (sq_nonneg θ) (fun j => (abs_lt.mp (hj j)).2) i)
    have hrev := no_upward_integer_step (fun j => -k j) hneg (θ ^ 2) (sq_nonneg θ) (by
      intro j
      push_cast
      linarith [(abs_lt.mp (hj j)).1]) i
    simpa using hrev
  induction n with
  | zero => rfl
  | succ n ih => exact (hconst n).trans ih

#print axioms integer_rigidity_of_second_difference

/-- Deux observations à erreur bornée, aux pas un et deux de rapport `t`,
permettent de reconstruire le terme initial avec une erreur en `1 / t`. -/
theorem abs_backward_prediction_le (b t u v B : ℝ) (hb : 0 < b) (ht : 1 ≤ t)
    (hB : 0 ≤ B) (hlarge : 2 * B ≤ b)
    (hu : |u - b * t| ≤ B) (hv : |v - b * t ^ 2| ≤ B) :
    |u ^ 2 / v - b| ≤ 8 * B / t := by
  have ht₀ : 0 < t := by linarith
  have hbt : b ≤ b * t := le_mul_of_one_le_right hb.le ht
  have hbtt : b * t ≤ b * t ^ 2 := by
    rw [pow_two, ← mul_assoc]
    exact le_mul_of_one_le_right (mul_nonneg hb.le ht₀.le) ht
  have hden : b * t ^ 2 ≤ 2 * v := by linarith [(abs_le.mp hv).1]
  have hv₀ : 0 < v := by linarith
  have hu₀ : 0 ≤ u := by linarith [(abs_le.mp hu).1]
  have hsum : |u + b * t| ≤ 3 * (b * t) := by
    rw [abs_of_nonneg (by positivity : 0 ≤ u + b * t)]
    linarith [(abs_le.mp hu).2]
  have hnum : |u ^ 2 - b * v| ≤ 4 * B * (b * t) := by
    rw [show u ^ 2 - b * v = (u - b * t) * (u + b * t) + -(b * (v - b * t ^ 2)) by ring]
    calc
      _ ≤ |(u - b * t) * (u + b * t)| + |-(b * (v - b * t ^ 2))| := abs_add_le _ _
      _ ≤ B * (3 * (b * t)) + b * B := by
        rw [abs_neg, abs_mul, abs_mul, abs_of_pos hb]
        exact add_le_add (mul_le_mul hu hsum (abs_nonneg _) hB)
          (mul_le_mul_of_nonneg_left hv hb.le)
      _ ≤ _ := by nlinarith [mul_nonneg hB (sub_nonneg.mpr hbt)]
  rw [show u ^ 2 / v - b = (u ^ 2 - b * v) / v by field_simp, abs_div, abs_of_pos hv₀,
    div_le_div_iff₀ hv₀ ht₀]
  calc
    _ ≤ (4 * B * (b * t)) * t := mul_le_mul_of_nonneg_right hnum ht₀.le
    _ = (4 * B) * (b * t ^ 2) := by ring
    _ ≤ (4 * B) * (2 * v) := mul_le_mul_of_nonneg_left hden (by positivity)
    _ = _ := by ring

#print axioms abs_backward_prediction_le

/-- Le quotient de deux entiers observés aux rangs `n+h(n)` et `n+2h(n)`
reconstruit l'orbite à une erreur absolument sommable dès que les inverses
des puissances correspondant aux pas forment une série sommable. -/
theorem summable_abs_backward_prediction (θ c B : ℝ) (hθ : 1 < θ) (hc : 0 < c)
    (a : ℕ → ℤ) (ha : ∀ n, |(a n : ℝ) - c * θ ^ n| ≤ B)
    (h : ℕ → ℕ) (hs : Summable (fun n => (θ ^ (h n))⁻¹)) :
    Summable (fun n => |(a (n + h n) : ℝ) ^ 2 / (a (n + 2 * h n) : ℝ) - c * θ ^ n|) := by
  have hB := (abs_nonneg _).trans (ha 0)
  have hθ₀ : 0 < θ := by linarith
  have hlarge : ∀ᶠ n : ℕ in atTop, 2 * B ≤ c * θ ^ n :=
    ((tendsto_pow_atTop_atTop_of_one_lt hθ).const_mul_atTop hc).eventually_ge_atTop _
  apply Summable.of_norm_bounded_eventually_nat (hs.mul_left (8 * B))
  filter_upwards [hlarge] with n hn
  rw [Real.norm_eq_abs, abs_abs, ← div_eq_mul_inv]
  apply abs_backward_prediction_le _ _ _ _ _ (by positivity) (one_le_pow₀ hθ.le) hB hn
  · simpa only [pow_add, mul_assoc] using ha (n + h n)
  · simpa only [pow_add, pow_mul, mul_comm 2 (h n), mul_assoc] using ha (n + 2 * h n)

#print axioms summable_abs_backward_prediction

/-- Le remplacement par la prédiction rationnelle conserve les sommes de sinus
à une erreur absolument sommable, même pour des facteurs de phase bornés
qui changent de signe avec le rang. -/
theorem summable_abs_sin_sub_backward_prediction (θ c B : ℝ) (hθ : 1 < θ) (hc : 0 < c)
    (a : ℕ → ℤ) (ha : ∀ n, |(a n : ℝ) - c * θ ^ n| ≤ B)
    (h : ℕ → ℕ) (hs : Summable (fun n => (θ ^ (h n))⁻¹))
    (p : ℕ → ℝ) (L : ℝ) (hp : ∀ n, |p n| ≤ L) :
    Summable (fun n => |Real.sin (p n * ((a (n + h n) : ℝ) ^ 2 / (a (n + 2 * h n) : ℝ))) -
      Real.sin (p n * (c * θ ^ n))|) := by
  have hsum := summable_abs_backward_prediction θ c B hθ hc a ha h hs
  apply Summable.of_nonneg_of_le (fun _ => abs_nonneg _) _ (hsum.mul_left L)
  intro n
  let z := (a (n + h n) : ℝ) ^ 2 / (a (n + 2 * h n) : ℝ)
  calc
    _ ≤ |p n * z - p n * (c * θ ^ n)| := by
      simpa only [Real.dist_eq, NNReal.coe_one, one_mul] using
        Real.lipschitzWith_sin.dist_le_mul (p n * z) (p n * (c * θ ^ n))
    _ = |p n| * |z - c * θ ^ n| := by rw [← mul_sub, abs_mul]
    _ ≤ _ := mul_le_mul_of_nonneg_right (hp n) (abs_nonneg _)

#print axioms summable_abs_sin_sub_backward_prediction

/-- Décomposition exacte de l'erreur de prédiction en fonction des deux observations. -/
theorem backward_prediction_error_eq (b c q X : ℝ) (hc : c ≠ 0) :
    b ^ 2 / c - q ^ 2 * X =
      (b / c + q) * (b - q * X) - (b / c * q) * (c - X) := by
  field_simp
  ring

#print axioms backward_prediction_error_eq

/-- Une même borne sur le rapport observé et le rapport réel contrôle
l'erreur de prédiction à partir des deux erreurs d'observation. -/
theorem abs_backward_prediction_le_of_ratio_le (b c q X B s : ℝ)
    (hb : 0 ≤ b) (hc : 0 < c) (hq : 0 ≤ q) (hqs : q ≤ s) (hbc : b / c ≤ s)
    (hbX : |b - q * X| ≤ B) (hcX : |c - X| ≤ B) :
    |b ^ 2 / c - q ^ 2 * X| ≤ B * (2 * s + s ^ 2) := by
  have hr : 0 ≤ b / c := div_nonneg hb hc.le
  have hs : 0 ≤ s := hq.trans hqs
  rw [backward_prediction_error_eq b c q X hc.ne', sub_eq_add_neg]
  calc
    _ ≤ |(b / c + q) * (b - q * X)| + |-(b / c * q * (c - X))| := abs_add_le _ _
    _ = (b / c + q) * |b - q * X| + (b / c * q) * |c - X| := by
      rw [abs_neg, abs_mul, abs_mul, abs_of_nonneg (add_nonneg hr hq),
        abs_of_nonneg (mul_nonneg hr hq)]
    _ ≤ (s + s) * B + (s * s) * B :=
      add_le_add (mul_le_mul (add_le_add hbc hqs) hbX (abs_nonneg _) (add_nonneg hs hs))
        (mul_le_mul (mul_le_mul hbc hqs hq hs) hcX (abs_nonneg _) (mul_nonneg hs hs))
    _ = _ := by ring

#print axioms abs_backward_prediction_le_of_ratio_le

/-- Les égalités de rapports consécutifs donnent l'égalité entre les extrémités. -/
theorem squared_ratio_cross_mul_telescoping (a b : ℕ → ℤ) (u v : ℤ) (ℓ : ℕ)
    (hb : ∀ j ≤ ℓ, b j ≠ 0)
    (hstep : ∀ j < ℓ, v ^ 2 * a (j + 1) * b j = u ^ 2 * a j * b (j + 1)) :
    v ^ (2 * ℓ) * a ℓ * b 0 = u ^ (2 * ℓ) * a 0 * b ℓ := by
  induction ℓ with
  | zero => simp
  | succ ℓ ih =>
      have hprefix := ih (fun j hj => hb j (by omega)) (fun j hj => hstep j (by omega))
      have hlast := hstep ℓ (by omega)
      apply mul_left_cancel₀ (hb ℓ (by omega))
      rw [show 2 * (ℓ + 1) = 2 * ℓ + 2 by omega, pow_add, pow_add]
      linear_combination (v ^ (2 * ℓ) * b 0) * hlast + (u ^ 2 * b (ℓ + 1)) * hprefix

#print axioms squared_ratio_cross_mul_telescoping

/-- Le dénominateur réduit d'un rapport carré constant impose une divisibilité
exacte au produit des deux valeurs aux extrémités. -/
theorem pow_dvd_mul_of_squared_ratio_chain (a b : ℕ → ℤ) (u v : ℤ) (ℓ : ℕ)
    (huv : IsCoprime u v) (hb : ∀ j ≤ ℓ, b j ≠ 0)
    (hstep : ∀ j < ℓ, v ^ 2 * a (j + 1) * b j = u ^ 2 * a j * b (j + 1)) :
    v ^ (2 * ℓ) ∣ a 0 * b ℓ := by
  have hdiv : v ^ (2 * ℓ) ∣ u ^ (2 * ℓ) * (a 0 * b ℓ) :=
    ⟨a ℓ * b 0, by simpa only [mul_assoc] using
      (squared_ratio_cross_mul_telescoping a b u v ℓ hb hstep).symm⟩
  exact (huv.symm.pow (m := 2 * ℓ) (n := 2 * ℓ)).dvd_of_dvd_mul_left hdiv

#print axioms pow_dvd_mul_of_squared_ratio_chain

/-- La récurrence par sommes de deux carrés préserve la non-divisibilité par trois. -/
theorem three_not_dvd_of_sum_sq_recurrence (D E : ℕ → ℤ) (a₀ : ℤ)
    (hzero : D 0 = 1) (hone : D 1 = 1 + a₀ ^ 2)
    (hstep : ∀ n ≥ 1, D (n + 1) * D (n - 1) = D n ^ 2 + E n ^ 2) :
    ∀ n, ¬ (3 : ℤ) ∣ D n := by
  have hsq (z : ℤ) : z ^ 2 % 3 = if z % 3 = 0 then 0 else 1 := by
    rw [pow_two, Int.mul_emod]
    have hcases : z % 3 = 0 ∨ z % 3 = 1 ∨ z % 3 = 2 := by omega
    rcases hcases with h | h | h <;> norm_num [h]
  have hsum (x y : ℤ) (hx : ¬ (3 : ℤ) ∣ x) : ¬ (3 : ℤ) ∣ x ^ 2 + y ^ 2 := by
    intro h
    have hz : (x ^ 2 + y ^ 2) % 3 = 0 := by omega
    have hxmod : x % 3 ≠ 0 := by omega
    rw [Int.add_emod, hsq, hsq, ite_eq_right hxmod] at hz
    split at hz <;> omega
  intro n
  cases n with
  | zero => norm_num [hzero]
  | succ n =>
      induction n with
      | zero => simpa [hone] using hsum 1 a₀ (by norm_num)
      | succ n ih =>
          intro h
          have hmul := dvd_mul_of_dvd_left h (D ((n + 1) - 1))
          rw [hstep (n + 1) (by omega)] at hmul
          exact hsum (D (n + 1)) (E (n + 1)) ih hmul

#print axioms three_not_dvd_of_sum_sq_recurrence

/-- La différence des carrés signés contrôle le carré de la différence. -/
theorem sq_sub_le_two_mul_abs_signed_square_sub (u v : ℝ) :
    (u - v) ^ 2 ≤ 2 * abs (u * |u| - v * |v|) := by
  wlog huv : v ≤ u generalizing u v
  · rw [show (u - v) ^ 2 = (v - u) ^ 2 by ring, abs_sub_comm]
    exact this v u (le_of_not_ge huv)
  calc
    (u - v) ^ 2 ≤ 2 * (u * |u| - v * |v|) := by
      by_cases hu : 0 ≤ u
      · rw [abs_of_nonneg hu]
        by_cases hv : 0 ≤ v
        · rw [abs_of_nonneg hv]
          nlinarith only [mul_nonneg (sub_nonneg.mpr huv) (by linarith : 0 ≤ u + 3 * v)]
        · rw [abs_of_nonpos (le_of_not_ge hv)]
          nlinarith only [sq_nonneg (u + v)]
      · have hu' := le_of_not_ge hu
        rw [abs_of_nonpos hu', abs_of_nonpos (huv.trans hu')]
        nlinarith only [mul_nonneg (sub_nonneg.mpr huv) (by linarith : 0 ≤ -3 * u - v)]
    _ ≤ _ := mul_le_mul_of_nonneg_left (le_abs_self _) (by norm_num)

#print axioms sq_sub_le_two_mul_abs_signed_square_sub

/-- La variation finie des carrés signés entraîne la sommabilité des carrés
des accroissements. -/
theorem summable_sq_sub_of_summable_signed_square_variation (r : ℕ → ℝ)
    (h : Summable (fun n : ℕ => abs (r (n + 1) * |r (n + 1)| - r n * |r n|))) :
    Summable (fun n : ℕ => (r (n + 1) - r n) ^ 2) := by
  exact Summable.of_nonneg_of_le (fun _ => sq_nonneg _)
    (fun n => sq_sub_le_two_mul_abs_signed_square_sub (r (n + 1)) (r n)) (h.mul_left 2)

#print axioms summable_sq_sub_of_summable_signed_square_variation

/-- Comparaison rationnelle stricte pour le seuil obtenu par pondération. -/
theorem weighted_hata_rational_comparison :
    (12 / 5 : ℚ) ^ 24 >
      (2718282 / 1000000 : ℚ) ^ 16 * ((937 / 1000 : ℚ) ^ 2 * (233027 / 100000 : ℚ)) ^ 7 := by
  norm_num

#print axioms weighted_hata_rational_comparison

/-- Les deux majorations rationnelles entraînent la minoration stricte du seuil. -/
theorem weighted_hata_threshold_gt (c E I : ℝ) (hc : 0 < c) (hE : 0 < E) (hI : 0 < I)
    (hE_upper : E ≤ 2718282 / 1000000) (hI_upper : I ≤ 233027 / 100000)
    (heq : E ^ 16 * (c ^ 2 * I) ^ 7 = (12 / 5 : ℝ) ^ 24) : 937 / 1000 < c := by
  by_contra! hc_upper
  have hstrict : (12 / 5 : ℝ) ^ 24 >
      (2718282 / 1000000 : ℝ) ^ 16 * ((937 / 1000 : ℝ) ^ 2 * (233027 / 100000 : ℝ)) ^ 7 := by
    simpa only [Rat.cast_pow, Rat.cast_mul, Rat.cast_div, Rat.cast_ofNat] using
      (Rat.cast_lt (K := ℝ)).mpr weighted_hata_rational_comparison
  apply hstrict.not_ge
  rw [← heq]
  have hsq := pow_le_pow_left₀ hc.le hc_upper 2
  have hfactor := mul_le_mul hsq hI_upper hI.le (sq_nonneg (937 / 1000 : ℝ))
  have hnonneg : 0 ≤ c ^ 2 * I := mul_nonneg (sq_nonneg c) hI.le
  exact mul_le_mul (pow_le_pow_left₀ hE.le hE_upper 16) (pow_le_pow_left₀ hnonneg hfactor 7)
    (pow_nonneg hnonneg 7) (pow_nonneg (by norm_num) 16)

#print axioms weighted_hata_threshold_gt

/-- Lorsque les accroissements tendent vers zéro, une décomposition en une
constante, un reste tendant vers zéro et un entier se stabilise sur un entier. -/
theorem tendsto_of_integer_translate (u ε : ℕ → ℝ) (k : ℕ → ℤ) (c : ℝ)
    (hdecomp : ∀ n, u n = c + ε n + (k n : ℝ))
    (hε : Tendsto ε atTop (𝓝 0))
    (hu : Tendsto (fun n => u (n + 1) - u n) atTop (𝓝 0)) :
    ∃ K : ℤ, (∀ᶠ n in atTop, k n = K) ∧ Tendsto u atTop (𝓝 (c + (K : ℝ))) := by
  have hεdiff : Tendsto (fun n => ε (n + 1) - ε n) atTop (𝓝 0) := by
    simpa only [Function.comp_def, sub_zero] using
      (hε.comp (tendsto_add_atTop_nat 1)).sub hε
  have hk_eq (n : ℕ) : (k (n + 1) : ℝ) - (k n : ℝ) =
      (u (n + 1) - u n) - (ε (n + 1) - ε n) := by
    rw [hdecomp (n + 1), hdecomp n]
    ring
  have hk : Tendsto (fun n => (k (n + 1) : ℝ) - (k n : ℝ)) atTop (𝓝 0) := by
    simp_rw [hk_eq]
    simpa only [sub_zero] using hu.sub hεdiff
  have hk_close : ∀ᶠ n in atTop, |(k (n + 1) : ℝ) - (k n : ℝ)| < 1 := by
    simpa only [Real.dist_eq, sub_zero] using Metric.tendsto_nhds.mp hk 1 zero_lt_one
  obtain ⟨N, hN⟩ := eventually_atTop.1 hk_close
  have hstep (n : ℕ) (hn : N ≤ n) : k (n + 1) = k n := by
    have habs : |k (n + 1) - k n| < 1 := by exact_mod_cast hN n hn
    obtain ⟨hlo, hhi⟩ := abs_lt.mp habs
    omega
  have hconst (j : ℕ) : k (N + j) = k N := by
    induction j with
    | zero => rfl
    | succ j ih => exact (hstep (N + j) (by omega)).trans ih
  have hstable : ∀ᶠ n in atTop, k n = k N := by
    refine eventually_atTop.2 ⟨N, fun n hn => ?_⟩
    rw [show n = N + (n - N) by omega]
    exact hconst (n - N)
  have hlimit : Tendsto (fun n => c + ε n + (k N : ℝ)) atTop (𝓝 (c + (k N : ℝ))) := by
    simpa only [add_zero] using (hε.const_add c).add_const (k N : ℝ)
  exact ⟨k N, hstable, hlimit.congr' (hstable.mono fun n hn => by rw [hdecomp n, hn])⟩

#print axioms tendsto_of_integer_translate

/-- Le relèvement réel converge si sa classe modulo un converge et que
ses accroissements tendent vers zéro. -/
theorem tendsto_of_tendsto_addCircle (u : ℕ → ℝ) (z : AddCircle (1 : ℝ))
    (hz : Tendsto (fun n => (u n : AddCircle (1 : ℝ))) atTop (𝓝 z))
    (hu : Tendsto (fun n => u (n + 1) - u n) atTop (𝓝 0)) :
    ∃ L : ℝ, Tendsto u atTop (𝓝 L) := by
  obtain ⟨c, rfl⟩ := QuotientAddGroup.mk_surjective z
  let k (n : ℕ) : ℤ := round (u n - c)
  let ε (n : ℕ) : ℝ := u n - c - (k n : ℝ)
  have hsub :
      Tendsto (fun n => ((u n - c : ℝ) : AddCircle (1 : ℝ))) atTop (𝓝 0) := by
    simpa only [AddCircle.coe_sub, sub_self] using hz.sub_const (c : AddCircle (1 : ℝ))
  have hε : Tendsto ε atTop (𝓝 0) := by
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    simpa only [ε, k, Real.norm_eq_abs, UnitAddCircle.norm_eq, norm_zero] using hsub.norm
  have hdecomp (n : ℕ) : u n = c + ε n + (k n : ℝ) := by
    dsimp only [ε]
    ring
  obtain ⟨K, _, hlim⟩ := tendsto_of_integer_translate u ε k c hdecomp hε hu
  exact ⟨c + (K : ℝ), hlim⟩

#print axioms tendsto_of_tendsto_addCircle

/-- Les relations de dilatation imposent la transformation de Lucas
du couple formé par `q` et `q ^ 2 - t`. -/
theorem lucas_double_parameters {R : Type*} [CommRing R] [IsDomain R]
    (q t q₂ q₃ t₂ : R) (hq : q ≠ 0)
    (hq₂ : q₂ = 2 * t - q ^ 2) (hq₃ : q₃ = 3 * q * t - 2 * q ^ 3)
    (hcross : t₂ * q = q₃ * t) :
    q₂ = q ^ 2 - 2 * (q ^ 2 - t) ∧ q₂ ^ 2 - t₂ = (q ^ 2 - t) ^ 2 := by
  have ht₂ : t₂ = 3 * t ^ 2 - 2 * q ^ 2 * t := by
    apply mul_right_cancel₀ hq
    rw [hcross, hq₃]
    ring
  rw [hq₂, ht₂]
  constructor <;> ring

#print axioms lucas_double_parameters

/-- Le doublement des paramètres de Lucas sur une queue détermine
leur évolution aux indices `2 ^ k * n`. -/
theorem lucas_pow_two_iterate {R : Type*} [CommRing R]
    (q v : ℕ → R) (N n : ℕ) (hn : N ≤ n)
    (hdouble : ∀ m ≥ N, q (2 * m) = q m ^ 2 - 2 * v m ∧ v (2 * m) = v m ^ 2)
    (α β : R) (hq : q n = α + β) (hv : v n = α * β) (k : ℕ) :
    q (2 ^ k * n) = α ^ (2 ^ k) + β ^ (2 ^ k) ∧
      v (2 ^ k * n) = α ^ (2 ^ k) * β ^ (2 ^ k) := by
  induction k with
  | zero => simp [hq, hv]
  | succ k ih =>
      have hN : N ≤ 2 ^ k * n := hn.trans (Nat.le_mul_of_pos_left n (by positivity))
      have hindex : 2 ^ (k + 1) * n = 2 * (2 ^ k * n) := by
        rw [pow_succ]
        ac_rfl
      obtain ⟨hq₂, hv₂⟩ := hdouble (2 ^ k * n) hN
      rw [hindex, hq₂, hv₂, ih.1, ih.2, pow_succ (2 : ℕ) k]
      simp only [pow_mul]
      constructor <;> ring

#print axioms lucas_pow_two_iterate

/-- Le défaut de doublement s'exprime avec des dénominateurs normalisés. -/
theorem lucas_dilation_defect_eq (u a b c d : ℝ) (hu : u ≠ 0)
    (h₁ : 1 - a * u⁻¹ ≠ 0) (h₂ : 1 - b * (u⁻¹) ^ 2 ≠ 0) :
    ((u ^ 2 - b) / (u - a)) ^ 2 - 2 * ((u ^ 3 - c) / (u - a)) +
        (u ^ 4 - d) / (u ^ 2 - b) =
      ((a - b * u⁻¹) / (1 - a * u⁻¹)) ^ 2 -
        2 * ((b - c * u⁻¹) / (1 - a * u⁻¹)) +
        (b - d * (u⁻¹) ^ 2) / (1 - b * (u⁻¹) ^ 2) := by
  have hlin : 1 - a * u⁻¹ = (u - a) / u := by
    rw [sub_div, div_self hu, div_eq_mul_inv]
  have hquad : 1 - b * (u⁻¹) ^ 2 = (u ^ 2 - b) / u ^ 2 := by
    rw [sub_div, div_self (pow_ne_zero _ hu), div_eq_mul_inv, inv_pow]
  have hlin' : u - a ≠ 0 := by
    intro h
    exact h₁ (by rw [hlin, h, zero_div])
  have hquad' : u ^ 2 - b ≠ 0 := by
    intro h
    exact h₂ (by rw [hquad, h, zero_div])
  rw [hlin, hquad]
  field_simp [hu, hlin', hquad']
  ring

#print axioms lucas_dilation_defect_eq

/-- Le défaut de doublement tend vers zéro lorsque la phase tend vers
`+∞` et que les quatre erreurs tendent vers zéro. -/
theorem tendsto_lucas_dilation_defect (u e₁ e₂ e₃ e₄ : ℕ → ℝ)
    (hu : Tendsto u atTop atTop)
    (he₁ : Tendsto e₁ atTop (𝓝 0)) (he₂ : Tendsto e₂ atTop (𝓝 0))
    (he₃ : Tendsto e₃ atTop (𝓝 0)) (he₄ : Tendsto e₄ atTop (𝓝 0)) :
    Tendsto (fun n => ((u n ^ 2 - e₂ n) / (u n - e₁ n)) ^ 2 -
      2 * ((u n ^ 3 - e₃ n) / (u n - e₁ n)) +
      (u n ^ 4 - e₄ n) / (u n ^ 2 - e₂ n)) atTop (𝓝 0) := by
  have hx : Tendsto (fun n => (u n)⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero.comp hu
  have hx₂ : Tendsto (fun n => ((u n)⁻¹) ^ 2) atTop (𝓝 0) := by
    simpa using hx.pow 2
  have hden₁ : Tendsto (fun n => 1 - e₁ n * (u n)⁻¹) atTop (𝓝 1) := by
    simpa using (he₁.mul hx).const_sub 1
  have hden₂ : Tendsto (fun n => 1 - e₂ n * ((u n)⁻¹) ^ 2) atTop (𝓝 1) := by
    simpa using (he₂.mul hx₂).const_sub 1
  have hA : Tendsto (fun n => (e₁ n - e₂ n * (u n)⁻¹) / (1 - e₁ n * (u n)⁻¹)) atTop (𝓝 0) := by
    simpa [Pi.div_def] using (he₁.sub (he₂.mul hx)).div hden₁ one_ne_zero
  have hB : Tendsto (fun n => (e₂ n - e₃ n * (u n)⁻¹) / (1 - e₁ n * (u n)⁻¹)) atTop (𝓝 0) := by
    simpa [Pi.div_def] using (he₂.sub (he₃.mul hx)).div hden₁ one_ne_zero
  have hC : Tendsto (fun n =>
      (e₂ n - e₄ n * ((u n)⁻¹) ^ 2) / (1 - e₂ n * ((u n)⁻¹) ^ 2)) atTop (𝓝 0) := by
    simpa [Pi.div_def] using (he₂.sub (he₄.mul hx₂)).div hden₂ one_ne_zero
  have hlim := ((hA.pow 2).sub (hB.const_mul 2)).add hC
  simp only [zero_pow (by decide : (2 : ℕ) ≠ 0), mul_zero, sub_zero, add_zero] at hlim
  apply hlim.congr'
  filter_upwards [hu.eventually_gt_atTop 0, hden₁.eventually_ne one_ne_zero,
    hden₂.eventually_ne one_ne_zero] with n hn hn₁ hn₂
  exact (lucas_dilation_defect_eq (u n) (e₁ n) (e₂ n) (e₃ n) (e₄ n) hn.ne' hn₁ hn₂).symm

#print axioms tendsto_lucas_dilation_defect

/-- En dimension trois, la somme de deux produits colonne-ligne a un déterminant nul. -/
theorem det_fin_three_eq_zero_of_sum_outer_products {R : Type*} [CommRing R]
    (M : Matrix (Fin 3) (Fin 3) R) (u v u' v' : Fin 3 → R)
    (hM : ∀ i j, M i j = u i * v' j + v i * u' j) : M.det = 0 := by
  simp only [Matrix.det_fin_three, hM]
  ring

#print axioms det_fin_three_eq_zero_of_sum_outer_products

/-- Le numérateur de l'identité au double du rang se simplifie
pour tout facteur commun. -/
theorem doubled_quotient_numerator_identity {R : Type*} [CommRing R]
    (p q e f d h g scale : R) :
    scale * (p - e) * (q + f + d) + scale * (q - f) * (p + e + h) -
        2 * scale * (p * q - g) =
      scale * (2 * g - 2 * e * f + (p - e) * d + (q - f) * h) := by
  ring

#print axioms doubled_quotient_numerator_identity

/-- Si le déterminant du pinceau s'annule en `k + 1` points distincts,
le déterminant du coefficient de la variable s'annule. -/
theorem det_right_eq_zero_of_det_pencil_vanishes {R : Type*} [CommRing R] [IsDomain R]
    (k : ℕ) (A B : Matrix (Fin k) (Fin k) R) (t : Fin (k + 1) → R)
    (ht : Function.Injective t) (hdet : ∀ i, (A + t i • B).det = 0) : B.det = 0 := by
  let M : Matrix (Fin k) (Fin k) (Polynomial R) :=
    (Polynomial.X : Polynomial R) • B.map Polynomial.C + A.map Polynomial.C
  have heval (i : Fin (k + 1)) : M.det.eval (t i) = 0 := by
    change (Polynomial.evalRingHom (t i)) M.det = 0
    rw [RingHom.map_det]
    have hmap : (Polynomial.evalRingHom (t i)).mapMatrix M = A + t i • B := by
      ext m n
      change (M.map (Polynomial.evalRingHom (t i))) m n = _
      simp [M, smul_eq_mul, add_comm]
      exact mul_comm _ _
    rw [hmap]
    exact hdet i
  have hdegree : M.det.natDegree ≤ k := by
    simpa only [M, Fintype.card_fin] using Polynomial.natDegree_det_X_add_C_le B A
  have hp : M.det = 0 :=
    Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero M.det ht heval
      (by simpa only [Fintype.card_fin] using Nat.lt_succ_of_le hdegree)
  have hcoeff : M.det.coeff k = B.det := by
    simpa only [M, Fintype.card_fin] using Polynomial.coeff_det_X_add_C_card B A
  rw [← hcoeff, hp, Polynomial.coeff_zero]

#print axioms det_right_eq_zero_of_det_pencil_vanishes

/-- La borne des préfixes à partir de `a` contrôle la somme pondérée
sur l'intervalle non vide `[a,b[`, par sommation d'Abel. -/
theorem abs_sum_Ico_mul_le_of_prefix_bound (w s : ℕ → ℝ) (a b : ℕ) (ω : ℝ)
    (hab : a < b)
    (hprefix : ∀ j, a ≤ j → j ≤ b → |∑ n ∈ Finset.Ico a j, s n| ≤ ω) :
    |∑ n ∈ Finset.Ico a b, w n * s n| ≤
      ω * (|w (b - 1)| + ∑ n ∈ Finset.Ico a (b - 1), |w (n + 1) - w n|) := by
  let P (j : ℕ) := ∑ n ∈ Finset.Ico a j, s n
  let g (n : ℕ) := if a ≤ n then s n else 0
  have hlocal (j : ℕ) : (∑ n ∈ Finset.range j, g n) = P j := by
    have hfilter : (Finset.range j).filter (a ≤ ·) = Finset.Ico a j := by
      ext n
      simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_Ico]
      exact and_comm
    change (∑ n ∈ Finset.range j, if a ≤ n then s n else 0) = P j
    rw [← Finset.sum_filter, hfilter]
  have hsum : (∑ n ∈ Finset.Ico a b, w n * g n) = ∑ n ∈ Finset.Ico a b, w n * s n := by
    apply Finset.sum_congr rfl
    intro n hn
    simp only [g, ite_eq_left (Finset.mem_Ico.mp hn).1]
  have hzero : P a = 0 := by simp [P]
  have hparts : (∑ n ∈ Finset.Ico a b, w n * s n) =
      w (b - 1) * P b - ∑ n ∈ Finset.Ico a (b - 1), (w (n + 1) - w n) * P (n + 1) := by
    simpa only [smul_eq_mul, hlocal, hsum, hzero, mul_zero, sub_zero] using
      Finset.sum_Ico_by_parts w g hab
  rw [hparts]
  calc
    _ ≤ |w (b - 1) * P b| +
        |∑ n ∈ Finset.Ico a (b - 1), (w (n + 1) - w n) * P (n + 1)| := abs_sub _ _
    _ ≤ |w (b - 1)| * ω + ∑ n ∈ Finset.Ico a (b - 1), |w (n + 1) - w n| * ω := by
      apply add_le_add
      · rw [abs_mul]
        exact mul_le_mul_of_nonneg_left (hprefix b hab.le le_rfl) (abs_nonneg _)
      · refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun n hn => ?_)
        rw [abs_mul]
        obtain ⟨hl, hr⟩ := Finset.mem_Ico.mp hn
        exact mul_le_mul_of_nonneg_left (hprefix (n + 1) (by omega) (by omega)) (abs_nonneg _)
    _ = _ := by rw [← Finset.sum_mul, ← add_mul, mul_comm]

#print axioms abs_sum_Ico_mul_le_of_prefix_bound

/-- Dans un triplet d'angles positifs assez petits, le défaut linéaire
contrôle la somme de deux sinus diminuée du troisième. -/
theorem half_sub_le_sin_add_sub_sin (u v w : ℝ)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : 0 ≤ w)
    (hwuv : w ≤ u + v) (huv : u + v ≤ Real.pi / 3) :
    (u + v - w) / 2 ≤ Real.sin u + Real.sin v - Real.sin w := by
  have hpi : Real.pi / 3 ≤ Real.pi := by linarith [Real.pi_pos]
  have hsin_u : 0 ≤ Real.sin u := Real.sin_nonneg_of_nonneg_of_le_pi hu (by linarith)
  have hsin_v : 0 ≤ Real.sin v := Real.sin_nonneg_of_nonneg_of_le_pi hv (by linarith)
  have hadd : Real.sin (u + v) ≤ Real.sin u + Real.sin v := by
    rw [Real.sin_add]
    have h₁ := mul_le_mul_of_nonneg_left (Real.cos_le_one v) hsin_u
    have h₂ := mul_le_mul_of_nonneg_right (Real.cos_le_one u) hsin_v
    linarith only [h₁, h₂]
  have hderiv (z : ℝ) (hz : z ∈ interior (Set.Icc (0 : ℝ) (Real.pi / 3))) :
      (1 / 2 : ℝ) ≤ deriv Real.sin z := by
    have hz' : z ∈ Set.Icc (0 : ℝ) (Real.pi / 3) := interior_subset hz
    rw [Real.deriv_sin, ← Real.cos_pi_div_three]
    exact Real.cos_le_cos_of_nonneg_of_le_pi hz'.1 hpi hz'.2
  have hdiff := (convex_Icc (0 : ℝ) (Real.pi / 3)).mul_sub_le_image_sub_of_le_deriv
    Real.continuous_sin.continuousOn Real.differentiable_sin.differentiableOn hderiv
    w ⟨hw, hwuv.trans huv⟩ (u + v) ⟨add_nonneg hu hv, huv⟩ hwuv
  linarith only [hadd, hdiff]

#print axioms half_sub_le_sin_add_sub_sin

/-- Si les signes coïncident, la prédiction ne coûte rien. Sinon, on corrige
le signe du site `j` si `i` est bien prédit, et celui de `i` dans l'autre cas. -/
theorem abs_signed_sub_le_abs_sub_add_prediction_error (bi bj p vi vj : ℝ)
    (hbi : |bi| = 1) (hbj : |bj| = 1) :
    |bj * vj - bi * vi| ≤ |vj - vi| +
      2 * (if bi = bj then 0 else if bi = p then |vj| else |vi|) := by
  have hreplace (b b' x y : ℝ) (hb : |b| = 1) (hb' : |b'| = 1) :
      |b' * y - b * x| ≤ |y - x| + 2 * |y| := by
    have hsign : |b' - b| ≤ 2 := by
      calc
        |b' - b| ≤ |b'| + |b| := abs_sub _ _
        _ = 2 := by norm_num [hb', hb]
    calc
      |b' * y - b * x| = |b * (y - x) + (b' - b) * y| := by congr 1; ring
      _ ≤ |b * (y - x)| + |(b' - b) * y| := abs_add_le _ _
      _ ≤ _ := by
        rw [abs_mul, hb, one_mul, abs_mul]
        exact add_le_add (le_refl _) (mul_le_mul_of_nonneg_right hsign (abs_nonneg y))
  by_cases hsame : bi = bj
  · simp [hsame, ← mul_sub, hbj]
  · rw [ite_eq_right hsame]
    by_cases hip : bi = p
    · simpa only [ite_eq_left hip] using hreplace bi bj vi vj hbi hbj
    · simpa only [ite_eq_right hip, abs_sub_comm vi vj, abs_sub_comm (bi * vi) (bj * vj)] using
        hreplace bj bi vj vi hbj hbi

#print axioms abs_signed_sub_le_abs_sub_add_prediction_error

/-- Somme télescopique pondérée des différences sur une fenêtre d'origine `n`. -/
theorem sum_weighted_sub_shift (r : ℕ → ℝ) (w : ℝ) (n d : ℕ) :
    (∑ j ∈ Finset.range d, w ^ j * (r (n + j) - w * r (n + j + 1))) =
      r n - w ^ d * r (n + d) := by
  simpa only [pow_zero, Nat.add_zero, one_mul, pow_succ, Nat.add_assoc, mul_assoc,
    mul_sub] using Finset.sum_range_sub' (fun j => w ^ j * r (n + j)) d

#print axioms sum_weighted_sub_shift

/-- Le coefficient d'innovation à l'indice `i` de la fenêtre est la somme
pondérée des différences à partir du rang `n + i`. -/
theorem sum_window_innovation_eq (r : ℕ → ℝ) (θ : ℝ) (hθ : θ ≠ 0)
    (n d i : ℕ) (hi : i < d) :
    (∑ j ∈ Finset.range (d - i), (θ⁻¹) ^ j *
        (θ * r (n + i + j) - r (n + i + j + 1))) =
      θ * r (n + i) - (θ⁻¹) ^ (d - 1 - i) * r (n + d) := by
  have hmul : θ * θ⁻¹ = 1 := mul_inv_cancel₀ hθ
  calc
    _ = θ * (∑ j ∈ Finset.range (d - i), (θ⁻¹) ^ j *
        (r (n + i + j) - θ⁻¹ * r (n + i + j + 1))) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [mul_left_comm θ]
      simp only [mul_sub, ← mul_assoc θ, hmul, one_mul]
    _ = _ := by
      rw [sum_weighted_sub_shift, show n + i + (d - i) = n + d by omega,
        show d - i = d - 1 - i + 1 by omega, pow_succ', mul_sub,
        ← mul_assoc θ, ← mul_assoc θ, hmul, one_mul]

#print axioms sum_window_innovation_eq

/-- Une différence seconde nulle sous le seuil interdit toute baisse stricte
vers un terme sous ce seuil dans une suite infinie d'entiers naturels. -/
theorem le_next_of_below_threshold_of_second_difference (t : ℕ → ℕ) (j : ℕ)
    (hrec : ∀ n, 2 * t (n + 1) < j → t n + t (n + 2) = 2 * t (n + 1))
    (n : ℕ) (hsmall : 2 * t (n + 1) < j) : t n ≤ t (n + 1) := by
  by_contra! hlt
  have hdown (k : ℕ) : t (n + k + 1) < t (n + k) ∧ 2 * t (n + k + 1) < j := by
    induction k with
    | zero => simpa only [Nat.add_zero] using And.intro hlt hsmall
    | succ k ih =>
      have hstep := hrec (n + k) ih.2
      change t (n + k + 2) < t (n + k + 1) ∧ 2 * t (n + k + 2) < j
      have hnext : t (n + k + 2) < t (n + k + 1) := by omega
      exact ⟨hnext, by omega⟩
  exact not_strictAnti_of_wellFoundedLT (fun k : ℕ => t (n + k))
    (strictAnti_nat_of_succ_lt fun k => by simpa only [Nat.add_assoc] using (hdown k).1)

#print axioms le_next_of_below_threshold_of_second_difference

/-- Si les différences à pas `t` ont le décalage périodique `s` depuis `N`,
alors la suite admet le décalage `q * lcm s t` depuis le même rang dès que
`q` annule le groupe additif. -/
theorem eventually_periodic_of_periodic_differences {A : Type*} [AddCommGroup A]
    (u : ℕ → A) (q s t N : ℕ) (hann : ∀ a : A, q • a = 0)
    (hperiod : ∀ n ≥ N, u (n + s + t) - u (n + s) = u (n + t) - u n) :
    ∀ n ≥ N, u (n + q * Nat.lcm s t) = u n := by
  let Δ (p n : ℕ) := u (n + p) - u n
  let L := Nat.lcm s t
  have period_mul (f : ℕ → A) (p : ℕ) (hp : ∀ n ≥ N, f (n + p) = f n)
      (n k : ℕ) (hn : N ≤ n) : f (n + k * p) = f n := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Nat.succ_mul, ← Nat.add_assoc]
      exact (hp (n + k * p) (by omega)).trans ih
  have hsum (p m n : ℕ) :
      (∑ k ∈ Finset.range m, Δ p (n + k * p)) = Δ (m * p) n := by
    simpa only [Δ, Nat.add_mul, Nat.one_mul, Nat.zero_mul, Nat.add_zero, ← Nat.add_assoc]
      using Finset.sum_range_sub (fun k => u (n + k * p)) m
  have hstep (n : ℕ) (hn : N ≤ n) : Δ t (n + L) = Δ t n := by
    obtain ⟨a, ha⟩ : s ∣ L := Nat.dvd_lcm_left s t
    rw [ha, Nat.mul_comm s a]
    exact period_mul (Δ t) s hperiod n a hn
  have hblock (n : ℕ) (hn : N ≤ n) : Δ L (n + L) = Δ L n := by
    obtain ⟨b, hb⟩ : t ∣ L := Nat.dvd_lcm_right s t
    have hL : b * t = L := (Nat.mul_comm b t).trans hb.symm
    have hsumL (x : ℕ) : (∑ k ∈ Finset.range b, Δ t (x + k * t)) = Δ L x := by
      rw [← hL]
      exact hsum t b x
    rw [← hsumL (n + L), ← hsumL n]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [show n + L + k * t = n + k * t + L by omega]
    exact hstep (n + k * t) (by omega)
  intro n hn
  apply sub_eq_zero.mp
  change Δ (q * L) n = 0
  rw [← hsum L q n]
  calc
    _ = ∑ k ∈ Finset.range q, Δ L n :=
      Finset.sum_congr rfl fun k _ => period_mul (Δ L) L hblock n k hn
    _ = q • Δ L n := by simp
    _ = 0 := hann _

#print axioms eventually_periodic_of_periodic_differences

/-- Défaut de télescopage du quotient `a² / (b - a)` sur trois termes consécutifs. -/
theorem square_div_sub_difference_eq (a b c : ℝ) (hab : a ≠ b) (hbc : b ≠ c) :
    b ^ 2 / (c - b) - a ^ 2 / (b - a) - a =
      b * (b ^ 2 - a * c) / ((c - b) * (b - a)) := by
  field_simp [sub_ne_zero.mpr hab.symm, sub_ne_zero.mpr hbc.symm]
  ring

#print axioms square_div_sub_difference_eq

/-- Écart exact du quotient `u² / (v - u)` à sa valeur sur deux termes
d'une progression géométrique de rapport `β`. -/
theorem square_div_sub_geometric_error_eq (A β e f u v : ℝ)
    (hu : u = A - e) (hv : v = β * A - f) (hβ : β ≠ 1) (hvu : v ≠ u) :
    u ^ 2 / (v - u) - A / (β - 1) =
      (A * ((1 - 2 * β) * e + f) + (β - 1) * e ^ 2) / ((β - 1) * (v - u)) := by
  field_simp [sub_ne_zero.mpr hβ, sub_ne_zero.mpr hvu]
  rw [hu, hv]
  ring

#print axioms square_div_sub_geometric_error_eq

/-- Écart entre deux ajustements géométriques de rapports successifs `a / b`
et `b / c`, factorisé par l'écart de leurs valeurs initiales. -/
theorem adjacent_geometric_adjustments_sub (a b c : ℝ) (hb : b ≠ 0) (h : ℕ) :
    let t := a / b
    let v := b / c
    b * v * v ^ h - a * t ^ h =
      (b * v - a) * (v ^ h + t * ∑ i ∈ Finset.range h, v ^ (h - 1 - i) * t ^ i) := by
  dsimp only
  set t := a / b
  set v := b / c
  let S := ∑ i ∈ Finset.range h, v ^ (h - 1 - i) * t ^ i
  have ht : a = b * t := by rw [mul_comm, div_mul_cancel₀ _ hb]
  have hpow : (v - t) * S = v ^ h - t ^ h := by
    simpa only [S, mul_comm] using (Commute.all t v).mul_neg_geom_sum₂ h
  change b * v * v ^ h - a * t ^ h = (b * v - a) * (v ^ h + t * S)
  calc
    _ = (b * v - a) * v ^ h + a * (v ^ h - t ^ h) := by ring
    _ = _ := by rw [← hpow, ht]; ring

#print axioms adjacent_geometric_adjustments_sub

/-- Pour la matrice compagnon de trace `2`, deux facteurs `A₀` qui encadrent
`j` facteurs `A₁` ramènent le produit à `-j` fois `A₀`. -/
theorem companion_trace_two_sandwich (j : ℕ) :
    let A₀ : Matrix (Fin 2) (Fin 2) ℤ := !![0, 0; 1, 0]
    let A₁ : Matrix (Fin 2) (Fin 2) ℤ := !![2, -1; 1, 0]
    A₀ * A₁ ^ j * A₀ = (-(j : ℤ)) • A₀ := by
  intro A₀ A₁
  have hpow (k : ℕ) : A₁ ^ k = !![(k : ℤ) + 1, -(k : ℤ); (k : ℤ), 1 - (k : ℤ)] := by
    induction k with
    | zero => simp [Matrix.one_fin_two]
    | succ k ih =>
      rw [pow_succ, ih]
      unfold A₁
      rw [Matrix.mul_fin_two]
      ext i l
      fin_cases i <;> fin_cases l <;> simp <;> ring
  rw [hpow]
  unfold A₀
  rw [Matrix.mul_fin_two, Matrix.mul_fin_two]
  ext i l
  fin_cases i <;> fin_cases l <;> simp [Matrix.smul_apply]

#print axioms companion_trace_two_sandwich

/-- Si la suite entière quitte zéro, deux restes adjacents entre ces rangs
ont un module maximal au moins égal à `1 / (1 + β)`. -/
theorem exists_large_remainder_of_integer_leaves_zero (u : ℕ → ℤ) (z : ℕ → ℝ)
    (β : ℝ) (hβ : 0 ≤ β) (t m : ℕ) (htm : t ≤ m)
    (ht : u t = 0) (hm : u m ≠ 0)
    (hrec : ∀ k, t ≤ k → k < m →
      (u (k + 1) : ℝ) - β * (u k : ℝ) = β * z k - z (k + 1)) :
    ∃ k, t ≤ k ∧ k < m ∧ 1 / (1 + β) ≤ max |z k| |z (k + 1)| := by
  have exit (d : ℕ) (hne : u (t + d) ≠ 0) :
      ∃ k, t ≤ k ∧ k < t + d ∧ u k = 0 ∧ u (k + 1) ≠ 0 := by
    induction d with
    | zero => exact (hne (by simpa only [Nat.add_zero] using ht)).elim
    | succ d ih =>
      by_cases hcur : u (t + d) = 0
      · exact ⟨t + d, by omega, by omega, hcur, hne⟩
      · obtain ⟨k, hk, hkd, hkzero, hknext⟩ := ih hcur
        exact ⟨k, hk, by omega, hkzero, hknext⟩
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le htm
  obtain ⟨k, hk, hkm, hkzero, hknext⟩ := exit d hm
  refine ⟨k, hk, hkm, (div_le_iff₀ (by positivity : 0 < 1 + β)).mpr ?_⟩
  calc
    1 ≤ |(u (k + 1) : ℝ)| := by exact_mod_cast Int.one_le_abs hknext
    _ = |β * z k - z (k + 1)| := by
      simpa only [hkzero, Int.cast_zero, mul_zero, sub_zero] using congrArg abs (hrec k hk hkm)
    _ ≤ |β * z k| + |z (k + 1)| := abs_sub _ _
    _ = β * |z k| + |z (k + 1)| := by rw [abs_mul, abs_of_nonneg hβ]
    _ ≤ β * max |z k| |z (k + 1)| + max |z k| |z (k + 1)| :=
      add_le_add (mul_le_mul_of_nonneg_left (le_max_left _ _) hβ) (le_max_right _ _)
    _ = max |z k| |z (k + 1)| * (1 + β) := by ring

#print axioms exists_large_remainder_of_integer_leaves_zero

/-- Une erreur de prédiction strictement inférieure à `1/2` détermine la
continuation d'un bloc de longueur `h` d'une suite entière. -/
theorem eq_tail_of_matching_blocks_of_small_linear_error (w : ℕ → ℤ) (c : ℕ → ℝ)
    (h N : ℕ)
    (herror : ∀ n ≥ N,
      |(w (n + h) : ℝ) + ∑ i ∈ Finset.range h, c i * (w (n + i) : ℝ)| < 1 / 2)
    (n m : ℕ) (hn : N ≤ n) (hm : N ≤ m) (hmatch : ∀ i < h, w (n + i) = w (m + i)) :
    ∀ i, w (n + i) = w (m + i) := by
  let score (j : ℕ) := ∑ i ∈ Finset.range h, c i * (w (j + i) : ℝ)
  have next (j k : ℕ) (hj : N ≤ j) (hk : N ≤ k)
      (hblocks : ∀ i < h, w (j + i) = w (k + i)) : w (j + h) = w (k + h) := by
    have hs : score j = score k := by
      apply Finset.sum_congr rfl
      intro i hi
      rw [hblocks i (Finset.mem_range.mp hi)]
    have hj' : |(w (j + h) : ℝ) + score j| < 1 / 2 := herror j hj
    have hk' : |(w (k + h) : ℝ) + score j| < 1 / 2 := by
      rw [hs]
      exact herror k hk
    have hd : |((w (j + h) - w (k + h) : ℤ) : ℝ)| < 1 := by
      rw [Int.cast_sub]
      calc
        _ = |((w (j + h) : ℝ) + score j) - ((w (k + h) : ℝ) + score j)| := by
          rw [add_sub_add_right_eq_sub]
        _ ≤ |(w (j + h) : ℝ) + score j| + |(w (k + h) : ℝ) + score j| := abs_sub _ _
        _ < 1 := by linarith
    exact sub_eq_zero.mp (Int.abs_lt_one_iff.mp (by exact_mod_cast hd))
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    by_cases hi : i < h
    · exact hmatch i hi
    · have hnext := next (n + (i - h)) (m + (i - h)) (by omega) (by omega) (by
        intro k hk
        simpa only [Nat.add_assoc] using ih (i - h + k) (by omega))
      simpa only [Nat.add_assoc, Nat.sub_add_cancel (Nat.le_of_not_gt hi)] using hnext

#print axioms eq_tail_of_matching_blocks_of_small_linear_error

/-- Une marge de corrélation uniforme avec les profils `v h` subsiste dans
leurs combinaisons dont la somme des modules des coefficients est au plus `1`. -/
theorem correlation_gap_of_sum_abs_le_one {ι κ : Type*} (s : Finset ι) (p : Finset κ)
    (u : ι → ℝ) (v : κ → ι → ℝ) (c : κ → ℝ) (δ : ℝ)
    (hδ : δ ≤ ∑ i ∈ s, u i ^ 2) (hc : (∑ h ∈ p, |c h|) ≤ 1)
    (hv : ∀ h ∈ p, |∑ i ∈ s, u i * v h i| ≤ (∑ i ∈ s, u i ^ 2) - δ) :
    δ ≤ ∑ i ∈ s, u i * (u i - ∑ h ∈ p, c h * v h i) := by
  let E := ∑ i ∈ s, u i ^ 2
  let C (h : κ) := ∑ i ∈ s, u i * v h i
  have hnonneg : 0 ≤ E - δ := sub_nonneg.mpr hδ
  have hbound : |∑ h ∈ p, c h * C h| ≤ E - δ := by
    calc
      _ ≤ ∑ h ∈ p, |c h * C h| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ h ∈ p, |c h| * (E - δ) := by
        apply Finset.sum_le_sum
        intro h hh
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left (hv h hh) (abs_nonneg _)
      _ = (∑ h ∈ p, |c h|) * (E - δ) := by rw [Finset.sum_mul]
      _ ≤ E - δ := by simpa only [one_mul] using mul_le_mul_of_nonneg_right hc hnonneg
  have hcross : (∑ i ∈ s, u i * ∑ h ∈ p, c h * v h i) = ∑ h ∈ p, c h * C h := by
    simp only [C, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun h _ => Finset.sum_congr rfl fun i _ => ?_
    exact mul_left_comm _ _ _
  simp_rw [mul_sub]
  rw [Finset.sum_sub_distrib, hcross]
  simp_rw [← pow_two]
  change δ ≤ E - ∑ h ∈ p, c h * C h
  linarith [le_abs_self (∑ h ∈ p, c h * C h)]

#print axioms correlation_gap_of_sum_abs_le_one

/-- Sur le cercle unité, le carré de la corde `1 - w` est majoré par
quatre fois le défaut de la norme de `1 + w` à `2`. -/
theorem norm_one_sub_sq_le_four_mul_two_sub_norm_add (w : ℂ) (hw : ‖w‖ = 1) :
    ‖1 - w‖ ^ 2 ≤ 4 * (2 - ‖1 + w‖) := by
  have hsq : Complex.normSq w = 1 := by rw [← Complex.sq_norm, hw, one_pow]
  have hpar : ‖1 + w‖ ^ 2 + ‖1 - w‖ ^ 2 = 4 := by
    rw [Complex.sq_norm, Complex.sq_norm, Complex.normSq_add, Complex.normSq_sub,
      Complex.normSq_one, hsq]
    ring
  have hle : ‖1 + w‖ ≤ 2 := by
    simpa only [norm_one, hw, one_add_one_eq_two] using norm_add_le (1 : ℂ) w
  calc
    ‖1 - w‖ ^ 2 = (2 - ‖1 + w‖) * (2 + ‖1 + w‖) := by linear_combination hpar
    _ ≤ (2 - ‖1 + w‖) * 4 :=
      mul_le_mul_of_nonneg_left (by linarith only [hle]) (sub_nonneg.mpr hle)
    _ = 4 * (2 - ‖1 + w‖) := mul_comm _ _

#print axioms norm_one_sub_sq_le_four_mul_two_sub_norm_add

/-- Pour `a` et `w` de norme un, le défaut `a*c - b²` est contrôlé par
la différence seconde pondérée et le carré de la différence première. -/
theorem norm_hankel_minor_le_weighted_difference (a b c w : ℂ)
    (ha : ‖a‖ = 1) (hw : ‖w‖ = 1) :
    ‖a * c - b ^ 2‖ ≤ ‖a - 2 * w * b + w ^ 2 * c‖ + ‖a - w * b‖ ^ 2 := by
  have hfactor : w ^ 2 * (a * c - b ^ 2) =
      a * (a - 2 * w * b + w ^ 2 * c) - (a - w * b) ^ 2 := by ring
  calc
    ‖a * c - b ^ 2‖ = ‖w ^ 2 * (a * c - b ^ 2)‖ := by
      rw [norm_mul, norm_pow, hw, one_pow, one_mul]
    _ = ‖a * (a - 2 * w * b + w ^ 2 * c) - (a - w * b) ^ 2‖ := by rw [hfactor]
    _ ≤ ‖a * (a - 2 * w * b + w ^ 2 * c)‖ + ‖(a - w * b) ^ 2‖ := norm_sub_le _ _
    _ = ‖a - 2 * w * b + w ^ 2 * c‖ + ‖a - w * b‖ ^ 2 := by
      rw [norm_mul, norm_pow, ha, one_mul]

#print axioms norm_hankel_minor_le_weighted_difference

/-- Pour `|x| > 1`, multiplier l'ordonnée par `x` dans la série des puissances
inverses ajoute exactement le terme `sin (π * t)`. -/
theorem tsum_sin_inv_pow_shift (x t : ℝ) (hx : 1 < |x|) :
    let F (u : ℝ) := ∑' k : ℕ, Real.sin (Real.pi * u * (x⁻¹) ^ (k + 1))
    F (x * t) - F t = Real.sin (Real.pi * t) := by
  intro F
  have hx₀ : x ≠ 0 := by
    rintro rfl
    norm_num at hx
  have hxi : |x⁻¹| < 1 := by
    rw [abs_inv]
    exact inv_lt_one_of_one_lt₀ hx
  have hsum : Summable (fun k : ℕ => Real.sin (Real.pi * t * (x⁻¹) ^ k)) := by
    apply Summable.of_norm
    simpa only [Real.norm_eq_abs] using summable_abs_sin_of_abs_lt_one x⁻¹ (Real.pi * t) hxi
  have hshift : F (x * t) = ∑' k : ℕ, Real.sin (Real.pi * t * (x⁻¹) ^ k) := by
    refine tsum_congr fun k => congrArg Real.sin ?_
    rw [pow_succ]
    calc
      _ = (x * x⁻¹) * (Real.pi * t * (x⁻¹) ^ k) := by ring
      _ = _ := by rw [mul_inv_cancel₀ hx₀, one_mul]
  have hsplit : (∑' k : ℕ, Real.sin (Real.pi * t * (x⁻¹) ^ k)) =
      Real.sin (Real.pi * t) + F t := by
    simpa only [F, pow_zero, mul_one] using hsum.tsum_eq_zero_add
  rw [hshift, hsplit, add_sub_cancel_right]

#print axioms tsum_sin_inv_pow_shift

/-- Les valeurs de la série des puissances inverses aux deux extrémités
de la progression donnent la somme des `n` premiers sinus. -/
theorem tsum_sin_inv_pow_telescope (x t : ℝ) (hx : 1 < |x|) (n : ℕ) :
    let F (u : ℝ) := ∑' k : ℕ, Real.sin (Real.pi * u * (x⁻¹) ^ (k + 1))
    F (x ^ n * t) - F t = ∑ k ∈ Finset.range n, Real.sin (Real.pi * t * x ^ k) := by
  intro F
  have hstep (k : ℕ) :
      F (x ^ (k + 1) * t) - F (x ^ k * t) = Real.sin (Real.pi * t * x ^ k) := by
    rw [pow_succ', mul_assoc, mul_assoc (Real.pi : ℝ), mul_comm t (x ^ k)]
    exact tsum_sin_inv_pow_shift x (x ^ k * t) hx
  have htel := Finset.sum_range_sub (fun k => F (x ^ k * t)) n
  simpa only [hstep, pow_zero, one_mul] using htel.symm

#print axioms tsum_sin_inv_pow_telescope

/-- La série de `1 - cos` sur les puissances inverses positives est
sommable lorsque `|x| > 1`. -/
theorem summable_one_sub_cos_inv_pow (x t : ℝ) (hx : 1 < |x|) :
    Summable (fun k : ℕ => 1 - Real.cos (2 * Real.pi * t * (x⁻¹) ^ (k + 1))) := by
  let u (k : ℕ) := Real.pi * t * (x⁻¹) ^ k
  have hxi : |x⁻¹| < 1 := by
    rw [abs_inv]
    exact inv_lt_one_of_one_lt₀ hx
  have hsum : Summable (fun k : ℕ => 2 * |Real.sin (u k)|) :=
    (summable_abs_sin_of_abs_lt_one x⁻¹ (Real.pi * t) hxi).mul_left 2
  apply (summable_nat_add_iff (f := fun k : ℕ => 1 - Real.cos (2 * Real.pi * t * (x⁻¹) ^ k)) 1).2
  refine Summable.of_nonneg_of_le (fun k => sub_nonneg.mpr (Real.cos_le_one _)) ?_ hsum
  intro k
  rw [show 2 * Real.pi * t * (x⁻¹) ^ k = 2 * u k by dsimp [u]; ring,
    Real.cos_two_mul_eq_one_sub]
  have hsq := mul_le_mul_of_nonneg_right (Real.abs_sin_le_one (u k))
    (abs_nonneg (Real.sin (u k)))
  rw [abs_mul_abs_self] at hsq
  linarith only [hsq]

#print axioms summable_one_sub_cos_inv_pow

/-- Multiplier l'ordonnée par `x` dans le potentiel `C` ajoute exactement
le terme `1 - cos (2 * π * t)`. -/
theorem tsum_one_sub_cos_inv_pow_shift (x t : ℝ) (hx : 1 < |x|) :
    let C (u : ℝ) := ∑' k : ℕ, (1 - Real.cos (2 * Real.pi * u * (x⁻¹) ^ (k + 1)))
    C (x * t) - C t = 1 - Real.cos (2 * Real.pi * t) := by
  intro C
  have hx₀ : x ≠ 0 := by
    rintro rfl
    norm_num at hx
  have hsum : Summable (fun k : ℕ => 1 - Real.cos (2 * Real.pi * t * (x⁻¹) ^ k)) :=
    (summable_nat_add_iff 1).1 (summable_one_sub_cos_inv_pow x t hx)
  have hshift : C (x * t) = ∑' k : ℕ, (1 - Real.cos (2 * Real.pi * t * (x⁻¹) ^ k)) := by
    refine tsum_congr fun k => congrArg (fun y => 1 - Real.cos y) ?_
    rw [pow_succ]
    calc
      _ = (x * x⁻¹) * (2 * Real.pi * t * (x⁻¹) ^ k) := by ring
      _ = _ := by rw [mul_inv_cancel₀ hx₀, one_mul]
  have hsplit : (∑' k : ℕ, (1 - Real.cos (2 * Real.pi * t * (x⁻¹) ^ k))) =
      (1 - Real.cos (2 * Real.pi * t)) + C t := by
    simpa only [C, pow_zero, mul_one] using hsum.tsum_eq_zero_add
  rw [hshift, hsplit, add_sub_cancel_right]

#print axioms tsum_one_sub_cos_inv_pow_shift

/-- La variation du potentiel le long de `n` pas est la somme des `n`
défauts `1 - cos` correspondants. -/
theorem tsum_one_sub_cos_inv_pow_telescope (x t : ℝ) (hx : 1 < |x|) (n : ℕ) :
    let C (u : ℝ) := ∑' k : ℕ, (1 - Real.cos (2 * Real.pi * u * (x⁻¹) ^ (k + 1)))
    C (x ^ n * t) - C t = ∑ k ∈ Finset.range n, (1 - Real.cos (2 * Real.pi * t * x ^ k)) := by
  intro C
  have hstep (k : ℕ) :
      C (x ^ (k + 1) * t) - C (x ^ k * t) = 1 - Real.cos (2 * Real.pi * t * x ^ k) := by
    rw [pow_succ', mul_assoc, mul_assoc (2 * Real.pi), mul_comm t (x ^ k)]
    exact tsum_one_sub_cos_inv_pow_shift x (x ^ k * t) hx
  have htel := Finset.sum_range_sub (fun k => C (x ^ k * t)) n
  simpa only [hstep, pow_zero, one_mul] using htel.symm

#print axioms tsum_one_sub_cos_inv_pow_telescope

/-- Pour le correcteur alterné, l'accroissement en valeur absolue contrôle
les deux erreurs adjacentes. Ici `T n` correspond au rang `n + 1`. -/
theorem abs_increment_alternating_correction_lower_bound (F g : ℕ → ℝ) (L K : ℝ)
    (hstep : ∀ n, |F (n + 1) - F n| ≤ L * |g n|) :
    let T (n : ℕ) := F (n + 1) + (-1 : ℝ) ^ (n + 1) * K * |g n|
    ∀ n, (K - L) * |g (n + 1)| + K * |g n| ≤ |T (n + 1) - T n| := by
  intro T n
  let s : ℝ := (-1 : ℝ) ^ (n + 2)
  have hs : |s| = 1 := by simp [s, abs_pow]
  have hs₂ : s ^ 2 = 1 := by rw [← sq_abs, hs, one_pow]
  have hprev : (-1 : ℝ) ^ (n + 1) = -s := by
    dsimp [s]
    rw [show n + 2 = (n + 1) + 1 by omega, pow_succ]
    ring
  have heq : s * (T (n + 1) - T n) =
      K * |g (n + 1)| + K * |g n| + s * (F (n + 2) - F (n + 1)) := by
    change s * ((F (n + 2) + s * K * |g (n + 1)|) -
      (F (n + 1) + (-1 : ℝ) ^ (n + 1) * K * |g n|)) = _
    rw [hprev]
    linear_combination (K * (|g (n + 1)| + |g n|)) * hs₂
  have hnorm : |s * (F (n + 2) - F (n + 1))| ≤ L * |g (n + 1)| := by
    rw [abs_mul, hs, one_mul]
    exact hstep (n + 1)
  have hlo : -(L * |g (n + 1)|) ≤ s * (F (n + 2) - F (n + 1)) :=
    (neg_le_neg hnorm).trans (neg_abs_le _)
  calc
    _ ≤ s * (T (n + 1) - T n) := by rw [heq]; linarith only [hlo]
    _ ≤ _ := by
      simpa only [abs_mul, hs, one_mul] using le_abs_self (s * (T (n + 1) - T n))

#print axioms abs_increment_alternating_correction_lower_bound

/-- La convergence de la suite à correcteur alterné impose que les erreurs
tendent vers zéro si `0 ≤ L < K`. -/
theorem tendsto_zero_of_tendsto_alternating_correction (F g : ℕ → ℝ) (L K a : ℝ)
    (hL : 0 ≤ L) (hLK : L < K) (hstep : ∀ n, |F (n + 1) - F n| ≤ L * |g n|)
    (hT : Tendsto (fun n => F (n + 1) + (-1 : ℝ) ^ (n + 1) * K * |g n|) atTop (𝓝 a)) :
    Tendsto g atTop (𝓝 0) := by
  let T (n : ℕ) := F (n + 1) + (-1 : ℝ) ^ (n + 1) * K * |g n|
  change Tendsto T atTop (𝓝 a) at hT
  have hdiff : Tendsto (fun n => |T (n + 1) - T n|) atTop (𝓝 0) := by
    simpa only [Function.comp_def, sub_self, abs_zero] using
      ((hT.comp (tendsto_add_atTop_nat 1)).sub hT).abs
  have hK : 0 < K := hL.trans_lt hLK
  have hb (n : ℕ) : |g n| ≤ |T (n + 1) - T n| / K := by
    apply (le_div_iff₀ hK).2
    rw [mul_comm (|g n|)]
    exact (le_add_of_nonneg_left (mul_nonneg (sub_nonneg.mpr hLK.le) (abs_nonneg _))).trans
      (abs_increment_alternating_correction_lower_bound F g L K hstep n)
  have hlim : Tendsto (fun n => |T (n + 1) - T n| / K) atTop (𝓝 0) := by
    simpa only [zero_div] using hdiff.div_const K
  apply (tendsto_zero_iff_abs_tendsto_zero g).2
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim
    (fun n => abs_nonneg (g n)) hb

#print axioms tendsto_zero_of_tendsto_alternating_correction

/-- Deux multiplicateurs dont toutes les puissances dilatées sont à distance
au plus `ρ` des entiers coïncident ou sont séparés de plus de `2 * ρ`. -/
theorem eq_or_separated_of_persistent_integer_approximations (θ ρ μ ν : ℝ)
    (hθ : 1 < θ) (hsmall : 2 * ρ * (1 + θ) < 1)
    (hμ : ∀ n : ℕ, ∃ a : ℤ, |μ * θ ^ n - a| ≤ ρ)
    (hν : ∀ n : ℕ, ∃ b : ℤ, |ν * θ ^ n - b| ≤ ρ) :
    μ = ν ∨ 2 * ρ < |μ - ν| := by
  by_cases hclose : |μ - ν| ≤ 2 * ρ
  · left
    have hθ₀ : 0 < θ := zero_lt_one.trans hθ
    have hdist (n : ℕ) : ∃ j : ℤ, |(μ - ν) * θ ^ n - j| ≤ 2 * ρ := by
      obtain ⟨a, ha⟩ := hμ n
      obtain ⟨b, hb⟩ := hν n
      refine ⟨a - b, ?_⟩
      rw [Int.cast_sub, show (μ - ν) * θ ^ n - ((a : ℝ) - b) =
        (μ * θ ^ n - a) - (ν * θ ^ n - b) by ring]
      exact (abs_sub _ _).trans (by linarith only [ha, hb])
    have hbound (n : ℕ) : |(μ - ν) * θ ^ n| ≤ 2 * ρ := by
      induction n with
      | zero => simpa only [pow_zero, mul_one] using hclose
      | succ n ih =>
        obtain ⟨j, hj⟩ := hdist (n + 1)
        have hprod : |(μ - ν) * θ ^ (n + 1)| ≤ 2 * ρ * θ := by
          rw [pow_succ, ← mul_assoc, abs_mul, abs_of_pos hθ₀]
          exact mul_le_mul_of_nonneg_right ih hθ₀.le
        have hjabs : |(j : ℝ)| < 1 := by
          calc
            _ = |(μ - ν) * θ ^ (n + 1) - ((μ - ν) * θ ^ (n + 1) - j)| := by
              rw [sub_sub_cancel]
            _ ≤ |(μ - ν) * θ ^ (n + 1)| + |(μ - ν) * θ ^ (n + 1) - j| := abs_sub _ _
            _ ≤ 2 * ρ * θ + 2 * ρ := add_le_add hprod hj
            _ < 1 := by linarith only [hsmall]
        have hjzero : j = 0 := Int.abs_lt_one_iff.mp (by exact_mod_cast hjabs)
        simpa only [hjzero, Int.cast_zero, sub_zero] using hj
    by_contra hne
    have hpos : 0 < |μ - ν| := abs_pos.mpr (sub_ne_zero.mpr hne)
    obtain ⟨n, hn⟩ :=
      ((tendsto_pow_atTop_atTop_of_one_lt hθ).eventually_gt_atTop (2 * ρ / |μ - ν|)).exists
    have hn' := (div_lt_iff₀ hpos).mp hn
    have hb := hbound n
    rw [abs_mul, abs_of_pos (pow_pos hθ₀ n)] at hb
    exact (not_lt_of_ge hb) (by rwa [mul_comm |μ - ν| (θ ^ n)])
  · exact Or.inr (lt_of_not_ge hclose)

#print axioms eq_or_separated_of_persistent_integer_approximations

/-- Il existe seulement un nombre fini de multiplicateurs persistants de
hauteur au plus `H`, car leur premier arrondi les distingue. -/
theorem finite_bounded_persistent_integer_approximations (θ ρ H : ℝ)
    (hθ : 1 < θ) (hsmall : 2 * ρ * (1 + θ) < 1) :
    {μ : ℝ | |μ| ≤ H ∧ ∀ n : ℕ, ∃ a : ℤ, |μ * θ ^ n - a| ≤ ρ}.Finite := by
  let S := {μ : ℝ | |μ| ≤ H ∧ ∀ n : ℕ, ∃ a : ℤ, |μ * θ ^ n - a| ≤ ρ}
  have hround (μ : ℝ) (hμ : μ ∈ S) : |μ - (round μ : ℝ)| ≤ ρ := by
    obtain ⟨a, ha⟩ := hμ.2 0
    exact (round_le μ a).trans (by simpa only [pow_zero, mul_one] using ha)
  have hfinite : ((round : ℝ → ℤ) '' S).Finite := by
    refine (Set.finite_Icc ⌊-H - ρ⌋ ⌈H + ρ⌉).subset ?_
    rintro _ ⟨μ, hμ, rfl⟩
    have habs : |(round μ : ℝ)| ≤ H + ρ := by
      calc
        _ = |μ - (μ - (round μ : ℝ))| := by rw [sub_sub_cancel]
        _ ≤ |μ| + |μ - (round μ : ℝ)| := abs_sub _ _
        _ ≤ H + ρ := add_le_add hμ.1 (hround μ hμ)
    obtain ⟨hlo, hhi⟩ := abs_le.mp habs
    have hlo' : -H - ρ ≤ (round μ : ℝ) := by linarith only [hlo]
    exact ⟨by exact_mod_cast (Int.floor_le (-H - ρ)).trans hlo',
      by exact_mod_cast hhi.trans (Int.le_ceil (H + ρ))⟩
  refine hfinite.of_finite_image ?_
  intro μ hμ ν hν heq
  rcases eq_or_separated_of_persistent_integer_approximations θ ρ μ ν hθ hsmall hμ.2 hν.2 with
    he | hsep
  · exact he
  · have hdist : |μ - ν| ≤ 2 * ρ := by
      calc
        _ = |(μ - (round μ : ℝ)) - (ν - (round ν : ℝ))| := by
          rw [heq, sub_sub_sub_cancel_right]
        _ ≤ |μ - (round μ : ℝ)| + |ν - (round ν : ℝ)| := abs_sub _ _
        _ ≤ 2 * ρ := by linarith only [hround μ hμ, hround ν hν]
    exact (not_lt_of_ge hdist hsep).elim

#print axioms finite_bounded_persistent_integer_approximations

/-- Une seule hauteur borne les ancêtres des approximations de plus en plus
fines si et seulement si une orbite non nulle a ses distances aux entiers
tendant vers zéro. -/
theorem exists_tendsto_round_error_iff_bounded_ancestors (θ ρ : ℝ)
    (hθ : 1 < θ) (hρ : 0 < ρ) (hsmall : 2 * ρ * (1 + θ) < 1)
    (σ : ℕ → ℝ) (hσpos : ∀ j, 0 < σ j) (hσ : Tendsto σ atTop (𝓝 0)) :
    (∃ μ : ℝ, μ ≠ 0 ∧ Tendsto (fun n : ℕ => |μ * θ ^ n - (round (μ * θ ^ n) : ℝ)|)
      atTop (𝓝 0)) ↔
    ∃ H : ℝ, ∀ j : ℕ, ∃ μ : ℝ, μ ≠ 0 ∧ |μ| ≤ H ∧
      (∀ n : ℕ, ∃ a : ℤ, |μ * θ ^ n - a| ≤ ρ) ∧
      ∃ N : ℕ, ∀ n ≥ N, ∃ a : ℤ, |μ * θ ^ n - a| ≤ σ j := by
  constructor
  · rintro ⟨μ, hμ, hlim⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp ((tendsto_order.mp hlim).2 ρ hρ)
    let ν := μ * θ ^ N
    have hν : ν ≠ 0 := mul_ne_zero hμ (pow_ne_zero _ (by positivity))
    have hshift (n : ℕ) : ν * θ ^ n = μ * θ ^ (N + n) := by
      simp only [ν, pow_add, mul_assoc]
    refine ⟨|ν|, fun j => ⟨ν, hν, le_rfl, ?_, ?_⟩⟩
    · intro n
      refine ⟨round (ν * θ ^ n), ?_⟩
      rw [hshift]
      exact (hN (N + n) (by omega)).le
    · obtain ⟨M, hM⟩ := eventually_atTop.mp ((tendsto_order.mp hlim).2 (σ j) (hσpos j))
      refine ⟨M, fun n hn => ⟨round (ν * θ ^ n), ?_⟩⟩
      rw [hshift]
      exact (hM (N + n) (by omega)).le
  · rintro ⟨H, hH⟩
    let S := {μ : ℝ | |μ| ≤ H ∧ (∀ n : ℕ, ∃ a : ℤ, |μ * θ ^ n - a| ≤ ρ) ∧ μ ≠ 0}
    have hS : S.Finite :=
      (finite_bounded_persistent_integer_approximations θ ρ H hθ hsmall).subset
        (fun _ hμ => ⟨hμ.1, hμ.2.1⟩)
    have hfreq : ∃ᶠ j in (atTop : Filter ℕ), ∃ μ ∈ S,
        ∃ N : ℕ, ∀ n ≥ N, ∃ a : ℤ, |μ * θ ^ n - a| ≤ σ j := by
      refine Frequently.of_forall fun j => ?_
      obtain ⟨μ, hμ, hb, hp, hj⟩ := hH j
      exact ⟨μ, ⟨hb, hp, hμ⟩, hj⟩
    obtain ⟨μ, hμ, hfreqμ⟩ := hS.frequently_exists.mp hfreq
    refine ⟨μ, hμ.2.2, tendsto_order.mpr ⟨?_, ?_⟩⟩
    · exact fun a ha => Eventually.of_forall fun n => ha.trans_le (abs_nonneg _)
    · intro ε hε
      obtain ⟨j, ⟨N, hN⟩, hj⟩ := (hfreqμ.and_eventually ((tendsto_order.mp hσ).2 ε hε)).exists
      refine eventually_atTop.mpr ⟨N, fun n hn => ?_⟩
      obtain ⟨a, ha⟩ := hN n hn
      exact ((round_le _ a).trans ha).trans_lt hj

#print axioms exists_tendsto_round_error_iff_bounded_ancestors

/-- Une erreur `ρ / |x|^L` sur le multiplicateur contrôle la différence des
sommes signées sur tout ensemble d'indices au plus `L - m`. -/
theorem abs_sin_sum_sub_le_of_close_multiplier (x t t' ρ : ℝ) (L m : ℕ)
    (s : Finset ℕ) (hx : 1 < |x|) (hm : m ≤ L)
    (ht : |t - t'| ≤ ρ / |x| ^ L) (hs : ∀ n ∈ s, n ≤ L - m) :
    |∑ n ∈ s, (Real.sin (Real.pi * t * x ^ n) - Real.sin (Real.pi * t' * x ^ n))| ≤
      Real.pi * ρ * |x| / ((|x| - 1) * |x| ^ m) := by
  let q := |x|
  have hq₀ : 0 < q := zero_lt_one.trans hx
  have hq₁ : 0 < q - 1 := sub_pos.mpr hx
  have hc : 0 ≤ Real.pi * ρ / q ^ L := by
    rw [mul_div_assoc]
    exact mul_nonneg Real.pi_pos.le ((abs_nonneg _).trans ht)
  have hterm (n : ℕ) :
      |Real.sin (Real.pi * t * x ^ n) - Real.sin (Real.pi * t' * x ^ n)| ≤
        (Real.pi * ρ / q ^ L) * q ^ n := by
    calc
      _ ≤ |Real.pi * t * x ^ n - Real.pi * t' * x ^ n| := Real.abs_sin_sub_sin_le _ _
      _ = Real.pi * |t - t'| * q ^ n := by
        rw [show Real.pi * t * x ^ n - Real.pi * t' * x ^ n =
          Real.pi * (t - t') * x ^ n by ring, abs_mul, abs_mul, abs_of_pos Real.pi_pos, abs_pow]
      _ ≤ _ := by
        rw [mul_div_assoc]
        exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left ht Real.pi_pos.le)
          (pow_nonneg hq₀.le n)
  have hgeom : (∑ n ∈ s, q ^ n) ≤ q ^ (L - m + 1) / (q - 1) := by
    calc
      _ ≤ ∑ n ∈ Finset.range (L - m + 1), q ^ n := by
        apply Finset.sum_le_sum_of_subset_of_nonneg
        · exact fun n hn => Finset.mem_range.mpr (Nat.lt_succ_of_le (hs n hn))
        · exact fun n _ _ => pow_nonneg hq₀.le n
      _ = (q ^ (L - m + 1) - 1) / (q - 1) := geom_sum_eq (ne_of_gt hx) _
      _ ≤ _ := div_le_div_of_nonneg_right (sub_le_self _ zero_le_one) hq₁.le
  calc
    _ ≤ ∑ n ∈ s, |Real.sin (Real.pi * t * x ^ n) - Real.sin (Real.pi * t' * x ^ n)| :=
      Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ n ∈ s, (Real.pi * ρ / q ^ L) * q ^ n := Finset.sum_le_sum fun n _ => hterm n
    _ = (Real.pi * ρ / q ^ L) * ∑ n ∈ s, q ^ n := by rw [Finset.mul_sum]
    _ ≤ (Real.pi * ρ / q ^ L) * (q ^ (L - m + 1) / (q - 1)) :=
      mul_le_mul_of_nonneg_left hgeom hc
    _ = Real.pi * ρ * q / ((q - 1) * q ^ m) := by
      have hpow : q ^ L = q ^ (L - m) * q ^ m := by rw [← pow_add, Nat.sub_add_cancel hm]
      rw [hpow, pow_succ]
      field_simp [hq₀.ne', hq₁.ne']

#print axioms abs_sin_sum_sub_le_of_close_multiplier

/-- Le dernier entier approchant `t * x^L` détermine un multiplicateur
de remplacement, avec le même contrôle sur les sommes signées. -/
theorem abs_sin_sum_sub_le_of_last_integer_approximation (x t ρ : ℝ) (L m : ℕ)
    (a : ℤ) (s : Finset ℕ) (hx : 1 < |x|) (hm : m ≤ L)
    (ht : |t * x ^ L - a| ≤ ρ) (hs : ∀ n ∈ s, n ≤ L - m) :
    |∑ n ∈ s, (Real.sin (Real.pi * t * x ^ n) -
      Real.sin (Real.pi * ((a : ℝ) / x ^ L) * x ^ n))| ≤
      Real.pi * ρ * |x| / ((|x| - 1) * |x| ^ m) := by
  refine abs_sin_sum_sub_le_of_close_multiplier x t ((a : ℝ) / x ^ L) ρ L m s hx hm ?_ hs
  have hx₀ : x ≠ 0 := by
    rintro rfl
    norm_num at hx
  have heq : t - (a : ℝ) / x ^ L = (t * x ^ L - a) / x ^ L := by
    rw [sub_div, mul_div_cancel_right₀ _ (pow_ne_zero _ hx₀)]
  rw [heq, abs_div, abs_pow]
  exact div_le_div_of_nonneg_right ht (pow_nonneg (abs_nonneg x) L)

#print axioms abs_sin_sum_sub_le_of_last_integer_approximation

/-- Une majoration globale du reste du développement cubique du sinus. -/
theorem abs_sin_sub_add_cube_div_six_le (x : ℝ) :
    |Real.sin x - x + x ^ 3 / 6| ≤ |x| ^ 5 / 3 := by
  by_cases hx : |x| ≤ 1
  · rw [show Real.sin x - x + x ^ 3 / 6 = Real.sin x - (x - x ^ 3 / 6) by ring]
    exact (Real.sin_bound hx).trans
      (div_le_div_of_nonneg_left (pow_nonneg (abs_nonneg x) _) (by norm_num) (by norm_num))
  · have hpow : |x| ^ 3 ≤ |x| ^ 5 :=
      pow_le_pow_right₀ (lt_of_not_ge hx).le (by norm_num)
    calc
      _ ≤ |Real.sin x - x| + |x ^ 3 / 6| := abs_add_le _ _
      _ ≤ |x| ^ 3 / 6 + |x| ^ 3 / 6 := by
        rw [abs_div, abs_pow, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 6),
          abs_sub_comm (Real.sin x) x]
        exact add_le_add (Real.abs_sub_sin_le x) le_rfl
      _ = |x| ^ 3 / 3 := by ring
      _ ≤ _ := div_le_div_of_nonneg_right hpow (by norm_num)

#print axioms abs_sin_sub_add_cube_div_six_le

/-- Des poids bornés préservent la sommabilité absolue du reste cubique
si les puissances cinquièmes des angles sont absolument sommables. -/
theorem summable_abs_mul_sin_sub_add_cube_div_six (h w : ℕ → ℝ) {B : ℝ}
    (hw : ∀ n, |w n| ≤ B) (hfive : Summable (fun n => |h n| ^ 5)) :
    Summable (fun n => |w n * (Real.sin (h n) - h n + h n ^ 3 / 6)|) := by
  have hB : 0 ≤ B := (abs_nonneg (w 0)).trans (hw 0)
  refine (hfive.mul_left (B / 3)).of_nonneg_of_le (fun _ => abs_nonneg _) fun n => ?_
  rw [abs_mul]
  calc
    _ ≤ B * (|h n| ^ 5 / 3) :=
      mul_le_mul (hw n) (abs_sin_sub_add_cube_div_six_le (h n)) (abs_nonneg _) hB
    _ = _ := by ring

#print axioms summable_abs_mul_sin_sub_add_cube_div_six

/-- La correction cubique du sinus laisse un reste absolument sommable
si les puissances cinquièmes des angles sont absolument sommables. -/
theorem summable_abs_sin_sub_add_cube_div_six (h : ℕ → ℝ)
    (hfive : Summable (fun n => |h n| ^ 5)) :
    Summable (fun n => |Real.sin (h n) - h n + h n ^ 3 / 6|) := by
  simpa using summable_abs_mul_sin_sub_add_cube_div_six h (fun _ => 1)
    (B := 1) (by norm_num) hfive

#print axioms summable_abs_sin_sub_add_cube_div_six

/-- Le remplacement par le développement cubique conserve la convergence
dans l'ordre naturel, avec un décalage explicite de la limite. -/
theorem tendsto_sum_weighted_sin_iff_tendsto_sum_cubic (h w : ℕ → ℝ) {B : ℝ}
    (hw : ∀ n, |w n| ≤ B) (hfive : Summable (fun n => |h n| ^ 5)) (L : ℝ) :
    Tendsto (fun N => ∑ n ∈ Finset.range N, w n * Real.sin (h n)) atTop (𝓝 L) ↔
      Tendsto (fun N => ∑ n ∈ Finset.range N, w n * (h n - h n ^ 3 / 6)) atTop
        (𝓝 (L - ∑' n, w n * (Real.sin (h n) - h n + h n ^ 3 / 6))) := by
  let e (n : ℕ) := w n * (Real.sin (h n) - h n + h n ^ 3 / 6)
  have he : Summable e := Summable.of_norm (by
    simpa only [e, Real.norm_eq_abs] using summable_abs_mul_sin_sub_add_cube_div_six h w hw hfive)
  have hsum (N : ℕ) : (∑ n ∈ Finset.range N, w n * Real.sin (h n)) =
      (∑ n ∈ Finset.range N, w n * (h n - h n ^ 3 / 6)) + (∑ n ∈ Finset.range N, e n) := by
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro n _
    dsimp only [e]
    ring
  simp_rw [hsum]
  constructor
  · intro hL
    simpa only [add_sub_cancel_right] using hL.sub he.hasSum.tendsto_sum_nat
  · intro hL
    change Tendsto _ atTop (𝓝 (L - ∑' n, e n)) at hL
    simpa only [sub_add_cancel] using hL.add he.hasSum.tendsto_sum_nat

#print axioms tendsto_sum_weighted_sin_iff_tendsto_sum_cubic

/-- Sur tout intervalle de départ `A` et de longueur `N`, une rotation
unitaire non triviale a une somme géométrique uniformément bornée. -/
theorem norm_sum_pow_shift_le (z : ℂ) (hz : ‖z‖ = 1) (hz₁ : z ≠ 1) (A N : ℕ) :
    ‖∑ n ∈ Finset.range N, z ^ (A + n)‖ ≤ 2 / ‖1 - z‖ := by
  let S : ℂ := ∑ n ∈ Finset.range N, z ^ (A + n)
  have htel : S * (1 - z) = z ^ A * (1 - z ^ N) := by
    dsimp only [S]
    simp_rw [pow_add]
    rw [← Finset.mul_sum, mul_assoc, geom_sum_mul_neg]
  have hpos : 0 < ‖(1 : ℂ) - z‖ :=
    norm_pos_iff.mpr (sub_ne_zero.mpr hz₁.symm)
  change ‖S‖ ≤ _
  apply (le_div_iff₀ hpos).mpr
  rw [← norm_mul, htel, norm_mul, norm_pow, hz, one_pow, one_mul]
  simpa only [norm_one, norm_pow, hz, one_pow, one_add_one_eq_two] using
    norm_sub_le (1 : ℂ) (z ^ N)

#print axioms norm_sum_pow_shift_le

/-- L'écart entre l'énergie réelle d'une rotation et sa valeur moyenne est
uniformément borné sur les intervalles, si le carré de la rotation est non trivial. -/
theorem abs_sum_re_sq_sub_mean_le (c z : ℂ) (hz : ‖z‖ = 1) (hz₂ : z ^ 2 ≠ 1)
    (A N : ℕ) :
    |(∑ n ∈ Finset.range N, (c * z ^ (A + n)).re ^ 2) - (N : ℝ) * ‖c‖ ^ 2 / 2| ≤
      ‖c‖ ^ 2 / ‖1 - z ^ 2‖ := by
  have hgeom := norm_sum_pow_shift_le (z ^ 2) (by rw [norm_pow, hz, one_pow]) hz₂ A N
  have hterm (n : ℕ) :
      (c * z ^ (A + n)).re ^ 2 - ‖c‖ ^ 2 / 2 =
        (c ^ 2 * (z ^ 2) ^ (A + n)).re / 2 := by
    let w := c * z ^ (A + n)
    have hw : ‖w‖ = ‖c‖ := by simp [w, norm_pow, hz]
    have hs : w ^ 2 = c ^ 2 * (z ^ 2) ^ (A + n) := by
      dsimp only [w]
      rw [mul_pow, ← pow_mul, ← pow_mul, Nat.mul_comm (A + n) 2]
    have hwre : (w ^ 2).re = w.re * w.re - w.im * w.im := by
      simpa only [pow_two] using Complex.mul_re w w
    have hid : w.re ^ 2 - ‖w‖ ^ 2 / 2 = (w ^ 2).re / 2 := by
      rw [Complex.sq_norm, Complex.normSq_apply, hwre]
      ring
    change w.re ^ 2 - _ = _
    rw [← hw, ← hs]
    exact hid
  have hsum : (∑ n ∈ Finset.range N, (c * z ^ (A + n)).re ^ 2) -
        (N : ℝ) * ‖c‖ ^ 2 / 2 =
        (c ^ 2 * ∑ n ∈ Finset.range N, (z ^ 2) ^ (A + n)).re / 2 := by
    have hre := map_sum Complex.reCLM (fun n => c ^ 2 * (z ^ 2) ^ (A + n)) (Finset.range N)
    simp only [Complex.reCLM_apply] at hre
    calc
      _ = ∑ n ∈ Finset.range N, ((c * z ^ (A + n)).re ^ 2 - ‖c‖ ^ 2 / 2) := by
        rw [Finset.sum_sub_distrib]
        simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_div_assoc]
      _ = _ := by
        simp_rw [hterm]
        rw [Finset.mul_sum, hre]
        simp only [div_eq_mul_inv, Finset.sum_mul]
  rw [hsum, abs_div, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
  calc
    _ ≤ ‖c ^ 2 * (∑ n ∈ Finset.range N, (z ^ 2) ^ (A + n))‖ / 2 :=
      div_le_div_of_nonneg_right (Complex.abs_re_le_norm _) (by norm_num)
    _ ≤ (‖c‖ ^ 2 * (2 / ‖1 - z ^ 2‖)) / 2 := by
      rw [norm_mul, norm_pow]
      exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hgeom (sq_nonneg _))
        (by norm_num)
    _ = _ := by ring

#print axioms abs_sum_re_sq_sub_mean_le

/-- Deux multiplicateurs approchés uniformément par des suites entières
coïncident si les suites commencent par le même entier. -/
theorem eq_of_persistent_integer_approximations_initial_eq (θ ρ s t : ℝ)
    (hθ : 1 < θ) (hsmall : 2 * ρ * (1 + θ) < 1) (a b : ℕ → ℤ)
    (ha : ∀ n : ℕ, |s * θ ^ n - a n| ≤ ρ)
    (hb : ∀ n : ℕ, |t * θ ^ n - b n| ≤ ρ) (hzero : a 0 = b 0) : s = t := by
  have ha₀ : |s - (a 0 : ℝ)| ≤ ρ := by
    simpa only [pow_zero, mul_one] using ha 0
  have hb₀ : |t - (a 0 : ℝ)| ≤ ρ := by
    simpa only [pow_zero, mul_one, ← hzero] using hb 0
  refine (eq_or_separated_of_persistent_integer_approximations θ ρ s t hθ hsmall
    (fun n => ⟨a n, ha n⟩) (fun n => ⟨b n, hb n⟩)).resolve_right (not_lt_of_ge ?_)
  rw [← sub_sub_sub_cancel_right s t (a 0 : ℝ), two_mul]
  exact (abs_sub _ _).trans (add_le_add ha₀ hb₀)

#print axioms eq_of_persistent_integer_approximations_initial_eq

/-- Le premier entier force un écart d'au moins `1 - 2 * ρ`
entre deux multiplicateurs persistants distincts. -/
theorem one_sub_two_mul_le_abs_sub_of_persistent_integer_approximations (θ ρ s t : ℝ)
    (hθ : 1 < θ) (hsmall : 2 * ρ * (1 + θ) < 1) (a b : ℕ → ℤ)
    (ha : ∀ n : ℕ, |s * θ ^ n - a n| ≤ ρ)
    (hb : ∀ n : ℕ, |t * θ ^ n - b n| ≤ ρ) (hne : s ≠ t) :
    1 - 2 * ρ ≤ |s - t| := by
  have hzero : a 0 ≠ b 0 :=
    fun heq => hne (eq_of_persistent_integer_approximations_initial_eq
      θ ρ s t hθ hsmall a b ha hb heq)
  have hgap : (1 : ℝ) ≤ |(a 0 : ℝ) - (b 0 : ℝ)| := by
    have hint : (1 : ℤ) ≤ |a 0 - b 0| :=
      le_of_not_gt fun h => hzero (sub_eq_zero.mp (Int.abs_lt_one_iff.mp h))
    exact_mod_cast hint
  have ha₀ : |s - (a 0 : ℝ)| ≤ ρ := by
    simpa only [pow_zero, mul_one] using ha 0
  have hb₀ : |t - (b 0 : ℝ)| ≤ ρ := by
    simpa only [pow_zero, mul_one] using hb 0
  have hupper : |(a 0 : ℝ) - (b 0 : ℝ)| ≤ |s - t| + (ρ + ρ) := by
    calc
      _ = |(s - t) - ((s - (a 0 : ℝ)) - (t - (b 0 : ℝ)))| := by
        congr 1
        ring
      _ ≤ |s - t| + |(s - (a 0 : ℝ)) - (t - (b 0 : ℝ))| := abs_sub _ _
      _ ≤ _ := add_le_add le_rfl ((abs_sub _ _).trans (add_le_add ha₀ hb₀))
  linarith only [hgap, hupper]

#print axioms one_sub_two_mul_le_abs_sub_of_persistent_integer_approximations

/-- Si les `H + 1` premiers multiples de `t` approchent les entiers à
distance au plus `e < 1 / 3`, alors `t` approche un entier à distance `e / H`. -/
theorem exists_int_abs_sub_le_div_of_mul_approximations (t e : ℝ) (H : ℕ)
    (hH : 1 ≤ H) (hsmall : 3 * e < 1)
    (happrox : ∀ h : ℕ, h ≤ H → ∃ c : ℤ, |(h : ℝ) * t - c| ≤ e) :
    ∃ b : ℤ, |t - b| ≤ e / (H : ℝ) := by
  obtain ⟨b, hb⟩ := happrox 1 hH
  have hb₁ : |t - (b : ℝ)| ≤ e := by simpa only [Nat.cast_one, one_mul] using hb
  have he : 0 ≤ e := (abs_nonneg _).trans hb₁
  have hlinear (h : ℕ) (hh : h ≤ H) (c : ℤ) (hc : |(h : ℝ) * t - c| ≤ e) :
      c = (h : ℤ) * b := by
    induction h generalizing c with
    | zero =>
      have hce : |(c : ℝ)| ≤ e := by
        simpa only [Nat.cast_zero, zero_mul, zero_sub, abs_neg] using hc
      have hclt : |(c : ℝ)| < 1 := hce.trans_lt (by linarith only [he, hsmall])
      simpa only [Nat.cast_zero, zero_mul] using
        (Int.abs_lt_one_iff.mp (by exact_mod_cast hclt : |c| < 1))
    | succ h ih =>
      have hh' : h ≤ H := Nat.le_of_succ_le hh
      obtain ⟨a, ha⟩ := happrox h hh'
      have hcost : |(c : ℝ) - (a : ℝ) - (b : ℝ)| < 1 := by
        have hidentity :
            (c : ℝ) - (a : ℝ) - (b : ℝ) =
              ((h : ℝ) * t - a) + (t - b) - (((h + 1 : ℕ) : ℝ) * t - c) := by
          rw [Nat.cast_succ]
          ring
        rw [hidentity]
        calc
          _ ≤ |((h : ℝ) * t - a) + (t - b)| + |((h + 1 : ℕ) : ℝ) * t - c| :=
            abs_sub _ _
          _ ≤ (|(h : ℝ) * t - a| + |t - b|) + |((h + 1 : ℕ) : ℝ) * t - c| :=
            add_le_add (abs_add_le _ _) le_rfl
          _ ≤ (e + e) + e := add_le_add (add_le_add ha hb₁) hc
          _ < 1 := by linarith only [hsmall]
      have hzero : c - a - b = 0 :=
        Int.abs_lt_one_iff.mp (by exact_mod_cast hcost)
      rw [ih hh' a ha] at hzero
      rw [Nat.cast_succ, add_mul, one_mul]
      linarith only [hzero]
  obtain ⟨c, hc⟩ := happrox H le_rfl
  rw [hlinear H le_rfl c hc, Int.cast_mul, Int.cast_natCast, ← mul_sub, abs_mul,
    abs_of_nonneg (Nat.cast_nonneg H)] at hc
  have hHpos : 0 < (H : ℝ) := by exact_mod_cast (show 0 < H by omega)
  refine ⟨b, (le_div_iff₀ hHpos).mpr ?_⟩
  rwa [mul_comm]

#print axioms exists_int_abs_sub_le_div_of_mul_approximations

/-- Sur le quart de période croissant, l'écart de sinus domine deux fois
le carré de l'écart des arguments normalisés par `π`. -/
theorem two_mul_sub_sq_le_sin_pi_mul_sub_sin_pi_mul (u v : ℝ)
    (hu : 0 ≤ u) (huv : u ≤ v) (hv : v ≤ 1 / 2) :
    2 * (v - u) ^ 2 ≤ Real.sin (Real.pi * v) - Real.sin (Real.pi * u) := by
  have huπ : 0 ≤ Real.pi * u := mul_nonneg Real.pi_pos.le hu
  have huvπ : Real.pi * u ≤ Real.pi * v :=
    mul_le_mul_of_nonneg_left huv Real.pi_pos.le
  have hvπ : Real.pi * v ≤ Real.pi / 2 := by
    calc
      _ ≤ Real.pi * (1 / 2) := mul_le_mul_of_nonneg_left hv Real.pi_pos.le
      _ = _ := by rw [mul_one_div]
  have hscale (x : ℝ) : (2 / Real.pi) * (Real.pi * x / 2) = x := by
    field_simp [Real.pi_pos.ne']
  have hsin : v - u ≤ Real.sin ((Real.pi * v - Real.pi * u) / 2) := by
    simpa only [← mul_sub, hscale] using
      (Real.mul_le_sin (x := (Real.pi * v - Real.pi * u) / 2) (by linarith) (by linarith))
  have hcos : v - u ≤ Real.cos ((Real.pi * v + Real.pi * u) / 2) := by
    have hcos' : 1 - (v + u) ≤ Real.cos ((Real.pi * v + Real.pi * u) / 2) := by
      simpa only [← mul_add, hscale] using
        (Real.one_sub_mul_le_cos (x := (Real.pi * v + Real.pi * u) / 2)
          (by linarith) (by linarith))
    exact (by linarith only [hv] : v - u ≤ 1 - (v + u)).trans hcos'
  have hd : 0 ≤ v - u := sub_nonneg.mpr huv
  rw [Real.sin_sub_sin, mul_assoc, pow_two]
  exact mul_le_mul_of_nonneg_left (mul_le_mul hsin hcos hd (hd.trans hsin)) (by norm_num)

#print axioms two_mul_sub_sq_le_sin_pi_mul_sub_sin_pi_mul

/-- Une suite réelle de variation totale finie dont les sommes partielles
sont bornées est de carré sommable. -/
theorem summable_sq_of_bounded_partial_sums_of_summable_variation (a : ℕ → ℝ) (B : ℝ)
    (hB : ∀ N, |∑ n ∈ Finset.range N, a n| ≤ B)
    (hvar : Summable (fun n => |a (n + 1) - a n|)) :
    Summable (fun n => a n ^ 2) := by
  let u (N : ℕ) := -(∑ n ∈ Finset.range N, a n)
  let V := ∑' n, |a (n + 1) - a n|
  have hu (N : ℕ) : |u N| ≤ B := by simpa only [u, abs_neg] using hB N
  have hu₀ : u 0 = 0 := by simp [u]
  have hB₀ : 0 ≤ B := (abs_nonneg _).trans (hu 0)
  have hstep (n : ℕ) : a n = u n - u (n + 1) := by
    dsimp only [u]
    rw [Finset.sum_range_succ]
    ring
  have ha (n : ℕ) : |a n| ≤ 2 * B := by
    rw [hstep n, two_mul]
    exact (abs_sub _ _).trans (add_le_add (hu n) (hu (n + 1)))
  refine summable_of_sum_range_le (c := B * (2 * B) + B * V) (fun n => sq_nonneg _) ?_
  intro N
  have hboundary : -(u N * a N) ≤ B * (2 * B) := by
    calc
      _ ≤ |u N * a N| := neg_le_abs _
      _ = |u N| * |a N| := abs_mul _ _
      _ ≤ _ := mul_le_mul (hu N) (ha N) (abs_nonneg _) hB₀
  have hsum : (∑ n ∈ Finset.range N, u (n + 1) * (a (n + 1) - a n)) ≤ B * V := by
    calc
      _ ≤ ∑ n ∈ Finset.range N, B * |a (n + 1) - a n| := by
        apply Finset.sum_le_sum
        intro n _
        calc
          _ ≤ |u (n + 1) * (a (n + 1) - a n)| := le_abs_self _
          _ = |u (n + 1)| * |a (n + 1) - a n| := abs_mul _ _
          _ ≤ _ := mul_le_mul_of_nonneg_right (hu (n + 1)) (abs_nonneg _)
      _ = B * ∑ n ∈ Finset.range N, |a (n + 1) - a n| := by rw [Finset.mul_sum]
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (hvar.sum_le_tsum (Finset.range N) (fun n _ => abs_nonneg _)) hB₀
  rw [sum_sq_eq_tail_boundary u a hstep N, hu₀, zero_mul, zero_sub]
  exact add_le_add hboundary hsum

#print axioms summable_sq_of_bounded_partial_sums_of_summable_variation

/-- Pour une suite réelle bornée, la limite d'une différence à pas fixe
est nulle dès qu'elle existe. -/
theorem eq_zero_of_tendsto_shift_sub_of_bounded (r : ℕ → ℝ) (t : ℕ) (B k : ℝ)
    (hB : ∀ n, |r n| ≤ B)
    (hlim : Tendsto (fun n => r (n + t) - r n) atTop (𝓝 k)) : k = 0 := by
  have hnonpos (f : ℕ → ℝ) (l : ℝ) (hf : ∀ n, |f n| ≤ B)
      (hd : Tendsto (fun n => f (n + t) - f n) atTop (𝓝 l)) : l ≤ 0 := by
    by_contra! hpos
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      ((tendsto_order.mp hd).1 (l / 2) (by linarith))
    have hgrowth (i : ℕ) : f N + (i : ℝ) * (l / 2) ≤ f (N + i * t) := by
      induction i with
      | zero => simp
      | succ i ih =>
        have hinc := (hN (N + i * t) (Nat.le_add_right _ _)).le
        rw [Nat.succ_mul, ← Nat.add_assoc, Nat.cast_succ]
        linarith only [ih, hinc]
    obtain ⟨m, hm⟩ := exists_nat_gt (2 * B / (l / 2))
    have hprod := (div_lt_iff₀ (show 0 < l / 2 by positivity)).mp hm
    have hlower : -B ≤ f N := (neg_le_neg (hf N)).trans (neg_abs_le _)
    have hupper : f (N + m * t) ≤ B := (le_abs_self _).trans (hf (N + m * t))
    linarith only [hgrowth m, hlower, hupper, hprod]
  have hneg : Tendsto (fun n => -r (n + t) - -r n) atTop (𝓝 (-k)) := by
    simpa only [neg_sub_neg, neg_sub] using hlim.neg
  have hupper := hnonpos r k hB hlim
  have hlower := hnonpos (fun n => -r n) (-k) (fun n => by simpa only [abs_neg] using hB n) hneg
  linarith only [hupper, hlower]

#print axioms eq_zero_of_tendsto_shift_sub_of_bounded

/-- Une différence à pas fixe finalement constante impose la périodicité
sur la queue d'une suite entière bornée. -/
theorem eventually_eq_shift_of_bounded_int_of_eventually_const_shift_sub
    (δ : ℕ → ℤ) (t : ℕ) (B k : ℤ)
    (hB : ∀ n, |δ n| ≤ B)
    (hconst : ∀ᶠ n in atTop, δ (n + t) - δ n = k) :
    ∀ᶠ n in atTop, δ (n + t) = δ n := by
  have hlim : Tendsto (fun n => (δ (n + t) : ℝ) - (δ n : ℝ)) atTop (𝓝 (k : ℝ)) := by
    apply tendsto_const_nhds.congr'
    exact hconst.mono fun n hn => by
      change (k : ℝ) = (δ (n + t) : ℝ) - (δ n : ℝ)
      exact_mod_cast hn.symm
  have hk : (k : ℝ) = 0 :=
    eq_zero_of_tendsto_shift_sub_of_bounded (fun n => (δ n : ℝ)) t B k
      (fun n => by exact_mod_cast hB n) hlim
  have hk₀ : k = 0 := by exact_mod_cast hk
  exact hconst.mono fun n hn => sub_eq_zero.mp (hn.trans hk₀)

#print axioms eventually_eq_shift_of_bounded_int_of_eventually_const_shift_sub

/-- En caractéristique `p`, une différence seconde de période `T` à
partir du rang `N` force le décalage `p ^ 2 * T` pour la suite dès `N`. -/
theorem eventually_periodic_of_periodic_forcing_second_difference
    {R : Type*} [Ring R] (p : ℕ) [CharP R p] (v g : ℕ → R) (T N : ℕ)
    (hrec : ∀ n ≥ N, v (n + 2) = 2 * v (n + 1) - v n + g n)
    (hg : ∀ n ≥ N, g (n + T) = g n) :
    ∀ n ≥ N, v (n + p ^ 2 * T) = v n := by
  have hann (x : R) : p • x = 0 := by rw [nsmul_eq_mul, CharP.cast_eq_zero R p, zero_mul]
  let d (n : ℕ) := v (n + 1) - v n
  have hd (n : ℕ) (hn : N ≤ n) : d (n + 1) - d n = g n := by
    change v (n + 1 + 1) - v (n + 1) - (v (n + 1) - v n) = g n
    rw [show n + 1 + 1 = n + 2 by omega, hrec n hn, two_mul]
    abel
  have hdp (n : ℕ) (hn : N ≤ n) :
      d (n + T + 1) - d (n + T) = d (n + 1) - d n := by
    rw [hd (n + T) (hn.trans (Nat.le_add_right _ _)), hd n hn, hg n hn]
  have hperiod : ∀ n ≥ N, d (n + p * T) = d n := by
    simpa only [Nat.lcm_one_right] using
      eventually_periodic_of_periodic_differences d p T 1 N hann hdp
  simpa only [Nat.lcm_one_right, pow_two, Nat.mul_assoc] using
    eventually_periodic_of_periodic_differences v p (p * T) 1 N hann hperiod

#print axioms eventually_periodic_of_periodic_forcing_second_difference

/-- Écart exact entre la différence seconde corrigée et le défaut de Boyd. -/
theorem corrected_second_difference_sub_square_quotient_eq
    {K : Type*} [Field K] (a b z c : K) (ha : a ≠ 0) (hca : 1 + c * a ≠ 0) :
    (z - 2 * b + a - c * (b - a) ^ 2 / (1 + c * a)) - (z - b ^ 2 / a) =
      (b - a) ^ 2 / (a * (1 + c * a)) := by
  have hac : 1 + a * c ≠ 0 := by simpa only [mul_comm a c] using hca
  field_simp [ha, hca, hac]
  ring

#print axioms corrected_second_difference_sub_square_quotient_eq

/-- Dans la boîte du crible pour `E(7,15)`, deux écarts locaux au plus
`(1 + β) / 20` suffisent à rendre le défaut de Boyd strictement inférieur à un demi. -/
theorem abs_square_quotient_error_lt_half_of_two_step_bounds (β a b c : ℝ)
    (ha : 4 ≤ a) (hβ₀ : 0 ≤ β) (hβ : β ≤ 32 / 15)
    (hab : |b - β * a| ≤ (1 + β) / 20) (hbc : |c - β * b| ≤ (1 + β) / 20) :
    |c - b ^ 2 / a| < 1 / 2 := by
  have ha₀ : 0 < a := by linarith only [ha]
  have he : (1 + β) / 20 ≤ 47 / 300 := by linarith only [hβ]
  have hb : |b| ≤ 47 / 300 + β * a := by
    calc
      |b| = |(b - β * a) + β * a| := by rw [sub_add_cancel]
      _ ≤ |b - β * a| + |β * a| := abs_add_le _ _
      _ ≤ _ := by
        rw [abs_of_nonneg (mul_nonneg hβ₀ ha₀.le)]
        exact add_le_add (hab.trans he) le_rfl
  have hratio : |b / a| ≤ 869 / 400 := by
    rw [abs_div, abs_of_pos ha₀]
    refine (div_le_iff₀ ha₀).mpr (hb.trans ?_)
    have hprod := mul_le_mul_of_nonneg_right hβ ha₀.le
    linarith only [ha, hprod]
  calc
    |c - b ^ 2 / a| = |(c - β * b) - (b / a) * (b - β * a)| := by
      congr 1
      field_simp [ha₀.ne']
      ring
    _ ≤ |c - β * b| + |(b / a) * (b - β * a)| := abs_sub _ _
    _ ≤ 47 / 300 + (869 / 400) * (47 / 300) := by
      rw [abs_mul]
      exact add_le_add (hbc.trans he)
        (mul_le_mul hratio (hab.trans he) (abs_nonneg _) (by norm_num))
    _ < 1 / 2 := by norm_num

#print axioms abs_square_quotient_error_lt_half_of_two_step_bounds

/-- Deux approximations entières compatibles avec un doublement à
tolérance `ρ < 1 / 3` déterminent le même entier après remise à l'échelle. -/
theorem int_eq_double_and_abs_sub_le_half_of_approximations
    (a b : ℤ) (t ρ : ℝ) (hsmall : 3 * ρ < 1)
    (ha : |t - a| ≤ ρ) (hb : |2 * t - b| ≤ ρ) :
    b = 2 * a ∧ |t - a| ≤ ρ / 2 := by
  have htwo : (0 : ℝ) ≤ 2 := by norm_num
  have hgap : |(b : ℝ) - 2 * (a : ℝ)| < 1 := by
    calc
      _ = |2 * (t - (a : ℝ)) - (2 * t - (b : ℝ))| := by congr 1; ring
      _ ≤ |2 * (t - (a : ℝ))| + |2 * t - (b : ℝ)| := abs_sub _ _
      _ ≤ 2 * ρ + ρ := by
        rw [abs_mul, abs_of_nonneg htwo]
        exact add_le_add (mul_le_mul_of_nonneg_left ha htwo) hb
      _ < 1 := by linarith only [hsmall]
  have heq : b = 2 * a :=
    sub_eq_zero.mp (Int.abs_lt_one_iff.mp (by exact_mod_cast hgap))
  have heq' : (b : ℝ) = 2 * (a : ℝ) := by exact_mod_cast heq
  rw [heq', ← mul_sub, abs_mul, abs_of_nonneg htwo] at hb
  exact ⟨heq, by linarith only [hb]⟩

#print axioms int_eq_double_and_abs_sub_le_half_of_approximations

/-- L'inversion de la règle de Boyd échange les extrémités ouvertes et fermées
de l'intervalle d'arrondi. -/
theorem round_square_div_eq_iff_mem_predecessor_interval
    (b p : ℝ) (c : ℤ) (hp : 0 < p) (hc : (1 / 2 : ℝ) < c) :
    round (b ^ 2 / p) = c ↔
      p ∈ Set.Ioc (b ^ 2 / ((c : ℝ) + 1 / 2)) (b ^ 2 / ((c : ℝ) - 1 / 2)) := by
  have hlo : 0 < (c : ℝ) - 1 / 2 := sub_pos.mpr hc
  have hhi : 0 < (c : ℝ) + 1 / 2 := by linarith only [hc]
  rw [round_eq_iff, Set.mem_Ico, Set.mem_Ioc]
  constructor
  · rintro ⟨hl, hu⟩
    exact ⟨(div_lt_iff₀ hhi).mpr (by simpa only [mul_comm] using (div_lt_iff₀ hp).mp hu),
      (le_div_iff₀ hlo).mpr (by simpa only [mul_comm] using (le_div_iff₀ hp).mp hl)⟩
  · rintro ⟨hl, hu⟩
    exact ⟨(le_div_iff₀ hp).mpr (by simpa only [mul_comm] using (le_div_iff₀ hlo).mp hu),
      (div_lt_iff₀ hp).mpr (by simpa only [mul_comm] using (div_lt_iff₀ hhi).mp hl)⟩

#print axioms round_square_div_eq_iff_mem_predecessor_interval

/-- Le seul prédécesseur entier positif possible est `p₀` si l'écart de
`p₀` au quotient inverse, augmenté du plus grand rayon exact, est inférieur à un. -/
theorem eq_of_round_square_div_eq_of_predecessor_radius
    (b : ℝ) (c p p₀ : ℤ) (hp : 0 < (p : ℝ)) (hc : (1 / 2 : ℝ) < c)
    (hround : round (b ^ 2 / (p : ℝ)) = c)
    (hwidth :
      |(p₀ : ℝ) - b ^ 2 / (c : ℝ)| +
        max (b ^ 2 / (c : ℝ) - b ^ 2 / ((c : ℝ) + 1 / 2))
          (b ^ 2 / ((c : ℝ) - 1 / 2) - b ^ 2 / (c : ℝ)) < 1) :
    p = p₀ := by
  let q := b ^ 2 / (c : ℝ)
  let l := b ^ 2 / ((c : ℝ) + 1 / 2)
  let u := b ^ 2 / ((c : ℝ) - 1 / 2)
  obtain ⟨hl, hu⟩ := (round_square_div_eq_iff_mem_predecessor_interval b p c hp hc).mp hround
  have hd : |(p : ℝ) - q| ≤ max (q - l) (u - q) := by
    apply abs_le.mpr
    constructor
    · have hleft : l - q ≤ (p : ℝ) - q := sub_le_sub_right hl.le q
      have hmax : q - l ≤ max (q - l) (u - q) := le_max_left _ _
      linarith only [hleft, hmax]
    · exact (sub_le_sub_right hu q).trans (le_max_right _ _)
  have hclose : |(p : ℝ) - (p₀ : ℝ)| < 1 := by
    calc
      _ = |((p : ℝ) - q) - ((p₀ : ℝ) - q)| := by rw [sub_sub_sub_cancel_right]
      _ ≤ |(p : ℝ) - q| + |(p₀ : ℝ) - q| := abs_sub _ _
      _ ≤ max (q - l) (u - q) + |(p₀ : ℝ) - q| := add_le_add hd le_rfl
      _ < 1 := by simpa only [q, l, u, add_comm] using hwidth
  exact sub_eq_zero.mp (Int.abs_lt_one_iff.mp (by exact_mod_cast hclose))

#print axioms eq_of_round_square_div_eq_of_predecessor_radius

/-- Avec l'un ou l'autre signe de base, les différences de pas deux
télescopent sur tout intervalle en une différence de deux paires. -/
theorem sum_sign_pow_mul_sub_two_step (g : ℕ → ℝ) (χ : ℝ) (hχ : χ ^ 2 = 1)
    (A N : ℕ) :
    (∑ n ∈ Finset.range N, χ ^ (A + n) * (g (A + n) - g (A + n + 2))) =
      (χ ^ A * g A + χ ^ (A + 1) * g (A + 1)) -
        (χ ^ (A + N) * g (A + N) + χ ^ (A + N + 1) * g (A + N + 1)) := by
  let w (n : ℕ) := χ ^ n * g n
  let u (n : ℕ) := w n + w (n + 1)
  have hterm (n : ℕ) : χ ^ n * (g n - g (n + 2)) = u n - u (n + 1) := by
    change χ ^ n * (g n - g (n + 2)) = (w n + w (n + 1)) - (w (n + 1) + w (n + 2))
    rw [add_comm (w (n + 1)) (w (n + 2)), add_sub_add_comm, sub_self, add_zero]
    simp only [w, pow_add _ n 2, hχ, mul_one, mul_sub]
  calc
    _ = ∑ n ∈ Finset.range N, (u (A + n) - u (A + n + 1)) :=
      Finset.sum_congr rfl fun n _ => hterm (A + n)
    _ = _ := by
      simpa only [Nat.add_zero, ← Nat.add_assoc, u, w] using
        Finset.sum_range_sub' (fun n => u (A + n)) N

#print axioms sum_sign_pow_mul_sub_two_step

/-- Sur tout intervalle, une somme signée de sinus de différences de pas
deux est contrôlée par ses bords et par un reste cubique. -/
theorem abs_sum_sign_pow_mul_sin_sub_two_step_le
    (g : ℕ → ℝ) (χ T : ℝ) (hχ : χ ^ 2 = 1) (A N : ℕ) :
    |∑ n ∈ Finset.range N, χ ^ (A + n) * Real.sin (T * (g (A + n) - g (A + n + 2)))| ≤
      |T| * |(χ ^ A * g A + χ ^ (A + 1) * g (A + 1)) -
        (χ ^ (A + N) * g (A + N) + χ ^ (A + N + 1) * g (A + N + 1))| +
      (|T| ^ 3 / 6) * ∑ n ∈ Finset.range N, |g (A + n) - g (A + n + 2)| ^ 3 := by
  let v (n : ℕ) := g (A + n) - g (A + n + 2)
  let s (n : ℕ) := χ ^ (A + n) * Real.sin (T * v n)
  let linear (n : ℕ) := χ ^ (A + n) * (T * v n)
  have hsign : |χ| = 1 := by
    simpa only [abs_one] using
      (sq_eq_sq_iff_abs_eq_abs χ 1).mp (by simpa only [one_pow] using hχ)
  have hmain : (∑ n ∈ Finset.range N, linear n) =
      T * ((χ ^ A * g A + χ ^ (A + 1) * g (A + 1)) -
        (χ ^ (A + N) * g (A + N) + χ ^ (A + N + 1) * g (A + N + 1))) := by
    rw [← sum_sign_pow_mul_sub_two_step g χ hχ A N, Finset.mul_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    dsimp only [linear, v]
    ring
  have herror : (∑ n ∈ Finset.range N, |s n - linear n|) ≤
      (|T| ^ 3 / 6) * ∑ n ∈ Finset.range N, |v n| ^ 3 := by
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun n _ => ?_
    dsimp only [s, linear]
    rw [← mul_sub, abs_mul, abs_pow, hsign, one_pow, one_mul, abs_sub_comm]
    calc
      _ ≤ |T * v n| ^ 3 / 6 := Real.abs_sub_sin_le _
      _ = _ := by rw [abs_mul, mul_pow]; ring
  change |∑ n ∈ Finset.range N, s n| ≤ _
  calc
    _ = |(∑ n ∈ Finset.range N, linear n) +
        (∑ n ∈ Finset.range N, (s n - linear n))| := by
      rw [Finset.sum_sub_distrib, add_sub_cancel]
    _ ≤ |∑ n ∈ Finset.range N, linear n| + ∑ n ∈ Finset.range N, |s n - linear n| :=
      (abs_add_le _ _).trans (add_le_add le_rfl (Finset.abs_sum_le_sum_abs _ _))
    _ ≤ _ := add_le_add (by rw [hmain, abs_mul]) herror

#print axioms abs_sum_sign_pow_mul_sin_sub_two_step_le

/-- Si le prédécesseur proposé échoue avec une innovation de module
entre un demi et un, la condition `b > 4 * d` exclut tout autre
prédécesseur entier positif pour la paire `(a, b)`. -/
theorem round_square_div_ne_of_large_target_and_failed_predecessor
    (d b p : ℤ) (a : ℝ) (hd : 0 < d) (hp : 0 < p) (hlarge : 4 * d < b)
    (hsmall : |(b : ℝ) - a ^ 2 / (d : ℝ)| < 1)
    (hfail : (1 / 2 : ℝ) < |(b : ℝ) - a ^ 2 / (d : ℝ)|) :
    round (a ^ 2 / (p : ℝ)) ≠ b := by
  intro hround
  have hd₁ : (1 : ℝ) ≤ d := by exact_mod_cast (show 1 ≤ d by omega)
  have hd₀ : (0 : ℝ) < d := by exact_mod_cast hd
  have hbig : 4 * (d : ℝ) < (b : ℝ) := by exact_mod_cast hlarge
  have hb : (1 / 2 : ℝ) < b := by linarith only [hd₁, hbig]
  have hb₀ : (0 : ℝ) < b := by linarith only [hb]
  let q := a ^ 2 / (b : ℝ)
  have hqb : q * (b : ℝ) = a ^ 2 := div_mul_cancel₀ _ hb₀.ne'
  have hcenter : |(d : ℝ) - q| < 1 / 4 := by
    have hid : (d : ℝ) - q = ((b : ℝ) - a ^ 2 / (d : ℝ)) * ((d : ℝ) / (b : ℝ)) := by
      dsimp only [q]
      field_simp [hd₀.ne', hb₀.ne']
    rw [hid, abs_mul, abs_of_nonneg (div_nonneg hd₀.le hb₀.le)]
    calc
      _ ≤ 1 * ((d : ℝ) / (b : ℝ)) :=
        mul_le_mul_of_nonneg_right hsmall.le (div_nonneg hd₀.le hb₀.le)
      _ < 1 / 4 := by
        rw [one_mul]
        exact (div_lt_iff₀ hb₀).mpr (by linarith only [hbig])
  have hq : q < (b : ℝ) - 1 / 2 := by linarith only [(abs_lt.mp hcenter).1, hd₁, hbig]
  have hleft : q - a ^ 2 / ((b : ℝ) + 1 / 2) < 1 / 2 := by
    have hpos : 0 < (b : ℝ) + 1 / 2 := by linarith only [hb]
    have hid : q - a ^ 2 / ((b : ℝ) + 1 / 2) = (q / 2) / ((b : ℝ) + 1 / 2) := by
      apply (eq_div_iff hpos.ne').mpr
      rw [sub_mul, div_mul_cancel₀ _ hpos.ne', mul_add, hqb]
      ring
    rw [hid]
    exact (div_lt_iff₀ hpos).mpr (by linarith only [hq])
  have hright : a ^ 2 / ((b : ℝ) - 1 / 2) - q < 1 / 2 := by
    have hpos : 0 < (b : ℝ) - 1 / 2 := sub_pos.mpr hb
    have hid : a ^ 2 / ((b : ℝ) - 1 / 2) - q = (q / 2) / ((b : ℝ) - 1 / 2) := by
      apply (eq_div_iff hpos.ne').mpr
      rw [sub_mul, div_mul_cancel₀ _ hpos.ne', mul_sub, hqb]
      ring
    rw [hid]
    exact (div_lt_iff₀ hpos).mpr (by linarith only [hq])
  have hwidth : |(d : ℝ) - q| +
      max (q - a ^ 2 / ((b : ℝ) + 1 / 2)) (a ^ 2 / ((b : ℝ) - 1 / 2) - q) < 1 := by
    linarith only [hcenter, max_lt_iff.mpr ⟨hleft, hright⟩]
  have heq : p = d :=
    eq_of_round_square_div_eq_of_predecessor_radius a b p d (by exact_mod_cast hp) hb hround hwidth
  rw [heq] at hround
  obtain ⟨hl, hu⟩ := round_eq_iff.mp hround
  have hbound : |(b : ℝ) - a ^ 2 / (d : ℝ)| ≤ 1 / 2 := by
    exact abs_le.mpr ⟨by linarith only [hu], by linarith only [hl]⟩
  exact (not_lt_of_ge hbound) hfail

#print axioms round_square_div_ne_of_large_target_and_failed_predecessor

/-- La demi-somme des demi-différences annule les deux termes intermédiaires. -/
theorem half_sum_of_half_differences_eq (u : ℕ → ℝ) (m T n : ℕ) :
    let v (k : ℕ) := (u (k + m + T) - u (k + m)) / 2
    (v (n + m + T) + v (n + m)) / 2 =
      (u (n + 2 * m + 2 * T) - u (n + 2 * m)) / 4 := by
  dsimp only
  rw [show n + m + T + m + T = n + 2 * m + 2 * T by omega,
    show n + m + T + m = n + m + m + T by omega,
    show n + m + m = n + 2 * m by omega]
  ring

#print axioms half_sum_of_half_differences_eq

/-- Le filtre composé divise par deux la borne uniforme de l'erreur
par rapport au signal géométrique transformé. -/
theorem abs_quarter_shift_sub_geometric_le_half (u : ℕ → ℝ) (μ β δ : ℝ)
    (m T N : ℕ) (hu : ∀ n ≥ N, |u n - μ * β ^ n| ≤ δ) :
    ∀ n ≥ N, |(u (n + 2 * m + 2 * T) - u (n + 2 * m)) / 4 -
        (μ * β ^ (2 * m) * (β ^ (2 * T) - 1) / 4) * β ^ n| ≤ δ / 2 := by
  intro n hn
  have hsignal :
      (μ * β ^ (2 * m) * (β ^ (2 * T) - 1) / 4) * β ^ n =
        (μ * β ^ (n + 2 * m + 2 * T) - μ * β ^ (n + 2 * m)) / 4 := by
    simp only [pow_add]
    ring
  rw [hsignal]
  have hid :
      (u (n + 2 * m + 2 * T) - u (n + 2 * m)) / 4 -
          (μ * β ^ (n + 2 * m + 2 * T) - μ * β ^ (n + 2 * m)) / 4 =
        ((u (n + 2 * m + 2 * T) - μ * β ^ (n + 2 * m + 2 * T)) -
          (u (n + 2 * m) - μ * β ^ (n + 2 * m))) / 4 := by ring
  rw [hid, abs_div, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 4)]
  calc
    _ ≤ (δ + δ) / 4 := by
      apply div_le_div_of_nonneg_right _ (by norm_num)
      exact (abs_sub _ _).trans (add_le_add (hu _ (by omega)) (hu _ (by omega)))
    _ = _ := by ring

#print axioms abs_quarter_shift_sub_geometric_le_half

/-- Lorsque les deux divisions par deux sont exactes, le filtre composé
donne une suite entière dont la valeur réelle est le quart de différence. -/
theorem exists_int_quarter_shift_sub_of_even_stages (u : ℕ → ℤ) (m T : ℕ)
    (hminus : ∀ n, (2 : ℤ) ∣ u (n + m + T) - u (n + m))
    (hplus :
      let v (n : ℕ) := (u (n + m + T) - u (n + m)) / 2
      ∀ n, (2 : ℤ) ∣ v (n + m + T) + v (n + m)) :
    ∃ w : ℕ → ℤ, ∀ n,
      (w n : ℝ) = ((u (n + 2 * m + 2 * T) : ℝ) - (u (n + 2 * m) : ℝ)) / 4 := by
  let v (n : ℕ) := (u (n + m + T) - u (n + m)) / 2
  have hv (n : ℕ) : (v n : ℝ) = ((u (n + m + T) : ℝ) - (u (n + m) : ℝ)) / 2 := by
    dsimp only [v]
    rw [Int.cast_div_charZero (hminus n), Int.cast_sub, Int.cast_ofNat]
  refine ⟨fun n => (v (n + m + T) + v (n + m)) / 2, fun n => ?_⟩
  rw [Int.cast_div_charZero (hplus n), Int.cast_add, Int.cast_ofNat, hv, hv]
  exact half_sum_of_half_differences_eq (fun k => (u k : ℝ)) m T n

#print axioms exists_int_quarter_shift_sub_of_even_stages

/-- L'égalité initiale avec le double d'une suite entière se propage
si la somme des deux marges, avec le facteur deux, reste inférieure à un. -/
theorem eq_double_shift_and_abs_defect_le_half_of_step_bounds
    (a z : ℕ → ℤ) (N : ℕ) (β ε η : ℝ)
    (hzero : z 0 = 2 * a N) (hsmall : ε + 2 * η < 1)
    (hz : ∀ k : ℕ, |(z (k + 1) : ℝ) - β * z k| ≤ ε)
    (ha : ∀ k : ℕ, |(a (N + k + 1) : ℝ) - β * a (N + k)| ≤ η) :
    (∀ k : ℕ, z k = 2 * a (N + k)) ∧
      ∀ k : ℕ, |(a (N + k + 1) : ℝ) - β * a (N + k)| ≤ ε / 2 := by
  have htwo : (0 : ℝ) ≤ 2 := by norm_num
  have heq (k : ℕ) : z k = 2 * a (N + k) := by
    induction k with
    | zero => simpa only [Nat.add_zero] using hzero
    | succ k ih =>
      have hi : (z k : ℝ) = 2 * (a (N + k) : ℝ) := by exact_mod_cast ih
      have hgap : |(z (k + 1) : ℝ) - 2 * (a (N + k + 1) : ℝ)| < 1 := by
        calc
          _ = |((z (k + 1) : ℝ) - β * z k) -
                2 * ((a (N + k + 1) : ℝ) - β * a (N + k))| := by
            rw [hi]
            congr 1
            ring
          _ ≤ |(z (k + 1) : ℝ) - β * z k| +
                |2 * ((a (N + k + 1) : ℝ) - β * a (N + k))| := abs_sub _ _
          _ ≤ ε + 2 * η := by
            rw [abs_mul, abs_of_nonneg htwo]
            exact add_le_add (hz k) (mul_le_mul_of_nonneg_left (ha k) htwo)
          _ < 1 := hsmall
      exact sub_eq_zero.mp (Int.abs_lt_one_iff.mp (by exact_mod_cast hgap))
  refine ⟨heq, fun k => ?_⟩
  have heqR (j : ℕ) : (z j : ℝ) = 2 * (a (N + j) : ℝ) := by exact_mod_cast heq j
  have h := hz k
  rw [heqR (k + 1), heqR k, ← Nat.add_assoc, mul_left_comm β 2, ← mul_sub,
    abs_mul, abs_of_nonneg htwo] at h
  linarith only [h]

#print axioms eq_double_shift_and_abs_defect_le_half_of_step_bounds

open Polynomial in
/-- Une relation sur des décalages de pas strictement positif d'un
polynôme non nul a tous ses coefficients nuls. -/
theorem coeff_eq_zero_of_sum_C_mul_X_pow_mul_eq_zero
    {K : Type*} [Semiring K] [NoZeroDivisors K] (P : K[X]) (hP : P ≠ 0)
    (s : ℕ) (hs : 0 < s) (I : Finset ℕ) (c : ℕ → K)
    (h : (∑ i ∈ I, C (c i) * X ^ (s * i) * P) = 0) :
    ∀ i ∈ I, c i = 0 := by
  have hpoly : (∑ i ∈ I, C (c i) * X ^ (s * i)) = 0 := by
    rw [← Finset.sum_mul] at h
    exact (mul_eq_zero.mp h).resolve_right hP
  intro i hi
  have hcoeff := congrArg (fun Q : K[X] => Q.coeff (s * i)) hpoly
  rw [finsetSum_coeff, coeff_zero, Finset.sum_eq_single i] at hcoeff
  · simpa [coeff_C_mul_X_pow] using hcoeff
  · intro j _ hj
    have hne : s * i ≠ s * j := fun hij => hj (Nat.mul_left_cancel hs hij).symm
    rw [coeff_C_mul_X_pow, ite_eq_right hne]
  · intro hi'
    exact (hi' hi).elim

#print axioms coeff_eq_zero_of_sum_C_mul_X_pow_mul_eq_zero

/-- Une impulsion isolée de la différence forcée annule tous les
coefficients d'une relation vérifiée sur les fenêtres qui l'entourent. -/
theorem coeff_eq_zero_of_isolated_unit_impulse
    {R : Type*} [CommRing R] (a b c : ℕ → R) (q : R) (N M d t : ℕ)
    (hrec : ∀ n : ℕ, a (n + 1) - q * a n = b (n + 1))
    (hrel : ∀ n, N ≤ n → n ≤ M → (∑ i ∈ Finset.range d, c i * a (n + i)) = 0)
    (hstart : N + d ≤ t) (hend : t ≤ M) (hunit : b t = 1)
    (hiso : ∀ i : ℕ, i ≠ t → |(i : ℤ) - (t : ℤ)| < (d : ℤ) → b i = 0) :
    ∀ j < d, c j = 0 := by
  have hsum (n : ℕ) (hn : N ≤ n) (hn' : n + 1 ≤ M) :
      (∑ i ∈ Finset.range d, c i * b (n + i + 1)) = 0 := by
    calc
      _ = ∑ i ∈ Finset.range d, (c i * a (n + 1 + i) - q * (c i * a (n + i))) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [← hrec (n + i), show n + i + 1 = n + 1 + i by omega, mul_sub, mul_left_comm (c i) q]
      _ = _ := by
        rw [Finset.sum_sub_distrib, ← Finset.mul_sum, hrel (n + 1) (by omega) hn',
          hrel n hn (by omega), mul_zero, sub_zero]
  intro j hj
  let n := t - (j + 1)
  have hn : N ≤ n := by dsimp only [n]; omega
  have hn' : n + 1 ≤ M := by dsimp only [n]; omega
  have hindex : n + j + 1 = t := by dsimp only [n]; omega
  have hcoeff := hsum n hn hn'
  rw [Finset.sum_eq_single j] at hcoeff
  · simpa only [hindex, hunit, mul_one] using hcoeff
  · intro i hi hij
    have hid : i < d := Finset.mem_range.mp hi
    have hne : n + i + 1 ≠ t := by omega
    have hdist : |((n + i + 1 : ℕ) : ℤ) - (t : ℤ)| < (d : ℤ) := by
      rw [abs_lt]
      omega
    rw [hiso _ hne hdist, mul_zero]
  · intro hj'
    exact (hj' (Finset.mem_range.mpr hj)).elim

#print axioms coeff_eq_zero_of_isolated_unit_impulse

private theorem dvd_apply_int_sequence
    (F : Module.End ℤ (ℕ → ℤ)) {a : ℕ → ℤ} {q : ℤ}
    (ha : ∀ n, q ∣ a n) (n : ℕ) : q ∣ F a n := by
  let b : ℕ → ℤ := fun i => a i / q
  have hb : a = q • b := by
    funext i
    exact (Int.mul_ediv_cancel' (ha i)).symm
  rw [hb, map_smul]
  exact ⟨F b n, rfl⟩

/-- Le défaut carré de deux relèvements congrus modulo `p` diffère
d'un multiple de `p * q`, si les deux défauts simples sont divisibles par `q`. -/
theorem mul_dvd_sq_sub_sq_of_modular_lifts
    (P Q W : Module.End ℤ (ℕ → ℤ)) (a : ℕ → ℤ) (p q : ℤ)
    (hLift : P - Q = p • W) (hComm : Commute Q W)
    (hP : ∀ n, q ∣ P a n) (hQ : ∀ n, q ∣ Q a n) :
    ∀ n, p * q ∣ P (P a) n - Q (Q a) n := by
  have hFactor : P * P - Q * Q = p • (W * P + W * Q) := by
    calc
      _ = (P - Q) * P + Q * (P - Q) := by rw [sub_mul, mul_sub]; abel
      _ = _ := by rw [hLift, smul_mul_assoc, mul_smul_comm, hComm.eq, smul_add]
  intro n
  obtain ⟨u, hu⟩ := dvd_apply_int_sequence W hP n
  obtain ⟨v, hv⟩ := dvd_apply_int_sequence W hQ n
  refine ⟨u + v, ?_⟩
  have h := congrArg (fun F : Module.End ℤ (ℕ → ℤ) => F a n) hFactor
  change P (P a) n - Q (Q a) n = p * (W (P a) n + W (Q a) n) at h
  rw [h, hu, hv]
  ring

#print axioms mul_dvd_sq_sub_sq_of_modular_lifts

/-- Après division par `q ≠ 0`, le défaut carré réduit modulo `p`
est indépendant du relèvement. -/
theorem sq_defect_modEq_of_modular_lifts
    (P Q W : Module.End ℤ (ℕ → ℤ)) (a : ℕ → ℤ) (p q : ℤ) (hq : q ≠ 0)
    (hLift : P - Q = p • W) (hComm : Commute Q W)
    (hP : ∀ n, q ∣ P a n) (hQ : ∀ n, q ∣ Q a n) :
    ∀ n, Int.ModEq p (P (P a) n / q) (Q (Q a) n / q) := by
  intro n
  obtain ⟨k, hk⟩ := mul_dvd_sq_sub_sq_of_modular_lifts P Q W a p q hLift hComm hP hQ n
  refine Int.modEq_iff_dvd.mpr ⟨-k, mul_left_cancel₀ hq ?_⟩
  rw [mul_sub, Int.mul_ediv_cancel' (dvd_apply_int_sequence Q hQ n),
    Int.mul_ediv_cancel' (dvd_apply_int_sequence P hP n)]
  linear_combination -hk

#print axioms sq_defect_modEq_of_modular_lifts

/-- Un annulateur modulo `p * q` qui relève un multiple de `P`
impose la divisibilité du défaut carré après application du facteur. -/
theorem mul_dvd_apply_sq_of_modular_annihilator
    (P R W T : Module.End ℤ (ℕ → ℤ)) (a : ℕ → ℤ) (p q : ℤ)
    (hLift : T = P * R + p • W) (hPR : Commute P R) (hPW : Commute P W)
    (hP : ∀ n, q ∣ P a n) (hT : ∀ n, p * q ∣ T a n) :
    ∀ n, p * q ∣ R (P (P a)) n := by
  have hFactor : P * T = R * (P * P) + p • (W * P) := by
    rw [hLift, mul_add, mul_smul_comm, hPW.eq, hPR.eq, hPR.left_comm P]
  intro n
  obtain ⟨u, hu⟩ := dvd_apply_int_sequence P hT n
  obtain ⟨v, hv⟩ := dvd_apply_int_sequence W hP n
  refine ⟨u - v, ?_⟩
  have h := congrArg (fun F : Module.End ℤ (ℕ → ℤ) => F a n) hFactor
  change P (T a) n = R (P (P a)) n + p * W (P a) n at h
  rw [hu, hv] at h
  linear_combination -h

#print axioms mul_dvd_apply_sq_of_modular_annihilator

private theorem abs_sub_le_abs_pow_sub_pow_of_one_le
    (z b : ℝ) (hz : 1 ≤ z) (hb : 1 ≤ b) {j : ℕ} (hj : 0 < j) :
    |z - b| ≤ |z ^ j - b ^ j| := by
  have hsum : 1 ≤ ∑ i ∈ Finset.range j, z ^ i * b ^ (j - 1 - i) := by
    calc
      1 ≤ z ^ 0 * b ^ (j - 1 - 0) := by
        simpa only [pow_zero, one_mul, Nat.sub_zero] using (one_le_pow₀ hb : 1 ≤ b ^ (j - 1))
      _ ≤ _ := Finset.single_le_sum
        (fun i _ => mul_nonneg (pow_nonneg (zero_le_one.trans hz) i)
          (pow_nonneg (zero_le_one.trans hb) _)) (Finset.mem_range.mpr hj)
  rw [← geom_sum₂_mul, abs_mul, abs_of_nonneg (zero_le_one.trans hsum)]
  simpa only [one_mul] using mul_le_mul_of_nonneg_right hsum (abs_nonneg (z - b))

/-- Une séparation uniforme entre puissances propage la précision
initiale à tous les rangs, puis le passage à la limite identifie les bases. -/
theorem eq_of_separated_power_approximations
    (z b : ℝ) (M : ℕ) (ε : ℕ → ℝ) (hz : 1 ≤ z) (hb : 1 ≤ b)
    (hmono : ∀ n, ε (n + 1) ≤ ε n) (hlim : Tendsto ε atTop (𝓝 0))
    (hzero : |z - b| ≤ ε 0)
    (happrox : ∀ n, ∃ (j : ℕ) (γ : ℝ), 1 ≤ j ∧ j ≤ M ∧ |γ - b ^ j| ≤ ε (n + 1) ∧
      (γ = z ^ j ∨ (1 + (M : ℝ) * (max z b) ^ M) * ε n < |γ - z ^ j|)) :
    z = b := by
  let L : ℝ := (M : ℝ) * (max z b) ^ M
  have hmax : 1 ≤ max z b := hz.trans (le_max_left z b)
  have hL : 0 ≤ L := mul_nonneg (Nat.cast_nonneg _) (pow_nonneg (zero_le_one.trans hmax) _)
  have hLip (j : ℕ) (hj : j ≤ M) : |z ^ j - b ^ j| ≤ L * |z - b| := by
    calc
      _ ≤ |z - b| * j * (max z b) ^ (j - 1) := by
        simpa only [abs_of_nonneg (zero_le_one.trans hz), abs_of_nonneg (zero_le_one.trans hb)]
          using abs_pow_sub_pow_le z b j
      _ ≤ |z - b| * M * (max z b) ^ M := by
        exact mul_le_mul
          (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hj) (abs_nonneg _))
          (pow_le_pow_right₀ hmax ((Nat.sub_le _ _).trans hj))
          (pow_nonneg (zero_le_one.trans hmax) _) (mul_nonneg (abs_nonneg _) (Nat.cast_nonneg _))
      _ = _ := by dsimp only [L]; ring
  have hbound (n : ℕ) : |z - b| ≤ ε n := by
    induction n with
    | zero => exact hzero
    | succ n ih =>
      obtain ⟨j, γ, hj, hjM, hγ, hsep⟩ := happrox n
      have hgap : |γ - z ^ j| ≤ (1 + L) * ε n := by
        calc
          _ ≤ |γ - b ^ j| + |b ^ j - z ^ j| := abs_sub_le _ _ _
          _ ≤ ε (n + 1) + L * |z - b| := by
            rw [abs_sub_comm (b ^ j) (z ^ j)]
            exact add_le_add hγ (hLip j hjM)
          _ ≤ ε n + L * ε n := add_le_add (hmono n) (mul_le_mul_of_nonneg_left ih hL)
          _ = _ := by ring
      have hγeq : γ = z ^ j := hsep.resolve_right (not_lt_of_ge hgap)
      exact (abs_sub_le_abs_pow_sub_pow_of_one_le z b hz hb hj).trans (hγeq ▸ hγ)
  have hnonpos : |z - b| ≤ 0 := le_of_tendsto_of_tendsto' tendsto_const_nhds hlim hbound
  exact sub_eq_zero.mp (abs_eq_zero.mp (le_antisymm hnonpos (abs_nonneg _)))

#print axioms eq_of_separated_power_approximations

end Pisot
