import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic

open scoped BigOperators

namespace RiemannResearch.LocalCost

/-- The valuation profile uses one integer exponent per surviving direction
in a chosen discrete valuation normalization. -/
def denominatorLoss {ι : Type*} [Fintype ι] (value : ι → ℤ) (loss : ℤ) : ℤ :=
  ∑ i, max (loss - value i) 0

def determinantLoss {ι : Type*} [Fintype ι] (value : ι → ℤ) (loss : ℤ) : ℤ :=
  ∑ i, (loss - value i)

def lowCount {ι : Type*} [Fintype ι] (value : ι → ℤ) (depth : ℤ) : ℕ :=
  (Finset.univ.filter fun i => value i < depth).card

/-- In a fixed finite presentation a common scalar multiplies each square minor of this size
by the corresponding power. The same identity applies to fractional matrices over a field. -/
theorem det_submatrix_smul {ι κ J R : Type*} [Fintype J] [DecidableEq J] [CommRing R]
    (A : Matrix ι κ R) (rows : J → ι) (cols : J → κ) (c : R) :
    ((c • A).submatrix rows cols).det =
      c ^ Fintype.card J * (A.submatrix rows cols).det := by
  change (c • A.submatrix rows cols).det = _
  exact Matrix.det_smul _ _

theorem denominatorLoss_shift {ι : Type*} [Fintype ι] (value : ι → ℤ) (loss q : ℤ) :
    denominatorLoss (fun i => value i - q) (loss - q) = denominatorLoss value loss := by
  unfold denominatorLoss
  congr 1
  ext i
  have h : loss - q - (value i - q) = loss - value i := by omega
  rw [h]

/-- Clearing each direction requires at most the total denominator charge. -/
theorem directionLoss_le_denominatorLoss {ι : Type*} [Fintype ι]
    (value : ι → ℤ) (loss : ℤ) (i : ι) :
    max (loss - value i) 0 ≤ denominatorLoss value loss := by
  classical
  exact Finset.single_le_sum (f := fun j => max (loss - value j) 0)
    (fun j _ => le_max_right _ _) (Finset.mem_univ i)

/-- Positive gains enter the signed determinant, while denominator clearing clips them. -/
theorem denominatorLoss_eq_determinantLoss_add {ι : Type*} [Fintype ι]
    (value : ι → ℤ) (loss : ℤ) :
    denominatorLoss value loss =
      determinantLoss value loss + ∑ i, max (value i - loss) 0 := by
  unfold denominatorLoss determinantLoss
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  by_cases h : loss ≤ value i
  · rw [max_eq_right (sub_nonpos.mpr h), max_eq_left (sub_nonneg.mpr h)]
    omega
  · exact (max_eq_left (by omega)).trans (by rw [max_eq_right (by omega), add_zero])

/-- The increase in image length when the truncation depth grows by one. -/
theorem denominatorLoss_succ {ι : Type*} [Fintype ι]
    (value : ι → ℤ) (depth : ℤ) :
    denominatorLoss value (depth + 1) - denominatorLoss value depth =
      (lowCount value (depth + 1) : ℤ) := by
  classical
  unfold denominatorLoss lowCount
  rw [← Finset.sum_sub_distrib]
  have hsum : (↑(Finset.univ.filter fun i => value i < depth + 1).card : ℤ) =
      ∑ i : ι, if value i < depth + 1 then (1 : ℤ) else 0 := by
    simp [Finset.sum_filter]
  rw [hsum]
  apply Finset.sum_congr rfl
  intro i _
  split_ifs with h
  · rw [max_eq_left (by omega : 0 ≤ depth + 1 - value i),
        max_eq_left (by omega : 0 ≤ depth - value i)]
    omega
  · rw [max_eq_right (by omega : depth + 1 - value i ≤ 0),
        max_eq_right (by omega : depth - value i ≤ 0), sub_self]

/-- Each direction below the chosen depth forces at least the remaining shift
into the total denominator budget. -/
theorem lowCount_mul_le_denominatorLoss {ι : Type*} [Fintype ι]
    (value : ι → ℤ) (depth loss : ℤ) :
    (lowCount value depth : ℤ) * (loss - depth) ≤ denominatorLoss value loss := by
  classical
  unfold lowCount denominatorLoss
  calc
    _ = ∑ i : ι, if value i < depth then loss - depth else 0 := by
      rw [← Finset.sum_filter]
      simp [nsmul_eq_mul, mul_sub]
    _ ≤ _ := by
      apply Finset.sum_le_sum
      intro i _
      split_ifs with hi
      · exact (sub_le_sub_left (le_of_lt hi) loss).trans (le_max_left _ _)
      · exact le_max_right _ _

/-- An index charge on compatible diagonal directions bounds the change in the
truncated image length. The compatibility hypothesis here is the labeling of
the old and new directions by the same finite type. -/
theorem denominatorLoss_le_add_of_nonneg_shift {ι : Type*} [Fintype ι]
    (value shift : ι → ℤ) (loss : ℤ) (hnonneg : ∀ i, 0 ≤ shift i) :
    denominatorLoss value loss ≤
      denominatorLoss (fun i => value i + shift i) loss + ∑ i, shift i := by
  unfold denominatorLoss
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i _
  apply max_le
  · have h := le_max_left (loss - (value i + shift i)) (0 : ℤ)
    dsimp only
    omega
  · exact add_nonneg (le_max_right _ _) (hnonneg i)

/-- Deleting at most the complement of a retained set loses at most that many
low valuation directions in a fixed diagonal presentation. -/
theorem lowCount_le_retained_add_complement {ι : Type*} [Fintype ι] [DecidableEq ι]
    (value : ι → ℤ) (depth : ℤ) (retained : Finset ι) :
    lowCount value depth ≤ (retained.filter fun i => value i < depth).card +
      (Finset.univ \ retained).card := by
  classical
  let low := Finset.univ.filter fun i : ι => value i < depth
  have hsub : low ⊆ (retained.filter fun i => value i < depth) ∪ (Finset.univ \ retained) := by
    intro i hi
    have hlow := (Finset.mem_filter.mp hi).2
    by_cases hm : i ∈ retained
    · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨hm, hlow⟩)
    · exact Finset.mem_union_right _ (Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, hm⟩)
  exact (Finset.card_le_card hsub).trans (Finset.card_union_le _ _)

/-- Absorption of a common clearing exponent by the positive part of an existing profile. -/
theorem denominatorLoss_eq_sub_truncated_positive {ι : Type*} [Fintype ι]
    (value : ι → ℤ) (clearing : ℤ) (hclearing : 0 ≤ clearing) :
    denominatorLoss value clearing =
      (Fintype.card ι : ℤ) * clearing + denominatorLoss value 0 -
        ∑ i, min clearing (max (value i) 0) := by
  unfold denominatorLoss
  rw [← nsmul_eq_mul, ← Finset.card_univ, ← Finset.sum_const, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i _
  simp only [zero_sub]
  omega

/-- A bound on a sum of exponents on any chosen directions witnesses denominator loss. -/
theorem sum_sub_le_denominatorLoss {ι : Type*} [Fintype ι] (value : ι → ℤ)
    (loss : ℤ) (directions : Finset ι) :
    ∑ i ∈ directions, (loss - value i) ≤ denominatorLoss value loss := by
  classical
  unfold denominatorLoss
  exact (Finset.sum_le_sum fun i _ => le_max_left (loss - value i) 0).trans
    (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ directions)
      fun i _ _ => le_max_right (loss - value i) 0)

/-- Common integrality can be tested against every row in any indexed presentation. -/
def passesTests {ι V W : Type*} (test : ι → V → W) (admitted : Set W) (rows : Set ι) : Set V :=
  {v | ∀ i ∈ rows, test i v ∈ admitted}

theorem passesTests_antitone {ι V W : Type*} (test : ι → V → W) (admitted : Set W) :
    Antitone (passesTests test admitted) :=
  fun _ _ subset _ hv i hi => hv i (subset hi)

theorem passesTests_union {ι V W : Type*} (test : ι → V → W) (admitted : Set W)
    (left right : Set ι) :
    passesTests test admitted (left ∪ right) =
      passesTests test admitted left ∩ passesTests test admitted right := by
  ext v
  simp only [passesTests, Set.mem_setOf_eq, Set.mem_inter_iff, Set.mem_union]
  exact ⟨fun h => ⟨fun i hi => h i (Or.inl hi), fun i hi => h i (Or.inr hi)⟩,
    fun h i hi => hi.elim (h.1 i) (h.2 i)⟩

/-- Tests on a family multiplied by a common scalar are tested on the scaled input. -/
theorem passesTests_smul {ι K V W : Type*} [Semiring K] [AddCommMonoid V] [AddCommMonoid W]
    [Module K V] [Module K W] (test : ι → V →ₗ[K] W) (admitted : Set W) (rows : Set ι)
    (c : K) :
    passesTests (fun i v => c • test i v) admitted rows =
      (fun v => c • v) ⁻¹' passesTests (fun i v => test i v) admitted rows := by
  ext v
  simp [passesTests]

/-- An integral reverse matrix for a scalar multiple of the identity bounds the
determinant of the forward matrix in additive valuation units. -/
theorem determinant_bound_of_reverse {R : Type*} [CommRing R]
    {ι : Type*} [Fintype ι] [DecidableEq ι] (forward reverse : Matrix ι ι R)
    (scalar : R) (valuation : R → ℤ)
    (hprod : ∀ a b, a ≠ 0 → b ≠ 0 → valuation (a * b) = valuation a + valuation b)
    (hforward : forward.det ≠ 0) (hreverseDet : reverse.det ≠ 0)
    (hpower : valuation (scalar ^ Fintype.card ι) =
      (Fintype.card ι : ℤ) * valuation scalar)
    (hcomp : reverse * forward = scalar • (1 : Matrix ι ι R))
    (hreverse : 0 ≤ valuation reverse.det) :
    valuation forward.det ≤ (Fintype.card ι : ℤ) * valuation scalar := by
  have hdet := congrArg (fun (A : Matrix ι ι R) => valuation A.det) hcomp
  simp only [Matrix.det_mul, Matrix.det_smul, Matrix.det_one, mul_one] at hdet
  rw [hprod _ _ hreverseDet hforward, hpower] at hdet
  omega

/-- A proportional-rank witness for the glue-free profile transfers the
unabsorbed part to the net denominator budget. -/
theorem proportional_loss_of_minor {ι : Type*} [Fintype ι] (value : ι → ℤ)
    (scalarLoss minor loss : ℤ) (directions : Finset ι)
    (hminor : (∑ i ∈ directions, value i) ≤ minor)
    (hloss : loss ≤ (directions.card : ℤ) * scalarLoss - minor) :
    loss ≤ denominatorLoss value scalarLoss := by
  have h := sum_sub_le_denominatorLoss value scalarLoss directions
  rw [Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul] at h
  omega

/-- A reverse for the lower lift recovers the range of the projected source map. -/
theorem recover_on_image_of_factorization {S Y Z : Type*}
    (direct : S → Z) (lower : Y → Z) (projected : S → Y) (reverse : Z → Y)
    (hfactor : direct = lower ∘ projected) (hreverse : Function.LeftInverse reverse lower) :
    reverse ∘ direct = projected := by
  rw [hfactor]
  funext x
  exact hreverse (projected x)

/-- Loss scalars multiply when two controlled reverse maps compose. -/
theorem reverse_compose {R : Type*} [CommRing R]
    {X Y Z : Type*} [AddCommGroup X] [AddCommGroup Y] [AddCommGroup Z]
    [Module R X] [Module R Y] [Module R Z]
    (F : X →ₗ[R] Y) (G : Y →ₗ[R] Z) (U : Y →ₗ[R] X) (V : Z →ₗ[R] Y)
    (a b : R) (hU : ∀ x, U (F x) = a • x) (hV : ∀ y, V (G y) = b • y)
    (x : X) : U (V (G (F x))) = (b * a) • x := by
  rw [hV, map_smul, hU, smul_smul]

/-- Separate the long-jet charge from squared-norm normalization. -/
theorem shortness_recenter (chain gain main remainder longJet rows restriction
    source overhead clearing : ℝ)
    (h : chain - 2 * gain = main - remainder + longJet) :
    source + overhead + rows - restriction - 2 * gain + 2 * clearing =
      main - remainder +
        (source + overhead + (rows - chain) + (longJet - restriction) + 2 * clearing) := by
  linarith

/-- Iterate the translate-selection contraction about its nonzero error floor. -/
theorem greedy_rank_deficit (deficit : ℕ → ℝ) (q floor : ℝ) (hq : 0 ≤ q)
    (step : ∀ k, deficit (k + 1) - floor ≤ q * (deficit k - floor)) (n : ℕ) :
    deficit n - floor ≤ q ^ n * (deficit 0 - floor) := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      deficit (n + 1) - floor ≤ q * (deficit n - floor) := step n
      _ ≤ q * (q ^ n * (deficit 0 - floor)) := mul_le_mul_of_nonneg_left ih hq
      _ = q ^ (n + 1) * (deficit 0 - floor) := by rw [pow_succ]; ring

/-- The Gram determinant scales by the square of a real basis determinant. -/
theorem gram_det_change_of_basis {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]
    (G Q : Matrix ι ι R) :
    (Q.transpose * G * Q).det = Q.det ^ 2 * G.det := by
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose]
  ring

/-- The completion charge enters with the actual deficit. -/
theorem completion_cost_from_deficit (d n deficit cost : ℝ)
    (h : (1 - deficit) * d ≤ n) (hcost : 0 ≤ cost) :
    (d - n) * cost ≤ deficit * d * cost := by
  exact mul_le_mul_of_nonneg_right (by linarith) hcost

/-- The joint A–C comparison with the actual completion deficit retained. -/
theorem coupled_budget (n d multiple main rem size error index completion covolume : ℝ)
    (hA : covolume ≤ n * (main - multiple * rem + size))
    (hC : d * (main - error) ≤ covolume + 2 * index + (d - n) * completion) :
    n * (multiple * rem) ≤ n * size + d * error + 2 * index +
      (d - n) * (completion - main) := by
  linarith [hA, hC]

/-- A verified real-part slab produces a closed annulus under the author's map. -/
theorem bound_from_radial_log (base beta tolerance : ℝ) (hbase : 1 < base)
    (hlo : -(tolerance) ≤ beta - 1 / 2) (hhi : beta - 1 / 2 ≤ tolerance) :
    Real.exp (-tolerance * Real.log base) ≤ Real.exp ((beta - 1 / 2) * Real.log base) ∧
      Real.exp ((beta - 1 / 2) * Real.log base) ≤ Real.exp (tolerance * Real.log base) := by
  have hn : 0 ≤ Real.log base := (Real.log_pos hbase).le
  exact ⟨Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right hlo hn),
    Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right hhi hn)⟩

/-- Valuation parity is multiplicative in the additive parity coordinates. -/
theorem valuation_parity_mul {p a b : ℕ} [Fact p.Prime]
    (ha : a ≠ 0) (hb : b ≠ 0) :
    padicValNat p (a * b) % 2 =
      (padicValNat p a % 2 + padicValNat p b % 2) % 2 := by
  rw [padicValNat.mul ha hb, Nat.add_mod]

/-- The GCD identity in the normalization of the divisibility Gram kernel. -/
theorem gcd_gram_cross_mul (m n : ℕ) :
    (Nat.gcd m n : ℝ) * (Nat.lcm m n : ℝ) = (m : ℝ) * (n : ℝ) := by
  exact_mod_cast Nat.gcd_mul_lcm m n

/-- The two reciprocal exponential terms give a positive radial excess. -/
theorem paired_exponential_excess (t : ℝ) :
    Real.exp (2 * t) + Real.exp (-(2 * t)) - 2 =
      (Real.exp t - Real.exp (-t)) ^ 2 := by
  have hpos : Real.exp (2 * t) = Real.exp t * Real.exp t := by
    rw [show 2 * t = t + t by ring, Real.exp_add]
  have hneg : Real.exp (-(2 * t)) = Real.exp (-t) * Real.exp (-t) := by
    rw [show -(2 * t) = -t + -t by ring, Real.exp_add]
  have hcross : Real.exp t * Real.exp (-t) = 1 := by
    rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
  rw [hpos, hneg]
  nlinarith only [hcross]

/-- A finite sum of the paired excesses controls the squared displacement. -/
theorem radial_excess_lower {ι : Type*} (s : Finset ι) (w l : ι → ℝ) (d : ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) :
    4 * d ^ 2 * (∑ i ∈ s, w i * l i ^ 2) ≤
      ∑ i ∈ s, 4 * w i * (Real.sinh (d * l i)) ^ 2 := by
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i hi
  have hAbs : |d * l i| ≤ |Real.sinh (d * l i)| := by
    rw [Real.abs_sinh, Real.self_le_sinh_iff]
    exact abs_nonneg _
  have hs : (d * l i) ^ 2 ≤ Real.sinh (d * l i) ^ 2 := by
    rw [← sq_abs (d * l i), ← sq_abs (Real.sinh (d * l i))]
    exact pow_le_pow_left₀ (abs_nonneg _) hAbs 2
  have hw4 : 0 ≤ 4 * w i := mul_nonneg (by norm_num) (hw i hi)
  have h := mul_le_mul_of_nonneg_left hs hw4
  calc
    4 * d ^ 2 * (w i * l i ^ 2) = 4 * w i * (d * l i) ^ 2 := by ring
    _ ≤ _ := h

/-- A positive finite quadratic lower bound turns an independent upper allowance
into a quantitative radial bound. -/
theorem radial_budget_confinement {d A E B : ℝ}
    (hA : 0 < A) (hE : 4 * d ^ 2 * A ≤ E) (hB : E ≤ B) :
    |d| ≤ Real.sqrt (B / (4 * A)) := by
  have hA4 : 0 < 4 * A := by positivity
  have hd : d ^ 2 ≤ B / (4 * A) := by
    apply (le_div_iff₀ hA4).2
    calc
      d ^ 2 * (4 * A) = 4 * d ^ 2 * A := by ring
      _ ≤ B := hE.trans hB
  have h := Real.sqrt_le_sqrt hd
  rwa [Real.sqrt_sq_eq_abs] at h

/-- The polynomial z^4 + 4 has a zero strictly off the imaginary axis. -/
theorem off_axis_quartic_witness :
    ∃ z : ℂ, z ^ 4 + 4 = 0 ∧ z.re ≠ 0 ∧ z.im ≠ 0 := by
  refine ⟨1 + Complex.I, ?_, by norm_num, by norm_num⟩
  calc
    (1 + Complex.I) ^ 4 + 4 =
        (1 + 4 * Complex.I + 6 * Complex.I ^ 2 +
          4 * Complex.I ^ 2 * Complex.I + (Complex.I ^ 2) ^ 2) + 4 := by ring
    _ = 0 := by rw [Complex.I_sq]; ring

/-- The excess in one reciprocal exponential pair vanishes exactly at the center. -/
theorem paired_exponential_excess_zero_iff (t : ℝ) :
    Real.exp (2 * t) + Real.exp (-(2 * t)) - 2 = 0 ↔ t = 0 := by
  rw [paired_exponential_excess]
  constructor
  · intro h
    have hh : Real.exp t - Real.exp (-t) = 0 := pow_eq_zero h
    have ht := Real.exp_injective (sub_eq_zero.mp hh)
    linarith
  · rintro rfl
    simp

end RiemannResearch.LocalCost

#print axioms RiemannResearch.LocalCost.det_submatrix_smul
#print axioms RiemannResearch.LocalCost.denominatorLoss_shift
#print axioms RiemannResearch.LocalCost.denominatorLoss_eq_determinantLoss_add
#print axioms RiemannResearch.LocalCost.denominatorLoss_succ
#print axioms RiemannResearch.LocalCost.lowCount_mul_le_denominatorLoss
#print axioms RiemannResearch.LocalCost.denominatorLoss_le_add_of_nonneg_shift
#print axioms RiemannResearch.LocalCost.lowCount_le_retained_add_complement
#print axioms RiemannResearch.LocalCost.directionLoss_le_denominatorLoss
#print axioms RiemannResearch.LocalCost.denominatorLoss_eq_sub_truncated_positive
#print axioms RiemannResearch.LocalCost.sum_sub_le_denominatorLoss
#print axioms RiemannResearch.LocalCost.passesTests_antitone
#print axioms RiemannResearch.LocalCost.passesTests_union
#print axioms RiemannResearch.LocalCost.passesTests_smul
#print axioms RiemannResearch.LocalCost.determinant_bound_of_reverse
#print axioms RiemannResearch.LocalCost.proportional_loss_of_minor
#print axioms RiemannResearch.LocalCost.recover_on_image_of_factorization
#print axioms RiemannResearch.LocalCost.reverse_compose
#print axioms RiemannResearch.LocalCost.shortness_recenter
#print axioms RiemannResearch.LocalCost.greedy_rank_deficit
#print axioms RiemannResearch.LocalCost.gram_det_change_of_basis
#print axioms RiemannResearch.LocalCost.completion_cost_from_deficit
#print axioms RiemannResearch.LocalCost.coupled_budget
#print axioms RiemannResearch.LocalCost.bound_from_radial_log
#print axioms RiemannResearch.LocalCost.valuation_parity_mul
#print axioms RiemannResearch.LocalCost.gcd_gram_cross_mul
#print axioms RiemannResearch.LocalCost.paired_exponential_excess
#print axioms RiemannResearch.LocalCost.radial_excess_lower
#print axioms RiemannResearch.LocalCost.radial_budget_confinement
#print axioms RiemannResearch.LocalCost.off_axis_quartic_witness
#print axioms RiemannResearch.LocalCost.paired_exponential_excess_zero_iff
