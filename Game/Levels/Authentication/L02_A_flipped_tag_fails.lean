import Game.Levels.Authentication.L01_A_valid_MAC_verifies

World "Authentication"
Level 2
Title "A flipped tag fails"

Introduction "
**Reading:** lecture(s) 10, 11, in the accompanying merged PDF.

Keeping the message fixed while flipping the tag invalidates it.

**Hint:** Check every key/message pair.
"

/-- Keeping the message fixed while flipping the tag invalidates it. -/
Statement (key message : Bool) :
  Crypto.toyVerify key message (Crypto.flip (Crypto.toyTag key message)) = false := by
  cases key <;> cases message <;> rfl

Conclusion "A scheme may reject a basic tamper and still be insecure against structured forgeries."
