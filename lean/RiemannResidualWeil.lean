import Mathlib.RingTheory.Ideal.Operations
import Mathlib.Tactic.Ring

open scoped Pointwise

namespace RiemannResidualWeil

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

def minor (a b : M →ₗ[R] R) (f g : M) : R := a f * b g - a g * b f

def minorIdeal (a b : M →ₗ[R] R) : Ideal R :=
  Ideal.span (Set.range fun fg : M × M => minor a b fg.1 fg.2)

def productIdeal (a b : M →ₗ[R] R) : Ideal R :=
  Ideal.span (Set.range fun fg : M × M => a fg.1 * b fg.2)

theorem gap_mem (a b : M →ₗ[R] R) (T : M →ₗ[R] M) (u v : R)
    (ha : ∀ x, a (T x) = u * a x) (hb : ∀ x, b (T x) = v * b x) (f g : M) :
    (v - u) * (a f * b g) ∈ minorIdeal a b := by
  have h₁ : minor a b f (T g) ∈ minorIdeal a b := Ideal.subset_span ⟨(f, T g), rfl⟩
  have h₂ : minor a b f g ∈ minorIdeal a b := Ideal.subset_span ⟨(f, g), rfl⟩
  convert (minorIdeal a b).sub_mem h₁ ((minorIdeal a b).mul_mem_left u h₂) using 1
  simp only [minor, ha, hb]
  ring

theorem gap_mul_le (a b : M →ₗ[R] R) (T : M →ₗ[R] M) (u v : R)
    (ha : ∀ x, a (T x) = u * a x) (hb : ∀ x, b (T x) = v * b x) :
    Ideal.span {v - u} * productIdeal a b ≤ minorIdeal a b := by
  rw [productIdeal, Ideal.span_mul_span', Ideal.span_le]
  rintro _ ⟨z, hz, _, ⟨⟨f, g⟩, rfl⟩, rfl⟩
  have hz' : z = v - u := Set.mem_singleton_iff.mp hz
  subst z
  exact gap_mem a b T u v ha hb f g

theorem coordinate_split (a b : M →ₗ[R] R) (T : M →ₗ[R] M) (u v w : R)
    (ha : ∀ x, a (T x) = u * a x) (hb : ∀ x, b (T x) = v * b x)
    (hw : w * (u - v) = 1) (f : M) :
    ∃ g : M, a g = a f ∧ b g = 0 := by
  refine ⟨w • (T f - v • f), ?_, ?_⟩
  · simp only [map_smul, map_sub, ha, smul_eq_mul]
    calc
      w * (u * a f - v * a f) = (w * (u - v)) * a f := by ring
      _ = a f := by rw [hw, one_mul]
  · simp [map_smul, hb, smul_eq_mul]

#print axioms gap_mem
#print axioms gap_mul_le
#print axioms coordinate_split

end RiemannResidualWeil
