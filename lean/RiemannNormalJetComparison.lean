import Mathlib.Algebra.CharP.Lemmas
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-! Round 108. Algebraic lemmas behind the restriction and formal Schur-kernel audit.
The admissible diagram, theta identities and automorphic lattices are pinned source inputs
to the written comparison, outside the scope of this module. -/

namespace RiemannNormalJetComparison

theorem normalCoordinate_image {R : Type*} [Ring R] (δ x y : R) :
    δ * x - δ * (x + y) = -(δ * y) := by
  rw [mul_add]
  abel

theorem no_factorisation_of_lost_coordinate {A B C : Type*}
    (forward : A → B) (marked : A → C) {a b : A}
    (hforward : forward a = forward b) (hmarked : marked a ≠ marked b) :
    ¬ ∃ recover : B → C, marked = recover ∘ forward := by
  rintro ⟨recover, rfl⟩
  exact hmarked (congrArg recover hforward)

theorem twoBlock_not_from_diagonal {R : Type*} [Ring R] (δ : R) (hδ : δ ≠ 0) :
    ¬ ∃ recover : (R → R) → (R → R → R),
      ∀ f : R → R → R, recover (fun x => f x (δ * x)) = fun x y => f (x + y) (δ * x) := by
  rintro ⟨recover, h⟩
  have hd : (fun x : R => δ * x - δ * x) = fun _ => 0 := by
    funext x
    exact sub_self _
  have hm := (h (fun a b => b - δ * a)).symm.trans
    ((congrArg recover hd).trans (h (fun _ _ => 0)))
  have hz := congrFun (congrFun hm 0) 1
  exact hδ (by simpa [normalCoordinate_image] using hz)

theorem rankOne_det_zero {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]
    (u v : ι → R) {i j : ι} (hne : i ≠ j) :
    (Matrix.of (fun a b => u a * v b)).det = 0 := by
  let M : Matrix ι ι R := Matrix.of fun _ b => v b
  have hM : M.det = 0 := Matrix.det_zero_of_row_eq hne rfl
  have hprod : Matrix.diagonal u * M = Matrix.of (fun a b => u a * v b) := by
    ext a b
    simp [M]
  rw [← hprod, Matrix.det_mul, hM, mul_zero]

/-- A weighted coefficient pairing vanishes when each index loses at least one factor. -/
theorem weighted_pairing_eq_zero {R ι : Type*} [CommRing R] (s : Finset ι)
    (dual jet weight : ι → R) (h : ∀ i ∈ s, dual i = 0 ∨ jet i = 0) :
    (∑ i ∈ s, dual i * weight i * jet i) = 0 := by
  apply Finset.sum_eq_zero
  intro i hi
  rcases h i hi with hdual | hjet
  · rw [hdual, zero_mul, zero_mul]
  · rw [hjet, mul_zero]

theorem frobenius_normal_difference {R : Type*} [CommRing R] (p e : ℕ)
    [Fact p.Prime] [CharP R p] (x y a b : R) :
    (x + y) ^ (p ^ e) * (a + b) - x ^ (p ^ e) * a =
      x ^ (p ^ e) * b + y ^ (p ^ e) * a + y ^ (p ^ e) * b := by
  rw [add_pow_char_pow x y p e]
  ring

#print axioms normalCoordinate_image
#print axioms no_factorisation_of_lost_coordinate
#print axioms twoBlock_not_from_diagonal
#print axioms rankOne_det_zero
#print axioms weighted_pairing_eq_zero
#print axioms frobenius_normal_difference

end RiemannNormalJetComparison
