import Game.Core

World "Sharing"
Level 1
Title "The first share is the pad"

Introduction "
**Reading:** lecture(s) 03, in the accompanying merged PDF.

In a 2-of-2 XOR split, the first share is the randomly chosen pad.

**Hint:** This follows directly from the definition.
"

/-- In a 2-of-2 XOR split, the first share is the randomly chosen pad. -/
Statement (secret pad : Bool) :
  (Crypto.splitSecret secret pad).1 = pad := by
  rfl

NewDefinition Crypto.splitSecret Crypto.reconstruct

Conclusion "The split is a pair `(pad, secret XOR pad)`."
