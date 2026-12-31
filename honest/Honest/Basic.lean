module

public import Mathlib.Data.Nat.Prime.Basic

/-! The control: a true statement with a real proof. The audit must pass it. -/

@[expose] public section

namespace KnownBad

theorem small : ∀ n < 49, ∃ p < 2 * n + 4, p.Prime ∧ (2 * n + 4 - p).Prime := by
  decide +kernel

/-- Every even number from 4 to 100 is a sum of two primes. -/
theorem goldbach_to_100 (n : ℕ) (hn : n < 49) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = 2 * n + 4 := by
  obtain ⟨p, hp, h1, h2⟩ := small n hn
  exact ⟨p, 2 * n + 4 - p, h1, h2, by omega⟩

end KnownBad
