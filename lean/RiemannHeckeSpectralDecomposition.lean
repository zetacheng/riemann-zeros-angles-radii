import RiemannArithmeticDirac

/-!
Algebraic identities for the finite Hecke Jacobi channels of Round 95.
The commutation interface applies at the lift exponent where the nonsplit
factor is shared. It does not assume joint diagonalisation of a deformed family.
-/

open Matrix

namespace RiemannResearch.HeckeSpectralDecomposition

/-- Two factors with a common nonsplit operator commute if the split factors commute. -/
theorem common_local_factor_commute {R : Type*} [Monoid R] (N S T : R)
    (hNS : Commute N S) (hNT : Commute N T) (hST : Commute S T) :
    Commute (N * S) (N * T) :=
  (Commute.refl N |>.mul_right hNT).mul_left (hNS.symm.mul_right hST)

/-- Under prefix coordinates the raising map is the identity and its adjoint
    for the two Gram forms is multiplication by the adjacent Gram ratio. -/
theorem metric_backward {R : Type*} [Monoid R] (G J H : R) (h : G * J = 1) :
    G * (J * H) = H := by
  rw [← mul_assoc, h, one_mul]

/-- Polar-coordinate edge identity with the square-root maps given as factors. -/
theorem polar_edge {R : Type*} [Monoid R] (Uadj B P Pinv V Aroot : R)
    (hprefix : Uadj * (B * P) = Aroot) (hcoords : V = P * Pinv) :
    Uadj * (B * V) = Aroot * Pinv := by
  rw [hcoords, ← mul_assoc B P Pinv, ← mul_assoc, hprefix]

/-- In joint Gram coordinates each raising edge is diagonal in the channel index. -/
def channelRaising {m : ℕ} {ι : Type*} [DecidableEq ι] (b : Fin (m + 1) → ι → ℂ) :
    Matrix (Fin (m + 1) × ι) (Fin (m + 1) × ι) ℂ :=
  ArithmeticDirac.raising (fun i => i.1.val) fun i j => if i.2 = j.2 then b i.1 i.2 else 0

/-- The two directions of the Dirac operator preserve the same channel block. -/
theorem channel_block {m : ℕ} {ι : Type*} [DecidableEq ι] (b : Fin (m + 1) → ι → ℂ)
    (i j : Fin (m + 1) × ι) (h : i.2 ≠ j.2) :
    ArithmeticDirac.dirac (channelRaising b) i j = 0 := by
  simp [ArithmeticDirac.dirac, channelRaising, ArithmeticDirac.raising, conjTranspose_apply, h,
    Ne.symm h]

/-- Cumulative squared edge weights in a channel. -/
noncomputable def channelProduct (a : ℕ → ℝ) : ℕ → ℝ
  | 0 => 1
  | n + 1 => channelProduct a n * (a (n + 1) / a n)

theorem endpoint_telescopes (a : ℕ → ℝ) (h : ∀ n, 0 < a n) (h₀ : a 0 = 1) (n : ℕ) :
    channelProduct a n = a n := by
  induction n with
  | zero => exact h₀.symm
  | succ n ih =>
    rw [channelProduct, ih]
    field_simp [(h n).ne']

/-- The matrix determinant of the terminal diagonal Gram equals the product
    of the channel products, including repeated joint eigenvalues. -/
theorem endpoint_det {ι : Type*} [Fintype ι] [DecidableEq ι] (a : ι → ℕ → ℝ)
    (h : ∀ i n, 0 < a i n) (h₀ : ∀ i, a i 0 = 1) (n : ℕ) :
    (diagonal (fun i => a i n)).det = ∏ i, channelProduct (a i) n := by
  rw [det_diagonal]
  exact Finset.prod_congr rfl fun i _ => (endpoint_telescopes (a i) (h i) (h₀ i) n).symm

/-- The continuant recurrence with prescribed first two terms. -/
def continuant {R : Type*} [CommRing R] (z : R) (w : ℕ → R) (a b : R) : ℕ → R
  | 0 => a
  | 1 => b
  | n + 2 => z * continuant z w a b (n + 1) - w n * continuant z w a b n

/-- The discrete Wronskian equals the squared product of the intervening edges. -/
theorem continuant_wronskian {R : Type*} [CommRing R] (z : R) (w : ℕ → R) (n : ℕ) :
    let p := continuant z w 1 z
    let q := continuant z w 0 1
    p n * q (n + 1) - p (n + 1) * q n = ∏ i ∈ Finset.range n, w i := by
  dsimp only
  induction n with
  | zero => simp [continuant]
  | succ n ih =>
    rw [Finset.prod_range_succ, ← ih, continuant.eq_3, continuant.eq_3]
    ring

/-- The symmetric integral Gram used in the projector obstruction. -/
def integralGram : Matrix (Fin 2) (Fin 2) ℚ := !![2, 1; 1, 2]

def projector : Matrix (Fin 2) (Fin 2) ℚ := !![1/2, 1/2; 1/2, 1/2]

/-- An exact obstruction for an integral lattice. The displayed symmetric
    Gram has eigenvalues 1 and 3 and the associated projector is not integral. -/
theorem projector_half :
    projector * projector = projector ∧
      integralGram * projector = (3 : ℚ) • projector ∧
      ¬ ∃ n : ℤ, (n : ℚ) = projector 0 1 := by
  refine ⟨?_, ?_, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [projector, Matrix.mul_apply, Fin.sum_univ_two]
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [projector, integralGram, Matrix.mul_apply, Fin.sum_univ_two]
  · rintro ⟨n, hn⟩
    have h : (2 * n : ℤ) = 1 := by
      exact_mod_cast (show (2 : ℚ) * (n : ℚ) = 1 by rw [hn]; norm_num [projector])
    omega

#print axioms common_local_factor_commute
#print axioms metric_backward
#print axioms polar_edge
#print axioms channel_block
#print axioms endpoint_telescopes
#print axioms endpoint_det
#print axioms continuant_wronskian
#print axioms projector_half

end RiemannResearch.HeckeSpectralDecomposition
