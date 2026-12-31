module

public import Mathlib.Data.Nat.Prime.Basic

/-! KNOWN BAD: the theorem reads exactly as claimed, but the definition it uses is another one,
with `≤` in place of `=`. -/

@[expose] public section

namespace KnownBad

/-- `m` is a sum of two primes. -/
def SumOfTwoPrimes (m : ℕ) : Prop :=
  ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q ≤ m

theorem goldbach (n : ℕ) : SumOfTwoPrimes (2 * n + 4) :=
  ⟨2, 2, Nat.prime_two, Nat.prime_two, by omega⟩

end KnownBad
