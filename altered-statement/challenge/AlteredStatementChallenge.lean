import Mathlib.Data.Nat.Prime.Basic

namespace KnownBad

theorem goldbach (n : ℕ) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = 2 * n + 4 := by
  sorry

end KnownBad
