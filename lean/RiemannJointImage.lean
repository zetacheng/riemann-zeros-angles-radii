import Mathlib.RingTheory.Ideal.Basic
import Mathlib.Tactic.Ring

namespace RiemannJointImage

variable {R : Type*} [CommRing R]

theorem pivot_minor (a b c d r : R) (h : a * r = b) :
    a * (d - r * c) = a * d - b * c := by
  calc
    a * (d - r * c) = a * d - (a * r) * c := by ring
    _ = a * d - b * c := by rw [h]

theorem symmetric_split (u x y : R) (hu : u + u = 1) :
    u * (x + y) + u * (x - y) = x ∧
      u * (x + y) - u * (x - y) = y := by
  constructor
  · calc
      u * (x + y) + u * (x - y) = (u + u) * x := by ring
      _ = x := by rw [hu, one_mul]
  · calc
      u * (x + y) - u * (x - y) = (u + u) * y := by ring
      _ = y := by rw [hu, one_mul]

theorem diagonal_ideal_test (J D : Ideal R) (hDJ : D ≤ J) (x y : R) :
    (∃ s ∈ J, ∃ t ∈ D, x = s + t ∧ y = s - t) →
      x ∈ J ∧ y ∈ J ∧ x - y ∈ D := by
  rintro ⟨s, hs, t, ht, rfl, rfl⟩
  refine ⟨J.add_mem hs (hDJ ht), J.sub_mem hs (hDJ ht), ?_⟩
  convert D.add_mem ht ht using 1 <;> ring

theorem diagonal_ideal_test_converse (J D : Ideal R) (u x y : R) (hu : u + u = 1)
    (hx : x ∈ J) (hy : y ∈ J) (hd : x - y ∈ D) :
    ∃ s ∈ J, ∃ t ∈ D, x = s + t ∧ y = s - t := by
  obtain ⟨h₁, h₂⟩ := symmetric_split u x y hu
  exact ⟨_, J.mul_mem_left u (J.add_mem hx hy), _, D.mul_mem_left u hd, h₁.symm, h₂.symm⟩

#print axioms pivot_minor
#print axioms symmetric_split
#print axioms diagonal_ideal_test
#print axioms diagonal_ideal_test_converse

end RiemannJointImage
