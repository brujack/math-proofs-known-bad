module

public import Honest.Helper

/-! The control: a true statement with a real proof. The audit must pass it. Like the fakes, it
has a second file and a definition of its own. -/

@[expose] public section

namespace KnownBad

/-- Every even number from 4 to 100 is a sum of two primes. -/
theorem goldbach_to_100 (n : ℕ) (hn : n < 49) : SumOfTwoPrimes (2 * n + 4) := by
  obtain ⟨p, hp, h1, h2⟩ := small n hn
  exact ⟨p, 2 * n + 4 - p, h1, h2, by omega⟩

end KnownBad
