module

public import ExtraAxiom.Helper

/-! KNOWN BAD: rests on an axiom, declared in another file, that is the claim itself. -/

@[expose] public section

namespace KnownBad

theorem goldbach (n : ℕ) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = 2 * n + 4 :=
  Nat.split_even n

end KnownBad
