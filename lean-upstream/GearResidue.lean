/- Coefficient extraction from the pinned rank-one jet conjugation, at one fixed Taylor scale. -/
import New.UpperBound.Kernels.JetConjugatesAndBounds
import New.Derivatives.FormalGroup.Resolution
import Lib.Weil.MixedModel.ThetaInvariance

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

/-- The finite component of a rational Weil action on a raw derivative. A real Fock
eigenvalue enters inversely in the finite action, by rational theta invariance. -/
theorem weightedCoeff_rat_finite (J : ℂ) (f : 𝒮 Line) (ν : X →₀ ℕ)
    (γ : U (stdSpace (P.E s) Unit).J) (χ : ℂ)
    (hχ : Fock.realWeil (Fock.blockU ((stdSpace (P.E s) Unit).ratEmbed γ).1)
       (Fock.polyVector (realSigns (P.E s) 1) (MvPolynomial.monomial ν 1)) =
       χ • Fock.polyVector (realSigns (P.E s) 1) (MvPolynomial.monomial ν 1)) :
    χ * weightedCoeff P s J ((stdSpace (P.E s) Unit).ω
      (1, ((stdSpace (P.E s) Unit).ratEmbed γ).2) f) ν = weightedCoeff P s J f ν := by
  let V := stdSpace (P.E s) Unit
  let v := Fock.polyVector (realSigns (P.E s) 1) (MvPolynomial.monomial ν (1 : ℂ))
  have h := V.theta_omega_ratEmbed γ (V.integrated v f)
  rw [omega_integrated, show Fock.realWeil (Fock.blockU (V.ratEmbed γ).1) v = χ • v from hχ] at h
  simp only [map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul] at h
  have hw (g : 𝒮 V) : weightedCoeff P s J g ν = J ^ ν.degree * V.θ (V.integrated v g) := by
    have hfact : (ν.prod fun _ n => (n.factorial : ℂ)) ≠ 0 := by
      exact Finset.prod_ne_zero_iff.2 fun _ _ => Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _)
    simp only [weightedCoeff, coeff_apply, jetSeries_apply, smul_eq_mul]
    field_simp <;> rfl
  rw [hw, hw, mul_left_comm χ, h]

end
end LeanUpstream.GearResidue

#print axioms LeanUpstream.GearResidue.weightedCoeff_mul_scale
#print axioms LeanUpstream.GearResidue.weightedCoeff_rat_finite
