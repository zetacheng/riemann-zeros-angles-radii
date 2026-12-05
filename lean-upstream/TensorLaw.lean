/- The actual level-one signed-generator tensor law for two rows at the upstream pin. -/
import Lib.Weil.Construction.CanonicalTheta
import Lib.Weil.Construction.ThetaJets
import New.Derivatives.Vacuum.Divisibility
import New.Derivatives.Divisibility.Count
import New.Derivatives.Sharpness.BoundAttained

namespace LeanUpstream.TensorLaw

open New New.Parameters New.Space NumberField Matrix Fintype
open MvPolynomial (jetPairing jetPairing_monomial map_jetPairing)

noncomputable section

/-- The matrix coordinates are a row in Fin 2 and the single original column. -/
def rows : Unit ⊕ Unit ≃ Fin 2 × Unit :=
  Equiv.ofBijective (Sum.elim (fun u => (0, u)) (fun u => (1, u))) (by
    constructor
    · intro x y h
      cases x <;> cases y <;> simp_all
    · rintro ⟨b, ⟨⟩⟩
      fin_cases b
      · exact ⟨Sum.inl (), rfl⟩
      · exact ⟨Sum.inr (), rfl⟩)

private lemma rowSigns : (1 : Fin 2 × Unit → ℤˣ) ∘ rows =
    (1 : Unit → ℤˣ) ⊕ᵥ (1 : Unit → ℤˣ) := by
  funext x
  cases x <;> rfl

variable (P : Parameters) (s : ℕ)

local notation "E" => P.E s
local notation "Line" => stdSpace E Unit
local notation "Plane" => stdSpace E (Fin 2 × Unit)
local notation "X" => InfinitePlace E × Unit
local notation "Y" => InfinitePlace E × Fin 2 × Unit

/-- The pinned Weil box product, with the standard row identification. -/
def box : 𝒮 Line →L[ℂ] 𝒮 Line →L[ℂ] 𝒮 Plane := Space.boxProd (V := Plane) (V₁ := Line) (V₂ := Line) rowSigns

/-- Join the two coordinates of the finite adelic translation. -/
def join (x y : Unit → 𝔸f E) : Fin 2 × Unit → 𝔸f E :=
  (x ⊕ᵥ y) ∘ rows.symm

private lemma join_left (x y : Unit → 𝔸f E) (u : Unit) : join P s x y (0, u) = x u := by
  change (x ⊕ᵥ y) (rows.symm (rows (Sum.inl u))) = x u
  rw [Equiv.symm_apply_apply]
  rfl

private lemma join_right (x y : Unit → 𝔸f E) (u : Unit) : join P s x y (1, u) = y u := by
  change (x ⊕ᵥ y) (rows.symm (rows (Sum.inr u))) = y u
  rw [Equiv.symm_apply_apply]
  rfl

private lemma join_split (z : Fin 2 × Unit → 𝔸f E) :
    join P s (fun u => z (0, u)) (fun u => z (1, u)) = z := by
  funext v
  obtain ⟨b, u⟩ := v
  fin_cases b
  · exact join_left P s _ _ _
  · exact join_right P s _ _ _

/-- The vacuum normalization multiplies exactly, with the rank-two power of vacuumScale. -/
theorem box_intVacuum :
    box P s (intVacuum Line) (intVacuum Line) = intVacuum Plane := by
  simp [box, intVacuum, ← mul_smul, pow_two]

private lemma semichar_join (x y : Unit → 𝔸f E) :
    stdLattice.semichar (join P s x y) = stdLattice.semichar x * stdLattice.semichar y := by
  have h : star (join P s x y) ⬝ᵥ join P s x y = star x ⬝ᵥ x + star y ⬝ᵥ y := by
    simp [dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two, join_left, join_right]
  rw [stdLattice.semichar, stdLattice.semichar, stdLattice.semichar, h, mul_add]
  exact AddChar.map_add_eq_mul _ _ _

private lemma finVec_join (x y : Unit → 𝔸f E) :
    finVec (join P s x y) = (finVec x ⊕ᵥ finVec y) ∘ rows.symm := by
  funext v
  obtain ⟨w, rfl⟩ := rows.surjective v
  rw [Function.comp_apply, Equiv.symm_apply_apply]
  cases w with
  | inl u => change finVec (join P s x y) (0, u) = finVec x u
             simp [finVec, join_left]
  | inr u => change finVec (join P s x y) (1, u) = finVec y u
             simp [finVec, join_right]

set_option maxHeartbeats 4000000 in
/-- Product of two actual signed generators, with no scalar correction. -/
theorem box_signed (x y : Unit → 𝔸f E) :
    box P s ((Line).finHeisenbergOp x (intVacuum Line)) ((Line).finHeisenbergOp y (intVacuum Line)) =
      (Plane).finHeisenbergOp (join P s x y) (intVacuum Plane) := by
  have hρ :
      box P s ((Line).ϱ (finVec x) (intVacuum Line)) ((Line).ϱ (finVec y) (intVacuum Line)) =
        (Plane).ϱ (finVec (join P s x y)) (intVacuum Plane) := by
    unfold box
    rw [boxProd_rho, ← finVec_join]
    exact congrArg (fun v => (Plane).ϱ (finVec (join P s x y)) v) (box_intVacuum P s)
  simp only [finHeisenbergOp, ContinuousLinearMap.smul_apply, map_smul, smul_smul, semichar_join]
  rw [hρ, mul_comm (stdLattice.semichar y) (stdLattice.semichar x)]

section Integral

variable {p : ℕ} [Fact p.Prime] [PadicPlace p]

/-- Actual admissible signed generators, at the same level on both ranks. -/
def generators (n : Type) [Fintype n] [DecidableEq n] : Set (𝒮 (stdSpace E n)) :=
  { (stdSpace E n).finHeisenbergOp x (intVacuum (stdSpace E n)) |
      x ∈ integralAfter (1 : 𝓞 P.K) (fun w => ↑p ∈ w.asIdeal) }

/-- A translation is integral above p exactly when both its rows are integral there. -/
theorem join_admitted (x y : Unit → 𝔸f E) :
    join P s x y ∈ integralAfter (1 : 𝓞 P.K) (fun w => ↑p ∈ w.asIdeal) ↔
    x ∈ integralAfter (1 : 𝓞 P.K) (fun w => ↑p ∈ w.asIdeal) ∧
    y ∈ integralAfter (1 : 𝓞 P.K) (fun w => ↑p ∈ w.asIdeal) := by
  constructor
  · intro h
    exact ⟨fun u w hw => by simpa only [join_left] using h (0, u) w hw,
           fun u w hw => by simpa only [join_right] using h (1, u) w hw⟩
  · rintro ⟨hx, hy⟩ ⟨b, u⟩ w hw
    have hb : b = 0 ∨ b = 1 := by fin_cases b <;> decide
    rcases hb with rfl | rfl
    · simpa only [join_left] using hx u w hw
    · simpa only [join_right] using hy u w hw

set_option maxHeartbeats 1600000 in
/-- Both directions on the actual generator sets. -/
theorem generators_two :
    generators P s (p := p) (Fin 2 × Unit) =
      Set.image2 (fun f g => box P s f g) (generators P s (p := p) Unit) (generators P s (p := p) Unit) := by
  ext F
  constructor
  · rintro ⟨z, hz, rfl⟩
    let x : Unit → 𝔸f E := fun u => z (0, u)
    let y : Unit → 𝔸f E := fun u => z (1, u)
    have h : join P s x y = z := join_split P s z
    have hz' : join P s x y ∈ integralAfter (1 : 𝓞 P.K) (fun w => ↑p ∈ w.asIdeal) := by
      rw [h]
      exact hz
    have hi := (join_admitted P s (p := p) x y).1 hz'
    exact ⟨_, ⟨x, hi.1, rfl⟩, _, ⟨y, hi.2, rfl⟩, (box_signed P s x y).trans (by rw [h])⟩
  · rintro ⟨f, ⟨x, hx, rfl⟩, g, ⟨y, hy, rfl⟩, rfl⟩
    exact ⟨join P s x y, (join_admitted P s (p := p) x y).2 ⟨hx, hy⟩, (box_signed P s x y).symm⟩

local notation "L₁" => standardData (p := p) Line 1
local notation "L₂" => standardData (p := p) Plane 1

set_option maxHeartbeats 1600000 in
/-- The same box product of admitted vectors lies in the admitted lattice. -/
theorem box_mem (f g : 𝒮 Line) (hf : f ∈ L₁) (hg : g ∈ L₁) : box P s f g ∈ L₂ := by
  change f ∈ Submodule.span embValRing (generators P s (p := p) Unit) at hf
  change g ∈ Submodule.span embValRing (generators P s (p := p) Unit) at hg
  induction hf, hg using Submodule.span_induction₂ with
  | mem_mem x y hx hy =>
    change box P s x y ∈ Submodule.span embValRing (generators P s (p := p) (Fin 2 × Unit))
    apply Submodule.subset_span
    rw [generators_two]
    exact ⟨x, hx, y, hy, rfl⟩
  | zero_left => simp
  | zero_right => simp
  | add_left x y z hx hy hz hxz hyz => simpa using (L₂).add_mem hxz hyz
  | add_right x y z hx hy hz hxy hxz => simpa using (L₂).add_mem hxy hxz
  | smul_left r x y hx hy hxy =>
    change box P s ((r : ℂ) • x) y ∈ L₂
    rw [map_smul, ContinuousLinearMap.smul_apply]
    exact (L₂).smul_mem r hxy
  | smul_right r x y hx hy hxy =>
    change box P s x ((r : ℂ) • y) ∈ L₂
    rw [map_smul]
    exact (L₂).smul_mem r hxy

set_option maxHeartbeats 1600000 in
/-- Integral span equality, not just a spanning statement over the fraction field. -/
theorem span_admitted_products :
    Submodule.span embValRing (Set.image2 (fun f g => box P s f g) (L₁ : Set (𝒮 Line)) (L₁ : Set (𝒮 Line))) = L₂ := by
  apply le_antisymm
  · rw [Submodule.span_le]
    rintro _ ⟨f, hf, g, hg, rfl⟩
    exact box_mem P s f g hf hg
  · change Submodule.span embValRing (generators P s (p := p) (Fin 2 × Unit)) ≤ _
    rw [generators_two, Submodule.span_le]
    rintro _ ⟨f, hf, g, hg, rfl⟩
    exact Submodule.subset_span ⟨f, Submodule.subset_span hf, g, Submodule.subset_span hg, rfl⟩

end Integral

private lemma theta_box (f g : 𝒮 Line) :
    (Plane).θ (box P s f g) = (Line).θ f * (Line).θ g := by
  exact Space.theta_boxProd (V := Plane) rowSigns (by
    ext i j : 1
    cases i <;> cases j <;> simp [stdSpace, Matrix.submatrix_apply, Matrix.one_apply]) f g

/-- Factorization of the actual jet functional along a disjoint product of row polynomials. -/
theorem jetPairing_box (f g : 𝒮 Line) (Q R : MvPolynomial X ℂ) (a : ℂ) :
    jetPairing (Q.rename (copyEmbedding (0 : Fin 2)) * R.rename (copyEmbedding (1 : Fin 2)))
      (New.Space.jetSeries Plane a (box P s f g)) =
    jetPairing Q (New.Space.jetSeries Line a f) * jetPairing R (New.Space.jetSeries Line a g) := by
  have hrename (b : Fin 2) (U : MvPolynomial X ℂ) :
      MvPolynomial.aeval ((fun i : Y => a • (MvPolynomial.X i : MvPolynomial Y ℂ)) ∘ copyEmbedding b) U =
        MvPolynomial.rename (copyEmbedding b)
          (MvPolynomial.aeval (fun i : X => a • (MvPolynomial.X i : MvPolynomial X ℂ)) U) := by
    have h :
        MvPolynomial.aeval ((fun i : Y => a • (MvPolynomial.X i : MvPolynomial Y ℂ)) ∘ copyEmbedding b) =
          (MvPolynomial.rename (R := ℂ) (copyEmbedding b)).comp
            (MvPolynomial.aeval (fun i : X => a • (MvPolynomial.X i : MvPolynomial X ℂ))) := by
      ext i
      simp [Function.comp_def]
    exact congrArg (fun H : MvPolynomial X ℂ →ₐ[ℂ] MvPolynomial Y ℂ => H U) h
  let q := MvPolynomial.aeval (fun i : X => a • (MvPolynomial.X i : MvPolynomial X ℂ)) Q
  let r := MvPolynomial.aeval (fun i : X => a • (MvPolynomial.X i : MvPolynomial X ℂ)) R
  let fq := (Line).integrated (Fock.polyVector (realSigns E 1) q) f
  let gr := (Line).integrated (Fock.polyVector (realSigns E 1) r) g
  let qr := q.rename (copyEmbedding (0 : Fin 2)) * r.rename (copyEmbedding (1 : Fin 2))
  have hbox :
      box P s fq gr = (Plane).integrated (Fock.polyVector (realSigns E 1) qr) (box P s f g) := by
    dsimp only [fq, gr, qr, box]
    rw [boxProd_integrated, Fock.realBoxProd_polyVector] <;> rfl
  calc
    _ = (Plane).θ ((Plane).integrated (Fock.polyVector (realSigns E 1) qr) (box P s f g)) := by
      simp only [jet_jetSeries_eq_theta, map_mul, MvPolynomial.aeval_rename, hrename, qr, q, r]
    _ = (Plane).θ (box P s fq gr) := congrArg (fun v => (Plane).θ v) hbox.symm
    _ = (Line).θ fq * (Line).θ gr := theta_box P s fq gr
    _ = _ := by simp only [jet_jetSeries_eq_theta, fq, gr, q, r]

/-- The exponent with rows α and β. The first and second rows retain their places. -/
def pairExponent (α β : X →₀ ℕ) : Y →₀ ℕ :=
  copyExponent ![α, β]

private lemma pairMonomial (α β : X →₀ ℕ) :
    (MvPolynomial.monomial α (1 : ℂ)).rename (copyEmbedding (0 : Fin 2)) *
    (MvPolynomial.monomial β (1 : ℂ)).rename (copyEmbedding (1 : Fin 2)) =
      MvPolynomial.monomial (pairExponent P s α β) 1 := by
  simp [pairExponent, copyExponent, Fin.sum_univ_two, MvPolynomial.rename_monomial,
    MvPolynomial.monomial_mul, Finsupp.embDomain_eq_mapDomain]

private def factorialWeight {ι : Type} (ν : ι →₀ ℕ) : ℂ := ν.prod fun _ n => n.factorial

private lemma factorialWeight_pair (α β : X →₀ ℕ) :
    factorialWeight (pairExponent P s α β) = factorialWeight α * factorialWeight β := by
  simp [factorialWeight, Finsupp.prod_fintype, Fintype.prod_prod_type, Fin.prod_univ_two,
    pairExponent, copyExponent_apply, Finset.prod_mul_distrib]

private lemma factorialWeight_ne_zero {ι : Type} (ν : ι →₀ ℕ) : factorialWeight ν ≠ 0 := by
  classical
  exact Finset.prod_ne_zero_iff.2 fun i _ => Nat.cast_ne_zero.2 (ν i).factorial_ne_zero

/-- Factorial-weighted raw monomial derivatives, in the exact source jet convention. -/
theorem rawPair_box (f g : 𝒮 Line) (α β : X →₀ ℕ) (a : ℂ) :
    jetPairing (MvPolynomial.monomial (pairExponent P s α β) 1)
      (New.Space.jetSeries Plane a (box P s f g)) =
    jetPairing (MvPolynomial.monomial α 1) (New.Space.jetSeries Line a f) *
      jetPairing (MvPolynomial.monomial β 1) (New.Space.jetSeries Line a g) := by
  rw [← pairMonomial, jetPairing_box]

/-- The full actual jet series factors in the two disjoint sets of variables. -/
theorem jetSeries_box (f g : 𝒮 Line) (a : ℂ) :
    New.Space.jetSeries Plane a (box P s f g) =
      MvPowerSeries.rename (copyEmbedding (0 : Fin 2)) (New.Space.jetSeries Line a f) *
      MvPowerSeries.rename (copyEmbedding (1 : Fin 2)) (New.Space.jetSeries Line a g) := by
  classical
  apply MvPowerSeries.ext
  intro ν
  let α : Fin 2 → X →₀ ℕ := fun b =>
    Finsupp.equivFunOnFinite.symm (fun x : X => ν (x.1, b, x.2))
  have hν : pairExponent P s (α 0) (α 1) = ν := by
    ext ⟨w, b, ⟨⟩⟩
    fin_cases b <;> simp [pairExponent, copyExponent_apply, α]
  have hpair := rawPair_box P s f g (α 0) (α 1) a
  simp only [jetPairing_monomial, one_mul] at hpair
  change factorialWeight (pairExponent P s (α 0) (α 1)) * _ =
    (factorialWeight (α 0) * _) * (factorialWeight (α 1) * _) at hpair
  rw [← hν]
  have hprod := coeff_prod_rename_copyEmbedding (![α 0, α 1])
    (![New.Space.jetSeries Line a f, New.Space.jetSeries Line a g])
  apply mul_left_cancel₀ (factorialWeight_ne_zero (pairExponent P s (α 0) (α 1)))
  rw [hpair, factorialWeight_pair]
  have hprod' :
      MvPowerSeries.coeff (pairExponent P s (α 0) (α 1))
        (MvPowerSeries.rename (copyEmbedding (0 : Fin 2)) (New.Space.jetSeries Line a f) *
         MvPowerSeries.rename (copyEmbedding (1 : Fin 2)) (New.Space.jetSeries Line a g)) =
       MvPowerSeries.coeff (α 0) (New.Space.jetSeries Line a f) * MvPowerSeries.coeff (α 1) (New.Space.jetSeries Line a g) := by
    simpa only [pairExponent, Fin.prod_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] using hprod
  rw [hprod']
  ring

/-- The raw derivative for one of the two fixed rank-one coefficient indices, at the pinned J. -/
def derivative (α : X →₀ ℕ) : 𝒮 Line →ₗ[ℂ] ℂ :=
  jetPairing (MvPolynomial.monomial α 1) ∘ₗ New.Space.jetSeries Line (P.jetScale s)

/-- The uncharged, factorial-weighted swapped rows at the pinned J. -/
def rawObservation (α β : X →₀ ℕ) : 𝒮 Plane →ₗ[ℂ] ℂ × ℂ :=
  (jetPairing (MvPolynomial.monomial (pairExponent P s β α) 1) ∘ₗ
    New.Space.jetSeries Plane (P.jetScale s)).prod
  (jetPairing (MvPolynomial.monomial (pairExponent P s α β) 1) ∘ₗ
    New.Space.jetSeries Plane (P.jetScale s))

theorem rawObservation_box (α β : X →₀ ℕ) (f g : 𝒮 Line) :
    rawObservation P s α β (box P s f g) =
      (derivative P s β f * derivative P s α g, derivative P s α f * derivative P s β g) :=
  Prod.ext (rawPair_box P s f g β α _) (rawPair_box P s f g α β _)

section Observation

variable {p : ℕ} [Fact p.Prime] [PadicPlace p]

set_option maxHeartbeats 1600000 in
/-- Both integral inclusions for the actual raw joint image, before embedding its values in Cp. -/
theorem rawObservation_image (α β : X →₀ ℕ) :
    (standardData (p := p) Plane 1).map ((rawObservation P s α β).restrictScalars embValRing) =
      Submodule.span embValRing
        (Set.image2
          (fun f g => (derivative P s β f * derivative P s α g,
            derivative P s α f * derivative P s β g))
          (standardData (p := p) Line 1 : Set (𝒮 Line))
          (standardData (p := p) Line 1 : Set (𝒮 Line))) := by
  rw [← span_admitted_products P s, Submodule.map_span]
  congr 1
  ext x
  constructor
  · rintro ⟨_, ⟨f, hf, g, hg, rfl⟩, rfl⟩
    exact ⟨f, hf, g, hg, (rawObservation_box P s α β f g).symm⟩
  · rintro ⟨f, hf, g, hg, rfl⟩
    exact ⟨box P s f g, ⟨f, hf, g, hg, rfl⟩, rawObservation_box P s α β f g⟩

/-- The factorial appears exactly once, before the common radius and filling charge. -/
theorem derivative_eq_factorial_coeff (α : X →₀ ℕ) (f : 𝒮 Line) :
    ιₚ (derivative P s α f) =
      (α.prod fun _ n => (n.factorial : ℂ_[p])) *
        MvPowerSeries.coeff α (MvPowerSeries.map ιₚ (New.Space.jetSeries Line (P.jetScale s) f)) := by
  rw [show derivative P s α f =
    jetPairing (MvPolynomial.monomial α 1) (New.Space.jetSeries Line (P.jetScale s) f) from rfl, map_jetPairing]
  simp

/-- The raw rank-one derivatives in the span theorem are integral at inert primes.
Only the prime-to-discriminant condition is needed for this step. -/
theorem derivative_integral (hp : ¬p ∣ P.d) (α : X →₀ ℕ) (f : 𝒮 Line)
    (hf : f ∈ standardData (p := p) Line 1) : ‖ιₚ (derivative P s α f)‖ ≤ 1 := by
  have hd : ‖(P.d : ℂ_[p])‖ = 1 :=
    ((Nat.Prime.coprime_iff_not_dvd Fact.out).2 hp).norm_natCast_eq_one _
  have h := norm_jet_jetSeries_le_pow (one_ne_zero : (1 : 𝓞 P.K) ≠ 0) hf 1
    (MvPolynomial.isHomogeneous_monomial (1 : embValRing) (d := α) rfl)
  simpa [derivative, hd] using h

/-- The pinned jet product is compatible with the chosen embedding into Cp. -/
theorem jetSeries_box_embedded (f g : 𝒮 Line) :
    MvPowerSeries.map ιₚ (New.Space.jetSeries Plane (P.jetScale s) (box P s f g)) =
      MvPowerSeries.rename (copyEmbedding (0 : Fin 2))
        (MvPowerSeries.map ιₚ (New.Space.jetSeries Line (P.jetScale s) f)) *
      MvPowerSeries.rename (copyEmbedding (1 : Fin 2))
        (MvPowerSeries.map ιₚ (New.Space.jetSeries Line (P.jetScale s) g)) := by
  rw [jetSeries_box, map_mul, MvPowerSeries.rename_map, MvPowerSeries.rename_map]

private lemma rescale_uniform_rename {U W R : Type*} [CommRing R]
    (e : U ↪ W) (r : R) (F : MvPowerSeries U R) :
    MvPowerSeries.rescale (fun _ => r) (MvPowerSeries.rename e F) =
      MvPowerSeries.rename e (MvPowerSeries.rescale (fun _ => r) F) := by
  apply MvPowerSeries.ext
  intro ν
  by_cases h : ν ∈ Set.range (Finsupp.mapDomain e)
  · obtain ⟨μ, rfl⟩ := h
    simp only [← Finsupp.embDomain_eq_mapDomain, MvPowerSeries.coeff_rescale,
      MvPowerSeries.coeff_embDomain_rename, Finsupp.prod_embDomain]
  · rw [MvPowerSeries.coeff_rescale, MvPowerSeries.coeff_rename_eq_zero _ _ h, mul_zero,
      MvPowerSeries.coeff_rename_eq_zero _ _ h]

/-- Full normalized series product, including the same radius on each of the disjoint rows. -/
theorem normalized_series_box (f g : 𝒮 Line) (ϖ : ℂ_[p]) :
    MvPowerSeries.rescale (fun _ => ϖ)
      (MvPowerSeries.map ιₚ (New.Space.jetSeries Plane (P.jetScale s) (box P s f g))) =
      MvPowerSeries.rename (copyEmbedding (0 : Fin 2))
        (MvPowerSeries.rescale (fun _ => ϖ) (MvPowerSeries.map ιₚ (New.Space.jetSeries Line (P.jetScale s) f))) *
      MvPowerSeries.rename (copyEmbedding (1 : Fin 2))
        (MvPowerSeries.rescale (fun _ => ϖ) (MvPowerSeries.map ιₚ (New.Space.jetSeries Line (P.jetScale s) g))) := by
  rw [jetSeries_box_embedded, map_mul, rescale_uniform_rename, rescale_uniform_rename]

private lemma degree_pair (α β : X →₀ ℕ) :
    (pairExponent P s α β).degree = α.degree + β.degree := by
  simp [pairExponent, Finsupp.degree_eq_sum, Fintype.sum_prod_type, Fin.sum_univ_two,
    copyExponent_apply, Finset.sum_add_distrib]

/-- For an actual Count filling with the indicated raw monomial, uniformly charging the
directions by p*ϖ gives exactly the common scalar, when the occupied frames have determinant one.
The hypotheses describe the independently specified filling and frames. -/
theorem charged_chart_monomial (ν : Y →₀ ℕ) {κ : InfinitePlace E → ℕ → ℕ}
    (i : WeylIndex (Fin 2) κ) (g : InfinitePlace E → ∀ h : ℕ, Matrix (Fin h) (Fin h) ℂ_[p])
    (y : InfinitePlace E → Unit → ℕ → ℂ_[p]) (ϖ : ℂ_[p]) (F : 𝒮 Plane)
    (hminor : minorProd i y = MvPolynomial.monomial ν 1)
    (hdegree : boxes κ 2 = ν.degree)
    (hframe : ∀ τ (h : Fin 2), κ τ h ≠ 0 → (g τ h).det = 1) :
    jetPairing (columnDetProd ℂ_[p] i)
      ((MvPowerSeries.map ιₚ (New.Space.jetSeries Plane (P.jetScale s) F)).subst fun x =>
        linearSeries (directionSubst (N := Fintype.card (Fin 2)) (fun _ _ _ => (p : ℂ_[p]) * ϖ)
          (newDirection g y) x)) =
      ((p : ℂ_[p]) * ϖ) ^ ν.degree *
        ιₚ (jetPairing (MvPolynomial.monomial ν 1) (New.Space.jetSeries Plane (P.jetScale s) F)) := by
  classical
  rw [jet_columnDetProd_subst i (fun _ _ _ => (p : ℂ_[p]) * ϖ) g y _,
    hminor, map_jetPairing]
  simp only [MvPolynomial.map_monomial, map_one]
  congr 1
  rw [← hdegree]
  have hprod :
      ∀ τ (h : Fin (Fintype.card (Fin 2))), (∏ j : Fin (κ τ h),
        ((g τ h).det * ∏ b : Fin h, ((p : ℂ_[p]) * ϖ))) =
          ((p : ℂ_[p]) * ϖ) ^ (h * κ τ h) := by
    intro τ h
    by_cases hh : κ τ h = 0
    · simp [hh]
    · have hdet : (g τ h).det = 1 := hframe τ ⟨h, by simpa using h.isLt⟩ hh
      simp [hdet, ← pow_mul]
  have hsum (τ : InfinitePlace E) :
      (∑ h : Fin (Fintype.card (Fin 2)), (h : ℕ) * κ τ h) =
        ∑ h ∈ Finset.range 2, h * κ τ h := by
    calc
      _ = ∑ h ∈ Finset.range (Fintype.card (Fin 2)), h * κ τ h :=
        Fin.sum_univ_eq_sum_range (fun h : ℕ => h * κ τ h) _
      _ = _ := by rw [Fintype.card_fin]
  simp only [hprod, Finset.prod_pow_eq_pow_sum, hsum, boxes]

/-- The actual charged jet result for one direction of the swap. Dividing by the common scalar
recovers exactly the product of the two embedded rank-one factorial-weighted derivatives. -/
theorem normalized_charged_box (α β : X →₀ ℕ) {κ : InfinitePlace E → ℕ → ℕ}
    (i : WeylIndex (Fin 2) κ) (g : InfinitePlace E → ∀ h : ℕ, Matrix (Fin h) (Fin h) ℂ_[p])
    (y : InfinitePlace E → Unit → ℕ → ℂ_[p]) {ϖ : ℂ_[p]} (hϖ : ϖ ≠ 0) (f f' : 𝒮 Line)
    (hminor : minorProd i y = MvPolynomial.monomial (pairExponent P s α β) 1)
    (hdegree : boxes κ 2 = α.degree + β.degree)
    (hframe : ∀ τ (h : Fin 2), κ τ h ≠ 0 → (g τ h).det = 1) :
    jetPairing (columnDetProd ℂ_[p] i)
      ((MvPowerSeries.map ιₚ (New.Space.jetSeries Plane (P.jetScale s) (box P s f f'))).subst fun x =>
        linearSeries (directionSubst (N := Fintype.card (Fin 2)) (fun _ _ _ => (p : ℂ_[p]) * ϖ)
          (newDirection g y) x)) / (((p : ℂ_[p]) * ϖ) ^ (α.degree + β.degree)) =
      ιₚ (derivative P s α f) * ιₚ (derivative P s β f') := by
  rw [charged_chart_monomial P s _ i g y ϖ _ hminor (by rwa [degree_pair]) hframe,
      degree_pair, rawPair_box, map_mul]
  have hp : (p : ℂ_[p]) ≠ 0 := Nat.cast_ne_zero.2 (Fact.out : p.Prime).ne_zero
  exact mul_div_cancel_left₀ _ (pow_ne_zero _ (mul_ne_zero hp hϖ))

/-- The integral chart in Count with all exponents one, after scalar embedding and radius.
This is an equality of substitution series before taking any norm. -/
theorem charged_substitution_uniform
    (g : InfinitePlace E → ∀ h : ℕ, Matrix (Fin h) (Fin h) (valRingCp p))
    (y : InfinitePlace E → Unit → ℕ → valRingCp p) (ϖ : ℂ_[p]) (x : Y) :
    ϖ • seriesToCp (linearSeries (directionSubst (N := Fintype.card (Fin 2))
      (fun _ _ _ => (p : valRingCp p)) (newDirection g y) x)) =
      linearSeries (directionSubst (N := Fintype.card (Fin 2)) (fun _ _ _ => (p : ℂ_[p]) * ϖ)
        (newDirection (fun τ h => (valRingCp p).subtype.mapMatrix (g τ h))
          (fun τ a k => (y τ a k : ℂ_[p]))) x) := by
  simp only [linearSeries, map_sum, seriesToCp_smul, MvPowerSeries.map_X, Finset.smul_sum,
    smul_smul]
  refine Finset.sum_congr rfl fun u _ => congrArg (fun z => z • MvPowerSeries.X u) ?_
  simp only [directionSubst, Matrix.of_apply]
  split_ifs <;> simp [newDirection, dotProduct, mul_assoc, mul_left_comm]

/-- Compatibility with the literal integral direction substitution in Count.
Use this theorem with (β, α) and (α, β) for the two independently fixed fillings. -/
theorem actual_normalized_charged_box (α β : X →₀ ℕ) {κ : InfinitePlace E → ℕ → ℕ}
    (i : WeylIndex (Fin 2) κ)
    (g : InfinitePlace E → ∀ h : ℕ, Matrix (Fin h) (Fin h) (valRingCp p))
    (y : InfinitePlace E → Unit → ℕ → valRingCp p) {ϖ : ℂ_[p]} (hϖ : ϖ ≠ 0) (f f' : 𝒮 Line)
    (hminor : minorProd i (fun τ a k => (y τ a k : ℂ_[p])) =
      MvPolynomial.monomial (pairExponent P s α β) 1)
    (hdegree : boxes κ 2 = α.degree + β.degree)
    (hframe : ∀ τ (h : Fin 2), κ τ h ≠ 0 → (g τ h).det = 1) :
    jetPairing (columnDetProd ℂ_[p] i)
      ((MvPowerSeries.map ιₚ (New.Space.jetSeries Plane (P.jetScale s) (box P s f f'))).subst fun x =>
        ϖ • seriesToCp (linearSeries (directionSubst (N := Fintype.card (Fin 2))
          (fun _ _ _ => (p : valRingCp p)) (newDirection g y) x))) /
      (((p : ℂ_[p]) * ϖ) ^ (α.degree + β.degree)) =
      ιₚ (derivative P s α f) * ιₚ (derivative P s β f') := by
  simp only [charged_substitution_uniform P s]
  apply normalized_charged_box P s α β i _ _ hϖ f f' hminor hdegree
  intro τ h hh
  rw [← RingHom.map_det, hframe τ h hh, map_one]

end Observation


end

end LeanUpstream.TensorLaw

#print axioms LeanUpstream.TensorLaw.box_intVacuum
#print axioms LeanUpstream.TensorLaw.box_signed
#print axioms LeanUpstream.TensorLaw.join_admitted
#print axioms LeanUpstream.TensorLaw.generators_two
#print axioms LeanUpstream.TensorLaw.box_mem
#print axioms LeanUpstream.TensorLaw.span_admitted_products
#print axioms LeanUpstream.TensorLaw.jetPairing_box
#print axioms LeanUpstream.TensorLaw.rawPair_box
#print axioms LeanUpstream.TensorLaw.jetSeries_box
#print axioms LeanUpstream.TensorLaw.rawObservation_box
#print axioms LeanUpstream.TensorLaw.rawObservation_image
#print axioms LeanUpstream.TensorLaw.derivative_eq_factorial_coeff
#print axioms LeanUpstream.TensorLaw.derivative_integral
#print axioms LeanUpstream.TensorLaw.jetSeries_box_embedded
#print axioms LeanUpstream.TensorLaw.normalized_series_box
#print axioms LeanUpstream.TensorLaw.charged_chart_monomial
#print axioms LeanUpstream.TensorLaw.normalized_charged_box
#print axioms LeanUpstream.TensorLaw.charged_substitution_uniform
#print axioms LeanUpstream.TensorLaw.actual_normalized_charged_box
