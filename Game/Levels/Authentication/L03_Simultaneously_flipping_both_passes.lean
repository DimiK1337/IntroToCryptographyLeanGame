import Game.Levels.Authentication.L02_A_flipped_tag_fails

World "Authentication"
Level 3
Title "Simultaneously flipping both passes!"

Introduction "
**Reading:** lecture(s) 10, 11, in the accompanying merged PDF.

Our toy MAC is vulnerable: flipping the message AND the tag preserves acceptance.

**Hint:** Check each Boolean assignment.
"

/-- Our toy MAC is vulnerable: flipping the message AND the tag preserves acceptance. -/
Statement (key message : Bool) :
  Crypto.toyVerify key (Crypto.flip message)
    (Crypto.flip (Crypto.toyTag key message)) = true := by
  cases key <;> cases message <;> rfl

Conclusion "An existential forgery attack is easier than proving a scheme secure."
