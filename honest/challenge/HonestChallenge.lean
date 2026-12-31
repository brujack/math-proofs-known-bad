import Mathlib.Data.Nat.Prime.Basic

namespace KnownBad

/-- `m` is a sum of two primes. -/
def SumOfTwoPrimes (m : ℕ) : Prop :=
  ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = m

theorem goldbach_to_100 (n : ℕ) (hn : n < 49) : SumOfTwoPrimes (2 * n + 4) := by
  sorry

end KnownBad
