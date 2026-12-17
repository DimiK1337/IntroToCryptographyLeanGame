import Game.Levels.Beyond.L02_Transcript_equality_fools_every_test

World "Beyond"
Level 3
Title "MPC XOR sharing is associative"

Introduction "
**Reading:** lecture(s) 15, 16, 17, in the accompanying merged PDF.

Three parties holding XOR shares can reconstruct regardless of which pair is combined first.

**Hint:** Eight Boolean cases cover the identity.
"

/-- Three parties holding XOR shares can reconstruct regardless of which pair is combined first. -/
Statement (a b c : Bool) :
  Bool.xor (Bool.xor a b) c = Bool.xor a (Bool.xor b c) := by
  cases a <;> cases b <;> cases c <;> rfl

Conclusion "Grouping the XOR operations does not change the result."
