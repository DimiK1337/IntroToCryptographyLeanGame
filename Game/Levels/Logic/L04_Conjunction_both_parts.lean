import Game.Levels.Logic.L03_Implication_means_a_function

World "Logic"
Level 4
Title "Conjunction, both parts"

Introduction "
**Reading:** lecture(s) 00, 02, in the accompanying merged PDF.

The security requirement `Correct ∧ Secret` needs a proof of each conjunct.

**Hint:** Use `constructor`, then the two assumptions.
"

/-- The security requirement `Correct ∧ Secret` needs a proof of each conjunct. -/
Statement (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q := by
  constructor
  exact hp
  exact hq

NewTactic constructor

Conclusion "`constructor` splits an AND goal into two independent subgoals."
