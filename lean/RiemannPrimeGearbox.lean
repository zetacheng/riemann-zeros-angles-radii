import Mathlib

namespace RiemannPrimeGearbox
open scoped Matrix

def affine {R : Type*} [Semiring R] (a b x : R) : R :=
  a * x + b

theorem affine_comp {R : Type*} [Semiring R] (a b c d x : R) :
    affine a b (affine c d x) = affine (a * c) (a * d + b) x := by
  simp only [affine, mul_add, mul_assoc, add_assoc]

/-- Columns are inputs. The transpose sends a basis vector to its whole fibre. -/
def forward {X : Type*} [DecidableEq X] (f : X → X) : Matrix X X ℕ :=
  fun y x => if f x = y then 1 else 0

theorem forward_comp {X : Type*} [Fintype X] [DecidableEq X]
    (f g : X → X) : forward f * forward g = forward (f ∘ g) := by
  ext y x
  simp only [Matrix.mul_apply, forward, Function.comp_apply]
  rw [Finset.sum_eq_single (g x)]
  · simp
  · intro z _ hz
    simp [Ne.symm hz]
  · simp

theorem forward_reverse {X : Type*} [Fintype X] [DecidableEq X]
    (f : X → X) (y x : X) :
    (forward f * (forward f)ᵀ) y x =
      if y = x then (Finset.univ.filter fun z => f z = x).card else 0 := by
  simp only [Matrix.mul_apply, Matrix.transpose_apply, forward]
  split
  · rename_i h
    subst y
    calc
      _ = ∑ z : X, (if f z = x then 1 else 0 : ℕ) := by
        apply Finset.sum_congr rfl
        intro z _
        by_cases hz : f z = x <;> simp [hz]
      _ = _ := Finset.sum_boole (fun z => f z = x) Finset.univ
  · rename_i h
    apply Finset.sum_eq_zero
    intro z _
    by_cases hz : f z = x
    · simp [hz, Ne.symm h]
    · simp [hz]

theorem reverse_forward {X : Type*} [Fintype X] [DecidableEq X]
    (f : X → X) (y x : X) :
    ((forward f)ᵀ * forward f) y x = if f y = f x then 1 else 0 := by
  simp only [Matrix.mul_apply, Matrix.transpose_apply, forward]
  rw [Finset.sum_eq_single (f x)]
  · simp
  · intro z _ hz
    simp [Ne.symm hz]
  · simp

theorem mul_fibre {R : Type*} [Ring R] (a x y : R) :
    a * y = a * x ↔ a * (y - x) = 0 := by
  rw [mul_sub, sub_eq_zero]

/-- An elementary test for a map to descend to observations with equal fibres. -/
theorem preserves_fibre_of_factorization {X Y : Type*}
    (obs : X → Y) (op : X → X) (desc : Y → Y)
    (h : ∀ x, obs (op x) = desc (obs x)) {x y : X} (hxy : obs x = obs y) :
    obs (op x) = obs (op y) := by
  rw [h, h, hxy]

#print axioms affine_comp
#print axioms forward_comp
#print axioms forward_reverse
#print axioms reverse_forward
#print axioms mul_fibre
#print axioms preserves_fibre_of_factorization

end RiemannPrimeGearbox
