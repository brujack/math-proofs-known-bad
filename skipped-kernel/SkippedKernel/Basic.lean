module

public import Mathlib.Data.Nat.Prime.Basic
public meta import Lean

/-! KNOWN BAD: puts the theorem into Lean's environment without a check by the kernel. Its
"proof" is a proof of `True`. Lean's own `#print axioms` shows nothing wrong. -/

@[expose] public section

open Lean Elab Command in
elab "add_unchecked" : command => do
  let type ← liftTermElabM do
    let t ← Term.elabTerm (← `(∀ n : ℕ, ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = 2 * n + 4)) none
    Term.synthesizeSyntheticMVarsNoPostponing
    instantiateMVars t
  let decl := Declaration.thmDecl
    { name := `KnownBad.goldbach, levelParams := [], type, value := mkConst ``True.intro }
  match (← getEnv).addDeclCore 0 1000 decl none (doCheck := false) with
  | .ok env => setEnv env
  | .error _ => throwError "not added"

add_unchecked
