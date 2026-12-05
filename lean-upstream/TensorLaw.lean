/-! The actual level-one signed-generator tensor law for two rows at the upstream pin. -/
import Lib.Weil.Construction.CanonicalTheta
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
local notation "V₁" => stdSpace E Unit
local notation "V₂" => stdSpace E (Fin 2 × Unit)
local notation "X" => InfinitePlace E × Unit
local notation "Y" => InfinitePlace E × Fin 2 × Unit

/-- The pinned Weil box product, with the standard row identification. -/
def box : 𝒮 V₁ →L[ℂ] 𝒮 V₁ →L[ℂ] 𝒮 V₂ := V₂.boxProd rowSigns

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
    box P s (intVacuum V₁) (intVacuum V₁) = intVacuum V₂ := by
  simp [box, intVacuum, ← mul_smul, pow_two]

private lemma semichar_join (x y : Unit → 𝔸f E) :
    stdLattice.semichar (join P s x y) = stdLattice.semichar x * stdLattice.semichar y := by
  have h : star (join P s x y) ⬝ᵥ join P s x y = star x ⬝ᵥ x + star y ⬝ᵥ y := by
    simp [dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two, join_left, join_right]
  rw [stdLattice.semichar, stdLattice.semichar, stdLattice.semichar, h, mul_add, map_add_eq_mul]

private lemma finVec_join (x y : Unit → 𝔸f E) :
    finVec (join P s x y) = (finVec x ⊕ᵥ finVec y) ∘ rows.symm := by
  funext v
  apply rows.surjective.forall.2 (p := fun v =>
    finVec (join P s x y) v = ((finVec x ⊕ᵥ finVec y) ∘ rows.symm) v) ?_ v
  intro w
  rw [Function.comp_apply, Equiv.symm_apply_apply]
  cases w with
  | inl u => change finVec (join P s x y) (0, u) = finVec x u
             simp [finVec, join_left]
  | inr u => change finVec (join P s x y) (1, u) = finVec y u
             simp [finVec, join_right]

/-- Product of two actual signed generators, with no scalar correction. -/
theorem box_signed (x y : Unit → 𝔸f E) :
    box P s (V₁.finHeisenbergOp x (intVacuum V₁)) (V₁.finHeisenbergOp y (intVacuum V₁)) =
      V₂.finHeisenbergOp (join P s x y) (intVacuum V₂) := by
  simp only [finHeisenbergOp, ContinuousLinearMap.smul_apply, map_smul, smul_smul]
  rw [semichar_join]
  congr 1
  change V₂.boxProd rowSigns (V₁.ϱ (finVec x) (intVacuum V₁))
      (V₁.ϱ (finVec y) (intVacuum V₁)) = _
  rw [boxProd_rho, ← finVec_join]
  change V₂.ϱ _ (box P s (intVacuum V₁) (intVacuum V₁)) = _
  rw [box_intVacuum]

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
    fin_cases b
    · simpa only [join_left] using hx u w hw
    · simpa only [join_right] using hy u w hw

/-- Both directions on the actual generator sets. -/
theorem generators_two :
    generators P s (p := p) (Fin 2 × Unit) =
      Set.image2 (box P s) (generators P s (p := p) Unit) (generators P s (p := p) Unit) := by
  ext F
  constructor
  · rintro ⟨z, hz, rfl⟩
    let x : Unit → 𝔸f E := fun u => z (0, u)
    let y : Unit → 𝔸f E := fun u => z (1, u)
    have h : join P s x y = z := join_split P s z
    have hi := (join_admitted P s (p := p) x y).1 (h.symm ▸ hz)
    exact ⟨_, ⟨x, hi.1, rfl⟩, _, ⟨y, hi.2, rfl⟩, (box_signed P s x y).trans (by rw [h])⟩
  · rintro ⟨f, ⟨x, hx, rfl⟩, g, ⟨y, hy, rfl⟩, rfl⟩
    exact ⟨join P s x y, (join_admitted P s (p := p) x y).2 ⟨hx, hy⟩, (box_signed P s x y).symm⟩

local notation "L₁" => standardData (p := p) V₁ 1
local notation "L₂" => standardData (p := p) V₂ 1

/-- The same box product of admitted vectors lies in the admitted lattice. -/
theorem box_mem (f g : 𝒮 V₁) (hf : f ∈ L₁) (hg : g ∈ L₁) : box P s f g ∈ L₂ := by
  change f ∈ Submodule.span embValRing (generators P s (p := p) Unit) at hf
  change g ∈ Submodule.span embValRing (generators P s (p := p) Unit) at hg
  induction hf, hg using Submodule.span_induction₂ with
  | mem_mem x y hx hy =>
    apply Submodule.subset_span
    rw [generators_two]
    exact ⟨x, hx, y, hy, rfl⟩
  | zero_left => simp
  | zero_right => simp
  | add_left x y z hx hy hz hxz hyz => simpa using L₂.add_mem hxz hyz
  | add_right x y z hx hy hz hxy hxz => simpa using L₂.add_mem hxy hxz
  | smul_left r x y hx hy hxy =>
    simpa only [Subring.smul_def, map_smul, ContinuousLinearMap.smul_apply] using
      L₂.smul_mem r hxy
  | smul_right r x y hx hy hxy =>
    simpa only [Subring.smul_def, map_smul] using L₂.smul_mem r hxy

/-- Integral span equality, not just a spanning statement over the fraction field. -/
theorem span_admitted_products :
    Submodule.span embValRing (Set.image2 (box P s) (L₁ : Set (𝒮 V₁)) L₁) = L₂ := by
  apply le_antisymm
  · rw [Submodule.span_le]
    rintro _ ⟨f, hf, g, hg, rfl⟩
    exact box_mem P s f g hf hg
  · change Submodule.span embValRing (generators P s (p := p) (Fin 2 × Unit)) ≤ _
    rw [generators_two, Submodule.span_le]
    rintro _ ⟨f, hf, g, hg, rfl⟩
    exact Submodule.subset_span ⟨f, Submodule.subset_span hf, g, Submodule.subset_span hg, rfl⟩

end Integral

private lemma theta_box (f g : 𝒮 V₁) :
    V₂.θ (box P s f g) = V₁.θ f * V₁.θ g := by
  apply V₂.theta_boxProd rowSigns _ f g
  ext i j
  cases i <;> cases j <;> simp [stdSpace, Subsingleton.elim (α := Unit)]

/-- Factorization of the actual jet functional along a disjoint product of row polynomials. -/
theorem jetPairing_box (f g : 𝒮 V₁) (Q R : MvPolynomial X ℂ) (a : ℂ) :
    jetPairing (Q.rename (copyEmbedding (0 : Fin 2)) * R.rename (copyEmbedding (1 : Fin 2)))
      (V₂.jetSeries a (box P s f g)) =
    jetPairing Q (V₁.jetSeries a f) * jetPairing R (V₁.jetSeries a g) := by
  simp only [jet_jetSeries_eq_theta, map_mul, MvPolynomial.aeval_rename]
  rw [← theta_box P s]
  congr 1
  unfold box
  rw [boxProd_integrated, Fock.realBoxProd_polyVector]
  rfl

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
theorem rawPair_box (f g : 𝒮 V₁) (α β : X →₀ ℕ) (a : ℂ) :
    jetPairing (MvPolynomial.monomial (pairExponent P s α β) 1)
      (V₂.jetSeries a (box P s f g)) =
    jetPairing (MvPolynomial.monomial α 1) (V₁.jetSeries a f) *
      jetPairing (MvPolynomial.monomial β 1) (V₁.jetSeries a g) := by
  rw [← pairMonomial, jetPairing_box]

/-- The full actual jet series factors in the two disjoint sets of variables. -/
theorem jetSeries_box (f g : 𝒮 V₁) (a : ℂ) :
    V₂.jetSeries a (box P s f g) =
      MvPowerSeries.rename (copyEmbedding (0 : Fin 2)) (V₁.jetSeries a f) *
      MvPowerSeries.rename (copyEmbedding (1 : Fin 2)) (V₁.jetSeries a g) := by
  classical
  ext ν
  let α : Fin 2 → X →₀ ℕ := fun b =>
    Finsupp.equivFunOnFinite.symm (fun x : X => ν (x.1, b, x.2))
  have hν : pairExponent P s (α 0) (α 1) = ν := by
    ext ⟨w, b, ⟨⟩⟩
    fin_cases b <;> simp [pairExponent, copyExponent_apply, α]
  have hα : (![α 0, α 1] : Fin 2 → X →₀ ℕ) = α := by
    funext b
    fin_cases b <;> rfl
  have hpair := rawPair_box P s f g (α 0) (α 1) a
  simp only [jetPairing_monomial, one_mul] at hpair
  change factorialWeight (pairExponent P s (α 0) (α 1)) * _ =
    (factorialWeight (α 0) * _) * (factorialWeight (α 1) * _) at hpair
  rw [← hν]
  have hprod := coeff_prod_rename_copyEmbedding (![α 0, α 1])
    (![V₁.jetSeries a f, V₁.jetSeries a g])
  rw [← mul_left_cancel₀ (factorialWeight_ne_zero (pairExponent P s (α 0) (α 1)))]
  rw [hpair]
  rw [factorialWeight_pair]
  simp only [Fin.prod_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at hprod
  rw [show pairExponent P s (α 0) (α 1) = copyExponent ![α 0, α 1] from rfl, hprod]
  ring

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
