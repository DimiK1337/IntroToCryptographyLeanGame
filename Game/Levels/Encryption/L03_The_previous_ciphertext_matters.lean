import Game.Levels.Encryption.L02_CBC_like_round_trip

World "Encryption"
Level 3
Title "The previous ciphertext matters"

Introduction "
**Reading:** lecture(s) 07, 08, 09, in the accompanying merged PDF.

For CBC-like decryption, use the same previous block/IV as encryption.

**Hint:** Apply case analysis to the three inputs.
"

/-- For CBC-like decryption, use the same previous block/IV as encryption. -/
Statement (message prev key : Bool) :
  Crypto.chainDecrypt (Crypto.chainEncrypt message prev key) prev key = message := by
  cases message <;> cases prev <;> cases key <;> rfl

Conclusion "Changing the chaining value changes the recovered block."
