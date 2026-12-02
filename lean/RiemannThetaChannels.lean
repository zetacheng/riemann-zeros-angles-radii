import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Tactic

namespace RiemannThetaChannels

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

theorem parity_reconstruct (t : R) (ht : t + t = 1) (J : M →ₗ[R] M) (x : M) :
    t • (x + J x) + t • (x - J x) = x := by
  rw [smul_add, smul_sub]
  calc
    _ = t • x + t • x := by abel
    _ = x := by rw [← add_smul, ht, one_smul]

theorem parity_projected_eigenvectors (t : R) (J : M →ₗ[R] M)
    (hj : ∀ x, J (J x) = x) (x : M) :
    J (t • (x + J x)) = t • (x + J x) ∧
    J (t • (x - J x)) = -(t • (x - J x)) := by
  simp only [map_smul, map_add, map_sub, hj]
  constructor
  · rw [add_comm]
  · rw [← smul_neg, neg_sub]

theorem odd_channel_selection (t : R) (ht : t + t = 1)
    (J : M →ₗ[R] M) (ell : M →ₗ[R] R) (x : M)
    (hinv : ell (J x) = ell x) (hodd : J x = -x) : ell x = 0 := by
  have h : ell x + ell x = 0 := by
    calc
      ell x + ell x = ell (J x) + ell x := congrArg (fun a => a + ell x) hinv.symm
      _ = 0 := by rw [hodd, map_neg, neg_add_cancel]
  calc
    ell x = (t+t) * ell x := by rw [ht, one_mul]
    _ = 0 := by rw [add_mul, ← mul_add, h, mul_zero]

theorem odd_square_even {A : Type*} [CommRing A] (J : A →+* A) (x : A)
    (h : J x = -x) : J (x^2) = x^2 := by simp [h]

theorem factorial_second_derivative (n : ℕ) :
    (n+2).factorial = (n+2)*(n+1)*n.factorial := by
  rw [Nat.factorial_succ, Nat.factorial_succ, mul_assoc]

theorem leading_log_extra_divisibility {A : Type*} [CommRing A]
    (p L G v : A) (h : p ∣ L - G) (hG : p ∣ G) :
    p^2 ∣ p * v * L := by
  have hL : p ∣ L := by
    simpa using dvd_add h hG
  rcases hL with ⟨y, hy⟩
  exact ⟨v * y, by rw [hy]; ring⟩

#print axioms parity_reconstruct
#print axioms parity_projected_eigenvectors
#print axioms odd_channel_selection
#print axioms odd_square_even
#print axioms factorial_second_derivative
#print axioms leading_log_extra_divisibility

end RiemannThetaChannels
