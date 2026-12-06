import Mathlib.RingTheory.Ideal.Operations
import Mathlib.Tactic.Ring
import Mathlib.RingTheory.Valuation.Integers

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

section Valuation

variable {K L Γ : Type*} [Field K] [Field L] [LinearOrderedCommGroupWithZero Γ]
  (i : K →+* L) (v : Valuation L Γ)

theorem principal_mem_iff (c x : (v.comap i).integer) :
    x ∈ Ideal.span {c} ↔ v (i x) ≤ v (i c) := by
  rw [Ideal.mem_span_singleton]
  exact (Valuation.Integers.dvd_iff_le (Valuation.integer.integers (v.comap i)))

theorem principal_contract (c x : (v.comap i).integer) :
    (⟨i x, x.property⟩ : v.integer) ∈ Ideal.span {⟨i c, c.property⟩} ↔
      x ∈ Ideal.span {c} := by
  rw [principal_mem_iff i v, Ideal.mem_span_singleton]
  exact Valuation.Integers.dvd_iff_le (Valuation.integer.integers v)

variable {N : Type*} [AddCommGroup N] [Module (v.comap i).integer N]

private theorem value_add_le (x y : L) {s : Γ} (hx : v x ≤ s) (hy : v y ≤ s) :
    v (x + y) ≤ s := v.map_add_le hx hy

/-- A common leading coefficient and a uniform error bound give both projection
minima and a strict bound on every minor. The multiplier may live in the ambient field. -/
theorem leading_term_minor_bound (a b : N →ₗ[(v.comap i).integer] (v.comap i).integer)
    (f₀ : N) (κ : L) (e : N → L) (s : Γ)
    (ha : ∀ f, v (i (a f)) ≤ v (i (a f₀))) (hκ : v κ = 1)
    (hs : s < v (i (a f₀))) (he : ∀ f, v (e f) ≤ s)
    (hb : ∀ f, i (b f) = κ * i (a f) + e f) :
    (∀ f, v (i (b f)) ≤ v (i (a f₀))) ∧
    v (i (b f₀)) = v (i (a f₀)) ∧
    (∀ (f g : N), v (i (minor (R := (v.comap i).integer) a b f g)) ≤ v (i (a f₀)) * s) := by
  have hm (f : N) : v (κ * i (a f)) = v (i (a f)) := by rw [v.map_mul, hκ, one_mul]
  refine ⟨fun f => ?_, ?_, fun f g => ?_⟩
  · rw [hb]
    exact value_add_le v _ _ ((hm f).le.trans (ha f)) ((he f).trans hs.le)
  · rw [hb, v.map_add_eq_of_lt_left (by rw [hm]; exact (he f₀).trans_lt hs), hm]
  · have hminor : i (minor (R := (v.comap i).integer) a b f g) = i (a f) * e g - i (a g) * e f := by
      change (i.comp (v.comap i).integer.subtype) (a f * b g - a g * b f) = _
      rw [map_sub, map_mul, map_mul]
      change i (a f) * i (b g) - i (a g) * i (b f) = _
      rw [hb f, hb g]
      ring
    rw [hminor]
    apply v.map_sub_le
    · rw [v.map_mul]
      exact mul_le_mul' (ha f) (he g)
    · rw [v.map_mul]
      exact mul_le_mul' (ha g) (he f)

/-- A valuation cut at a fixed multiplicative threshold, in the restricted ring. -/
def valuationCut (s : Γ) : Ideal (v.comap i).integer where
  carrier := {x | v (i x) ≤ s}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    change v (i ((v.comap i).integer.subtype (x + y))) ≤ s
    rw [map_add, map_add]
    exact v.map_add_le hx hy
  smul_mem' := by
    intro x y hy
    change v (i ((v.comap i).integer.subtype (x * y))) ≤ s
    rw [map_mul, map_mul, v.map_mul]
    exact (mul_le_mul_right' x.property _).trans (by simpa using hy)

theorem projections_eq_and_minor_lt
    (a b : N →ₗ[(v.comap i).integer] (v.comap i).integer) (f₀ : N) (s : Γ)
    (ha : ∀ f, v (i (a f)) ≤ v (i (a f₀))) (hs : s < v (i (a f₀)))
    (hb : ∀ f, v (i (b f)) ≤ v (i (a f₀))) (hb₀ : v (i (b f₀)) = v (i (a f₀)))
    (hm : ∀ (f g : N), v (i (minor (R := (v.comap i).integer) a b f g)) ≤ v (i (a f₀)) * s) :
    Ideal.span (Set.range a) = Ideal.span (Set.range b) ∧
    minorIdeal a b ≤ valuationCut i v (v (i (a f₀)) * s) ∧
    minorIdeal a b < productIdeal a b := by
  have hrow (l : N →ₗ[(v.comap i).integer] (v.comap i).integer)
      (hl : ∀ f, v (i (l f)) ≤ v (i (l f₀))) :
      Ideal.span (Set.range l) = Ideal.span {l f₀} := by
    apply le_antisymm
    · rw [Ideal.span_le]
      rintro _ ⟨f, rfl⟩
      exact (principal_mem_iff i v _ _).mpr (hl f)
    · exact Ideal.span_mono (Set.singleton_subset_iff.mpr ⟨f₀, rfl⟩)
  have hcut : minorIdeal a b ≤ valuationCut i v (v (i (a f₀)) * s) := by
    rw [minorIdeal, Ideal.span_le]
    rintro _ ⟨⟨f, g⟩, rfl⟩
    exact hm f g
  refine ⟨?_, hcut, lt_of_le_of_ne ?_ ?_⟩
  · rw [hrow a ha, hrow b (fun f => (hb₀.symm ▸ hb f))]
    apply le_antisymm
    all_goals
      rw [Ideal.span_le, Set.singleton_subset_iff]
      apply (principal_mem_iff i v _ _).mpr
      rw [hb₀]
  · rw [minorIdeal, Ideal.span_le]
    rintro _ ⟨⟨f, g⟩, rfl⟩
    exact (productIdeal a b).sub_mem (Ideal.subset_span ⟨(f, g), rfl⟩)
      (Ideal.subset_span ⟨(g, f), rfl⟩)
  · intro h
    have htest := hcut (h.ge (Ideal.subset_span (s := Set.range (fun fg : N × N =>
      a fg.1 * b fg.2)) ⟨(f₀, f₀), rfl⟩))
    change v (i ((v.comap i).integer.subtype (a f₀ * b f₀))) ≤ v (i (a f₀)) * s at htest
    rw [map_mul, map_mul, v.map_mul] at htest
    change v (i (a f₀)) * v (i (b f₀)) ≤ _ at htest
    rw [hb₀] at htest
    exact (not_lt_of_ge htest) (mul_lt_mul_of_pos_left hs (lt_of_le_of_lt (zero_le' : 0 ≤ s) hs))

#print axioms projections_eq_and_minor_lt
#print axioms principal_mem_iff
#print axioms principal_contract
#print axioms leading_term_minor_bound

end Valuation

end RiemannResidualWeil
