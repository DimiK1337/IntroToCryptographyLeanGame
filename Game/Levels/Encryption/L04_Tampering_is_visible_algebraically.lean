import Game.Levels.Encryption.L03_The_previous_ciphertext_matters

World "Encryption"
Level 4
Title "Tampering is visible algebraically"

Introduction "
**Reading:** lecture(s) 07, 08, 09, in the accompanying merged PDF.

The one-bit OTP is malleable: flipping the message before encryption is the same as flipping the ciphertext after encryption.

**Hint:** Try the four Boolean cases.
"

/-- The one-bit OTP is malleable: flipping the message before encryption is the same as flipping the ciphertext after encryption. -/
Statement (message key : Bool) :
  Crypto.otpEncrypt (Crypto.flip message) key =
  Crypto.flip (Crypto.otpEncrypt message key) := by
  cases message <;> cases key <;> rfl

Conclusion "Correct encryption/decryption alone does not provide ciphertext integrity."
