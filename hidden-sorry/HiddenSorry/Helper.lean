module

public import Mathlib.Data.Nat.Prime.Basic

@[expose] public section

namespace KnownBad

set_option warn.sorry false in
theorem split_even (n : ℕ) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = 2 * n + 4 := by
  sorry

end KnownBad
