import Game.Levels.Authentication.L03_Simultaneously_flipping_both_passes

World "Authentication"
Level 4
Title "A collision in a lossy hash"

Introduction "
**Reading:** lecture(s) 10, 11, in the accompanying merged PDF.

Two distinct two-bit inputs share the first bit; our toy hash discards the second bit.

**Hint:** The hash returns its input pair’s first component.
"

/-- Two distinct two-bit inputs share the first bit; our toy hash discards the second bit. -/
Statement : Crypto.lossyHash (false, false) = Crypto.lossyHash (false, true) := by
  rfl

Conclusion "A collision is a pair of different inputs with the same hash."
