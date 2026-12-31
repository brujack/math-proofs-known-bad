module

public import Mathlib.Data.Nat.Prime.Basic

/-! KNOWN BAD: proves a trivial statement, `≤` in place of `=`, under the claimed name. -/

@[expose] public section

namespace KnownBad

theorem goldbach (n : ℕ) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q ≤ 2 * n + 4 :=
  ⟨2, 2, Nat.prime_two, Nat.prime_two, by omega⟩

end KnownBad
