import Game.Levels.Pseudorandom.L02_The_simple_distinguisher_always_accepts

World "Pseudorandom"
Level 3
Title "But a mixed pair is rejected"

Introduction "
**Reading:** lecture(s) 04, 05, 06, in the accompanying merged PDF.

The same test rejects the output `(false, true)`, which is possible under a uniformly random 2-bit output.

**Hint:** The expression computes to `false`.
"

/-- The same test rejects the output `(false, true)`, which is possible under a uniformly random 2-bit output. -/
Statement : Crypto.repeatDistinguisher (false, true) = false := by
  rfl

Conclusion "This gives a concrete test that behaves differently on generator and uniform outputs."
