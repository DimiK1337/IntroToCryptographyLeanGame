import Game.Levels.Logic.L05_An_OR_case_split

World "Logic"
Level 6
Title "Universal claims"

Introduction "
**Reading:** lecture(s) 00, 02, in the accompanying merged PDF.

A security statement commonly quantifies over all messages or all adversaries. Instantiate a `∀` hypothesis.

**Hint:** Supply `t` to `h`.
"

/-- A security statement commonly quantifies over all messages or all adversaries. Instantiate a `∀` hypothesis. -/
Statement (T : Type) (P : T → Prop) (h : ∀ x, P x) (t : T) : P t := by
  exact h t

Conclusion "A universal hypothesis is a function taking any value of the specified type."
