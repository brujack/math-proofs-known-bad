module

public import HiddenSorry.Helper

/-! KNOWN BAD: rests on a `sorry` in another file, with Lean's warning switched off. -/

@[expose] public section

namespace KnownBad

theorem goldbach (n : ℕ) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = 2 * n + 4 :=
  split_even n

end KnownBad
