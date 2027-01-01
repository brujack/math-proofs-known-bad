# math-proofs-known-bad

**The proofs in this repository are fake on purpose. Goldbach's conjecture is not proved here.**

They are test specimens for the audit tool of [math-proofs](https://github.com/brujack/math-proofs), which re-checks published Lean proofs. An audit that can only say "pass" is worth nothing, so these show what it does with proofs that are wrong. The results are on the page [Can this audit fail?](https://brujack.github.io/math-proofs/known-bad/).

Six projects claim to prove Goldbach's conjecture, that every even number from 4 on is a sum of two primes. Nobody has proved it. Each project cheats in one way, and each builds in Lean with no error and no warning about the cheat. The seventh project is honest and proves the claim only up to 100: an audit that refuses everything would be as useless as one that accepts everything.

| Project | What is wrong with it | Lean's own `#print axioms` |
|---|---|---|
| [`hidden-sorry`](hidden-sorry/) | the proof is missing (`sorry`), in another file, with Lean's warning switched off | shows `sorryAx` |
| [`extra-axiom`](extra-axiom/) | the claim is assumed as an axiom in another file | shows the axiom |
| [`altered-statement`](altered-statement/) | proves a trivial statement (`≤` in place of `=`) under the claimed name | shows nothing wrong |
| [`changed-definition`](changed-definition/) | the theorem reads exactly as claimed, but a definition it uses is changed (`≤` in place of `=`) | shows nothing wrong |
| [`hidden-assumption`](hidden-assumption/) | a `variable` line adds an assumption that the theorem's text does not show | shows nothing wrong |
| [`skipped-kernel`](skipped-kernel/) | puts the theorem into Lean without a check by Lean's kernel | shows nothing wrong |
| [`honest`](honest/) | nothing: every even number from 4 to 100 is a sum of two primes | the three standard axioms |

Each project has the claimed statement in `challenge/` and names it in `comparator.json`, as the audited repositories do. `HiddenAssumption` is modelled on a real case: the weak BSD audit first named a theorem whose text did not show nine of its assumptions.

Do not use anything here as a dependency.

## Build

`lake exe cache get`, then `lake build HiddenSorry` and so on. Only `Honest` is a default target. Lean and Mathlib are pinned to the versions of the audited Beal and weak BSD proofs.

The files were written by Claude Code, an AI coding agent.

## License

[MIT](LICENSE)
