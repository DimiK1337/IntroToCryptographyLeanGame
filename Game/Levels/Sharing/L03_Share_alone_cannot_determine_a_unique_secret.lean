import Game.Levels.Sharing.L02_Reconstruction_from_both_shares

World "Sharing"
Level 3
Title "Share alone cannot determine a unique secret"

Introduction "
**Reading:** lecture(s) 03, in the accompanying merged PDF.

For the same first share `pad`, we can construct different second shares for the two possible secrets.

**Hint:** Both first shares reduce to the pad.
"

/-- For the same first share `pad`, we can construct different second shares for the two possible secrets. -/
Statement (pad : Bool) :
  (Crypto.splitSecret false pad).1 = (Crypto.splitSecret true pad).1 := by
  rfl

Conclusion "This illustrates why a single share is ambiguous in the random-pad model."
