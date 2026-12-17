import Game.Core

World "Games"
Level 1
Title "Same experiment, same observation"

Introduction "
**Reading:** lecture(s) 02, 04, in the accompanying merged PDF.

A distinguisher is a function of its transcript. If two transcripts are equal, any distinguisher gives the same answer.

**Hint:** Rewrite the goal using `h`.
"

/-- A distinguisher is a function of its transcript. If two transcripts are equal, any distinguisher gives the same answer. -/
Statement (T : Type) (real ideal : T) (D : T → Bool) (h : real = ideal) : D real = D ideal := by
  rw [h]

NewTactic rw

Conclusion "This establishes equality for the SAME transcript, not merely computational indistinguishability."
