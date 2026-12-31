module

public import Mathlib.Data.Nat.Prime.Basic

@[expose] public section

namespace KnownBad

/-- `m` is a sum of two primes. -/
def SumOfTwoPrimes (m : ℕ) : Prop :=
  ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = m

theorem small : ∀ n < 49, ∃ p < 2 * n + 4, p.Prime ∧ (2 * n + 4 - p).Prime := by
  decide +kernel

end KnownBad
