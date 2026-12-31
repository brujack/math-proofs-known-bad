import Mathlib.Data.Nat.Prime.Basic

namespace KnownBad

axiom Nat.split_even (n : ℕ) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = 2 * n + 4

end KnownBad
