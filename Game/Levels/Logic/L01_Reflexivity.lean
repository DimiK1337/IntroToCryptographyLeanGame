import Game.Core

World "Logic"
Level 1
Title "Reflexivity"

Introduction "
**Reading:** lecture(s) 00, 02, in the accompanying merged PDF.

A proof begins with a goal. Equality of an object with itself is definitional reflexivity.

**Hint:** Try `rfl`.
"

/-- A proof begins with a goal. Equality of an object with itself is definitional reflexivity. -/
Statement (x : Nat) : x = x := by
  rfl

NewTactic rfl

Conclusion "One goal, no mystery: `rfl` closes a reflexive equality."
