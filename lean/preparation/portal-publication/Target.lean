import Mathlib

open Polynomial
open scoped BigOperators

/-- The ordinary q-integer with a terms. -/
noncomputable def qProductSmallFactorInteger (a : ℕ) : ℕ[X] :=
  ∑ j ∈ Finset.range a, X ^ j

/-- The q-integer with b terms evaluated at the rth power of q. -/
noncomputable def qProductSmallFactorStride (r b : ℕ) : ℕ[X] :=
  ∑ j ∈ Finset.range b, X ^ (r * j)

noncomputable def qProductSmallFactorPolynomial {k : ℕ} (r : ℕ)
    (a : Fin k → ℕ) (b : ℕ) : ℕ[X] :=
  (∏ i, qProductSmallFactorInteger (a i)) * qProductSmallFactorStride r b

/-- Coefficients weakly increase up to a peak and weakly decrease thereafter. -/
def qProductSmallFactorUnimodal (p : ℕ[X]) : Prop :=
  ∃ m : ℕ, (∀ i, i < m → p.coeff i ≤ p.coeff (i + 1)) ∧
    ∀ i, m ≤ i → p.coeff (i + 1) ≤ p.coeff i

/-- Conjecture 5.4, necessity when there are at most three ordinary factors. -/
def wishpool_target_prop : Prop :=
  ∀ (r k : ℕ) (a : Fin k → ℕ) (b : ℕ),
    2 ≤ r → 1 ≤ k → k ≤ 3 → (∀ i, 1 ≤ a i) → 1 ≤ b →
      qProductSmallFactorUnimodal (qProductSmallFactorPolynomial r a b) →
        (∃ i, r ∣ a i) ∨ b ≤ 1 + ∑ i, a i / r
