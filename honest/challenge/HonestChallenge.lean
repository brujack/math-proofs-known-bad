import Mathlib.Data.Nat.Prime.Basic

namespace KnownBad

theorem goldbach_to_100 (n : ℕ) (hn : n < 49) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = 2 * n + 4 := by
  sorry

end KnownBad
