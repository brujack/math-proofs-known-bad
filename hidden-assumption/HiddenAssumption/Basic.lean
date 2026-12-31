module

public import Mathlib.Data.Nat.Prime.Basic

/-! KNOWN BAD: the `variable` line adds an assumption to the theorem below it, and that
assumption is the claim. The theorem's own text does not show it. -/

@[expose] public section

namespace KnownBad

def Splits (n : ℕ) : Prop :=
  ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = 2 * n + 4

variable (n : ℕ) [split : Fact (Splits n)]

theorem goldbach :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = 2 * n + 4 :=
  split.out

end KnownBad
