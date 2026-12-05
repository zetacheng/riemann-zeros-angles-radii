/- Coefficient extraction from the pinned rank-one jet conjugation, at one fixed Taylor scale. -/
import New.UpperBound.Kernels.JetConjugatesAndBounds
import New.Derivatives.FormalGroup.Resolution

namespace LeanUpstream.GearResidue

open New New.Parameters New.Space NumberField MvPowerSeries

noncomputable section

variable (P : Parameters) (s : ℕ)

local notation "Line" => stdSpace (P.E s) Unit
local notation "X" => InfinitePlace (P.E s) × Unit

/-- Pull a destination multi-index back along the source's place permutation. -/
def pullIndex (σ : Gal(ℂ/K P)) (ν : X →₀ ℕ) : X →₀ ℕ :=
  ν.embDomain ((placePerm (P := P) s σ).symm.prodCongr (Equiv.refl Unit)).toEmbedding

/-- The raw Taylor derivative, before any Count radius or charge. -/
def weightedCoeff (J : ℂ) (f : 𝒮 Line) (ν : X →₀ ℕ) : ℂ :=
  (ν.prod fun _ n => (n.factorial : ℂ)) * coeff ν (New.Space.jetSeries Line J f)

/-- The exact period correction at the same input and output Taylor scale. The premise is the
pinned jet identity, supplied on the finite part by `IsJetConjugation`. The result works before
embedding or reducing, so no assumption on the residue of the period ratio is required. -/
theorem weightedCoeff_mul_scale {σ : Gal(ℂ/K P)} {J r : ℂ} {f g : 𝒮 Line}
    (h : IsJetConjugate (σ : ℂ →+* ℂ) (placePerm (P := P) s σ) J (r * J) f g)
    (ν : X →₀ ℕ) :
    r ^ ν.degree * weightedCoeff P s J g ν =
      σ (weightedCoeff P s J f (pullIndex P s σ ν)) := by
  let e : X ↪ X := ((placePerm (P := P) s σ).symm.prodCongr (Equiv.refl Unit)).toEmbedding
  change (New.Space.jetSeries Line J f).map (σ : ℂ →+* ℂ) =
    (New.Space.jetSeries Line (r * J) g).rename e at h
  have hc := congrArg (coeff (ν.embDomain e)) h
  rw [coeff_map, coeff_embDomain_rename, jetSeries_mul_eq_rescale, coeff_rescale,
    Finsupp.prod, Finset.prod_pow_eq_pow_sum, ← Finsupp.degree_apply] at hc
  simp only [weightedCoeff, pullIndex, Finsupp.prod_embDomain, map_mul, map_finsuppProd,
    map_natCast]
  change r ^ ν.degree * (_ * _) = _ *
    (σ : ℂ →+* ℂ) (coeff (ν.embDomain e) (New.Space.jetSeries Line J f))
  rw [hc]
  ring

end
end LeanUpstream.GearResidue

#print axioms LeanUpstream.GearResidue.weightedCoeff_mul_scale
