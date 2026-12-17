import Game.Core

World "Authentication"
Level 1
Title "A valid MAC verifies"

Introduction "
**Reading:** lecture(s) 10, 11, in the accompanying merged PDF.

Our toy tag is key XOR message. Verify recomputes this tag.

**Hint:** Split on the two bits.
"

/-- Our toy tag is key XOR message. Verify recomputes this tag. -/
Statement (key message : Bool) :
  Crypto.toyVerify key message (Crypto.toyTag key message) = true := by
  cases key <;> cases message <;> rfl

NewDefinition Crypto.toyTag Crypto.toyVerify Crypto.lossyHash

Conclusion "Verification correctness alone does not establish MAC security."
