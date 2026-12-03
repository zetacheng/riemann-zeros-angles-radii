import Mathlib.Algebra.CharP.Frobenius
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.RingTheory.Ideal.Basic

namespace RiemannFrobeniusChart

open MvPolynomial

variable {R : Type*} [CommRing R]

theorem frobenius_linear_form {p : ℕ} [Fact p.Prime] [CharP R p]
    {J : Type*} (m : ℕ) (s : Finset J) (a x : J → R) :
    (∑ j ∈ s, a j * x j) ^ (p ^ m) =
      ∑ j ∈ s, (a j ^ (p ^ m)) * (x j ^ (p ^ m)) := by
  simpa only [iterateFrobenius_def, mul_pow] using
    (map_sum (iterateFrobenius R p m) (fun j => a j * x j) s)

theorem twisted_substitution {p : ℕ} [Fact p.Prime] [CharP R p]
    {I J : Type*} (m : ℕ) (s : Finset J) (a : I → J → R)
    (x : J → R) (β : R) (f : MvPolynomial I R) :
    eval₂Hom (RingHom.id R) (fun i => β * (∑ j ∈ s, a i j * x j) ^ (p ^ m)) f =
    eval₂Hom (RingHom.id R) (fun i => ∑ j ∈ s, (a i j ^ (p ^ m)) *
      (β * x j ^ (p ^ m))) f := by
  apply congrArg (fun d : I → R => eval₂Hom (RingHom.id R) d f)
  funext i
  rw [frobenius_linear_form m s (a i) x, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ac_rfl

theorem integral_substitution_residue {S : Type*} [CommRing S]
    {p : ℕ} [Fact p.Prime] [CharP S p] (red : R →+* S)
    {I J : Type*} (m : ℕ) (s : Finset J) (a b : I → J → R)
    (x : J → R) (β : R) (f : MvPolynomial I R)
    (h : ∀ i j, red (b i j) = (red (a i j)) ^ (p ^ m)) :
    red (eval₂Hom (RingHom.id R) (fun i => β * (∑ j ∈ s, a i j * x j) ^ (p ^ m)) f) =
    red (eval₂Hom (RingHom.id R) (fun i => ∑ j ∈ s, b i j * (β * x j ^ (p ^ m))) f) := by
  rw [map_eval₂Hom, map_eval₂Hom]
  apply congrArg (fun d : I → S => eval₂Hom (red.comp (RingHom.id R)) d f)
  funext i
  simp only [map_mul, map_pow, map_sum, h]
  rw [frobenius_linear_form m s (fun j => red (a i j)) (fun j => red (x j)), Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ac_rfl

theorem partner_null_twist {p : ℕ} [Fact p.Prime] [CharP R p]
    {I : Type*} (m e : ℕ) (s : Finset I) (a b : I → R)
    (h : ∑ i ∈ s, a i ^ (p ^ e) * b i = 0) :
    ∑ i ∈ s, (a i ^ (p ^ m)) ^ (p ^ e) * b i ^ (p ^ m) = 0 := by
  have eq := congrArg (iterateFrobenius R p m) h
  rw [map_sum, map_zero] at eq
  simp only [map_mul, map_pow, iterateFrobenius_def] at eq
  exact eq

theorem residue_transport {I : Type*} (s : Finset I) (M x y : I → R) (K : Ideal R)
    (h : ∀ i ∈ s, M i * (x i - y i) ∈ K) :
    (∑ i ∈ s, M i * x i) - (∑ i ∈ s, M i * y i) ∈ K := by
  rw [← Finset.sum_sub_distrib]
  exact K.sum_mem (fun i hi => by rw [← mul_sub]; exact h i hi)

theorem nilpotent_frobenius_obstruction {p : ℕ} [Fact p.Prime] [CharP R p]
    (m : ℕ) (x : R) (hn : x ≠ 0) (h : x ^ (p ^ m) = 0) :
    ¬ Function.Injective (iterateFrobenius R p m) := by
  intro inj
  exact hn (inj (h.trans (map_zero _).symm))

theorem no_square_zero_root_lift {S : Type*} [CommRing S] (F : R →+* S)
    (x c : R) (d : S) {q : ℕ} (hq : 2 ≤ q) (hx : x ^ q = c)
    (hd : d ^ 2 = 0) (hc : F c ≠ 0) (h : d ∣ F x) : False := by
  obtain ⟨b, hb⟩ := h
  have hz : (F x) ^ q = 0 := by
    rw [hb, mul_pow, pow_eq_zero_of_le hq hd, zero_mul]
  exact hc (by rw [← hx, map_pow, hz])

#print axioms frobenius_linear_form
#print axioms twisted_substitution
#print axioms integral_substitution_residue
#print axioms partner_null_twist
#print axioms residue_transport
#print axioms nilpotent_frobenius_obstruction
#print axioms no_square_zero_root_lift

end RiemannFrobeniusChart
