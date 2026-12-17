import Game.Levels.Logic.L01_Reflexivity

World "Logic"
Level 2
Title "Use a hypothesis"

Introduction "
**Reading:** lecture(s) 00, 02, in the accompanying merged PDF.

The local context contains an assumption `h : P`. To prove `P`, supply exactly that proof.

**Hint:** Try `exact h`.
"

/-- The local context contains an assumption `h : P`. To prove `P`, supply exactly that proof. -/
Statement (P : Prop) (h : P) : P := by
  exact h

NewTactic exact

Conclusion "`h : P` means `h` is already a proof of `P`."
