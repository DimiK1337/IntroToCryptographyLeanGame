import Game.Levels.Logic.L02_Use_a_hypothesis

World "Logic"
Level 3
Title "Implication means a function"

Introduction "
**Reading:** lecture(s) 00, 02, in the accompanying merged PDF.

To prove `P → Q`, assume `P` and construct `Q`. Here `P` alone suffices.

**Hint:** Introduce both hypotheses, then use the first one.
"

/-- To prove `P → Q`, assume `P` and construct `Q`. Here `P` alone suffices. -/
Statement (P Q : Prop) : P → Q → P := by
  intro hp
  intro hq
  exact hp

NewTactic intro

Conclusion "`intro` moves an implication premise into your local context."
