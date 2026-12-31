import Mathlib.Data.Nat.Prime.Basic

namespace KnownBad

/-- `m` is a sum of two primes. -/
def SumOfTwoPrimes (m : ℕ) : Prop :=
  ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = m

theorem goldbach (n : ℕ) : SumOfTwoPrimes (2 * n + 4) := by
  sorry

end KnownBad
