import RiemannQuaternionE8
import Mathlib.Data.ZMod.Basic

open scoped Quaternion

namespace RiemannResearch.DoubleCME8

section Hermitian

variable {B : Type*} [Ring B] [StarRing B]

/-- Product-polarization pairing in a marked rank-two right module. -/
def productPair (x y : B × B) : B := star x.1 * y.1 + star x.2 * y.2

theorem productPair_right_sesqui (x y : B × B) (a b : B) :
    productPair (x.1 * a, x.2 * a) (y.1 * b, y.2 * b) =
      star a * productPair x y * b := by
  simp only [productPair, star_mul, mul_add, add_mul, mul_assoc]

theorem productPair_hermitian (x y : B × B) :
    star (productPair x y) = productPair y x := by
  simp [productPair, star_add, star_mul]

end Hermitian

/-- Gram determinant under a square change of basis, allowing a fractional basis. -/
theorem det_trace_change {R : Type*} [CommRing R] {n : ℕ}
    (G Q : Matrix (Fin n) (Fin n) R) :
    (Q.transpose * G * Q).det = G.det * Q.det ^ 2 := by
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose]
  ring

/-- A uniform rational rescaling cannot cancel the prime in the trace discriminant. -/
theorem rational_scale_impossible (q : ℚ) (p : ℕ) (hp : p.Prime)
    (hne : q ≠ 0) : q ^ 8 * (p : ℚ) ^ 4 ≠ 1 := by
  letI : Fact p.Prime := ⟨hp⟩
  have hpn : (p : ℚ) ≠ 0 := by exact_mod_cast hp.ne_zero
  intro h
  have hv := congrArg (padicValRat p) h
  rw [padicValRat.mul (pow_ne_zero _ hne) (pow_ne_zero _ hpn),
    padicValRat.pow hne, padicValRat.pow hpn, padicValRat.self hp.one_lt, padicValRat.one] at hv
  omega

/-- The two coordinates of the reduced norm residue over the field of nine elements. -/
def residueNorm (x : ZMod 3 × ZMod 3) : ZMod 3 := x.1 ^ 2 + x.2 ^ 2

/-- Multiplication by `1+i` on the residue field. -/
def residueTwist (x : ZMod 3 × ZMod 3) : ZMod 3 × ZMod 3 :=
  (x.1 - x.2, x.1 + x.2)

theorem residueTwist_antiisometry (x : ZMod 3 × ZMod 3) :
    residueNorm (residueTwist x) = -residueNorm x := by
  have h : (2 : ZMod 3) = -1 := by decide
  calc
    residueNorm (residueTwist x) = 2 * residueNorm x := by
      simp only [residueNorm, residueTwist]
      ring
    _ = _ := by rw [h]; ring

theorem residue_graph_isotropic (x : ZMod 3 × ZMod 3) :
    residueNorm x + residueNorm (residueTwist x) = 0 := by
  rw [residueTwist_antiisometry, add_neg_cancel]

/-- For odd residue characteristic the independent block sign obstructs an
invariant graph, regardless of which invertible gluing map is chosen. -/
theorem independent_sign_moves_graph {V W : Type*} [AddCommGroup V] [AddCommGroup W]
    (f : V → W) (x : V) (hx : f x ≠ 0)
    (hodd : ∀ w : W, w + w = 0 → w = 0) :
    ∃ v : V × W, v.2 = f v.1 ∧ -v.2 ≠ f v.1 := by
  refine ⟨(x, f x), rfl, ?_⟩
  intro heq
  apply hx
  apply hodd
  calc
    f x + f x = f x + -f x := congrArg (f x + ·) heq.symm
    _ = 0 := add_neg_cancel _

end RiemannResearch.DoubleCME8

#print axioms RiemannResearch.DoubleCME8.productPair_right_sesqui
#print axioms RiemannResearch.DoubleCME8.productPair_hermitian
#print axioms RiemannResearch.DoubleCME8.det_trace_change
#print axioms RiemannResearch.DoubleCME8.rational_scale_impossible
#print axioms RiemannResearch.DoubleCME8.residueTwist_antiisometry
#print axioms RiemannResearch.DoubleCME8.residue_graph_isotropic
#print axioms RiemannResearch.DoubleCME8.independent_sign_moves_graph
