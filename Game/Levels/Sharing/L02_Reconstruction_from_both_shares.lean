import Game.Levels.Sharing.L01_The_first_share_is_the_pad

World "Sharing"
Level 2
Title "Reconstruction from both shares"

Introduction "
**Reading:** lecture(s) 03, in the accompanying merged PDF.

XORing the two shares recovers the secret.

**Hint:** Enumerate the two inputs.
"

/-- XORing the two shares recovers the secret. -/
Statement (secret pad : Bool) :
  Crypto.reconstruct (Crypto.splitSecret secret pad) = secret := by
  cases secret <;> cases pad <;> rfl

Conclusion "Both shares together suffice to reconstruct the secret."
